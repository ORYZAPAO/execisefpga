# ============================================================================
# Nexys A7-100T : MicroBlaze V + DDR2 (MIG 7-series) 環境の生成スクリプト
#
#   使い方 : vivado -mode batch -source create_project.tcl
#   生成物 : ./mbv_ddr2/mbv_ddr2.xpr
#
# 構成
#   - MicroBlaze V (microblaze_riscv)  ブートROM/RAM : LMB + BRAM 64KB (0x0000_0000)
#   - DDR2 (MIG 7-series)              128MB           (アドレス 0x8000_0000 付近に自動割り当て)
#   - AXI SmartConnect                 MicroBlaze V の M_AXI_DP を MIG / UART / GPIO へ接続
#   - AXI UARTLite                     115200bps (USB-UART)
#   - AXI GPIO                         LED[15:0]
#   - MDM (mdm_riscv)                  JTAG デバッグ
#   - システムクロック : sys_clk_i (100MHz, E3) → clk_wiz → 100MHz/200MHz
#                       MIG の ui_clk (81.25MHz) を全体のクロックに使用
# ============================================================================

set script_dir [file normalize [file dirname [info script]]]
set proj_name  mbv_ddr2
set proj_dir   [file join $script_dir $proj_name]
set part       xc7a100tcsg324-1

create_project $proj_name $proj_dir -part $part -force
set_property target_language Verilog [current_project]

add_files -fileset constrs_1 -norecurse [file join $script_dir constrs nexys_a7_100t.xdc]

create_bd_design system

# ----------------------------------------------------------------------------
# DDR2 (MIG 7-series) : Digilent 公式ボード定義の mig.prj をベースに使用
#   MT47H64M16HR-25E (128MB, 16bit), sys_clk E3, SSTL18
# ----------------------------------------------------------------------------
set mig [create_bd_cell -type ip -vlnv xilinx.com:ip:mig_7series:4.2 mig_7series_0]
set_property -dict [list \
    CONFIG.XML_INPUT_FILE        [file join $script_dir ip mig_nexys_a7_100t.prj] \
    CONFIG.BOARD_MIG_PARAM       Custom \
    CONFIG.RESET_BOARD_INTERFACE Custom \
    CONFIG.MIG_DONT_TOUCH_PARAM  Custom] $mig

# 外部ポート: 100MHz システムクロック / CPU リセット / DDR2 インターフェース
create_bd_port -dir I -type clk -freq_hz 100000000 sys_clk_i
# IDELAYCTRL 用 200MHz 基準クロック (ReferenceClock: No Buffer のため必須)
#   clk_wiz で 100MHz → 200MHz を生成 (MIG の ui_addn_clk_0 は実周波数が 189.6MHz となるため不可)
create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_ref
set_property -dict [list \
    CONFIG.PRIM_IN_FREQ                {100.000} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ  {200.000} \
    CONFIG.USE_RESET                   {false}] [get_bd_cells clk_wiz_ref]
#   sys_clk_i (E3) は clk_wiz 入力のみに接続 (MIG 側は SystemClock: No Buffer のため、入力バッファを二重に置かない)
#   clk_out1 : 200MHz → MIG clk_ref_i (IDELAYCTRL)
#   clk_out2 : 100MHz → MIG sys_clk_i
set_property -dict [list \
    CONFIG.CLKOUT2_USED                {true} \
    CONFIG.CLKOUT2_REQUESTED_OUT_FREQ  {100.000}] [get_bd_cells clk_wiz_ref]
connect_bd_net [get_bd_ports sys_clk_i]           [get_bd_pins clk_wiz_ref/clk_in1]
connect_bd_net [get_bd_pins clk_wiz_ref/clk_out1] [get_bd_pins mig_7series_0/clk_ref_i]
connect_bd_net [get_bd_pins clk_wiz_ref/clk_out2] [get_bd_pins mig_7series_0/sys_clk_i]

create_bd_port -dir I -type rst CPU_RESETN
set_property CONFIG.POLARITY ACTIVE_LOW [get_bd_ports CPU_RESETN]
connect_bd_net [get_bd_ports CPU_RESETN] [get_bd_pins mig_7series_0/sys_rst]

make_bd_intf_pins_external [get_bd_intf_pins mig_7series_0/DDR2]

# ----------------------------------------------------------------------------
# MicroBlaze V
# ----------------------------------------------------------------------------
set mb [create_bd_cell -type ip -vlnv xilinx.com:ip:microblaze_riscv:1.0 microblaze_riscv_0]
set_property -dict [list \
    CONFIG.C_D_AXI          {1} \
    CONFIG.C_I_AXI          {0} \
    CONFIG.C_D_LMB          {1} \
    CONFIG.C_I_LMB          {1} \
    CONFIG.C_DEBUG_ENABLED  {1} \
    CONFIG.C_USE_INTERRUPT  {0}] $mb

# ローカルメモリ (BRAM 64KB) : ILMB / DLMB
foreach n {dlmb_v10 ilmb_v10} {
    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 $n
}
foreach n {dlmb_bram_if_cntlr ilmb_bram_if_cntlr} {
    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 $n
    set_property CONFIG.C_ECC {0} [get_bd_cells $n]
}
create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 lmb_bram
set_property -dict [list \
    CONFIG.Memory_Type        {True_Dual_Port_RAM} \
    CONFIG.use_bram_block     {BRAM_Controller} \
    CONFIG.Write_Width_A      {32} \
    CONFIG.Write_Depth_A      {16384}] [get_bd_cells lmb_bram]

connect_bd_intf_net [get_bd_intf_pins microblaze_riscv_0/DLMB]      [get_bd_intf_pins dlmb_v10/LMB_M]
connect_bd_intf_net [get_bd_intf_pins dlmb_v10/LMB_Sl_0]            [get_bd_intf_pins dlmb_bram_if_cntlr/SLMB]
connect_bd_intf_net [get_bd_intf_pins dlmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTA]
connect_bd_intf_net [get_bd_intf_pins microblaze_riscv_0/ILMB]      [get_bd_intf_pins ilmb_v10/LMB_M]
connect_bd_intf_net [get_bd_intf_pins ilmb_v10/LMB_Sl_0]            [get_bd_intf_pins ilmb_bram_if_cntlr/SLMB]
connect_bd_intf_net [get_bd_intf_pins ilmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTB]

# ----------------------------------------------------------------------------
# クロック / リセット
#   ui_clk (81.25MHz, AXI スレーブ側ネイティブ) を全体のクロックとして使用
# ----------------------------------------------------------------------------
set clk [get_bd_pins mig_7series_0/ui_clk]

create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_ui
connect_bd_net $clk [get_bd_pins rst_ui/slowest_sync_clk]
connect_bd_net [get_bd_pins mig_7series_0/ui_clk_sync_rst]      [get_bd_pins rst_ui/ext_reset_in]
connect_bd_net [get_bd_pins mig_7series_0/init_calib_complete]  [get_bd_pins rst_ui/dcm_locked]
connect_bd_net [get_bd_pins rst_ui/mb_reset]                    [get_bd_pins microblaze_riscv_0/Reset]
connect_bd_net [get_bd_pins rst_ui/bus_struct_reset] \
    [get_bd_pins dlmb_v10/SYS_Rst] [get_bd_pins ilmb_v10/SYS_Rst] \
    [get_bd_pins dlmb_bram_if_cntlr/LMB_Rst] [get_bd_pins ilmb_bram_if_cntlr/LMB_Rst]
connect_bd_net [get_bd_pins rst_ui/peripheral_aresetn]          [get_bd_pins mig_7series_0/aresetn]

foreach c {dlmb_v10 ilmb_v10 dlmb_bram_if_cntlr ilmb_bram_if_cntlr} {
    connect_bd_net $clk [get_bd_pins $c/LMB_Clk]
}
connect_bd_net $clk [get_bd_pins microblaze_riscv_0/Clk]

# ----------------------------------------------------------------------------
# デバッグ (MDM)
# ----------------------------------------------------------------------------
create_bd_cell -type ip -vlnv xilinx.com:ip:mdm_riscv:1.0 mdm_1
connect_bd_intf_net [get_bd_intf_pins microblaze_riscv_0/DEBUG] [get_bd_intf_pins mdm_1/MBDEBUG_0]
connect_bd_net [get_bd_pins mdm_1/Debug_SYS_Rst] [get_bd_pins rst_ui/mb_debug_sys_rst]

# ----------------------------------------------------------------------------
# AXI インターコネクト (SmartConnect) : MB(M_AXI_DP) -> MIG / UART / GPIO
# ----------------------------------------------------------------------------
create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 axi_periph
set_property CONFIG.NUM_SI {1} [get_bd_cells axi_periph]
set_property CONFIG.NUM_MI {3} [get_bd_cells axi_periph]

connect_bd_intf_net [get_bd_intf_pins microblaze_riscv_0/M_AXI_DP] [get_bd_intf_pins axi_periph/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins axi_periph/M00_AXI]          [get_bd_intf_pins mig_7series_0/S_AXI]

# ----------------------------------------------------------------------------
# AXI UARTLite (115200bps) / AXI GPIO (LED)
# ----------------------------------------------------------------------------
create_bd_cell -type ip -vlnv xilinx.com:ip:axi_uartlite:2.0 axi_uartlite_0
set_property CONFIG.C_BAUDRATE {115200} [get_bd_cells axi_uartlite_0]
connect_bd_intf_net [get_bd_intf_pins axi_periph/M01_AXI] [get_bd_intf_pins axi_uartlite_0/S_AXI]

create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 axi_gpio_0
set_property -dict [list CONFIG.C_GPIO_WIDTH {16} CONFIG.C_ALL_OUTPUTS {1}] [get_bd_cells axi_gpio_0]
connect_bd_intf_net [get_bd_intf_pins axi_periph/M02_AXI] [get_bd_intf_pins axi_gpio_0/S_AXI]

create_bd_port -dir I UART_TXD_IN
create_bd_port -dir O UART_RXD_OUT
connect_bd_net [get_bd_ports UART_TXD_IN]  [get_bd_pins axi_uartlite_0/rx]
connect_bd_net [get_bd_ports UART_RXD_OUT] [get_bd_pins axi_uartlite_0/tx]

create_bd_port -dir O -from 15 -to 0 LED
connect_bd_net [get_bd_pins axi_gpio_0/gpio_io_o] [get_bd_ports LED]

# SmartConnect / AXI スレーブ周辺のクロック・リセットを接続
connect_bd_net $clk [get_bd_pins axi_periph/aclk] [get_bd_pins -quiet axi_periph/S00_ACLK] \
    [get_bd_pins -quiet axi_periph/M00_ACLK] [get_bd_pins -quiet axi_periph/M01_ACLK] [get_bd_pins -quiet axi_periph/M02_ACLK] \
    [get_bd_pins axi_uartlite_0/s_axi_aclk] [get_bd_pins axi_gpio_0/s_axi_aclk]
connect_bd_net [get_bd_pins rst_ui/peripheral_aresetn] [get_bd_pins axi_periph/aresetn] \
    [get_bd_pins -quiet axi_periph/S00_ARESETN] [get_bd_pins -quiet axi_periph/M00_ARESETN] \
    [get_bd_pins -quiet axi_periph/M01_ARESETN] [get_bd_pins -quiet axi_periph/M02_ARESETN] \
    [get_bd_pins axi_uartlite_0/s_axi_aresetn] [get_bd_pins axi_gpio_0/s_axi_aresetn]

# ----------------------------------------------------------------------------
# アドレスマップ
#   Data 側 : BRAM 0x0000_0000 (64KB), DDR2 (MIG), UARTLite, GPIO
#   Instr 側: BRAM 0x0000_0000 (64KB)
# ----------------------------------------------------------------------------
assign_bd_address -offset 0x00000000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces microblaze_riscv_0/Data] \
    [get_bd_addr_segs dlmb_bram_if_cntlr/SLMB/Mem] -force
assign_bd_address -offset 0x00000000 -range 0x00010000 \
    -target_address_space [get_bd_addr_spaces microblaze_riscv_0/Instruction] \
    [get_bd_addr_segs ilmb_bram_if_cntlr/SLMB/Mem] -force
assign_bd_address

validate_bd_design
save_bd_design

# ----------------------------------------------------------------------------
# トップ階層ラッパ生成
# ----------------------------------------------------------------------------
set bd_file [get_files system.bd]
set wrapper [make_wrapper -files $bd_file -top]
add_files -norecurse $wrapper
set_property top system_wrapper [current_fileset]
update_compile_order -fileset sources_1

puts "INFO: project created at $proj_dir"
