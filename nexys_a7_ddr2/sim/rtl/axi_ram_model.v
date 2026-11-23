// DDR2(MIG) / LMB BRAM 代替の疎RAM。AXI4-Lite 単発。範囲外は SLVERR を返す。
// 実メモリは書かれたワードだけを保持(最大 DEPTH ワード)。未書込は 0。
module axi_ram_model #(parameter [31:0] BASE = 32'h0, parameter [31:0] SIZE = 32'h1000,
                       parameter DEPTH = 1024) (
    input  wire        clk, rst_n,
    input  wire [31:0] awaddr, input wire awvalid, output wire awready,
    input  wire [31:0] wdata,  input wire [3:0] wstrb, input wire wvalid, output wire wready,
    output reg  [1:0]  bresp,  output reg bvalid, input wire bready,
    input  wire [31:0] araddr, input wire arvalid, output wire arready,
    output reg  [31:0] rdata,  output reg [1:0] rresp, output reg rvalid, input wire rready
);
    reg [31:0] ka [0:DEPTH-1];
    reg [31:0] kd [0:DEPTH-1];
    integer n, i, hit;
    wire wr = awvalid & wvalid & ~bvalid;
    wire rd = arvalid & ~rvalid;
    assign awready = wr, wready = wr, arready = rd;
    wire w_ok = (awaddr - BASE) < SIZE;
    wire r_ok = (araddr - BASE) < SIZE;

    function integer find(input [31:0] a);
        integer j;
        begin
            find = -1;
            for (j = 0; j < n; j = j + 1) if (ka[j] == a) find = j;
        end
    endfunction

    reg [31:0] cur;
    always @(posedge clk) begin
        if (!rst_n) begin
            n = 0; bvalid <= 0; rvalid <= 0; bresp <= 0; rresp <= 0; rdata <= 0;
        end else begin
            if (wr) begin
                if (w_ok) begin
                    i = find({awaddr[31:2], 2'b00});
                    if (i < 0) begin
                        if (n >= DEPTH) begin $display("[RAM] depth overflow"); $finish; end
                        i = n; ka[i] = {awaddr[31:2], 2'b00}; kd[i] = 32'h0; n = n + 1;
                    end
                    cur = kd[i];
                    if (wstrb[0]) cur[7:0]   = wdata[7:0];
                    if (wstrb[1]) cur[15:8]  = wdata[15:8];
                    if (wstrb[2]) cur[23:16] = wdata[23:16];
                    if (wstrb[3]) cur[31:24] = wdata[31:24];
                    kd[i] = cur;
                    bresp <= 2'b00;
                end else bresp <= 2'b10;   // SLVERR
                bvalid <= 1;
            end else if (bready) bvalid <= 0;
            if (rd) begin
                rvalid <= 1;
                if (r_ok) begin
                    i = find({araddr[31:2], 2'b00});
                    rdata <= (i < 0) ? 32'h0 : kd[i];
                    rresp <= 2'b00;
                end else begin rdata <= 32'h0; rresp <= 2'b10; end
            end else if (rready) rvalid <= 0;
        end
    end
endmodule
