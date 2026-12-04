`timescale 1ps/1ps
// ============================================================================
// MIG 7-series (DDR2, MT47H64M16HR-25E 相当 128MB x16) + Micron DDR2 モデル +
// AXI4 (128bit) BFM による Vivado xsim 検証。
//   - DUT   : mbv_ddr2.gen 内の MIG ユーザー RTL (シミュレーション版 _mig_sim.v)
//   - DDR2  : example_design/sim/ddr2_model.v (-d x1Gb -d sg25E -d x16)
//   - 判定  : 参照メモリ(16byte スロット)と突き合わせ。"TB PASS" / "TB FAIL"
// 注入試験: +define+INJECT_ERR で書込みデータの 1 ビットを故意に反転する
// ============================================================================
module tb_ddr2;

  localparam integer RAND_SLOTS = 2040;   // ランダム試験の範囲 (16byte スロット数)
  localparam integer RAND_N     = 400;    // ランダム試験のトランザクション数

  integer errors = 0;
  integer checks = 0;

  // ---------------- クロック / リセット ----------------
  reg sys_clk_i = 1'b0;    // 100MHz
  reg clk_ref_i = 1'b0;    // 200MHz
  reg sys_rst_n = 1'b0;    // CPU_RESETN 相当 (active low)
  reg aresetn   = 1'b0;    // AXI リセット (active low)

  always #5000 sys_clk_i = ~sys_clk_i;
  always #2500 clk_ref_i = ~clk_ref_i;

  initial begin
    sys_rst_n = 1'b0;
    #200000;
    sys_rst_n = 1'b1;
  end

  // ---------------- DDR2 信号 ----------------
  wire [15:0] ddr2_dq;
  wire [1:0]  ddr2_dqs_p, ddr2_dqs_n, ddr2_dm;
  wire [12:0] ddr2_addr;
  wire [2:0]  ddr2_ba;
  wire        ddr2_ras_n, ddr2_cas_n, ddr2_we_n;
  wire [0:0]  ddr2_ck_p, ddr2_ck_n, ddr2_cke, ddr2_cs_n, ddr2_odt;

  wire ui_clk, ui_clk_sync_rst, mmcm_locked, app_sr_active, app_ref_ack, app_zq_ack;
  wire init_calib_complete;

  // ---------------- AXI4 S_AXI (128bit / 27bit addr / 4bit id) ----------------
  reg  [3:0]   s_axi_awid    = 4'd0;
  reg  [26:0]  s_axi_awaddr  = 27'd0;
  reg  [7:0]   s_axi_awlen   = 8'd0;
  reg  [2:0]   s_axi_awsize  = 3'd0;
  reg  [1:0]   s_axi_awburst = 2'd0;
  reg  [0:0]   s_axi_awlock  = 1'b0;
  reg  [3:0]   s_axi_awcache = 4'd0;
  reg  [2:0]   s_axi_awprot  = 3'd0;
  reg  [3:0]   s_axi_awqos   = 4'd0;
  reg          s_axi_awvalid = 1'b0;
  wire         s_axi_awready;

  reg  [127:0] s_axi_wdata   = 128'd0;
  reg  [15:0]  s_axi_wstrb   = 16'd0;
  reg          s_axi_wlast   = 1'b0;
  reg          s_axi_wvalid  = 1'b0;
  wire         s_axi_wready;

  reg          s_axi_bready  = 1'b0;
  wire [3:0]   s_axi_bid;
  wire [1:0]   s_axi_bresp;
  wire         s_axi_bvalid;

  reg  [3:0]   s_axi_arid    = 4'd0;
  reg  [26:0]  s_axi_araddr  = 27'd0;
  reg  [7:0]   s_axi_arlen   = 8'd0;
  reg  [2:0]   s_axi_arsize  = 3'd0;
  reg  [1:0]   s_axi_arburst = 2'd0;
  reg  [0:0]   s_axi_arlock  = 1'b0;
  reg  [3:0]   s_axi_arcache = 4'd0;
  reg  [2:0]   s_axi_arprot  = 3'd0;
  reg  [3:0]   s_axi_arqos   = 4'd0;
  reg          s_axi_arvalid = 1'b0;
  wire         s_axi_arready;

  reg          s_axi_rready  = 1'b0;
  wire [3:0]   s_axi_rid;
  wire [127:0] s_axi_rdata;
  wire [1:0]   s_axi_rresp;
  wire         s_axi_rlast;
  wire         s_axi_rvalid;

  // ---------------- DUT: MIG ----------------
  system_mig_7series_0_0 u_mig (
    .ddr2_dq           (ddr2_dq),
    .ddr2_dqs_n        (ddr2_dqs_n),
    .ddr2_dqs_p        (ddr2_dqs_p),
    .ddr2_addr         (ddr2_addr),
    .ddr2_ba           (ddr2_ba),
    .ddr2_ras_n        (ddr2_ras_n),
    .ddr2_cas_n        (ddr2_cas_n),
    .ddr2_we_n         (ddr2_we_n),
    .ddr2_ck_p         (ddr2_ck_p),
    .ddr2_ck_n         (ddr2_ck_n),
    .ddr2_cke          (ddr2_cke),
    .ddr2_cs_n         (ddr2_cs_n),
    .ddr2_dm           (ddr2_dm),
    .ddr2_odt          (ddr2_odt),
    .sys_clk_i         (sys_clk_i),
    .clk_ref_i         (clk_ref_i),
    .ui_clk            (ui_clk),
    .ui_clk_sync_rst   (ui_clk_sync_rst),
    .ui_addn_clk_0     (),
    .ui_addn_clk_1     (),
    .ui_addn_clk_2     (),
    .ui_addn_clk_3     (),
    .ui_addn_clk_4     (),
    .mmcm_locked       (mmcm_locked),
    .aresetn           (aresetn),
    .app_sr_active     (app_sr_active),
    .app_ref_ack       (app_ref_ack),
    .app_zq_ack        (app_zq_ack),
    .s_axi_awid        (s_axi_awid),
    .s_axi_awaddr      (s_axi_awaddr),
    .s_axi_awlen       (s_axi_awlen),
    .s_axi_awsize      (s_axi_awsize),
    .s_axi_awburst     (s_axi_awburst),
    .s_axi_awlock      (s_axi_awlock),
    .s_axi_awcache     (s_axi_awcache),
    .s_axi_awprot      (s_axi_awprot),
    .s_axi_awqos       (s_axi_awqos),
    .s_axi_awvalid     (s_axi_awvalid),
    .s_axi_awready     (s_axi_awready),
    .s_axi_wdata       (s_axi_wdata),
    .s_axi_wstrb       (s_axi_wstrb),
    .s_axi_wlast       (s_axi_wlast),
    .s_axi_wvalid      (s_axi_wvalid),
    .s_axi_wready      (s_axi_wready),
    .s_axi_bready      (s_axi_bready),
    .s_axi_bid         (s_axi_bid),
    .s_axi_bresp       (s_axi_bresp),
    .s_axi_bvalid      (s_axi_bvalid),
    .s_axi_arid        (s_axi_arid),
    .s_axi_araddr      (s_axi_araddr),
    .s_axi_arlen       (s_axi_arlen),
    .s_axi_arsize      (s_axi_arsize),
    .s_axi_arburst     (s_axi_arburst),
    .s_axi_arlock      (s_axi_arlock),
    .s_axi_arcache     (s_axi_arcache),
    .s_axi_arprot      (s_axi_arprot),
    .s_axi_arqos       (s_axi_arqos),
    .s_axi_arvalid     (s_axi_arvalid),
    .s_axi_arready     (s_axi_arready),
    .s_axi_rready      (s_axi_rready),
    .s_axi_rid         (s_axi_rid),
    .s_axi_rdata       (s_axi_rdata),
    .s_axi_rresp       (s_axi_rresp),
    .s_axi_rlast       (s_axi_rlast),
    .s_axi_rvalid      (s_axi_rvalid),
    .init_calib_complete (init_calib_complete),
    .sys_rst           (sys_rst_n)
  );

  // ---------------- DDR2 モデル (MT47H64M16HR-25E 相当) ----------------
  ddr2_model u_ddr2 (
    .ck     (ddr2_ck_p[0]),
    .ck_n   (ddr2_ck_n[0]),
    .cke    (ddr2_cke[0]),
    .cs_n   (ddr2_cs_n[0]),
    .ras_n  (ddr2_ras_n),
    .cas_n  (ddr2_cas_n),
    .we_n   (ddr2_we_n),
    .dm_rdqs(ddr2_dm),
    .ba     (ddr2_ba),
    .addr   (ddr2_addr),
    .dq     (ddr2_dq),
    .dqs    (ddr2_dqs_p),
    .dqs_n  (ddr2_dqs_n),
    .rdqs_n (),
    .odt    (ddr2_odt[0])
  );

  // ---------------- 参照データ ----------------
  reg [127:0] wbuf    [0:255];   // 送信データ
  reg [15:0]  sbuf    [0:255];   // 送信ストローブ
  reg [127:0] rbuf    [0:255];   // 受信データ
  reg [127:0] exp_buf [0:255];   // 期待値 (directed)
  reg [127:0] ref_mem [0:RAND_SLOTS+8];   // ランダム試験の参照
  reg         ref_known [0:RAND_SLOTS+8];

  // 位置とビート番号から決まるテストパターン
  function automatic [127:0] pat(input [26:0] a, input integer k);
    pat = {4'hA, a, a ^ 27'h2AAAAAA, a, k[26:0] ^ 27'h1555555, 16'h1234};
  endfunction

  task automatic check128(input [127:0] got, input [127:0] exp, input [26:0] a, input integer k);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        if (errors <= 10)
          $display("MISMATCH addr=%h beat=%0d got=%h exp=%h", a, k, got, exp);
      end
    end
  endtask

  // ---------------- AXI4 書込み (wbuf/sbuf の len+1 ビート) ----------------
  task automatic axi_write(input [26:0] addr, input [7:0] len);
    integer i;
    begin
      @(posedge ui_clk);
      s_axi_awid    <= 4'd0;
      s_axi_awaddr  <= addr;
      s_axi_awlen   <= len;
      s_axi_awsize  <= 3'd4;      // 16byte/beat
      s_axi_awburst <= 2'b01;     // INCR
      s_axi_awlock  <= 1'b0;
      s_axi_awcache <= 4'b0011;
      s_axi_awprot  <= 3'd0;
      s_axi_awqos   <= 4'd0;
      s_axi_awvalid <= 1'b1;
      @(posedge ui_clk);
      while (s_axi_awready !== 1'b1) @(posedge ui_clk);
      s_axi_awvalid <= 1'b0;

      for (i = 0; i <= len; i = i + 1) begin
        s_axi_wdata <= wbuf[i]
`ifdef INJECT_ERR
                       ^ ((i == 2) ? 128'h1 : 128'h0)   // 故意のビット誤り
`endif
                       ;
        s_axi_wstrb <= sbuf[i];
        s_axi_wlast <= (i == len);
        s_axi_wvalid <= 1'b1;
        @(posedge ui_clk);
        while (s_axi_wready !== 1'b1) @(posedge ui_clk);
      end
      s_axi_wvalid <= 1'b0;
      s_axi_wlast  <= 1'b0;

      s_axi_bready <= 1'b1;
      @(posedge ui_clk);
      while (s_axi_bvalid !== 1'b1) @(posedge ui_clk);
      checks = checks + 1;
      if (s_axi_bresp !== 2'b00) begin
        errors = errors + 1;
        $display("BRESP error addr=%h resp=%b", addr, s_axi_bresp);
      end
      s_axi_bready <= 1'b0;
    end
  endtask

  // ---------------- AXI4 読出し (rbuf に len+1 ビート) ----------------
  task automatic axi_read(input [26:0] addr, input [7:0] len);
    integer i;
    begin
      s_axi_rready <= 1'b1;
      @(posedge ui_clk);
      s_axi_arid    <= 4'd0;
      s_axi_araddr  <= addr;
      s_axi_arlen   <= len;
      s_axi_arsize  <= 3'd4;
      s_axi_arburst <= 2'b01;
      s_axi_arlock  <= 1'b0;
      s_axi_arcache <= 4'b0011;
      s_axi_arprot  <= 3'd0;
      s_axi_arqos   <= 4'd0;
      s_axi_arvalid <= 1'b1;
      @(posedge ui_clk);
      while (s_axi_arready !== 1'b1) @(posedge ui_clk);
      s_axi_arvalid <= 1'b0;

      i = 0;
      while (i <= len) begin
        @(posedge ui_clk);
        if (s_axi_rvalid === 1'b1) begin
          rbuf[i] = s_axi_rdata;
          checks = checks + 1;
          if (s_axi_rlast !== (i == len)) begin
            errors = errors + 1;
            $display("RLAST error addr=%h beat=%0d", addr, i);
          end
          i = i + 1;
        end
      end
      s_axi_rready <= 1'b0;
    end
  endtask

  // ---------------- メイン シーケンス ----------------
  integer n, k, slot, rlen, maxbeats, op, b;
  reg [26:0] a;
  reg [15:0] m;

  initial begin : main
    wait (init_calib_complete === 1'b1);
    $display("[%0t] init_calib_complete = 1", $time);
    repeat (20) @(posedge ui_clk);
    aresetn = 1'b1;
    repeat (10) @(posedge ui_clk);

    // T1: 単発 R/W (先頭 / 領域末尾)
    a = 27'h0000000;
    wbuf[0] = pat(a, 0); sbuf[0] = 16'hFFFF;
    axi_write(a, 8'd0);
    axi_read(a, 8'd0);
    check128(rbuf[0], wbuf[0], a, 0);

    a = 27'h7FFFFF0;   // 128MB の最終スロット
    wbuf[0] = pat(a, 0); sbuf[0] = 16'hFFFF;
    axi_write(a, 8'd0);
    axi_read(a, 8'd0);
    check128(rbuf[0], wbuf[0], a, 0);

    // T2: バースト (BL8 相当, 8 ビート) 4KB 境界を跨がない位置
    a = 27'h0000100;
    for (k = 0; k < 8; k = k + 1) begin
      wbuf[k] = pat(a + 27'(k*16), k); sbuf[k] = 16'hFFFF;
    end
    axi_write(a, 8'd7);
    axi_read(a, 8'd7);
    for (k = 0; k < 8; k = k + 1) check128(rbuf[k], wbuf[k], a + 27'(k*16), k);

    a = 27'h0000F80;   // 4KB 境界 (0x1000) ちょうどで終わるバースト
    for (k = 0; k < 8; k = k + 1) begin
      wbuf[k] = pat(a + 27'(k*16), k); sbuf[k] = 16'hFFFF;
    end
    axi_write(a, 8'd7);
    axi_read(a, 8'd7);
    for (k = 0; k < 8; k = k + 1) check128(rbuf[k], wbuf[k], a + 27'(k*16), k);

    // T3: バイトストローブ (部分書込みの反映)
    a = 27'h0000040;
    wbuf[0] = pat(a, 0); sbuf[0] = 16'hFFFF;
    axi_write(a, 8'd0);
    exp_buf[0] = wbuf[0];

    wbuf[0] = 128'hFFFF_FFFF_FFFF_FFFF_0000_0000_0000_0000 ^ pat(a, 1);
    sbuf[0] = 16'h00FF;                       // 下位 8byte のみ更新
    axi_write(a, 8'd0);
    exp_buf[0] = {exp_buf[0][127:64], wbuf[0][63:0]};
    axi_read(a, 8'd0);
    check128(rbuf[0], exp_buf[0], a, 0);

    wbuf[0] = pat(a, 2);
    sbuf[0] = 16'h8001;                       // byte0 と byte15 のみ更新
    axi_write(a, 8'd0);
    for (b = 0; b < 16; b = b + 1)
      if (sbuf[0][b]) exp_buf[0][8*b +: 8] = wbuf[0][8*b +: 8];
    axi_read(a, 8'd0);
    check128(rbuf[0], exp_buf[0], a, 0);

    // T4: ランダム (参照メモリと突き合わせ)
    for (slot = 0; slot <= RAND_SLOTS+8; slot = slot + 1) ref_known[slot] = 1'b0;
    for (n = 0; n < RAND_N; n = n + 1) begin
      slot = $urandom % RAND_SLOTS;
      a    = 27'(slot) << 4;
      // 4KB 境界を跨がないビート数に制限
      maxbeats = (4096 - (a & 27'hFFF)) / 16;
      rlen = $urandom % 8;
      if (rlen > maxbeats - 1) rlen = maxbeats - 1;
      op = $urandom % 2;
      if (!ref_known[slot] && op == 1) op = 0;  // 未定義領域は書いてから読む

      if (op == 0) begin
        for (k = 0; k <= rlen; k = k + 1) begin
          wbuf[k] = {$urandom, $urandom, $urandom, $urandom};
          // 既知スロットは部分ストローブ、未知は全バイト書込み
          m = ref_known[slot+k] ? ($urandom % 65536) : 16'hFFFF;
          sbuf[k] = m;
        end
        axi_write(a, rlen);
        for (k = 0; k <= rlen; k = k + 1) begin
          for (b = 0; b < 16; b = b + 1)
            if (sbuf[k][b]) ref_mem[slot+k][8*b +: 8] = wbuf[k][8*b +: 8];
          ref_known[slot+k] = 1'b1;
        end
      end else begin
        axi_read(a, rlen);
        for (k = 0; k <= rlen; k = k + 1)
          if (ref_known[slot+k]) check128(rbuf[k], ref_mem[slot+k], a + 27'(k*16), k);
      end
    end

    // 結果
    $display("checks=%0d errors=%0d", checks, errors);
    if (errors == 0)
      $display("TB PASS");
    else
      $display("TB FAIL errors=%0d", errors);
    $finish;
  end

  // ---------------- ウォッチドッグ ----------------
  initial begin
    #100000000000;    // 100ms
    $display("TB FAIL: watchdog timeout at %0t", $time);
    $finish;
  end

endmodule
