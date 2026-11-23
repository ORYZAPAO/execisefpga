// axi_uartlite の振る舞いモデル(TX のみ実装、RX は常に空)。8N1。
// 0x0 RX_FIFO, 0x4 TX_FIFO, 0x8 STAT, 0xC CTRL
// STAT: [0]rx_valid [1]rx_full [2]tx_empty [3]tx_full [4]intr_en [5]overrun [6]frame [7]parity
module axi_uartlite_model #(parameter BUS_HZ = 81250000, parameter BAUD = 115200) (
    input  wire        clk, rst_n,
    input  wire [31:0] awaddr, input wire awvalid, output wire awready,
    input  wire [31:0] wdata,  input wire [3:0] wstrb, input wire wvalid, output wire wready,
    output reg  [1:0]  bresp,  output reg bvalid, input wire bready,
    input  wire [31:0] araddr, input wire arvalid, output wire arready,
    output reg  [31:0] rdata,  output reg [1:0] rresp, output reg rvalid, input wire rready,
    input  wire        rx, output reg tx
);
    localparam integer DIV = (BUS_HZ + BAUD/2) / BAUD;
    reg [7:0] fifo [0:15];
    reg [4:0] wp, rp;                    // 5bit: full/empty 判別
    wire [4:0] cnt = wp - rp;
    wire tx_full  = (cnt == 16);
    wire fifo_empty = (cnt == 0);
    reg  shifting;                       // 送信中
    reg  [9:0] sh;  reg [3:0] nbit; reg [31:0] bc;
    wire tx_empty = fifo_empty & ~shifting;

    wire wr = awvalid & wvalid & ~bvalid;
    wire rd = arvalid & ~rvalid;
    assign awready = wr, wready = wr, arready = rd;
    reg intr_en;

    always @(posedge clk) begin
        if (!rst_n) begin
            wp <= 0; rp <= 0; shifting <= 0; tx <= 1; bvalid <= 0; rvalid <= 0;
            bresp <= 0; rresp <= 0; rdata <= 0; intr_en <= 0; bc <= 0; nbit <= 0; sh <= 10'h3ff;
        end else begin
            if (wr) begin
                case (awaddr[3:2])
                    2'd1: if (!tx_full) begin fifo[wp[3:0]] <= wdata[7:0]; wp <= wp + 1; end
                    2'd3: begin
                        if (wdata[0]) begin wp <= 0; rp <= 0; end   // rst_tx_fifo
                        intr_en <= wdata[4];
                    end
                    default: ;
                endcase
                bvalid <= 1; bresp <= 2'b00;
            end else if (bready) bvalid <= 0;
            if (rd) begin
                rvalid <= 1; rresp <= 2'b00;
                case (araddr[3:2])
                    2'd0: rdata <= 32'h0;
                    2'd2: rdata <= {27'b0, intr_en, tx_full, tx_empty, 2'b00};
                    default: rdata <= 32'h0;
                endcase
            end else if (rready) rvalid <= 0;
            // 送信シフタ
            if (!shifting) begin
                if (!fifo_empty) begin
                    sh <= {1'b1, fifo[rp[3:0]], 1'b0};  // stop, data[7:0](LSB first), start
                    rp <= rp + 1; shifting <= 1; nbit <= 0; bc <= 0;
                    tx <= 1'b0;
                end
            end else if (bc == DIV - 1) begin
                bc <= 0;
                if (nbit == 9) begin shifting <= 0; tx <= 1; end
                else begin nbit <= nbit + 1; tx <= sh[nbit + 1]; end
            end else bc <= bc + 1;
        end
    end
endmodule
