local h=dofile("developer/homestead.lua")
local header="# homestead owned 1: time, key, price, name\n"
local count,overlap=0,0
for id,r in pairs(h.catalog) do
    count=count+1
    local line="123\t"..id.."\t12000\t"..r.label.."\n"
    local data=header..line
    assert(h.preview(data,{})[id].paid==12000)
    if r.ll then
        overlap=overlap+1
        assert(next(h.preview(data,{[r.ll]=true}))==nil)
    end
    assert(not h.preview(data..line,{}))
    assert(not h.preview(data:sub(1,-2),{}))
    assert(not h.preview(data.."# retired\t"..id.."\n",{}))
end
assert(count==26 and overlap==13)
print("PASS synthetic receipts for 26 addresses, 13 LL overlaps, duplicates, partial and unverified records")
