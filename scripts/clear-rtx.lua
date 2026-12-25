-- removes RTX filters restored from a previous session
mp.register_event("file-loaded", function()
    for _, f in ipairs(mp.get_property_native("vf") or {}) do
        if f.label == "thdr" or f.label == "vsr" then mp.commandv("vf", "remove", "@" .. f.label) end
    end
end)
