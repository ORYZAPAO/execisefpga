`timescale 1ns/1ps
`include "addrmap.vh"
// 自己検査 TB: AXI4-Lite BFM(MicroBlaze の代わり)で system_model のアドレスマップ/周辺を検証
module tb_system;
    real BUS_T = 1.0e9 / `BUS_CLK_HZ;      // 81.25MHz
    real BIT_T = 1.0e9 / `UART_BAUD;

    reg bus_clk = 0, sys_clk = 0, resetn = 0;
    always #(BUS_T/2.0) bus_clk = ~bus_clk;
    always #5 sys_clk = ~sys_clk;

    reg  [31:0] awaddr = 0, wdata = 0, araddr = 0;
    reg  [3:0]  wstrb = 4'hf;
    reg         awvalid = 0, wvalid = 0, bready = 0, arvalid = 0, rready = 0;
    wire        awready, wready, bvalid, arready, rvalid;
    wire [1:0]  bresp, rresp;
    wire [31:0] rdata;
    wire [15:0] LED;
    wire        UART_RXD_OUT;

    system_model dut (
        .CPU_RESETN(resetn), .sys_clk_i(sys_clk), .UART_TXD_IN(1'b1), .UART_RXD_OUT(UART_RXD_OUT),
        .LED(LED), .bus_clk(bus_clk),
        .m_awaddr(awaddr), .m_awvalid(awvalid), .m_awready(awready),
        .m_wdata(wdata), .m_wstrb(wstrb), .m_wvalid(wvalid), .m_wready(wready),
        .m_bresp(bresp), .m_bvalid(bvalid), .m_bready(bready),
        .m_araddr(araddr), .m_arvalid(arvalid), .m_arready(arready),
        .m_rdata(rdata), .m_rresp(rresp), .m_rvalid(rvalid), .m_rready(rready));

    integer errors = 0, checks = 0;
    reg [1:0]  last_resp;
    reg [31:0] last_rdata;

    task check(input cond, input [511:0] name);
        begin
            checks = checks + 1;
            if (!cond) begin errors = errors + 1; $display("  FAIL: %0s", name); end
            else $display("  ok  : %0s", name);
        end
    endtask

    // BFM: valid は posedge+1 で駆動、ready は negedge でサンプル(次の posedge で握手成立)
    task axi_write(input [31:0] a, input [31:0] d, input [3:0] s);
        integer t;
        begin
            @(posedge bus_clk); #1;
            awaddr = a; wdata = d; wstrb = s; awvalid = 1; wvalid = 1; bready = 1;
            t = 0; @(negedge bus_clk);
            while (!(awready && wready) && t < 1000) begin @(negedge bus_clk); t = t + 1; end
            @(posedge bus_clk); #1; awvalid = 0; wvalid = 0;      // 握手済み
            t = 0; @(negedge bus_clk);
            while (!bvalid && t < 1000) begin @(negedge bus_clk); t = t + 1; end
            if (t >= 1000) begin $display("TIMEOUT write %h", a); errors = errors + 1; end
            last_resp = bresp;
            @(posedge bus_clk); #1; bready = 0;                   // B 握手済み
        end
    endtask

    task axi_read(input [31:0] a);
        integer t;
        begin
            @(posedge bus_clk); #1;
            araddr = a; arvalid = 1; rready = 1;
            t = 0; @(negedge bus_clk);
            while (!arready && t < 1000) begin @(negedge bus_clk); t = t + 1; end
            @(posedge bus_clk); #1; arvalid = 0;
            t = 0; @(negedge bus_clk);
            while (!rvalid && t < 1000) begin @(negedge bus_clk); t = t + 1; end
            if (t >= 1000) begin $display("TIMEOUT read %h", a); errors = errors + 1; end
            last_rdata = rdata; last_resp = rresp;
            @(posedge bus_clk); #1; rready = 0;
        end
    endtask

    // UART TX モニタ(8N1, 中央サンプリング)
    reg [7:0] rxbuf [0:15];
    integer   rxn = 0;
    integer   b;
    reg [7:0] ch;
    initial begin
        forever begin
            @(negedge UART_RXD_OUT);
            #(BIT_T * 1.5);
            for (b = 0; b < 8; b = b + 1) begin ch[b] = UART_RXD_OUT; #(BIT_T); end
            rxbuf[rxn] = ch; rxn = rxn + 1;
            check(UART_RXD_OUT === 1'b1, "UART stop bit is 1");
        end
    end

    initial begin
        if ($test$plusargs("wave")) begin $dumpfile("build/wave.fst"); $dumpvars(0, tb_system); end
        $display("== addrmap: BRAM=%h GPIO=%h UART=%h DDR=%h  bus=%0d Hz", `BRAM_BASE, `GPIO_BASE, `UART_BASE, `DDR_BASE, `BUS_CLK_HZ);

        // 1. リセット
        #100; resetn = 1; #100;
        $display("[1] reset");
        check(LED === 16'h0000, "LED=0 after reset");
        check(UART_RXD_OUT === 1'b1, "UART TX idle high");

        // 2. GPIO
        $display("[2] GPIO");
        axi_write(`GPIO_BASE, 32'hA5C3, 4'hf);
        check(last_resp == 2'b00, "GPIO write OKAY");
        check(LED === 16'hA5C3, "LED == written value");
        axi_read(`GPIO_BASE);
        check(last_rdata == 32'h0000A5C3 && last_resp == 2'b00, "GPIO DATA readback");
        axi_write(`GPIO_BASE + 4, 32'h0, 4'hf);
        axi_read(`GPIO_BASE + 4);
        check(last_rdata == 32'h0, "GPIO TRI readback");
        axi_write(`GPIO_BASE, 32'hFFFF_0001, 4'b0001);   // byte strobe
        check(LED === 16'hA501, "GPIO byte-strobe write only low byte");

        // 3. UART
        $display("[3] UART");
        axi_read(`UART_BASE + 8);
        check(last_rdata[2] == 1'b1 && last_rdata[3] == 1'b0, "UART STAT tx_empty=1 tx_full=0");
        axi_write(`UART_BASE + 4, "O", 4'hf);
        axi_write(`UART_BASE + 4, "K", 4'hf);
        axi_read(`UART_BASE + 8);
        check(last_rdata[2] == 1'b0, "UART STAT tx_empty=0 while sending");
        #(BIT_T * 22);
        $display("  rx: n=%0d [%h %h]", rxn, rxbuf[0], rxbuf[1]);
        check(rxn == 2, "UART received 2 chars");
        check(rxbuf[0] == "O" && rxbuf[1] == "K", "UART data == \"OK\"");
        axi_read(`UART_BASE + 8);
        check(last_rdata[2] == 1'b1, "UART STAT tx_empty=1 after drain");

        // 4. DDR / BRAM
        $display("[4] DDR/BRAM");
        axi_write(`DDR_BASE, 32'h0000_1234, 4'hf);          // main.c と同じ
        axi_read(`DDR_BASE);
        check(last_rdata == 32'h1234 && last_resp == 2'b00, "DDR base write/read 0x1234 (as main.c)");
        axi_write(`DDR_BASE + `DDR_SIZE - 4, 32'hDEADBEEF, 4'hf);
        axi_read(`DDR_BASE + `DDR_SIZE - 4);
        check(last_rdata == 32'hDEADBEEF && last_resp == 2'b00, "DDR last word");
        axi_write(`DDR_BASE + 32'h100, 32'h11223344, 4'hf);
        axi_write(`DDR_BASE + 32'h100, 32'hAABBCCDD, 4'b0101);
        axi_read(`DDR_BASE + 32'h100);
        check(last_rdata == 32'h11BB33DD, "DDR byte strobes");
        axi_write(`BRAM_BASE + 32'h10, 32'hCAFE0001, 4'hf);
        axi_read(`BRAM_BASE + 32'h10);
        check(last_rdata == 32'hCAFE0001, "BRAM write/read");
        axi_read(`DDR_BASE + 32'h200);
        check(last_rdata == 32'h0, "DDR unwritten reads 0");

        // 5. デコードエラー
        $display("[5] decode error");
        axi_write(32'h1000_0000, 32'h1, 4'hf);
        check(last_resp == 2'b11, "write to unmapped -> DECERR");
        axi_read(32'h1000_0000);
        check(last_resp == 2'b11, "read from unmapped -> DECERR");
        axi_read(`DDR_BASE + `DDR_SIZE);                     // DDR 終端直後
        check(last_resp == 2'b11, "read just past DDR end -> DECERR");
        axi_read(`GPIO_BASE + `GPIO_SIZE);                   // GPIO 終端直後
        check(last_resp == 2'b11, "read just past GPIO end -> DECERR");
        axi_read(`GPIO_BASE);
        check(last_rdata == 32'h0000A501 && last_resp == 2'b00, "bus still alive after DECERR");

        // 6. 取り違え検出: 各領域に固有値を書き、他領域が汚染されないこと
        $display("[6] cross-region isolation");
        axi_write(`BRAM_BASE, 32'h0B0B0B0B, 4'hf);
        axi_write(`DDR_BASE,  32'h0D0D0D0D, 4'hf);
        axi_write(`GPIO_BASE, 32'h0000_0606, 4'hf);
        axi_read(`BRAM_BASE); check(last_rdata == 32'h0B0B0B0B, "BRAM intact");
        axi_read(`DDR_BASE);  check(last_rdata == 32'h0D0D0D0D, "DDR intact");
        axi_read(`GPIO_BASE); check(last_rdata == 32'h0606,      "GPIO intact");
        check(LED === 16'h0606, "LED follows GPIO only");

        $display("== %0d checks, %0d errors", checks, errors);
        if (errors == 0) $display("TB PASS"); else $display("TB FAIL");
        $finish;
    end

    initial begin #20_000_000; $display("TB FAIL (global timeout)"); $finish; end
endmodule
