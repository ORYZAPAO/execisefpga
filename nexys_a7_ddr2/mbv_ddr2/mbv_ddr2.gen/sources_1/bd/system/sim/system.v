//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Thu Nov 12 22:44:14 2026
//Host        : ArchZOSAN-Twelve running 64-bit unknown
//Command     : generate_target system.bd
//Design      : system
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "system,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=system,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=13,numReposBlks=13,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "system.hwdef" *) 
module system
   (CPU_RESETN,
    DDR2_0_addr,
    DDR2_0_ba,
    DDR2_0_cas_n,
    DDR2_0_ck_n,
    DDR2_0_ck_p,
    DDR2_0_cke,
    DDR2_0_cs_n,
    DDR2_0_dm,
    DDR2_0_dq,
    DDR2_0_dqs_n,
    DDR2_0_dqs_p,
    DDR2_0_odt,
    DDR2_0_ras_n,
    DDR2_0_we_n,
    LED,
    UART_RXD_OUT,
    UART_TXD_IN,
    sys_clk_i);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.CPU_RESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.CPU_RESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input CPU_RESETN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 ADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR2_0, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) output [12:0]DDR2_0_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 BA" *) output [2:0]DDR2_0_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 CAS_N" *) output DDR2_0_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 CK_N" *) output [0:0]DDR2_0_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 CK_P" *) output [0:0]DDR2_0_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 CKE" *) output [0:0]DDR2_0_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 CS_N" *) output [0:0]DDR2_0_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 DM" *) output [1:0]DDR2_0_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 DQ" *) inout [15:0]DDR2_0_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 DQS_N" *) inout [1:0]DDR2_0_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 DQS_P" *) inout [1:0]DDR2_0_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 ODT" *) output [0:0]DDR2_0_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 RAS_N" *) output DDR2_0_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR2_0 WE_N" *) output DDR2_0_we_n;
  output [15:0]LED;
  output UART_RXD_OUT;
  input UART_TXD_IN;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.SYS_CLK_I CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.SYS_CLK_I, CLK_DOMAIN system_sys_clk_i, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input sys_clk_i;

  wire CPU_RESETN;
  wire [0:31]Conn1_ABUS;
  wire Conn1_ADDRSTROBE;
  wire [0:3]Conn1_BE;
  wire Conn1_CE;
  wire [0:31]Conn1_READDBUS;
  wire Conn1_READSTROBE;
  wire Conn1_READY;
  wire Conn1_UE;
  wire Conn1_WAIT;
  wire [0:31]Conn1_WRITEDBUS;
  wire Conn1_WRITESTROBE;
  wire [0:31]Conn_ABUS;
  wire Conn_ADDRSTROBE;
  wire [0:3]Conn_BE;
  wire Conn_CE;
  wire [0:31]Conn_READDBUS;
  wire Conn_READSTROBE;
  wire Conn_READY;
  wire Conn_UE;
  wire Conn_WAIT;
  wire [0:31]Conn_WRITEDBUS;
  wire Conn_WRITESTROBE;
  wire [12:0]DDR2_0_addr;
  wire [2:0]DDR2_0_ba;
  wire DDR2_0_cas_n;
  wire [0:0]DDR2_0_ck_n;
  wire [0:0]DDR2_0_ck_p;
  wire [0:0]DDR2_0_cke;
  wire [0:0]DDR2_0_cs_n;
  wire [1:0]DDR2_0_dm;
  wire [15:0]DDR2_0_dq;
  wire [1:0]DDR2_0_dqs_n;
  wire [1:0]DDR2_0_dqs_p;
  wire [0:0]DDR2_0_odt;
  wire DDR2_0_ras_n;
  wire DDR2_0_we_n;
  wire [15:0]LED;
  wire UART_RXD_OUT;
  wire UART_TXD_IN;
  wire [26:0]axi_periph_M00_AXI_ARADDR;
  wire [1:0]axi_periph_M00_AXI_ARBURST;
  wire [3:0]axi_periph_M00_AXI_ARCACHE;
  wire [7:0]axi_periph_M00_AXI_ARLEN;
  wire [0:0]axi_periph_M00_AXI_ARLOCK;
  wire [2:0]axi_periph_M00_AXI_ARPROT;
  wire [3:0]axi_periph_M00_AXI_ARQOS;
  wire axi_periph_M00_AXI_ARREADY;
  wire [2:0]axi_periph_M00_AXI_ARSIZE;
  wire axi_periph_M00_AXI_ARVALID;
  wire [26:0]axi_periph_M00_AXI_AWADDR;
  wire [1:0]axi_periph_M00_AXI_AWBURST;
  wire [3:0]axi_periph_M00_AXI_AWCACHE;
  wire [7:0]axi_periph_M00_AXI_AWLEN;
  wire [0:0]axi_periph_M00_AXI_AWLOCK;
  wire [2:0]axi_periph_M00_AXI_AWPROT;
  wire [3:0]axi_periph_M00_AXI_AWQOS;
  wire axi_periph_M00_AXI_AWREADY;
  wire [2:0]axi_periph_M00_AXI_AWSIZE;
  wire axi_periph_M00_AXI_AWVALID;
  wire axi_periph_M00_AXI_BREADY;
  wire [1:0]axi_periph_M00_AXI_BRESP;
  wire axi_periph_M00_AXI_BVALID;
  wire [127:0]axi_periph_M00_AXI_RDATA;
  wire axi_periph_M00_AXI_RLAST;
  wire axi_periph_M00_AXI_RREADY;
  wire [1:0]axi_periph_M00_AXI_RRESP;
  wire axi_periph_M00_AXI_RVALID;
  wire [127:0]axi_periph_M00_AXI_WDATA;
  wire axi_periph_M00_AXI_WLAST;
  wire axi_periph_M00_AXI_WREADY;
  wire [15:0]axi_periph_M00_AXI_WSTRB;
  wire axi_periph_M00_AXI_WVALID;
  wire [3:0]axi_periph_M01_AXI_ARADDR;
  wire axi_periph_M01_AXI_ARREADY;
  wire axi_periph_M01_AXI_ARVALID;
  wire [3:0]axi_periph_M01_AXI_AWADDR;
  wire axi_periph_M01_AXI_AWREADY;
  wire axi_periph_M01_AXI_AWVALID;
  wire axi_periph_M01_AXI_BREADY;
  wire [1:0]axi_periph_M01_AXI_BRESP;
  wire axi_periph_M01_AXI_BVALID;
  wire [31:0]axi_periph_M01_AXI_RDATA;
  wire axi_periph_M01_AXI_RREADY;
  wire [1:0]axi_periph_M01_AXI_RRESP;
  wire axi_periph_M01_AXI_RVALID;
  wire [31:0]axi_periph_M01_AXI_WDATA;
  wire axi_periph_M01_AXI_WREADY;
  wire [3:0]axi_periph_M01_AXI_WSTRB;
  wire axi_periph_M01_AXI_WVALID;
  wire [8:0]axi_periph_M02_AXI_ARADDR;
  wire axi_periph_M02_AXI_ARREADY;
  wire axi_periph_M02_AXI_ARVALID;
  wire [8:0]axi_periph_M02_AXI_AWADDR;
  wire axi_periph_M02_AXI_AWREADY;
  wire axi_periph_M02_AXI_AWVALID;
  wire axi_periph_M02_AXI_BREADY;
  wire [1:0]axi_periph_M02_AXI_BRESP;
  wire axi_periph_M02_AXI_BVALID;
  wire [31:0]axi_periph_M02_AXI_RDATA;
  wire axi_periph_M02_AXI_RREADY;
  wire [1:0]axi_periph_M02_AXI_RRESP;
  wire axi_periph_M02_AXI_RVALID;
  wire [31:0]axi_periph_M02_AXI_WDATA;
  wire axi_periph_M02_AXI_WREADY;
  wire [3:0]axi_periph_M02_AXI_WSTRB;
  wire axi_periph_M02_AXI_WVALID;
  wire clk_wiz_ref_clk_out1;
  wire clk_wiz_ref_clk_out2;
  wire [0:31]dlmb_bram_if_cntlr_BRAM_PORT_ADDR;
  wire dlmb_bram_if_cntlr_BRAM_PORT_CLK;
  wire [0:31]dlmb_bram_if_cntlr_BRAM_PORT_DIN;
  wire [31:0]dlmb_bram_if_cntlr_BRAM_PORT_DOUT;
  wire dlmb_bram_if_cntlr_BRAM_PORT_EN;
  wire dlmb_bram_if_cntlr_BRAM_PORT_RST;
  wire [0:3]dlmb_bram_if_cntlr_BRAM_PORT_WE;
  wire [0:31]ilmb_bram_if_cntlr_BRAM_PORT_ADDR;
  wire ilmb_bram_if_cntlr_BRAM_PORT_CLK;
  wire [0:31]ilmb_bram_if_cntlr_BRAM_PORT_DIN;
  wire [31:0]ilmb_bram_if_cntlr_BRAM_PORT_DOUT;
  wire ilmb_bram_if_cntlr_BRAM_PORT_EN;
  wire ilmb_bram_if_cntlr_BRAM_PORT_RST;
  wire [0:3]ilmb_bram_if_cntlr_BRAM_PORT_WE;
  wire mdm_1_Debug_SYS_Rst;
  wire mdm_1_MBDEBUG_0_CAPTURE;
  wire mdm_1_MBDEBUG_0_CLK;
  wire mdm_1_MBDEBUG_0_DISABLE;
  wire [0:7]mdm_1_MBDEBUG_0_REG_EN;
  wire mdm_1_MBDEBUG_0_RST;
  wire mdm_1_MBDEBUG_0_SHIFT;
  wire mdm_1_MBDEBUG_0_TDI;
  wire mdm_1_MBDEBUG_0_TDO;
  wire mdm_1_MBDEBUG_0_UPDATE;
  wire [0:31]microblaze_riscv_0_DLMB_ABUS;
  wire microblaze_riscv_0_DLMB_ADDRSTROBE;
  wire [0:3]microblaze_riscv_0_DLMB_BE;
  wire microblaze_riscv_0_DLMB_CE;
  wire [0:31]microblaze_riscv_0_DLMB_READDBUS;
  wire microblaze_riscv_0_DLMB_READSTROBE;
  wire microblaze_riscv_0_DLMB_READY;
  wire microblaze_riscv_0_DLMB_UE;
  wire microblaze_riscv_0_DLMB_WAIT;
  wire [0:31]microblaze_riscv_0_DLMB_WRITEDBUS;
  wire microblaze_riscv_0_DLMB_WRITESTROBE;
  wire [0:31]microblaze_riscv_0_ILMB_ABUS;
  wire microblaze_riscv_0_ILMB_ADDRSTROBE;
  wire microblaze_riscv_0_ILMB_CE;
  wire [0:31]microblaze_riscv_0_ILMB_READDBUS;
  wire microblaze_riscv_0_ILMB_READSTROBE;
  wire microblaze_riscv_0_ILMB_READY;
  wire microblaze_riscv_0_ILMB_UE;
  wire microblaze_riscv_0_ILMB_WAIT;
  wire [31:0]microblaze_riscv_0_M_AXI_DP_ARADDR;
  wire [2:0]microblaze_riscv_0_M_AXI_DP_ARPROT;
  wire microblaze_riscv_0_M_AXI_DP_ARREADY;
  wire microblaze_riscv_0_M_AXI_DP_ARVALID;
  wire [31:0]microblaze_riscv_0_M_AXI_DP_AWADDR;
  wire [2:0]microblaze_riscv_0_M_AXI_DP_AWPROT;
  wire microblaze_riscv_0_M_AXI_DP_AWREADY;
  wire microblaze_riscv_0_M_AXI_DP_AWVALID;
  wire microblaze_riscv_0_M_AXI_DP_BREADY;
  wire [1:0]microblaze_riscv_0_M_AXI_DP_BRESP;
  wire microblaze_riscv_0_M_AXI_DP_BVALID;
  wire [31:0]microblaze_riscv_0_M_AXI_DP_RDATA;
  wire microblaze_riscv_0_M_AXI_DP_RREADY;
  wire [1:0]microblaze_riscv_0_M_AXI_DP_RRESP;
  wire microblaze_riscv_0_M_AXI_DP_RVALID;
  wire [31:0]microblaze_riscv_0_M_AXI_DP_WDATA;
  wire microblaze_riscv_0_M_AXI_DP_WREADY;
  wire [3:0]microblaze_riscv_0_M_AXI_DP_WSTRB;
  wire microblaze_riscv_0_M_AXI_DP_WVALID;
  wire mig_7series_0_init_calib_complete;
  wire mig_7series_0_ui_clk;
  wire mig_7series_0_ui_clk_sync_rst;
  wire [0:0]rst_ui_bus_struct_reset;
  wire rst_ui_mb_reset;
  wire [0:0]rst_ui_peripheral_aresetn;
  wire sys_clk_i;

  system_axi_gpio_0_0 axi_gpio_0
       (.gpio_io_o(LED),
        .s_axi_aclk(mig_7series_0_ui_clk),
        .s_axi_araddr(axi_periph_M02_AXI_ARADDR),
        .s_axi_aresetn(rst_ui_peripheral_aresetn),
        .s_axi_arready(axi_periph_M02_AXI_ARREADY),
        .s_axi_arvalid(axi_periph_M02_AXI_ARVALID),
        .s_axi_awaddr(axi_periph_M02_AXI_AWADDR),
        .s_axi_awready(axi_periph_M02_AXI_AWREADY),
        .s_axi_awvalid(axi_periph_M02_AXI_AWVALID),
        .s_axi_bready(axi_periph_M02_AXI_BREADY),
        .s_axi_bresp(axi_periph_M02_AXI_BRESP),
        .s_axi_bvalid(axi_periph_M02_AXI_BVALID),
        .s_axi_rdata(axi_periph_M02_AXI_RDATA),
        .s_axi_rready(axi_periph_M02_AXI_RREADY),
        .s_axi_rresp(axi_periph_M02_AXI_RRESP),
        .s_axi_rvalid(axi_periph_M02_AXI_RVALID),
        .s_axi_wdata(axi_periph_M02_AXI_WDATA),
        .s_axi_wready(axi_periph_M02_AXI_WREADY),
        .s_axi_wstrb(axi_periph_M02_AXI_WSTRB),
        .s_axi_wvalid(axi_periph_M02_AXI_WVALID));
  system_axi_periph_0 axi_periph
       (.M00_AXI_araddr(axi_periph_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_periph_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_periph_M00_AXI_ARCACHE),
        .M00_AXI_arlen(axi_periph_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_periph_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_periph_M00_AXI_ARPROT),
        .M00_AXI_arqos(axi_periph_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_periph_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_periph_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_periph_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_periph_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_periph_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_periph_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_periph_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_periph_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_periph_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_periph_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_periph_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_periph_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_periph_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_periph_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_periph_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_periph_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_periph_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_periph_M00_AXI_RLAST),
        .M00_AXI_rready(axi_periph_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_periph_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_periph_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_periph_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_periph_M00_AXI_WLAST),
        .M00_AXI_wready(axi_periph_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_periph_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_periph_M00_AXI_WVALID),
        .M01_AXI_araddr(axi_periph_M01_AXI_ARADDR),
        .M01_AXI_arready(axi_periph_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_periph_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_periph_M01_AXI_AWADDR),
        .M01_AXI_awready(axi_periph_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_periph_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_periph_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_periph_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_periph_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_periph_M01_AXI_RDATA),
        .M01_AXI_rready(axi_periph_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_periph_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_periph_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_periph_M01_AXI_WDATA),
        .M01_AXI_wready(axi_periph_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_periph_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_periph_M01_AXI_WVALID),
        .M02_AXI_araddr(axi_periph_M02_AXI_ARADDR),
        .M02_AXI_arready(axi_periph_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axi_periph_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_periph_M02_AXI_AWADDR),
        .M02_AXI_awready(axi_periph_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axi_periph_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_periph_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_periph_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_periph_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_periph_M02_AXI_RDATA),
        .M02_AXI_rready(axi_periph_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_periph_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_periph_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_periph_M02_AXI_WDATA),
        .M02_AXI_wready(axi_periph_M02_AXI_WREADY),
        .M02_AXI_wstrb(axi_periph_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axi_periph_M02_AXI_WVALID),
        .S00_AXI_araddr(microblaze_riscv_0_M_AXI_DP_ARADDR),
        .S00_AXI_arprot(microblaze_riscv_0_M_AXI_DP_ARPROT),
        .S00_AXI_arready(microblaze_riscv_0_M_AXI_DP_ARREADY),
        .S00_AXI_arvalid(microblaze_riscv_0_M_AXI_DP_ARVALID),
        .S00_AXI_awaddr(microblaze_riscv_0_M_AXI_DP_AWADDR),
        .S00_AXI_awprot(microblaze_riscv_0_M_AXI_DP_AWPROT),
        .S00_AXI_awready(microblaze_riscv_0_M_AXI_DP_AWREADY),
        .S00_AXI_awvalid(microblaze_riscv_0_M_AXI_DP_AWVALID),
        .S00_AXI_bready(microblaze_riscv_0_M_AXI_DP_BREADY),
        .S00_AXI_bresp(microblaze_riscv_0_M_AXI_DP_BRESP),
        .S00_AXI_bvalid(microblaze_riscv_0_M_AXI_DP_BVALID),
        .S00_AXI_rdata(microblaze_riscv_0_M_AXI_DP_RDATA),
        .S00_AXI_rready(microblaze_riscv_0_M_AXI_DP_RREADY),
        .S00_AXI_rresp(microblaze_riscv_0_M_AXI_DP_RRESP),
        .S00_AXI_rvalid(microblaze_riscv_0_M_AXI_DP_RVALID),
        .S00_AXI_wdata(microblaze_riscv_0_M_AXI_DP_WDATA),
        .S00_AXI_wready(microblaze_riscv_0_M_AXI_DP_WREADY),
        .S00_AXI_wstrb(microblaze_riscv_0_M_AXI_DP_WSTRB),
        .S00_AXI_wvalid(microblaze_riscv_0_M_AXI_DP_WVALID),
        .aclk(mig_7series_0_ui_clk),
        .aresetn(rst_ui_peripheral_aresetn));
  system_axi_uartlite_0_0 axi_uartlite_0
       (.rx(UART_TXD_IN),
        .s_axi_aclk(mig_7series_0_ui_clk),
        .s_axi_araddr(axi_periph_M01_AXI_ARADDR),
        .s_axi_aresetn(rst_ui_peripheral_aresetn),
        .s_axi_arready(axi_periph_M01_AXI_ARREADY),
        .s_axi_arvalid(axi_periph_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_periph_M01_AXI_AWADDR),
        .s_axi_awready(axi_periph_M01_AXI_AWREADY),
        .s_axi_awvalid(axi_periph_M01_AXI_AWVALID),
        .s_axi_bready(axi_periph_M01_AXI_BREADY),
        .s_axi_bresp(axi_periph_M01_AXI_BRESP),
        .s_axi_bvalid(axi_periph_M01_AXI_BVALID),
        .s_axi_rdata(axi_periph_M01_AXI_RDATA),
        .s_axi_rready(axi_periph_M01_AXI_RREADY),
        .s_axi_rresp(axi_periph_M01_AXI_RRESP),
        .s_axi_rvalid(axi_periph_M01_AXI_RVALID),
        .s_axi_wdata(axi_periph_M01_AXI_WDATA),
        .s_axi_wready(axi_periph_M01_AXI_WREADY),
        .s_axi_wstrb(axi_periph_M01_AXI_WSTRB),
        .s_axi_wvalid(axi_periph_M01_AXI_WVALID),
        .tx(UART_RXD_OUT));
  system_clk_wiz_ref_0 clk_wiz_ref
       (.clk_in1(sys_clk_i),
        .clk_out1(clk_wiz_ref_clk_out1),
        .clk_out2(clk_wiz_ref_clk_out2));
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x00000000 32 > system lmb_bram" *) 
  (* KEEP_HIERARCHY = "YES" *) 
  system_dlmb_bram_if_cntlr_0 dlmb_bram_if_cntlr
       (.BRAM_Addr_A(dlmb_bram_if_cntlr_BRAM_PORT_ADDR),
        .BRAM_Clk_A(dlmb_bram_if_cntlr_BRAM_PORT_CLK),
        .BRAM_Din_A({dlmb_bram_if_cntlr_BRAM_PORT_DOUT[31],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[30],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[29],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[28],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[27],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[26],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[25],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[24],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[23],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[22],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[21],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[20],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[19],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[18],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[17],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[16],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[15],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[14],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[13],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[12],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[11],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[10],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[9],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[8],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[7],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[6],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[5],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[4],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[3],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[2],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[1],dlmb_bram_if_cntlr_BRAM_PORT_DOUT[0]}),
        .BRAM_Dout_A(dlmb_bram_if_cntlr_BRAM_PORT_DIN),
        .BRAM_EN_A(dlmb_bram_if_cntlr_BRAM_PORT_EN),
        .BRAM_Rst_A(dlmb_bram_if_cntlr_BRAM_PORT_RST),
        .BRAM_WEN_A(dlmb_bram_if_cntlr_BRAM_PORT_WE),
        .LMB_ABus(Conn_ABUS),
        .LMB_AddrStrobe(Conn_ADDRSTROBE),
        .LMB_BE(Conn_BE),
        .LMB_Clk(mig_7series_0_ui_clk),
        .LMB_ReadStrobe(Conn_READSTROBE),
        .LMB_Rst(rst_ui_bus_struct_reset),
        .LMB_WriteDBus(Conn_WRITEDBUS),
        .LMB_WriteStrobe(Conn_WRITESTROBE),
        .Sl_CE(Conn_CE),
        .Sl_DBus(Conn_READDBUS),
        .Sl_Ready(Conn_READY),
        .Sl_UE(Conn_UE),
        .Sl_Wait(Conn_WAIT));
  system_dlmb_v10_0 dlmb_v10
       (.LMB_ABus(Conn_ABUS),
        .LMB_AddrStrobe(Conn_ADDRSTROBE),
        .LMB_BE(Conn_BE),
        .LMB_CE(microblaze_riscv_0_DLMB_CE),
        .LMB_Clk(mig_7series_0_ui_clk),
        .LMB_ReadDBus(microblaze_riscv_0_DLMB_READDBUS),
        .LMB_ReadStrobe(Conn_READSTROBE),
        .LMB_Ready(microblaze_riscv_0_DLMB_READY),
        .LMB_UE(microblaze_riscv_0_DLMB_UE),
        .LMB_Wait(microblaze_riscv_0_DLMB_WAIT),
        .LMB_WriteDBus(Conn_WRITEDBUS),
        .LMB_WriteStrobe(Conn_WRITESTROBE),
        .M_ABus(microblaze_riscv_0_DLMB_ABUS),
        .M_AddrStrobe(microblaze_riscv_0_DLMB_ADDRSTROBE),
        .M_BE(microblaze_riscv_0_DLMB_BE),
        .M_DBus(microblaze_riscv_0_DLMB_WRITEDBUS),
        .M_ReadStrobe(microblaze_riscv_0_DLMB_READSTROBE),
        .M_WriteStrobe(microblaze_riscv_0_DLMB_WRITESTROBE),
        .SYS_Rst(rst_ui_bus_struct_reset),
        .Sl_CE(Conn_CE),
        .Sl_DBus(Conn_READDBUS),
        .Sl_Ready(Conn_READY),
        .Sl_UE(Conn_UE),
        .Sl_Wait(Conn_WAIT));
  system_ilmb_bram_if_cntlr_0 ilmb_bram_if_cntlr
       (.BRAM_Addr_A(ilmb_bram_if_cntlr_BRAM_PORT_ADDR),
        .BRAM_Clk_A(ilmb_bram_if_cntlr_BRAM_PORT_CLK),
        .BRAM_Din_A({ilmb_bram_if_cntlr_BRAM_PORT_DOUT[31],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[30],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[29],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[28],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[27],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[26],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[25],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[24],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[23],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[22],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[21],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[20],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[19],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[18],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[17],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[16],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[15],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[14],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[13],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[12],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[11],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[10],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[9],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[8],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[7],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[6],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[5],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[4],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[3],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[2],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[1],ilmb_bram_if_cntlr_BRAM_PORT_DOUT[0]}),
        .BRAM_Dout_A(ilmb_bram_if_cntlr_BRAM_PORT_DIN),
        .BRAM_EN_A(ilmb_bram_if_cntlr_BRAM_PORT_EN),
        .BRAM_Rst_A(ilmb_bram_if_cntlr_BRAM_PORT_RST),
        .BRAM_WEN_A(ilmb_bram_if_cntlr_BRAM_PORT_WE),
        .LMB_ABus(Conn1_ABUS),
        .LMB_AddrStrobe(Conn1_ADDRSTROBE),
        .LMB_BE(Conn1_BE),
        .LMB_Clk(mig_7series_0_ui_clk),
        .LMB_ReadStrobe(Conn1_READSTROBE),
        .LMB_Rst(rst_ui_bus_struct_reset),
        .LMB_WriteDBus(Conn1_WRITEDBUS),
        .LMB_WriteStrobe(Conn1_WRITESTROBE),
        .Sl_CE(Conn1_CE),
        .Sl_DBus(Conn1_READDBUS),
        .Sl_Ready(Conn1_READY),
        .Sl_UE(Conn1_UE),
        .Sl_Wait(Conn1_WAIT));
  system_ilmb_v10_0 ilmb_v10
       (.LMB_ABus(Conn1_ABUS),
        .LMB_AddrStrobe(Conn1_ADDRSTROBE),
        .LMB_BE(Conn1_BE),
        .LMB_CE(microblaze_riscv_0_ILMB_CE),
        .LMB_Clk(mig_7series_0_ui_clk),
        .LMB_ReadDBus(microblaze_riscv_0_ILMB_READDBUS),
        .LMB_ReadStrobe(Conn1_READSTROBE),
        .LMB_Ready(microblaze_riscv_0_ILMB_READY),
        .LMB_UE(microblaze_riscv_0_ILMB_UE),
        .LMB_Wait(microblaze_riscv_0_ILMB_WAIT),
        .LMB_WriteDBus(Conn1_WRITEDBUS),
        .LMB_WriteStrobe(Conn1_WRITESTROBE),
        .M_ABus(microblaze_riscv_0_ILMB_ABUS),
        .M_AddrStrobe(microblaze_riscv_0_ILMB_ADDRSTROBE),
        .M_BE({1'b0,1'b0,1'b0,1'b0}),
        .M_DBus({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_ReadStrobe(microblaze_riscv_0_ILMB_READSTROBE),
        .M_WriteStrobe(1'b0),
        .SYS_Rst(rst_ui_bus_struct_reset),
        .Sl_CE(Conn1_CE),
        .Sl_DBus(Conn1_READDBUS),
        .Sl_Ready(Conn1_READY),
        .Sl_UE(Conn1_UE),
        .Sl_Wait(Conn1_WAIT));
  system_lmb_bram_0 lmb_bram
       (.addra({dlmb_bram_if_cntlr_BRAM_PORT_ADDR[0],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[1],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[2],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[3],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[4],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[5],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[6],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[7],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[8],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[9],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[10],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[11],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[12],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[13],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[14],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[15],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[16],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[17],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[18],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[19],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[20],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[21],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[22],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[23],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[24],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[25],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[26],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[27],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[28],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[29],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[30],dlmb_bram_if_cntlr_BRAM_PORT_ADDR[31]}),
        .addrb({ilmb_bram_if_cntlr_BRAM_PORT_ADDR[0],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[1],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[2],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[3],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[4],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[5],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[6],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[7],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[8],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[9],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[10],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[11],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[12],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[13],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[14],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[15],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[16],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[17],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[18],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[19],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[20],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[21],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[22],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[23],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[24],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[25],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[26],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[27],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[28],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[29],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[30],ilmb_bram_if_cntlr_BRAM_PORT_ADDR[31]}),
        .clka(dlmb_bram_if_cntlr_BRAM_PORT_CLK),
        .clkb(ilmb_bram_if_cntlr_BRAM_PORT_CLK),
        .dina({dlmb_bram_if_cntlr_BRAM_PORT_DIN[0],dlmb_bram_if_cntlr_BRAM_PORT_DIN[1],dlmb_bram_if_cntlr_BRAM_PORT_DIN[2],dlmb_bram_if_cntlr_BRAM_PORT_DIN[3],dlmb_bram_if_cntlr_BRAM_PORT_DIN[4],dlmb_bram_if_cntlr_BRAM_PORT_DIN[5],dlmb_bram_if_cntlr_BRAM_PORT_DIN[6],dlmb_bram_if_cntlr_BRAM_PORT_DIN[7],dlmb_bram_if_cntlr_BRAM_PORT_DIN[8],dlmb_bram_if_cntlr_BRAM_PORT_DIN[9],dlmb_bram_if_cntlr_BRAM_PORT_DIN[10],dlmb_bram_if_cntlr_BRAM_PORT_DIN[11],dlmb_bram_if_cntlr_BRAM_PORT_DIN[12],dlmb_bram_if_cntlr_BRAM_PORT_DIN[13],dlmb_bram_if_cntlr_BRAM_PORT_DIN[14],dlmb_bram_if_cntlr_BRAM_PORT_DIN[15],dlmb_bram_if_cntlr_BRAM_PORT_DIN[16],dlmb_bram_if_cntlr_BRAM_PORT_DIN[17],dlmb_bram_if_cntlr_BRAM_PORT_DIN[18],dlmb_bram_if_cntlr_BRAM_PORT_DIN[19],dlmb_bram_if_cntlr_BRAM_PORT_DIN[20],dlmb_bram_if_cntlr_BRAM_PORT_DIN[21],dlmb_bram_if_cntlr_BRAM_PORT_DIN[22],dlmb_bram_if_cntlr_BRAM_PORT_DIN[23],dlmb_bram_if_cntlr_BRAM_PORT_DIN[24],dlmb_bram_if_cntlr_BRAM_PORT_DIN[25],dlmb_bram_if_cntlr_BRAM_PORT_DIN[26],dlmb_bram_if_cntlr_BRAM_PORT_DIN[27],dlmb_bram_if_cntlr_BRAM_PORT_DIN[28],dlmb_bram_if_cntlr_BRAM_PORT_DIN[29],dlmb_bram_if_cntlr_BRAM_PORT_DIN[30],dlmb_bram_if_cntlr_BRAM_PORT_DIN[31]}),
        .dinb({ilmb_bram_if_cntlr_BRAM_PORT_DIN[0],ilmb_bram_if_cntlr_BRAM_PORT_DIN[1],ilmb_bram_if_cntlr_BRAM_PORT_DIN[2],ilmb_bram_if_cntlr_BRAM_PORT_DIN[3],ilmb_bram_if_cntlr_BRAM_PORT_DIN[4],ilmb_bram_if_cntlr_BRAM_PORT_DIN[5],ilmb_bram_if_cntlr_BRAM_PORT_DIN[6],ilmb_bram_if_cntlr_BRAM_PORT_DIN[7],ilmb_bram_if_cntlr_BRAM_PORT_DIN[8],ilmb_bram_if_cntlr_BRAM_PORT_DIN[9],ilmb_bram_if_cntlr_BRAM_PORT_DIN[10],ilmb_bram_if_cntlr_BRAM_PORT_DIN[11],ilmb_bram_if_cntlr_BRAM_PORT_DIN[12],ilmb_bram_if_cntlr_BRAM_PORT_DIN[13],ilmb_bram_if_cntlr_BRAM_PORT_DIN[14],ilmb_bram_if_cntlr_BRAM_PORT_DIN[15],ilmb_bram_if_cntlr_BRAM_PORT_DIN[16],ilmb_bram_if_cntlr_BRAM_PORT_DIN[17],ilmb_bram_if_cntlr_BRAM_PORT_DIN[18],ilmb_bram_if_cntlr_BRAM_PORT_DIN[19],ilmb_bram_if_cntlr_BRAM_PORT_DIN[20],ilmb_bram_if_cntlr_BRAM_PORT_DIN[21],ilmb_bram_if_cntlr_BRAM_PORT_DIN[22],ilmb_bram_if_cntlr_BRAM_PORT_DIN[23],ilmb_bram_if_cntlr_BRAM_PORT_DIN[24],ilmb_bram_if_cntlr_BRAM_PORT_DIN[25],ilmb_bram_if_cntlr_BRAM_PORT_DIN[26],ilmb_bram_if_cntlr_BRAM_PORT_DIN[27],ilmb_bram_if_cntlr_BRAM_PORT_DIN[28],ilmb_bram_if_cntlr_BRAM_PORT_DIN[29],ilmb_bram_if_cntlr_BRAM_PORT_DIN[30],ilmb_bram_if_cntlr_BRAM_PORT_DIN[31]}),
        .douta(dlmb_bram_if_cntlr_BRAM_PORT_DOUT),
        .doutb(ilmb_bram_if_cntlr_BRAM_PORT_DOUT),
        .ena(dlmb_bram_if_cntlr_BRAM_PORT_EN),
        .enb(ilmb_bram_if_cntlr_BRAM_PORT_EN),
        .rsta(dlmb_bram_if_cntlr_BRAM_PORT_RST),
        .rstb(ilmb_bram_if_cntlr_BRAM_PORT_RST),
        .wea({dlmb_bram_if_cntlr_BRAM_PORT_WE[0],dlmb_bram_if_cntlr_BRAM_PORT_WE[1],dlmb_bram_if_cntlr_BRAM_PORT_WE[2],dlmb_bram_if_cntlr_BRAM_PORT_WE[3]}),
        .web({ilmb_bram_if_cntlr_BRAM_PORT_WE[0],ilmb_bram_if_cntlr_BRAM_PORT_WE[1],ilmb_bram_if_cntlr_BRAM_PORT_WE[2],ilmb_bram_if_cntlr_BRAM_PORT_WE[3]}));
  system_mdm_1_0 mdm_1
       (.Dbg_Capture_0(mdm_1_MBDEBUG_0_CAPTURE),
        .Dbg_Clk_0(mdm_1_MBDEBUG_0_CLK),
        .Dbg_Disable_0(mdm_1_MBDEBUG_0_DISABLE),
        .Dbg_Reg_En_0(mdm_1_MBDEBUG_0_REG_EN),
        .Dbg_Rst_0(mdm_1_MBDEBUG_0_RST),
        .Dbg_Shift_0(mdm_1_MBDEBUG_0_SHIFT),
        .Dbg_TDI_0(mdm_1_MBDEBUG_0_TDI),
        .Dbg_TDO_0(mdm_1_MBDEBUG_0_TDO),
        .Dbg_Update_0(mdm_1_MBDEBUG_0_UPDATE),
        .Debug_SYS_Rst(mdm_1_Debug_SYS_Rst));
  (* BMM_INFO_PROCESSOR = "riscv > system dlmb_bram_if_cntlr" *) 
  (* KEEP_HIERARCHY = "YES" *) 
  system_microblaze_riscv_0_0 microblaze_riscv_0
       (.Byte_Enable(microblaze_riscv_0_DLMB_BE),
        .Clk(mig_7series_0_ui_clk),
        .DCE(microblaze_riscv_0_DLMB_CE),
        .DReady(microblaze_riscv_0_DLMB_READY),
        .DUE(microblaze_riscv_0_DLMB_UE),
        .DWait(microblaze_riscv_0_DLMB_WAIT),
        .D_AS(microblaze_riscv_0_DLMB_ADDRSTROBE),
        .Data_Addr(microblaze_riscv_0_DLMB_ABUS),
        .Data_Read(microblaze_riscv_0_DLMB_READDBUS),
        .Data_Write(microblaze_riscv_0_DLMB_WRITEDBUS),
        .Dbg_Capture(mdm_1_MBDEBUG_0_CAPTURE),
        .Dbg_Clk(mdm_1_MBDEBUG_0_CLK),
        .Dbg_Disable(mdm_1_MBDEBUG_0_DISABLE),
        .Dbg_Reg_En(mdm_1_MBDEBUG_0_REG_EN),
        .Dbg_Shift(mdm_1_MBDEBUG_0_SHIFT),
        .Dbg_TDI(mdm_1_MBDEBUG_0_TDI),
        .Dbg_TDO(mdm_1_MBDEBUG_0_TDO),
        .Dbg_Trig_Ack_In({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .Dbg_Trig_Out({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .Dbg_Update(mdm_1_MBDEBUG_0_UPDATE),
        .Debug_Rst(mdm_1_MBDEBUG_0_RST),
        .ICE(microblaze_riscv_0_ILMB_CE),
        .IFetch(microblaze_riscv_0_ILMB_READSTROBE),
        .IReady(microblaze_riscv_0_ILMB_READY),
        .IUE(microblaze_riscv_0_ILMB_UE),
        .IWAIT(microblaze_riscv_0_ILMB_WAIT),
        .I_AS(microblaze_riscv_0_ILMB_ADDRSTROBE),
        .Instr(microblaze_riscv_0_ILMB_READDBUS),
        .Instr_Addr(microblaze_riscv_0_ILMB_ABUS),
        .Interrupt(1'b0),
        .Interrupt_Address({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_AXI_DP_ARADDR(microblaze_riscv_0_M_AXI_DP_ARADDR),
        .M_AXI_DP_ARPROT(microblaze_riscv_0_M_AXI_DP_ARPROT),
        .M_AXI_DP_ARREADY(microblaze_riscv_0_M_AXI_DP_ARREADY),
        .M_AXI_DP_ARVALID(microblaze_riscv_0_M_AXI_DP_ARVALID),
        .M_AXI_DP_AWADDR(microblaze_riscv_0_M_AXI_DP_AWADDR),
        .M_AXI_DP_AWPROT(microblaze_riscv_0_M_AXI_DP_AWPROT),
        .M_AXI_DP_AWREADY(microblaze_riscv_0_M_AXI_DP_AWREADY),
        .M_AXI_DP_AWVALID(microblaze_riscv_0_M_AXI_DP_AWVALID),
        .M_AXI_DP_BREADY(microblaze_riscv_0_M_AXI_DP_BREADY),
        .M_AXI_DP_BRESP(microblaze_riscv_0_M_AXI_DP_BRESP),
        .M_AXI_DP_BVALID(microblaze_riscv_0_M_AXI_DP_BVALID),
        .M_AXI_DP_RDATA(microblaze_riscv_0_M_AXI_DP_RDATA),
        .M_AXI_DP_RREADY(microblaze_riscv_0_M_AXI_DP_RREADY),
        .M_AXI_DP_RRESP(microblaze_riscv_0_M_AXI_DP_RRESP),
        .M_AXI_DP_RVALID(microblaze_riscv_0_M_AXI_DP_RVALID),
        .M_AXI_DP_WDATA(microblaze_riscv_0_M_AXI_DP_WDATA),
        .M_AXI_DP_WREADY(microblaze_riscv_0_M_AXI_DP_WREADY),
        .M_AXI_DP_WSTRB(microblaze_riscv_0_M_AXI_DP_WSTRB),
        .M_AXI_DP_WVALID(microblaze_riscv_0_M_AXI_DP_WVALID),
        .Read_Strobe(microblaze_riscv_0_DLMB_READSTROBE),
        .Reset(rst_ui_mb_reset),
        .Write_Strobe(microblaze_riscv_0_DLMB_WRITESTROBE));
  system_mig_7series_0_0 mig_7series_0
       (.aresetn(rst_ui_peripheral_aresetn),
        .clk_ref_i(clk_wiz_ref_clk_out1),
        .ddr2_addr(DDR2_0_addr),
        .ddr2_ba(DDR2_0_ba),
        .ddr2_cas_n(DDR2_0_cas_n),
        .ddr2_ck_n(DDR2_0_ck_n),
        .ddr2_ck_p(DDR2_0_ck_p),
        .ddr2_cke(DDR2_0_cke),
        .ddr2_cs_n(DDR2_0_cs_n),
        .ddr2_dm(DDR2_0_dm),
        .ddr2_dq(DDR2_0_dq),
        .ddr2_dqs_n(DDR2_0_dqs_n),
        .ddr2_dqs_p(DDR2_0_dqs_p),
        .ddr2_odt(DDR2_0_odt),
        .ddr2_ras_n(DDR2_0_ras_n),
        .ddr2_we_n(DDR2_0_we_n),
        .init_calib_complete(mig_7series_0_init_calib_complete),
        .s_axi_araddr(axi_periph_M00_AXI_ARADDR),
        .s_axi_arburst(axi_periph_M00_AXI_ARBURST),
        .s_axi_arcache(axi_periph_M00_AXI_ARCACHE),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen(axi_periph_M00_AXI_ARLEN),
        .s_axi_arlock(axi_periph_M00_AXI_ARLOCK),
        .s_axi_arprot(axi_periph_M00_AXI_ARPROT),
        .s_axi_arqos(axi_periph_M00_AXI_ARQOS),
        .s_axi_arready(axi_periph_M00_AXI_ARREADY),
        .s_axi_arsize(axi_periph_M00_AXI_ARSIZE),
        .s_axi_arvalid(axi_periph_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_periph_M00_AXI_AWADDR),
        .s_axi_awburst(axi_periph_M00_AXI_AWBURST),
        .s_axi_awcache(axi_periph_M00_AXI_AWCACHE),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen(axi_periph_M00_AXI_AWLEN),
        .s_axi_awlock(axi_periph_M00_AXI_AWLOCK),
        .s_axi_awprot(axi_periph_M00_AXI_AWPROT),
        .s_axi_awqos(axi_periph_M00_AXI_AWQOS),
        .s_axi_awready(axi_periph_M00_AXI_AWREADY),
        .s_axi_awsize(axi_periph_M00_AXI_AWSIZE),
        .s_axi_awvalid(axi_periph_M00_AXI_AWVALID),
        .s_axi_bready(axi_periph_M00_AXI_BREADY),
        .s_axi_bresp(axi_periph_M00_AXI_BRESP),
        .s_axi_bvalid(axi_periph_M00_AXI_BVALID),
        .s_axi_rdata(axi_periph_M00_AXI_RDATA),
        .s_axi_rlast(axi_periph_M00_AXI_RLAST),
        .s_axi_rready(axi_periph_M00_AXI_RREADY),
        .s_axi_rresp(axi_periph_M00_AXI_RRESP),
        .s_axi_rvalid(axi_periph_M00_AXI_RVALID),
        .s_axi_wdata(axi_periph_M00_AXI_WDATA),
        .s_axi_wlast(axi_periph_M00_AXI_WLAST),
        .s_axi_wready(axi_periph_M00_AXI_WREADY),
        .s_axi_wstrb(axi_periph_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_periph_M00_AXI_WVALID),
        .sys_clk_i(clk_wiz_ref_clk_out2),
        .sys_rst(CPU_RESETN),
        .ui_clk(mig_7series_0_ui_clk),
        .ui_clk_sync_rst(mig_7series_0_ui_clk_sync_rst));
  system_rst_ui_0 rst_ui
       (.aux_reset_in(1'b1),
        .bus_struct_reset(rst_ui_bus_struct_reset),
        .dcm_locked(mig_7series_0_init_calib_complete),
        .ext_reset_in(mig_7series_0_ui_clk_sync_rst),
        .mb_debug_sys_rst(mdm_1_Debug_SYS_Rst),
        .mb_reset(rst_ui_mb_reset),
        .peripheral_aresetn(rst_ui_peripheral_aresetn),
        .slowest_sync_clk(mig_7series_0_ui_clk));
endmodule
