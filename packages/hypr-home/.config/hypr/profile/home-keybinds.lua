-- Home-only keybinds.
local mainMod = require("programs").mainMod
local drawing = "/usr/bin/krita"

hl.bind(mainMod .. " + CTRL + K", hl.dsp.exec_cmd(drawing))

hl.bind(mainMod .. " + equal", function()
    --ti
    hl.monitor({
        output = "",
        mode = "highres",
        position = "auto",
        scale = 2,
    })
end
)

hl.bind(mainMod .. " + minus", function()
    hl.monitor({
        output = "",
        mode = "highres",
        position = "auto",
        scale = 1,
    })
end
)

local touchpad_enabled = true
hl.bind(mainMod .. " + backslash", function()
    touchpad_enabled = not touchpad_enabled
    hl.device({
        name = "microsoft-surface-type-cover-touchpad",
        enabled = touchpad_enabled,
    })
end
)
