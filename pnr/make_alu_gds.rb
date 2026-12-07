opt = RBA::LoadLayoutOptions.new
opt.lefdef_config.lef_files = ["/home/joshika/OpenROAD/test/Nangate45/Nangate45.lef"]
opt.lefdef_config.dbu = 0.0005
ly = RBA::Layout.new
ly.read("/home/joshika/my_alu_project/pnr/alu_routed.def", opt)
ly.write("/home/joshika/my_alu_project/pnr/alu_final.gds")
