# ============================================================================
# mbv_ddr2 プロジェクトのビルド (合成 → 実装 → ビットストリーム → XSA 出力)
#
#   使い方 : vivado -mode batch -source build.tcl
#   生成物 : mbv_ddr2/mbv_ddr2.runs/impl_1/system_wrapper.bit
#            ./system_wrapper.xsa   (Vitis/XSCT 用ハードウェア定義)
# ============================================================================

set script_dir [file normalize [file dirname [info script]]]
set proj_file  [file join $script_dir mbv_ddr2 mbv_ddr2.xpr]

open_project $proj_file

reset_run synth_1
launch_runs synth_1 -jobs 8
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {
    error "synth_1 failed"
}

launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
    error "impl_1 failed"
}

open_run impl_1
report_timing_summary -file [file join $script_dir reports timing_summary.rpt]
report_utilization    -file [file join $script_dir reports utilization.rpt]

# タイミング判定 (レポートの結論行で判定)
set rpt_fd [open [file join $script_dir reports timing_summary.rpt] r]
set rpt_txt [read $rpt_fd]
close $rpt_fd
if {[string match "*constraints are met.*" $rpt_txt] && ![string match "*not met*" $rpt_txt]} {
    puts "INFO: TIMING MET"
} else {
    puts "CRITICAL WARNING: TIMING NOT MET (see reports/timing_summary.rpt)"
}

write_hw_platform -fixed -include_bit -force [file join $script_dir system_wrapper.xsa]
puts "INFO: bitstream and XSA generated."
