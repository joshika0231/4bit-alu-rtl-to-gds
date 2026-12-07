read_liberty NangateOpenCellLibrary_typical.lib
read_verilog alu_netlist.v
link_design alu_4bit
read_sdc alu.sdc

report_checks -path_delay max -format full
report_checks -path_delay min -format full
set_power_activity -input -activity 0.1
report_power
exit
