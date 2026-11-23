// AXI4-Lite 1マスタ x NS スレーブの最小デコーダ(SmartConnect 代替)。
// 未割当アドレスは DECERR(2'b11) で完了する。同時 outstanding は 1。
module axi_xbar_model #(parameter NS = 4,
                        parameter [32*NS-1:0] BASES = 0,
                        parameter [32*NS-1:0] SIZES = 0) (
    input  wire clk, rst_n,
    // master
    input  wire [31:0] m_awaddr, input wire m_awvalid, output wire m_awready,
    input  wire [31:0] m_wdata,  input wire [3:0] m_wstrb, input wire m_wvalid, output wire m_wready,
    output wire [1:0]  m_bresp,  output wire m_bvalid, input wire m_bready,
    input  wire [31:0] m_araddr, input wire m_arvalid, output wire m_arready,
    output wire [31:0] m_rdata,  output wire [1:0] m_rresp, output wire m_rvalid, input wire m_rready,
    // slaves (packed)
    output wire [32*NS-1:0] s_awaddr, output wire [NS-1:0] s_awvalid, input wire [NS-1:0] s_awready,
    output wire [32*NS-1:0] s_wdata,  output wire [4*NS-1:0] s_wstrb, output wire [NS-1:0] s_wvalid, input wire [NS-1:0] s_wready,
    input  wire [2*NS-1:0]  s_bresp,  input wire [NS-1:0] s_bvalid, output wire [NS-1:0] s_bready,
    output wire [32*NS-1:0] s_araddr, output wire [NS-1:0] s_arvalid, input wire [NS-1:0] s_arready,
    input  wire [32*NS-1:0] s_rdata,  input wire [2*NS-1:0] s_rresp, input wire [NS-1:0] s_rvalid, output wire [NS-1:0] s_rready
);
    // decode: index NS = エラースレーブ
    function integer dec(input [31:0] a);
        integer k;
        begin
            dec = NS;
            for (k = 0; k < NS; k = k + 1)
                if ((a - BASES[32*k +: 32]) < SIZES[32*k +: 32]) dec = k;
        end
    endfunction

    integer wsel_c, rsel_c;
    always @* begin wsel_c = dec(m_awaddr); rsel_c = dec(m_araddr); end

    // 応答ルーティング用に AW/AR ハンドシェイク時のセレクトを保持
    integer wsel, rsel;
    reg wbusy, rbusy;
    reg err_bvalid, err_rvalid;
    wire w_hs = m_awvalid & m_awready;
    wire r_hs = m_arvalid & m_arready;

    wire w_err = (wsel_c == NS), r_err = (rsel_c == NS);
    wire werr_fire = m_awvalid & m_wvalid & w_err & ~wbusy;
    wire rerr_fire = m_arvalid & r_err & ~rbusy;

    genvar g;
    generate for (g = 0; g < NS; g = g + 1) begin : g_s
        assign s_awaddr [32*g +: 32] = m_awaddr;
        assign s_wdata  [32*g +: 32] = m_wdata;
        assign s_wstrb  [4*g  +: 4]  = m_wstrb;
        assign s_araddr [32*g +: 32] = m_araddr;
        assign s_awvalid[g] = m_awvalid & m_wvalid & ~wbusy & (wsel_c == g);
        assign s_wvalid [g] = m_awvalid & m_wvalid & ~wbusy & (wsel_c == g);
        assign s_arvalid[g] = m_arvalid & ~rbusy & (rsel_c == g);
        assign s_bready [g] = m_bready & wbusy & (wsel == g);
        assign s_rready [g] = m_rready & rbusy & (rsel == g);
    end endgenerate

    assign m_awready = (wsel_c < NS) ? s_awready[wsel_c] & ~wbusy : werr_fire;
    assign m_wready  = (wsel_c < NS) ? s_wready [wsel_c] & ~wbusy : werr_fire;
    assign m_arready = (rsel_c < NS) ? s_arready[rsel_c] & ~rbusy : rerr_fire;

    assign m_bvalid = (wsel < NS) ? (wbusy & s_bvalid[wsel]) : err_bvalid;
    assign m_bresp  = (wsel < NS) ? s_bresp[2*wsel +: 2] : 2'b11;
    assign m_rvalid = (rsel < NS) ? (rbusy & s_rvalid[rsel]) : err_rvalid;
    assign m_rdata  = (rsel < NS) ? s_rdata[32*rsel +: 32] : 32'h0;
    assign m_rresp  = (rsel < NS) ? s_rresp[2*rsel +: 2] : 2'b11;

    always @(posedge clk) begin
        if (!rst_n) begin
            wbusy <= 0; rbusy <= 0; wsel <= 0; rsel <= 0; err_bvalid <= 0; err_rvalid <= 0;
        end else begin
            if (!wbusy && m_awvalid && m_wvalid && m_awready && m_wready) begin
                wbusy <= 1; wsel <= wsel_c; err_bvalid <= werr_fire;
            end else if (wbusy && m_bvalid && m_bready) begin wbusy <= 0; err_bvalid <= 0; end
            if (!rbusy && m_arvalid && m_arready) begin
                rbusy <= 1; rsel <= rsel_c; err_rvalid <= rerr_fire;
            end else if (rbusy && m_rvalid && m_rready) begin rbusy <= 0; err_rvalid <= 0; end
        end
    end
endmodule
