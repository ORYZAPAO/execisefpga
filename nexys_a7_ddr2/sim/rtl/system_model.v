`include "addrmap.vh"
// system_wrapper の振る舞いモデル。CPU の代わりに AXI4-Lite マスタ(BFM)ポートを持つ。
// 置換: MicroBlaze V->外部BFM / SmartConnect->axi_xbar_model / MIG->axi_ram_model / LMB BRAM->axi_ram_model
module system_model (
    input  wire        CPU_RESETN,
    input  wire        sys_clk_i,       // 実機 100MHz。バスは ui_clk 相当(BFM側で供給)
    input  wire        UART_TXD_IN,
    output wire        UART_RXD_OUT,
    output wire [15:0] LED,
    // マスタ(バスクロック=bus_clk)
    input  wire        bus_clk,
    input  wire [31:0] m_awaddr, input wire m_awvalid, output wire m_awready,
    input  wire [31:0] m_wdata,  input wire [3:0] m_wstrb, input wire m_wvalid, output wire m_wready,
    output wire [1:0]  m_bresp,  output wire m_bvalid, input wire m_bready,
    input  wire [31:0] m_araddr, input wire m_arvalid, output wire m_arready,
    output wire [31:0] m_rdata,  output wire [1:0] m_rresp, output wire m_rvalid, input wire m_rready
);
    localparam NS = 4;   // 0:BRAM 1:GPIO 2:UART 3:DDR
    localparam [32*NS-1:0] BASES = {`DDR_BASE, `UART_BASE, `GPIO_BASE, `BRAM_BASE};
    localparam [32*NS-1:0] SIZES = {`DDR_SIZE, `UART_SIZE, `GPIO_SIZE, `BRAM_SIZE};

    wire rst_n = CPU_RESETN;
    wire [32*NS-1:0] awaddr, wdata, araddr, rdata;
    wire [4*NS-1:0]  wstrb;
    wire [2*NS-1:0]  bresp, rresp;
    wire [NS-1:0]    awvalid, awready, wvalid, wready, bvalid, bready, arvalid, arready, rvalid, rready;

    axi_xbar_model #(.NS(NS), .BASES(BASES), .SIZES(SIZES)) u_xbar (
        .clk(bus_clk), .rst_n(rst_n),
        .m_awaddr, .m_awvalid, .m_awready, .m_wdata, .m_wstrb, .m_wvalid, .m_wready,
        .m_bresp, .m_bvalid, .m_bready, .m_araddr, .m_arvalid, .m_arready,
        .m_rdata, .m_rresp, .m_rvalid, .m_rready,
        .s_awaddr(awaddr), .s_awvalid(awvalid), .s_awready(awready),
        .s_wdata(wdata), .s_wstrb(wstrb), .s_wvalid(wvalid), .s_wready(wready),
        .s_bresp(bresp), .s_bvalid(bvalid), .s_bready(bready),
        .s_araddr(araddr), .s_arvalid(arvalid), .s_arready(arready),
        .s_rdata(rdata), .s_rresp(rresp), .s_rvalid(rvalid), .s_rready(rready));

    `define SLV(i) .awaddr(awaddr[32*i+:32]), .awvalid(awvalid[i]), .awready(awready[i]), \
        .wdata(wdata[32*i+:32]), .wstrb(wstrb[4*i+:4]), .wvalid(wvalid[i]), .wready(wready[i]), \
        .bresp(bresp[2*i+:2]), .bvalid(bvalid[i]), .bready(bready[i]), \
        .araddr(araddr[32*i+:32]), .arvalid(arvalid[i]), .arready(arready[i]), \
        .rdata(rdata[32*i+:32]), .rresp(rresp[2*i+:2]), .rvalid(rvalid[i]), .rready(rready[i])

    axi_ram_model #(.BASE(`BRAM_BASE), .SIZE(`BRAM_SIZE)) u_bram (.clk(bus_clk), .rst_n(rst_n), `SLV(0));
    axi_gpio_model #(.W(`GPIO_WIDTH)) u_gpio (.clk(bus_clk), .rst_n(rst_n), `SLV(1), .gpio_o(LED));
    axi_uartlite_model #(.BUS_HZ(`BUS_CLK_HZ), .BAUD(`UART_BAUD)) u_uart (
        .clk(bus_clk), .rst_n(rst_n), `SLV(2), .rx(UART_TXD_IN), .tx(UART_RXD_OUT));
    axi_ram_model #(.BASE(`DDR_BASE), .SIZE(`DDR_SIZE)) u_ddr (.clk(bus_clk), .rst_n(rst_n), `SLV(3));
endmodule
