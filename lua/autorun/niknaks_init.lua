-- NikNaks Autorun Initialization
-- This file ensures NikNaks is loaded and available when the addon is mounted

-- Check if NikNaks is already loaded (e.g., by injector)
if _G.NikNaks and _G.NikNaks.VERSION then
    print("[NikNaks] Already initialized (version " .. tostring(_G.NikNaks.VERSION) .. "), skipping autorun loading")
    return
end

-- Load the NikNaks module with multiple fallback paths
local possible_paths = {
    "includes/modules/niknaks.lua",  -- Standard GMod addon path (relative to lua/)
}

local success = false
local niknaks = nil
local last_error = nil

for _, path in ipairs(possible_paths) do
    print("[NikNaks] Attempting to load from: " .. path)
    success, niknaks = pcall(include, path)
    if success and niknaks then
        print("[NikNaks] Successfully loaded from: " .. path)
        break
    else
        print("[NikNaks] Failed to load from: " .. path .. " - Error: " .. tostring(niknaks))
        last_error = niknaks
    end
end

if success and niknaks then
    -- Make NikNaks globally available
    _G.NikNaks = niknaks
    
    -- Print initialization message
    if SERVER then
        print("[NikNaks] Server-side initialization complete")
    else
        print("[NikNaks] Client-side initialization complete")
    end
else
    -- Print error if loading failed
    local errorMsg = "[NikNaks] Failed to initialize from all paths. Last error: " .. tostring(last_error or "unknown error")
    print(errorMsg)
    
    -- Create a minimal stub to prevent crashes
    _G.NikNaks = {
        VERSION = 0.54,
        Version = 0.54,
        AUTHORS = { "Nak", "Phatso" },
        Msg = function(...) print("[NikNaks STUB]", ...) end,
        CurrentMap = nil,
        BSP = {
            GetTextures = function() return {} end,
            GetFaces = function() return {} end,
            GetStaticProps = function() return {} end,
        }
    }
    print("[NikNaks] Created minimal stub to prevent crashes")
end 