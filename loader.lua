-- pNa Hub — Official Loader (Jujutsu Shenanigans)
-- Discord: https://dsc.gg/pnahub
-- Supports: Free (24h Discord / 2h Instant Trial) · Key · Premium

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
