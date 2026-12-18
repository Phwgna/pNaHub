-- pNa Hub — Official Loader (Jujutsu Shenanigans)
-- Discord: https://dsc.gg/pnahub
-- Supports: Free (24h Discord / 2h Instant Trial) · Key · Premium

do
    local _k = nil
    local function _pick(t)
        if type(t) ~= "table" then return end
        local v = rawget(t, "script_key") or rawget(t, "SCRIPT_KEY")
        if type(v) == "string" and #v >= 4 then _k = v end
    end
    if type(script_key) == "string" and #script_key >= 4 then _k = script_key end
    if not _k and type(SCRIPT_KEY) == "string" and #SCRIPT_KEY >= 4 then _k = SCRIPT_KEY end
    if not _k and type(getfenv) == "function" then
        for lvl = 0, 3 do
            local okE, fe = pcall(getfenv, lvl)
            if okE then _pick(fe) end
            if _k then break end
        end
    end
    if not _k and type(getgenv) == "function" then _pick(getgenv()) end
    if not _k then _pick(_G) end
    if _k and type(getgenv) == "function" then
        getgenv().script_key = _k
    end
end

local ok, src = pcall(function()
    return game:HttpGet("https://pnahub.pages.dev")
end)

if not ok or type(src) ~= "string" or #src < 100 then
    warn("[pNa Hub] Failed to fetch loader. Join https://dsc.gg/pnahub for support.")
    return
end

local fn, err = loadstring(src)
if not fn then
    warn("[pNa Hub] Loader compile error: " .. tostring(err))
    return
end

fn()
