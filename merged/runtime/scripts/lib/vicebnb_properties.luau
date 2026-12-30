-- Read-only ownership snapshots. Only local adapters can register sources.
local M={}
function M.new()
    local sources,ids,keys={},{},{}
    local api={ids=ids}
    function api.register(name,sites)
        assert(name:match("^[a-z]+$") and not sources[name])
        for id,label in pairs(sites) do
            assert(type(id)=="number" and id%1==0 and id>0 and not keys[id])
            assert(type(label)=="string" and #label>0)
        end
        local src={age=10,revision=0,sites=sites}
        sources[name]=src
        for id,label in pairs(sites) do
            local key="vicebnb1_"..(name=="ll" and "" or name.."_")..id
            keys[id]={src=src,key=key}
            ids[#ids+1]=id
        end
        table.sort(ids)
        return function(rows)
            src.rows=nil
            if type(rows)~="table" then return false end
            local copy={}
            for id,r in pairs(rows) do
                if not sites[id] or type(r)~="table" or type(r.owner)~="number" or r.owner%1~=0
                    or r.owner==0 or r.owner==-1 or r.owner< -2147483648 or r.owner>2147483647
                    or type(r.price)~="number" or r.price%1~=0 or r.price<1 or r.price>10000000 then return false end
                copy[id]={owner=r.owner,price=r.price,stamp=r.stamp}
            end
            src.rows=copy
            src.age=0
            src.revision=src.revision+1
            return true
        end
    end
    function api.tick(dt)
        for _,s in pairs(sources) do s.age=s.age+dt end
    end
    function api.synced()
        for _,s in pairs(sources) do if s.rows and s.age<2.5 then return true end end
        return false
    end
    function api.key(i)
        local k=keys[i]
        local r=k.src.rows and k.src.rows[i]
        return r and r.stamp and (k.key.."_"..r.stamp) or k.key
    end
    function api.site(i)
        local s=keys[i] and keys[i].src
        local r=s and s.age<2.5 and s.rows and s.rows[i]
        if r then return {[1]=s.sites[i],[5]=r.price,roomPoint=true},true,r,s.revision end
    end
    return api
end
return M
