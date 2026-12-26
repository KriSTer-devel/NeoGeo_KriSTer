# Portable KV260 KriSTer build script
# Set KRISTER_TEMPLATE_DIR (Template_KriSTer checkout) and UPSTREAM_CORE_DIR (upstream MiSTer repo)
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]
set krister_template_dir [expr {[info exists ::env(KRISTER_TEMPLATE_DIR)] ? $::env(KRISTER_TEMPLATE_DIR) : [file normalize [file join $repo_root .. Template_KriSTer]]}]
set upstream_core_dir    [expr {[info exists ::env(UPSTREAM_CORE_DIR)] ? $::env(UPSTREAM_CORE_DIR) : [file normalize [file join $repo_root upstream]]}]

# Auto-generated Vivado 2024.1 KV260 Bitstream Build for MiSTer core: neogeo
set proj_name "mister_neogeo_kv260"
set build_dir "$repo_root/vivado"
set part_name "xck26-sfvc784-2LV-c"
file mkdir $build_dir
create_project -force $proj_name $build_dir -part $part_name
catch { set_property board_part xilinx.com:kv260_som:part0:1.4 [current_project] }
set_param general.maxThreads 4
set rtl_files [list \
  "$krister_template_dir/rtl/kv260_clk_rst.sv" \
  "$krister_template_dir/rtl/kv260_hps_io.sv" \
  "$krister_template_dir/rtl/kv260_ddram_axi.sv" \
  "$krister_template_dir/rtl/kv260_sdram_bridge.sv" \
  "$krister_template_dir/rtl/kv260_ascal.sv" \
  "$krister_template_dir/rtl/kv260_gamma_lut.sv" \
  "$krister_template_dir/rtl/kv260_crt_filter.sv" \
  "$krister_template_dir/rtl/kv260_osd_overlay.sv" \
  "$krister_template_dir/rtl/kv260_audio_lpf.sv" \
  "$krister_template_dir/rtl/kv260_sys/altera_mf_components.vhd" \
  "$krister_template_dir/rtl/kv260_sys/mister_compat_shims.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_bridge.sv" \
  "$repo_root/rtl/pll.sv" \
  "$repo_root/rtl/emu_patched.sv" \
  "$repo_root/rtl/kv260_core_emu_adapter.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_sys_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_wrapper.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt10.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_rst.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_mmr.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_top.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_acc.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_single_acc.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_cnt.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_comb.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_step.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_pure.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_final.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_eg_ctrl.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_exprom.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_kon.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_lfo.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_div.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_mod.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_op.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_csr.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pg.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pg_inc.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pg_dt.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pg_sum.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pg_comb.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pm.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_logsin.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_reg.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_reg_ch.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_sh.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_sh_rst.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_sh24.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_sumch.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_timers.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_pcm.v" \
  "$upstream_core_dir/rtl/jt12/hdl/mixer/jt12_genmix.v" \
  "$upstream_core_dir/rtl/jt12/hdl/mixer/jt12_decim.v" \
  "$upstream_core_dir/rtl/jt12/hdl/mixer/jt12_interpol.v" \
  "$upstream_core_dir/rtl/jt12/hdl/mixer/jt12_comb.v" \
  "$upstream_core_dir/rtl/jt12/hdl/mixer/jt12_fm_uprate.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt12_dout.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_acc.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcma_lut.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcmb.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcmb_cnt.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcmb_gain.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_cnt.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_dbrom.v" \
  "$repo_root/rtl/p49_jt10_adpcm_drvA.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_drvB.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_gain.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_cen_burst.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcm_div.v" \
  "$upstream_core_dir/rtl/jt12/hdl/adpcm/jt10_adpcmb_interpol.v" \
  "$upstream_core_dir/rtl/jt12/hdl/jt10_acc.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_bus.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_div.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_cen.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_eg.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_exp.v" \
  "$upstream_core_dir/rtl/jt49/hdl/jt49_noise.v" \
  "$upstream_core_dir/rtl/video/zmc2_dot.v" \
  "$upstream_core_dir/rtl/video/videosync.v" \
  "$upstream_core_dir/rtl/video/slow_cycle.v" \
  "$upstream_core_dir/rtl/video/neo_b1.v" \
  "$upstream_core_dir/rtl/video/neo_273.v" \
  "$upstream_core_dir/rtl/video/lspc2_clk.v" \
  "$repo_root/rtl/p69_lspc2_a2.v" \
  "$upstream_core_dir/rtl/video/lspc_timer.v" \
  "$upstream_core_dir/rtl/video/lspc_regs.v" \
  "$upstream_core_dir/rtl/video/linebuffer.v" \
  "$repo_root/rtl/p73_irq.v" \
  "$upstream_core_dir/rtl/video/hshrink.v" \
  "$upstream_core_dir/rtl/video/fast_cycle.v" \
  "$upstream_core_dir/rtl/video/autoanim.v" \
  "$upstream_core_dir/rtl/video/neo_cmc.v" \
  "$upstream_core_dir/rtl/cd/lc8951.v" \
  "$upstream_core_dir/rtl/cd/drive.v" \
  "$repo_root/rtl/p80_cd.sv" \
  "$upstream_core_dir/rtl/cd/hps_ext.v" \
  "$upstream_core_dir/rtl/cd/CEGen.vhd" \
  "$upstream_core_dir/rtl/cd/cdda.v" \
  "$upstream_core_dir/rtl/io/pcm.v" \
  "$upstream_core_dir/rtl/io/clocks.v" \
  "$upstream_core_dir/rtl/io/watchdog.v" \
  "$upstream_core_dir/rtl/io/neo_f0.v" \
  "$upstream_core_dir/rtl/io/zmc.v" \
  "$upstream_core_dir/rtl/io/z80ctrl.v" \
  "$upstream_core_dir/rtl/io/neo_d0.v" \
  "$upstream_core_dir/rtl/io/resetp.v" \
  "$upstream_core_dir/rtl/io/syslatch.v" \
  "$upstream_core_dir/rtl/io/neo_e0.v" \
  "$upstream_core_dir/rtl/io/neo_c1.v" \
  "$upstream_core_dir/rtl/io/c1_wait.v" \
  "$upstream_core_dir/rtl/io/c1_regs.v" \
  "$upstream_core_dir/rtl/io/c1_inputs.v" \
  "$upstream_core_dir/rtl/io/neo_g0.v" \
  "$upstream_core_dir/rtl/io/upd4990.v" \
  "$upstream_core_dir/rtl/io/com.v" \
  "$upstream_core_dir/rtl/io/neo_pvc.v" \
  "$upstream_core_dir/rtl/io/neo_sma.sv" \
  "$upstream_core_dir/rtl/io/register.v" \
  "$upstream_core_dir/rtl/cells/lt4.v" \
  "$upstream_core_dir/rtl/cells/fds16bit.v" \
  "$upstream_core_dir/rtl/cells/fds.v" \
  "$upstream_core_dir/rtl/cells/fdm.v" \
  "$upstream_core_dir/rtl/cells/C43.v" \
  "$upstream_core_dir/rtl/cells/bd3.v" \
  "$upstream_core_dir/rtl/mem/memcard.v" \
  "$upstream_core_dir/rtl/mem/backup.v" \
  "$upstream_core_dir/rtl/mem/dpram.v" \
  "$repo_root/rtl/p113_ddram.sv" \
  "$repo_root/rtl/p114_sdram_mux.sv" \
  "$repo_root/rtl/p115_sdram.sv" \
  "$repo_root/rtl/p116_fx68k.sv" \
  "$repo_root/rtl/p117_fx68kAlu.sv" \
  "$upstream_core_dir/rtl/cpu/FX68K/uaddrPla.sv" \
  "$upstream_core_dir/rtl/cpu/T80/T80pa.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80s.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80_Reg.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80_MCode.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80_ALU.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80.vhd" \
  "$upstream_core_dir/rtl/cpu/T80/T80_Pack.vhd" \
  "$upstream_core_dir/rtl/cpu/cpu_z80.v" \
  "$upstream_core_dir/rtl/cpu/cpu_68k.v" \
  "$repo_root/rtl/p128_math.sv" \
]
add_files -norecurse $rtl_files
foreach f [get_files -filter {FILE_TYPE == Verilog && NAME !~ *bd_wrapper.v}] {
  set fh [open $f r]; set ftxt [read $fh]; close $fh
  regsub -all -line {//.*$} $ftxt "" ftxt_nc
  if { ![regexp {\mdo\M} $ftxt_nc] } {
    set_property file_type SystemVerilog $f
  }
}
catch { set_property library altera_mf [get_files *altera_mf_components.vhd] }
catch { set_property is_global_include true [get_files *unit_typedefs.svh] }
set_property include_dirs [list "$repo_root/rtl" "$upstream_core_dir" "$upstream_core_dir/sys"] [current_fileset]

add_files -fileset constrs_1 -norecurse "$krister_template_dir/vivado/kv260_template.xdc"
update_compile_order -fileset sources_1
create_bd_design "mister_neogeo_kv260_bd"
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ps]
catch { apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $ps }
set_property -dict [list \
  CONFIG.PSU__DDRC__CWL {12} CONFIG.PSU__FPGA_PL0_ENABLE {1} CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__FPGA_PL1_ENABLE {1} CONFIG.PSU__CRL_APB__PL1_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__USE__M_AXI_GP0 {0} CONFIG.PSU__USE__M_AXI_GP1 {0} CONFIG.PSU__USE__M_AXI_GP2 {1} \
  CONFIG.PSU__USE__S_AXI_GP2 {1} CONFIG.PSU__USE__S_AXI_GP3 {1} CONFIG.PSU__USE__S_AXI_GP4 {0} CONFIG.PSU__USE__S_AXI_GP5 {0} \
  CONFIG.PSU__SAXIGP2__DATA_WIDTH {64} CONFIG.PSU__SAXIGP3__DATA_WIDTH {64} \
  CONFIG.PSU__DISPLAYPORT__PERIPHERAL__ENABLE {1} CONFIG.PSU__USE__VIDEO {1} CONFIG.PSU__USE__AUDIO {1} ] $ps
set tmpl [create_bd_cell -type module -reference kv260_template_bd_wrapper template_0]
set rst_ps [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:* rst_ps_100m]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins rst_ps_100m/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins rst_ps_100m/ext_reset_in]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins template_0/pl_clk0] [get_bd_pins zynq_ps/maxihpm0_lpd_aclk] [get_bd_pins zynq_ps/saxihp0_fpd_aclk] [get_bd_pins zynq_ps/saxihp1_fpd_aclk]
connect_bd_net [get_bd_pins zynq_ps/pl_clk1] [get_bd_pins template_0/pl_clk1]
connect_bd_net [get_bd_pins template_0/clk_dp_out] [get_bd_pins zynq_ps/dp_video_in_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins template_0/pl_resetn]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_pixel1] [get_bd_pins zynq_ps/dp_live_video_in_pixel1]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_hsync] [get_bd_pins zynq_ps/dp_live_video_in_hsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_vsync] [get_bd_pins zynq_ps/dp_live_video_in_vsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_de] [get_bd_pins zynq_ps/dp_live_video_in_de]
connect_bd_net [get_bd_pins template_0/clk_aud_out] [get_bd_pins zynq_ps/dp_s_axis_audio_clk]
connect_bd_intf_net [get_bd_intf_pins template_0/dp_audio] [get_bd_intf_pins zynq_ps/S_AXIS_AUDIO]
set sc_ctrl [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ctrl]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ctrl
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ctrl/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_ctrl/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ctrl/aresetn]
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_HPM0_LPD] [get_bd_intf_pins sc_ctrl/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ctrl/M00_AXI] [get_bd_intf_pins template_0/s_axi]
set sc_ddram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ddram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ddram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ddram/aclk]
connect_bd_net [get_bd_pins template_0/ddram_clk_out] [get_bd_pins sc_ddram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ddram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_ddram] [get_bd_intf_pins sc_ddram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ddram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP0_FPD]
set sc_sdram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_sdram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_sdram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_sdram/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_sdram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_sdram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_sdram] [get_bd_intf_pins sc_sdram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_sdram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP1_FPD]
assign_bd_address
set ctrl_seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces zynq_ps/Data] -filter {NAME =~ *template_0*}]
if { [llength $ctrl_seg] > 0 } { set_property offset 0x80000000 $ctrl_seg; set_property range 16K $ctrl_seg }
validate_bd_design
save_bd_design
make_wrapper -files [get_files $build_dir/$proj_name.srcs/sources_1/bd/mister_neogeo_kv260_bd/mister_neogeo_kv260_bd.bd] -top
add_files -norecurse $build_dir/$proj_name.gen/sources_1/bd/mister_neogeo_kv260_bd/hdl/mister_neogeo_kv260_bd_wrapper.v
set_property top mister_neogeo_kv260_bd_wrapper [current_fileset]
set xdc_clk "$build_dir/core_async_clks.xdc"
set xfh [open $xdc_clk w]
puts $xfh {set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]]}
puts $xfh {set core_clks [get_clocks -quiet -of_objects [get_pins -quiet -hier *u_core_emu*/u_mmcm/CLKOUT*]]}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group $core_clks }}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]] -group $core_clks }}
close $xfh
add_files -fileset constrs_1 -norecurse $xdc_clk
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if { [get_property PROGRESS [get_runs synth_1]] != "100%" } { error "synth_1 failed for neogeo" }
set tmpl_dcp_src "$build_dir/$proj_name.runs/mister_neogeo_kv260_bd_template_0_0_synth_1/mister_neogeo_kv260_bd_template_0_0.dcp"
set tmpl_dcp_dst "$build_dir/$proj_name.gen/sources_1/bd/mister_neogeo_kv260_bd/ip/mister_neogeo_kv260_bd_template_0_0/mister_neogeo_kv260_bd_template_0_0.dcp"
if { [file exists $tmpl_dcp_src] && ![file exists $tmpl_dcp_dst] } { file copy -force $tmpl_dcp_src $tmpl_dcp_dst }
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if { [get_property PROGRESS [get_runs impl_1]] != "100%" } { error "impl_1 failed for neogeo" }
open_run impl_1
report_utilization -file $build_dir/utilization_summary.rpt
report_timing_summary -file $build_dir/timing_summary.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "KV260_BUILD_OK neogeo WNS=${wns}"
