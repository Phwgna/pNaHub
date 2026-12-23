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

local _req = (type(request) == "function" and request)
    or (type(http_request) == "function" and http_request)
    or (type(http) == "table" and type(http.request) == "function" and http.request)
    or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
    or (type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request)
    or nil

local function _isValidLua(s)
    if type(s) ~= "string" or #s < 100 then return false end
    if s:match("^%s*<") then return false end
    return true
end

local function _fetch(url)
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and _isValidLua(res) then
        return res, nil
    end
    local lastErr = ok and ("short/html(" .. tostring(type(res) == "string" and #res or type(res)) .. ")") or tostring(res)
    if _req then
        local okR, r = pcall(_req, {
            Url = url,
            Method = "GET",
            Headers = {
                ["User-Agent"] = "Roblox/WinInet",
                ["Accept"] = "text/plain,*/*"
            }
        })
        if okR and type(r) == "table" then
            local body = r.Body or r.body
            if _isValidLua(body) then
                return body, nil
            end
            lastErr = "req_status=" .. tostring(r.StatusCode or r.status_code)
        elseif not okR then
            lastErr = tostring(r)
        end
    end
    return nil, lastErr
end

local _mirrors = {
    { url = "https://pnahub.pages.dev/", direct = false },
    { url = "https://pna-guard-relay.itznamk5.workers.dev/loader", direct = false },
    { url = "https://api.jnkie.com/api/v1/luascripts/public/975e87d7fca6627c76c2f6e778f5b8cad1d8829dee835a9677af21538efdc330/download", direct = true }
}

local src, usedDirect, lastErr = nil, false, "unknown"
for round = 1, 2 do
    for _, m in ipairs(_mirrors) do
        local body, err = _fetch(m.url)
        if body then
            local fn, cerr = loadstring(body)
            if fn then
                if m.direct then
                    local _ge = (type(getgenv) == "function" and getgenv()) or _G
                    if type(rawget(_ge, "SCRIPT_KEY")) ~= "string" or #rawget(_ge, "SCRIPT_KEY") < 4 then
                        _ge.SCRIPT_KEY = "ok"
                    end
                end
                return fn()
            end
            lastErr = "compile: " .. tostring(cerr)
        else
            lastErr = tostring(err)
        end
    end
    if round < 2 then task.wait(0.8) end
end

warn("[pNa Hub] Failed to fetch loader (" .. tostring(lastErr) .. "). Join https://dsc.gg/pnahub for support.")
