-- Residential locations from CrumbleCode/vi-interiors-win v0.7.1-win.13
-- windows/catalogue/interiors.csv (CrumbleCode and PhialsBasement, GPL-3.0-or-later)
-- Stable catalogue keys, never persist the provider's session indices.
local rooms={
 {"Rural Motel",85,-1222.6,3999.9,46.9,"int_home_lo_spl_01_rural_motel_01"},
 {"Motel Room 02",65,-2740.8,4561.6,22.9,"int_home_tw3_10_motel_02"},
 {"Motel Room 03",90,-2736.7,4584.3,22.8,"int_home_tw3_10_motel_03"},
 {"West Trailer",40,-3093.7,4199.6,24.4,"int_home_tw3_06_trailer_056"},
 {"East Trailer",45,-3067.0,3917.0,21.9,"int_home_tw3_08_trailer_42"},
 {"Fishing Cottage",95,-5193.9,-3226.3,5.7,"int_home_tw7_08_fishhouse"},
 {"Two-storey House",150,-1131.0,-179.4,1.3,"int_home_ss_27_house_03a"},
 {"Bayou House",115,-2635.81,-2570.71,2.4,"int_bayou_house"},
 {"Farmhouse",60,-2911.72,-1727.38,2.49,"int_farmhouse"},
 {"House KY-29B-01",200,-1945.59,-5473.72,2.96,"int_home_ky_29b_smallhouse_01"},
 {"House KY-29B-02",195,-1939.0,-5460.12,2.64,"int_home_ky_29b_smallhouse_02"},
 {"Floating Home KY-33-04",260,-2075.29,-5747.41,1.2,"int_home_ky_33_floating_04"},
 {"House KY-34-05",165,-2198.0,-5504.66,3.15,"int_home_ky_34_05"},
 {"House KY-34-07B",130,-2184.33,-5483.89,3.85,"int_home_ky_34_07b"},
 {"House KY-34-08",210,-2242.12,-5569.23,3.53,"int_home_ky_34_08"},
 {"Trailer KY-34-04",55,-2235.4,-5516.3,2.58,"int_home_ky_34_trailer_04"},
 {"Stilt House KY-40-01",275,-2212.36,-5867.38,4.91,"int_home_ky_40_stilthouse_01"},
 {"Trailer KY-49-02",55,-2929.65,-6557.24,3.09,"int_home_ky_49_trailer_02"},
 {"House SN-07-01",120,-729.98,1702.31,3.24,"int_home_sn_07_01"},
 {"House SN-07-05",125,-798.18,1638.62,4.24,"int_home_sn_07_05"},
 {"House SN-12-10",125,-841.93,1552.19,3.88,"int_home_sn_12_10"},
 {"House SN-14-01",125,-1166.08,1367.29,4.3,"int_home_sn_14_01"},
 {"House SN-14-04",115,-1172.88,1441.12,4.55,"int_home_sn_14_04"},
 {"House SN-17-04",115,-917.14,1463.7,2.97,"int_home_sn_17_04"},
 {"House TW10-06-02",125,-6384.05,4101.07,19.99,"int_home_tw10_06_02"},
 {"House TW10-07B-04",95,-6337.03,4372.97,11.29,"int_home_tw10_07b_04"},
 {"House TW10-07B-05",120,-6347.25,4341.31,11.39,"int_home_tw10_07b_05"},
 {"House TW10-07B-08",110,-6395.4,4268.57,11.4,"int_home_tw10_07b_08"},
 {"House TW10-07C-01",105,-6280.04,4510.15,10.73,"int_home_tw10_07c_01"},
 {"House TW10-07C-11",120,-6296.04,4484.97,10.76,"int_home_tw10_07c_11"},
 {"House TW10-08B-01",85,-6376.89,4393.27,11.2,"int_home_tw10_08b_01"},
 {"House TW10-08B-02",105,-6408.0,4342.08,10.69,"int_home_tw10_08b_02"},
 {"House TW10-08B-04",125,-6431.33,4324.49,11.05,"int_home_tw10_08b_04"},
 {"Cabin TW10-08D-01",40,-6576.87,4147.93,6.63,"int_home_tw10_08d_cabin_01"},
 {"House TW10-10-04",85,-6870.78,3784.92,3.0,"int_home_tw10_10_04"},
 {"House TW10-10B-14",85,-6966.58,3689.59,2.8,"int_home_tw10_10b_14"},
 {"House TW10-10D-07",115,-6862.9,3723.75,2.69,"int_home_tw10_10d_07"},
 {"Orchard House",155,-5870.32,5221.07,68.5,"int_orchard_house"},
 {"SN17 House",105,-905.92,1507.09,3.42,"int_sn17_house"},
 {"House KY-24-BUILDING-08",90,-3149.9,-6681.55,2.04,"int_home_ky_24_building_08"},
 {"House KY-27-BUILD-17",180,-2181.37,-5265.29,2.5,"int_home_ky_27_build_17"},
 {"House KY-27B-BUILD-05",135,-2240.72,-5352.98,2.12,"int_home_ky_27b_build_05"},
 {"House KY-27B-BUILD-12",155,-2196.06,-5304.06,2.81,"int_home_ky_27b_build_12"},
 {"House KY-27B-13",400,-2218.63,-5347.24,5.24,"int_home_ky_27b_house_13"},
 {"Stilt House KY-27B-HOUSESTILT-03",260,-2256.09,-5369.35,6.15,"int_home_ky_27b_housestilt_03"},
 {"Stilt House KY-27B-HOUSESTILT-031",295,-2275.41,-5395.21,4.94,"int_home_ky_27b_housestilt_031"},
 {"House KY-29-HOUSE01",330,-1847.99,-5376.14,2.1,"int_home_ky_29_house01"},
 {"House KY-29B-BD-SHELL",285,-1903.11,-5374.19,3.91,"int_home_ky_29b_bd_shell"},
 {"House KY-32-BUILD-02",180,-1938.02,-5571.33,2.15,"int_home_ky_32_build_02"},
 {"House KY-32-BUILD-04",370,-1930.83,-5546.93,2.2,"int_home_ky_32_build_04"},
 {"House KY-32B-BUILD-00",235,-1980.28,-5659.86,2.13,"int_home_ky_32b_build_00"},
 {"House KY-32B-BUILD-01",265,-1970.29,-5621.73,2.4,"int_home_ky_32b_build_01"},
 {"House KY-32B-BUILD-03",165,-1958.62,-5595.89,2.17,"int_home_ky_32b_build_03"},
 {"Floating Home KY-33-05",310,-2064.17,-5741.86,1.18,"int_home_ky_33_floating_05"},
 {"Floating Home KY-33-HOUSE-01",385,-2106.93,-5763.64,1.2,"int_home_ky_33_floating_house_01"},
 {"Floating Home KY-33-HOUSE-02",375,-2102.86,-5755.7,1.19,"int_home_ky_33_floating_house_02"},
 {"House KY-34-03",50,-2216.34,-5510.76,2.97,"int_home_ky_34_house_03"},
 {"Trailer KY-34-03",55,-2252.98,-5529.73,2.9,"int_home_ky_34_trailer_03"},
 {"Trailer KY-34-YELLOW",40,-2190.96,-5430.32,3.17,"int_home_ky_34_trailer_yellow"},
 {"House KY-35-BUILDA-02",140,-2243.52,-5437.24,1.93,"int_home_ky_35_builda_02"},
 {"House KY-35-BUILDA-05",180,-2325.08,-5490.16,2.26,"int_home_ky_35_builda_05"},
 {"House KY-35-BUILDB-00",185,-2283.42,-5438.58,5.02,"int_home_ky_35_buildb_00"},
 {"House KY-35-BUILDB-01",180,-2270.17,-5467.2,5.07,"int_home_ky_35_buildb_01"},
 {"House KY-35-BUILDB-02",145,-2302.33,-5468.57,2.07,"int_home_ky_35_buildb_02"},
 {"House KY-35-BUILDB-04",130,-2303.92,-5523.75,2.86,"int_home_ky_35_buildb_04"},
 {"House KY-36-02",475,-2376.57,-5584.19,7.08,"int_home_ky_36_02"},
 {"House KY-37-STRUCTURES-00",145,-2383.53,-5621.08,3.06,"int_home_ky_37_structures_00"},
 {"House KY-37-STRUCTURES-01",280,-2369.79,-5610.82,3.33,"int_home_ky_37_structures_01"},
 {"House KY-37-STRUCTURES-03",265,-2302.22,-5616.09,3.56,"int_home_ky_37_structures_03"},
 {"House KY-37-STRUCTURES-11",275,-2259.19,-5597.45,3.71,"int_home_ky_37_structures_11"},
 {"House KY-37-STRUCTURES-13",200,-2306.95,-5580.57,3.39,"int_home_ky_37_structures_13"},
 {"Trailer KY-37-TRAILER11B",40,-2318.67,-5619.01,3.77,"int_home_ky_37_trailer11b"},
 {"House KY-38-01",245,-2237.58,-5825.96,2.45,"int_home_ky_38_01"},
 {"House KY-38-02",115,-2225.89,-5821.12,2.63,"int_home_ky_38_02"},
 {"House KY-40-03",170,-2181.72,-5842.04,6.78,"int_home_ky_40_03"},
 {"House KY-40-BUILD-01",170,-2305.24,-5852.72,4.88,"int_home_ky_40_build_01"},
 {"House KY-40-02",205,-2245.56,-5894.77,5.32,"int_home_ky_40_house_02"},
 {"House KY-40-STRUCTURE-01",200,-2183.04,-5815.64,4.05,"int_home_ky_40_structure_01"},
 {"House KY-41-02",65,-2679.56,-5925.27,2.16,"int_home_ky_41_house_02"},
 {"House KY-45-BUILD-01",225,-2715.56,-6028.34,4.89,"int_home_ky_45_build_01"},
 {"House KY-45-GREEN003",205,-2779.97,-6105.82,6.75,"int_home_ky_45_house_green003"},
 {"House KY-45-STRUCTURE-01",165,-2916.26,-6299.46,2.88,"int_home_ky_45_structure_01"},
 {"House KY-45-STRUCTURE-10",260,-2780.3,-6141.53,5.71,"int_home_ky_45_structure_10"},
 {"House KY-47-BUILD-01",210,-2669.95,-6342.69,5.78,"int_home_ky_47_build_01"},
 {"House KY-47-BUILD-03",180,-2711.84,-6383.21,2.88,"int_home_ky_47_build_03"},
 {"House KY-49-BUILD-04",220,-2791.92,-6499.94,5.59,"int_home_ky_49_build_04"},
 {"House KY-49-BUILD-07",270,-2964.99,-6587.71,2.1,"int_home_ky_49_build_07"},
 {"House KY-51-BUILD-02",175,-3056.14,-6412.69,2.26,"int_home_ky_51_build_02"},
 {"House KY-51-HOUSE01",330,-3074.13,-6415.16,2.65,"int_home_ky_51_house01"},
 {"House LO-AFM-021",165,-3571.8,3983.5,49.29,"int_home_lo_afm_021"},
 {"Farmhouse LO-AFM-02-MMFARM",80,-4008.58,4001.24,46.23,"int_home_lo_afm_02_mmfarm"},
 {"Farmhouse LO-ORC-01-CITRUS-01",55,-3828.01,3070.27,21.48,"int_home_lo_orc_01_citrus_01"},
 {"Trailer LO-ORC-01-CITRUS-01",55,-3784.83,2957.84,30.59,"int_home_lo_orc_01_citrus_trailer_01"},
 {"House LO-SHC-01",125,-5596.98,4492.25,16.3,"int_home_lo_shc_01"},
 {"Cabin LO-SLV-02-HC-01",40,-4333.79,1916.76,7.92,"int_home_lo_slv_02_hc_cabin_01"},
 {"Farmhouse LO-SPL-02-RURAL01",85,-2288.05,3341.95,18.3,"int_home_lo_spl_02_rural01"},
 {"House MA-CFM-05-01",165,-5683.67,-96.04,2.68,"int_home_ma_cfm_05_01"},
 {"Farmhouse MA-SFM-11-FRM-02",40,-2923.79,-1674.13,2.96,"int_home_ma_sfm_11_frm_02"},
 {"Farmhouse MA-SFM-14-FRM",45,-2398.72,-2540.71,2.87,"int_home_ma_sfm_14_frm"},
 {"House NB-NRB-01-GS01",90,-1126.3,6538.86,28.97,"int_home_nb_nrb_01_gs01"},
 {"House NB-TPK-0401",170,-1113.01,7095.72,28.1,"int_home_nb_tpk_0401"},
 {"House SB-45-02A",180,1563.13,1190.68,3.84,"int_home_sb_45_house_02a"},
 {"House SB-45-04",95,1583.17,1161.69,4.87,"int_home_sb_45_house_04"},
 {"House SB-45-06",375,1600.01,1116.42,6.47,"int_home_sb_45_house_06"},
 {"House SB-45-08",100,1549.79,1115.78,3.98,"int_home_sb_45_house_08"},
 {"House SB-45-13",40,1513.08,1122.8,3.46,"int_home_sb_45_house_13"},
 {"House SN-07-03",50,-774.82,1658.1,3.68,"int_home_sn_07_03"},
 {"House SN-07-06",125,-753.32,1609.57,3.16,"int_home_sn_07_06"},
 {"House SN-10-01",115,-738.2,1520.34,2.88,"int_home_sn_10_01"},
 {"House SN-12-01",135,-824.09,1622.64,4.31,"int_home_sn_12_01"},
 {"House SN-12-03",85,-855.16,1592.69,4.45,"int_home_sn_12_03"},
 {"Trailer SN-13-25",40,-667.2,1625.71,2.43,"int_home_sn_13_trailer_25"},
 {"Trailer SN-13-27",40,-618.28,1568.24,2.03,"int_home_sn_13_trailer_27"},
 {"House SN-15-03",135,-1123.1,1371.92,4.18,"int_home_sn_15_03"},
 {"House SN-38-010",395,-1214.24,847.91,4.85,"int_home_sn_38_house_010"},
 {"House SS-20-04",50,-1269.05,-42.23,2.48,"int_home_ss_20_house_04"},
 {"House SS-20-05",190,-1283.91,-35.65,2.78,"int_home_ss_20_house_05"},
 {"House SS-20-07",280,-1302.86,1.35,1.93,"int_home_ss_20_house_07"},
 {"House SS-20-08",115,-1323.06,10.62,2.37,"int_home_ss_20_house_08"},
 {"House SS-20-11",130,-1352.32,72.31,2.6,"int_home_ss_20_house_11"},
 {"House SS-22-BLUE-PITCHED-HOUSE",95,-1101.62,138.38,2.87,"int_home_ss_22_blue_pitched_house"},
 {"House SS-25-SKLHOUSE",165,-1093.6,-24.83,2.92,"int_home_ss_25_sklhouse"},
 {"House SS-27-03B",275,-1151.6,-181.17,0.53,"int_home_ss_27_house_03b"},
 {"House SS-34-B",115,-1270.68,-528.77,3.06,"int_home_ss_34_house_b"},
 {"House SS-34-D",80,-1255.34,-518.96,2.64,"int_home_ss_34_house_d"},
 {"Trailer SS-40-TRAILER21",40,-1543.95,-717.84,3.03,"int_home_ss_40_trailer21"},
 {"House SS-63-03",150,-1757.77,-2124.73,4.42,"int_home_ss_63_house_03"},
 {"House SS-63-08",155,-1757.47,-2079.29,4.43,"int_home_ss_63_house_08"},
 {"House TR-ABI-02-HOUSE5A",250,-6311.43,-6393.03,6.0,"int_home_tr_abi_02_house5a"},
 {"House TR-ABI-02-HOUSE7A",120,-6268.51,-6417.44,4.55,"int_home_tr_abi_02_house7a"},
 {"House TW10-02B-05",95,-6514.19,2894.02,3.82,"int_home_tw10_02b_05"},
 {"House TW10-02C-08",125,-6483.44,3059.67,4.11,"int_home_tw10_02c_08"},
 {"House TW10-07B-07",105,-6388.09,4287.38,11.01,"int_home_tw10_07b_07"},
 {"House TW10-07B-010",130,-6378.17,4311.72,11.44,"int_home_tw10_07b_house_010"},
 {"House TW10-07C-09",80,-6329.05,4407.56,11.31,"int_home_tw10_07c_09"},
 {"House TW10-10-06",120,-6914.7,3825.73,5.82,"int_home_tw10_10_house_06"},
 {"House TW2-05-05",115,-2625.23,-3177.66,7.16,"int_home_tw2_05_05"},
 {"House TW2-05-09",115,-2582.1,-3136.87,8.6,"int_home_tw2_05_09"},
 {"House TW2-08-04",95,-2427.38,-3235.83,9.79,"int_home_tw2_08_04"},
 {"House TW2-22-02",115,-2685.19,-3652.56,7.73,"int_home_tw2_22_02"},
 {"House TW3-06-27B",165,-3047.38,4156.23,23.46,"int_home_tw3_06_house_27b"},
 {"House TW3-07-04A",105,-3159.08,3866.18,23.44,"int_home_tw3_07_04a"},
 {"House TW3-07-27",165,-3226.81,3887.83,25.09,"int_home_tw3_07_house_27"},
 {"Trailer TW3-07-04",40,-3302.98,4055.08,28.37,"int_home_tw3_07_trailer_04"},
 {"House TW3-08-03",120,-3109.56,4073.75,25.32,"int_home_tw3_08_03"},
 {"House TW3-08-47",105,-3199.63,4077.53,27.75,"int_home_tw3_08_47"},
 {"Trailer TW3-08-13",40,-3107.57,3941.72,22.72,"int_home_tw3_08_trailer_13"},
 {"Trailer TW3-08-38",40,-3067.82,3886.79,21.74,"int_home_tw3_08_trailer_38"},
 {"House TW3-13-5",210,-2657.68,4252.47,22.22,"int_home_tw3_13_house_5"},
 {"House TW3-13-6",200,-2710.53,4327.08,22.24,"int_home_tw3_13_house_6"},
 {"House TW3-15-14",155,-2645.66,4396.46,22.28,"int_home_tw3_15_14"},
 {"House TW4-26-13",150,-6796.4,25.87,10.73,"int_home_tw4_26_13"},
 {"House TW4-27-04",105,-6582.1,18.45,7.77,"int_home_tw4_27_04"},
 {"House TW4-27-11",100,-6609.49,104.44,8.8,"int_home_tw4_27_11"},
 {"House TW4-30",130,-6742.66,-55.41,9.21,"int_home_tw4_30"},
 {"House TW4-30-04-HOUSE",110,-6691.54,-76.71,8.13,"int_home_tw4_30_04_house"},
 {"House TW4-30-07",130,-6664.68,-74.18,7.63,"int_home_tw4_30_07"},
 {"House TW4-31-04B",130,-6557.0,-102.4,7.23,"int_home_tw4_31_04b"},
 {"House TW5-07-A",85,-1423.98,2699.47,10.54,"int_home_tw5_07_house_a"},
 {"House TW5-12-A",85,-1113.63,2644.68,10.4,"int_home_tw5_12_a"},
 {"Mansion TW5-14-LRGHOUSE-02",145,-1680.93,3425.09,29.29,"int_home_tw5_14_lrghouse_02"},
 {"Mansion TW5-14-LRGHOUSE-03",790,-1652.23,3475.86,30.27,"int_home_tw5_14_lrghouse_03"},
 {"House TW7-09-07",140,-5102.75,-3088.27,2.86,"int_home_tw7_09_07"},
 {"House TW7-14-03",85,-4880.95,-3272.78,3.05,"int_home_tw7_14_03"},
 {"Cabin TW7-15-SHACK",40,-5031.04,-3369.16,2.37,"int_home_tw7_15_shack"},
 {"House TW7-19-01",95,-4854.84,-3329.91,3.12,"int_home_tw7_19_01"},
 {"House TW7-24-01",150,-4476.82,-3290.49,2.25,"int_home_tw7_24_01"},
 {"House TW7-24-02",90,-4434.91,-3281.72,6.39,"int_home_tw7_24_02"},
 {"House TW7-26-13",210,-4431.24,-3344.52,5.7,"int_home_tw7_26_house_13"},
 {"House TW7-27-05",85,-4949.59,-2914.71,5.16,"int_home_tw7_27_05"},
 {"House TW7-27-06",135,-4921.6,-2947.42,7.37,"int_home_tw7_27_06"},
 {"House TW7-27-08",85,-4853.55,-3064.23,3.91,"int_home_tw7_27_08"},
 {"House TW7-27-10",95,-4822.29,-3144.78,5.19,"int_home_tw7_27_10"},
 {"House TW7-27-11",255,-4793.68,-3166.59,6.43,"int_home_tw7_27_11"},
 {"House TW7-27-19",145,-4847.35,-3119.11,2.29,"int_home_tw7_27_19"},
 {"House TW7-27-20",150,-4813.69,-3161.9,2.29,"int_home_tw7_27_20"},
 {"House TW7-27-21",150,-4791.51,-3181.93,2.3,"int_home_tw7_27_21"},
 {"House TW7-27-15",95,-4967.03,-2950.95,4.35,"int_home_tw7_27_house_15"},
 {"House TW7-27-17",250,-4732.29,-3183.92,6.26,"int_home_tw7_27_house_17"}
}
local function new(e)
 local G={}
 local absent=string.rep("-",#rooms)
 local now,flags,age,serial=0,absent,99,0
 local pending,heartbeat=nil,0
 local function request(i) vise.events.emit("vicebnb.privacy.v3",tostring(i)) end
 vise.events.on("vicebnb.rooms.v3",function(raw)
    if type(raw)~="string" then return end
    local stamp,status=raw:match("^(%d+),([OLBP%-]+)$")
    if not stamp or #status~=#rooms or #stamp~=10 then return end
    now,flags,age,serial=tonumber(stamp),status,0,serial+1
 end)
 local function read(id)
    local key="vicebnb_guest1_"..tostring(id)
    local raw=vise.storage.get(key)
    if raw==nil or raw=="closed" then return key,raw end
    local name,t=tostring(raw):match("^stay|([%w_]+)|(%d+)$")
    for i,r in ipairs(rooms) do
        if name==r[6] and #t==10 then
            if age<2.5 and now>=tonumber(t) then
                if e.write(key,"closed") then return key,"closed" end
                return key,raw,0
            end
            return key,raw,i,tonumber(t)
        end
    end
    return key,raw,0
 end
 local function available(i) return age<2.5 and flags:sub(i,i) or "-" end
 function G.cancel()
    if pending then pending=nil request(0) end
 end
 function G.tick(dt)
    age=age+dt
    heartbeat=heartbeat-dt
    if pending then
        local p=pending
        p.ttl=p.ttl-dt
        if p.ttl<=0 or not e.visible() then
            G.cancel()
            if e.visible() then e.say("Room unavailable") G.rent() end
        elseif serial>p.serial then
            pending=nil
            local k,prior,active=read(p.id)
            if available(p.i)~="P" or active or prior~=p.prior or k~=p.key then
                request(0) e.say("Availability changed") G.rent() return
            end
            local nextRow="stay|"..rooms[p.i][6].."|"..tostring(now+7200)
            e.charge(k,prior,nextRow,p.id,p.balance,rooms[p.i][2])
            e.say("Stay confirmed") G.stays()
        end
        return
    end
    if heartbeat>0 or age>=2.5 or flags==absent then return end
    heartbeat=1
    local id=e.owner()
    local i=0
    if id then
        local _,_,active=read(id)
        i=active or 0
    end
    request(i)
 end
 local function pin(r)
    return {"Directions",function()
        vise.native.call("HUD::_SET_NEW_WAYPOINT_AT_COORD","f32,f32,f32,i32->",r[3],r[4],r[5],0)
        e.say("Route set")
    end}
 end
 local function review(i)
    local r=rooms[i]
    local id,b=e.quote()
    if not id then e.say("Try again in free roam") return end
    local k,raw,active=read(id)
    if active then G.stays() return end
    e.page({{r[1],nil,"2 real hours including offline"},
        {"Private stay",nil,"Residents away on next visit"},
        {"Room only",nil,"No sleep, save or storage"},
        pin(r),{"Book for $"..r[2],function()
            if pending then return end
            local owner,money=e.quote()
            if available(i)~="O" or owner~=id or money~=b then G.rent() return end
            if b<r[2] then e.say("Insufficient funds") return end
            pending={id=id,balance=b,key=k,prior=raw,i=i,serial=serial,ttl=4}
            request(i)
            e.page({{"Checking room",nil,"No charge until confirmed"},{"Cancel"}}, "Booking")
        end,"Shared wallet"},{"Back"}},"Review stay")
 end
 local modes={"Distance","Name","Price low","Price high"}
 local areas={"All","Within 2 km","Northwest","North","Northeast","West","Central","East","Southwest","South","Southeast"}
 local mode,area,only=1,1,false
 local function region(r)
    local col=r[3]<-4000 and 0 or r[3]<-1600 and 1 or 2
    return 3+col+(r[4]>2500 and 0 or r[4]<-2500 and 6 or 3)
 end
 local function position()
    local ped=require("vise_helpers").player_ped()
    if ped and ped~=0 then
        return vise.native.call("ENTITY::GET_ENTITY_COORDS","h,b->v3",ped,true)
    end
 end
 function G.rent()
    local ok,x,y=pcall(position)
    local located=ok and type(x)=="number" and type(y)=="number" and math.abs(x)<100000 and math.abs(y)<100000
    local items,counts={},{}
    for i,r in ipairs(rooms) do
        local status=available(i)
        if status~="-" and (not only or status=="O") then
            local d=located and math.sqrt((x-r[3])^2+(y-r[4])^2) or math.huge
            local zone=region(r)
            counts[1]=(counts[1] or 0)+1
            counts[zone]=(counts[zone] or 0)+1
            if d<=2000 then counts[2]=(counts[2] or 0)+1 end
            if area==1 or area==zone or (area==2 and d<=2000) then
                table.insert(items,{i=i,r=r,d=d,status=status})
            end
        end
    end
    table.sort(items,function(a,b)
        if mode==1 and a.d~=b.d then return a.d<b.d end
        if mode==3 and a.r[2]~=b.r[2] then return a.r[2]<b.r[2] end
        if mode==4 and a.r[2]~=b.r[2] then return a.r[2]>b.r[2] end
        return a.r[1]<b.r[1]
    end)
    local function picker()
        local choices={}
        for j,label in ipairs(areas) do
            local choice=j
            table.insert(choices,{label,function() area=choice G.rent() end,
                j==2 and not located and "Location unavailable" or tostring(counts[j] or 0).." homes"})
        end
        table.insert(choices,{"Back"})
        e.page(choices,"Select area")
    end
    local rows={
        {"Area: "..areas[area],picker,#items.." homes"},
        {"Sort: "..modes[mode],function() mode=mode%4+1 G.rent() end,
            mode==1 and not located and "No location • using name" or "Change order"},
        {only and "Available only" or "All statuses",function() only=not only G.rent() end,"Toggle availability"},
        {"Refresh",G.rent,"Update distance and status"}
    }
    for _,item in ipairs(items) do
        local i,r,status,d=item.i,item.r,item.status,item.d
        local label=status=="O" and ("$"..r[2].." / 2h") or status=="P" and "Reserved" or status=="L" and "Locked" or "Occupied"
        if located then label=label.." | "..(d<1000 and math.floor(d+0.5).." m" or string.format("%.1f km",d/1000)) end
        table.insert(rows,{r[1],status=="O" and function() review(i) end or nil,label})
    end
    if #items==0 then table.insert(rows,{"No matches",nil,flags==absent and "Check VI Interiors" or "Change filters or refresh"}) end
    table.insert(rows,{"Back"})
    e.page(rows,"Rent")
 end
 function G.stays()
    local id=e.owner()
    if not id then e.say("Try again in free roam") return end
    local k,raw,i,expiry=read(id)
    local rows={}
    if i==0 then rows={{"Payment needs review",nil,"No automatic retry"}}
    elseif i then
        local r=rooms[i]
        rows={{r[1],nil,age<2.5 and math.ceil((expiry-now)/60).." real minutes left" or "Time unavailable"},
            {available(i)=="P" and "Private stay" or "Privacy unconfirmed",nil,"Residents away on next visit"},pin(r),
            {"Check out",function()
                e.page({{"End stay",function()
                    if e.owner()==id and vise.storage.get(k)==raw and e.write(k,"closed") then
                        request(0) G.stays()
                    else e.say("Booking changed") end
                end,"No refund"},{"Cancel"}},"Check out")
            end}}
    else rows={{"No active stays",G.rent,"Browse rooms"}} end
    table.insert(rows,{"Refresh",G.stays})
    table.insert(rows,{"Back"})
    e.page(rows,"My stays")
 end
 return G
end
return {new=new}
