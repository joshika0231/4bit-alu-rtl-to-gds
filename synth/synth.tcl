read_verilog ../rtl/alu_4bit.v
hierarchy -check -top alu_4bit
proc
opt
share -aggressive
opt
techmap
dfflibmap -liberty NangateOpenCellLibrary_typical.lib
abc -liberty NangateOpenCellLibrary_typical.lib
clean
stat -liberty NangateOpenCellLibrary_typical.lib
write_verilog -noattr alu_netlist.v
show -format dot -prefix alu_schematic
