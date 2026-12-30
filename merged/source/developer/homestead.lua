-- Homestead 0.5.8 preflight only. No account IDs or payouts inferred.
local catalog={
    ["4c4e5260"]={label="10th Ave Apartment",ll=13},
    ["fdbe4eb2"]={label="9th Ave House",ll=14},
    ["7dbeff7e"]={label="Capri Mansion",ll=15},
    ["d320f240"]={label="Star Island Mansion",ll=16},
    ["b577b050"]={label="Leaf Links Mansion",ll=17},
    ["73d16432"]={label="Belville House",ll=18},
    ["a3291a6f"]={label="Lake Bonner House",ll=19},
    ["0ce641d5"]={label="Salton House",ll=20},
    ["d12694f8"]={label="Hamlet Cottage",ll=21},
    ["7260b9a4"]={label="Lake Tallaloko Cabin",ll=22},
    ["3bd46e8b"]={label="Watson Lake House",ll=23},
    ["bf423ee1"]={label="Kelly County House",ll=24},
    ["28f9b969"]={label="Southside House",ll=25},
    ["7778f46e"]={label="Vespucci Mansion",ll=nil},
    ["5cdf19a0"]={label="Peacock Bay Houseboat",ll=nil},
    ["41b30a9c"]={label="Waning Sands Trailer",ll=nil},
    ["255caea2"]={label="Ocean Beach Condo",ll=nil},
    ["d59b8dd5"]={label="Capri House",ll=nil},
    ["91385dcd"]={label="Grayson Trailer",ll=nil},
    ["7b9a700e"]={label="Stilt House",ll=nil},
    ["ed2a5a17"]={label="Capri Bungalow",ll=nil},
    ["ddd750ea"]={label="Swamp Cabin",ll=nil},
    ["44343283"]={label="Pegassi Penthouse",ll=nil},
    ["abaa5c67"]={label="Y Hotel",ll=nil},
    ["a672b0b2"]={label="Kelly County Bungalow",ll=nil},
    ["c62a382d"]={label="Key Lento Cottage",ll=nil},
}
local function preview(raw,llOwned)
    if type(raw)~="string" or #raw>65536 or type(llOwned)~="table" then return nil,"missing data" end
    raw=raw:gsub("\r\n","\n")
    local header="# homestead owned 1: time, key, price, name\n"
    if raw:sub(1,#header)~=header or raw:sub(-1)~="\n" then return nil,"unknown or incomplete header" end
    local homes,seen={},{}
    for line in raw:sub(#header+1):gmatch("([^\n]*)\n") do
        local stamp,key,price,label=line:match("^(%d+)\t(%x+)\t(%d+)\t([^%c]+)$")
        if not key then return nil,"unverified record type" end
        key=key:lower()
        local home=catalog[key]
        price=tonumber(price)
        if not home or home.label~=label or seen[key] or price<1 or price>10000000 then
            return nil,"unknown, duplicate or invalid receipt"
        end
        seen[key]=true
        if not (home.ll and llOwned[home.ll]) then
            homes[key]={name=label,paid=price,stamp=stamp}
        end
    end
    return homes
end
return {preview=preview,catalog=catalog}
