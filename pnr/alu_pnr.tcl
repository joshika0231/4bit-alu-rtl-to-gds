set tech_dir "/home/joshika/OpenROAD/test/Nangate45"

# 1. Read Nangate 45nm LEF/LIB, Gate-Level Netlist & SDC Constraints
read_lef "$tech_dir/Nangate45_tech.lef"
read_lef "$tech_dir/Nangate45_stdcell.lef"
read_liberty "$tech_dir/Nangate45_typ.lib"
read_verilog "../synth/alu_netlist.v"
link_design alu_4bit
read_sdc "../sta/alu.sdc"

# 2. Floorplanning (Die Area, Core Area, Routing Tracks, I/O Pins & Tapcells)
initialize_floorplan -die_area "0 0 30 30" \
  -core_area "3 3 27 27" \
  -site FreePDK45_38x28_10R_NP_162NW_34O
source "$tech_dir/Nangate45.tracks"
place_pins -hor_layers metal3 -ver_layers metal2
tapcell -distance 120 -tapcell_master TAPCELL_X1 -endcap_master TAPCELL_X1
write_def 1_floorplan.def

# 3. Power Delivery Network (VDD & VSS Rings + Stripes)
add_global_connection -net VDD -pin_pattern "^VDD$" -power
add_global_connection -net VSS -pin_pattern "^VSS$" -ground
global_connect
set_voltage_domain -power VDD -ground VSS
define_pdn_grid -name core_grid -voltage_domains CORE
add_pdn_stripe -grid core_grid -layer metal1 -width 0.17 -followpins
add_pdn_stripe -grid core_grid -layer metal4 -width 0.48 -pitch 10.0 -offset 2.0
add_pdn_ring -grid core_grid -layers {metal5 metal6} -widths 0.8 -spacings 0.4 -core_offsets 0.5
add_pdn_connect -grid core_grid -layers {metal1 metal4}
add_pdn_connect -grid core_grid -layers {metal4 metal5}
add_pdn_connect -grid core_grid -layers {metal5 metal6}
pdngen
write_def 2_pdn.def

# 4. Global Placement, I/O Pin Optimization & Detailed Placement (Legalization)
set_routing_layers -signal metal2-metal10 -clock metal2-metal10
global_placement -routability_driven -density 0.5
place_pins -hor_layers metal3 -ver_layers metal2
source "$tech_dir/Nangate45.rc"
set_wire_rc -signal -layer metal3
set_wire_rc -clock -layer metal5
estimate_parasitics -placement
repair_design
detailed_placement
write_def 3_placed.def

# 5. Clock Tree Synthesis (CTS) & Post-CTS Timing Repair
repair_clock_inverters
clock_tree_synthesis -root_buf CLKBUF_X3 -buf_list {CLKBUF_X1 CLKBUF_X2 CLKBUF_X3}
repair_clock_nets
detailed_placement
estimate_parasitics -placement
repair_timing
detailed_placement
write_def 4_cts.def

# 6. Global Routing, Filler Insertion & Detailed Routing
global_route -congestion_iterations 100
filler_placement {FILLCELL_X1 FILLCELL_X2 FILLCELL_X4 FILLCELL_X8 FILLCELL_X16 FILLCELL_X32}
detailed_route -output_drc alu_drc.rpt
write_def alu_routed.def

# 7. RC Parasitic Extraction (.spef) & Final Sign-Off Reports
define_process_corner -ext_model_index 0 X
extract_parasitics -ext_model_file "$tech_dir/Nangate45.rcx_rules"
write_spef alu_final.spef

report_checks -path_delay max -format full
report_checks -path_delay min -format full
report_clock_skew
report_power
report_design_area
