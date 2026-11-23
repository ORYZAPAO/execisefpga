// axi_gpio (16bit, all outputs) の振る舞いモデル。AXI4-Lite スレーブ。
// 0x0 GPIO_DATA, 0x4 GPIO_TRI
module axi_gpio_model #(parameter W = 16) (
    input  wire        clk, rst_n,
    input  wire [31:0] awaddr, input wire awvalid, output wire awready,
    input  wire [31:0] wdata,  input wire [3:0] wstrb, input wire wvalid, output wire wready,
    output reg  [1:0]  bresp,  output reg bvalid, input wire bready,
    input  wire [31:0] araddr, input wire arvalid, output wire arready,
    output reg  [31:0] rdata,  output reg [1:0] rresp, output reg rvalid, input wire rready,
    output wire [W-1:0] gpio_o
);
    reg [31:0] data_r, tri_r;
    wire wr = awvalid & wvalid & ~bvalid;
    wire rd = arvalid & ~rvalid;
    assign awready = wr, wready = wr, arready = rd;
    assign gpio_o = data_r[W-1:0];
    integer i;
    always @(posedge clk) begin
        if (!rst_n) begin
            data_r <= 0; tri_r <= 0; bvalid <= 0; rvalid <= 0; bresp <= 0; rresp <= 0; rdata <= 0;
        end else begin
            if (wr) begin
                for (i = 0; i < 4; i = i + 1)
                    if (wstrb[i])
                        case (awaddr[3:2])
                            2'd0: data_r[8*i +: 8] <= wdata[8*i +: 8];
                            2'd1: tri_r [8*i +: 8] <= wdata[8*i +: 8];
                            default: ;
                        endcase
                bvalid <= 1; bresp <= 2'b00;
            end else if (bready) bvalid <= 0;
            if (rd) begin
                rvalid <= 1; rresp <= 2'b00;
                rdata <= (araddr[3:2] == 2'd0) ? {{(32-W){1'b0}}, data_r[W-1:0]} :
                         (araddr[3:2] == 2'd1) ? tri_r : 32'h0;
            end else if (rready) rvalid <= 0;
        end
    end
endmodule
