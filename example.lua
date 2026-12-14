



local environment = (getgenv or getfenv)()
local previous = environment.shitaro_ui_example

if previous and type(previous.unload) == "function" then
    previous:unload()
end

local ui = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/500goon/another-gui/refs/heads/main/theguiv2"
))()

environment.shitaro_ui_example = ui
ui.dir = "shitaro-ui-demo"

local window = ui:window({
    size = UDim2.fromOffset(620, 560),
    side = 153,
    bind = "Insert",
})

local demo = window:tab({name = "demo", icon = "sliders-horizontal", tip = "controls"})
local appearance = window:tab({name = "appearance", icon = "palette", tip = "colors"})
local settings = window:tab({name = "settings", icon = "settings", tip = "menu & configs"})

local state = {
    enabled = false,
    amount = 35,
    mode = "balanced",
    panels = {"status", "events"},
    nickname = "guest",
}

local previewSection = demo:section({name = "current values", side = "right"})
local preview = previewSection:label({name = "", wrap = true})

local function refreshPreview()
    preview:set(string.format(
        "enabled: %s\namount: %d%%\nmode: %s\npanels: %s\nname: %s",
        tostring(state.enabled),
        state.amount,
        state.mode,
        table.concat(state.panels, ", "),
        state.nickname
    ))
end

local function notify(text)
    ui:notify({title = "demo", text = text, icon = "info", life = 3})
end

local controls = {}
local section = demo:section({name = "controls", side = "left"})

controls.enabled = section:toggle({
    name = "enabled",
    flag = "demo.enabled",
    default = state.enabled,
    callback = function(value)
        state.enabled = value
        refreshPreview()
    end,
})

controls.amount = section:slider({
    name = "amount",
    flag = "demo.amount",
    min = 0,
    max = 100,
    step = 1,
    suffix = "%",
    default = state.amount,
    callback = function(value)
        state.amount = value
        refreshPreview()
    end,
})

controls.mode = section:dropdown({
    name = "mode",
    flag = "demo.mode",
    list = {"quiet", "balanced", "verbose"},
    default = state.mode,
    callback = function(value)
        state.mode = value
        refreshPreview()
    end,
})

controls.panels = section:combo({
    name = "panels",
    flag = "demo.panels",
    list = {"status", "events", "details", "history"},
    multi = true,
    default = "status, events",
    callback = function(values)
        state.panels = values
        refreshPreview()
    end,
})

controls.nickname = section:input({
    name = "name",
    flag = "demo.nickname",
    hint = "your name",
    default = state.nickname,
    callback = function(value)
        state.nickname = value
        refreshPreview()
    end,
})

section:button({
    name = "reset values",
    icon = "refresh-cw",
    callback = function()
        controls.enabled:set(false)
        controls.amount:set(35)
        controls.mode:set("balanced")
        controls.panels:set("status, events")
        controls.nickname:set("guest")
    end,
})

previewSection:button({
    name = "send notification",
    icon = "bell",
    callback = function()
        notify("hello, " .. state.nickname)
    end,
})

-- Эти две кнопки обходятся без файлового API.
local snapshot

previewSection:button({
    name = "remember values",
    icon = "save",
    callback = function()
        snapshot = ui:freeze()
        notify("snapshot saved")
    end,
})

previewSection:button({
    name = "restore values",
    icon = "refresh-cw",
    callback = function()
        if not snapshot then
            notify("save a snapshot first")
            return
        end

        local config = ui:thaw(snapshot)
        if config and ui:apply(config) then
            notify("snapshot restored")
        end
    end,
})

local colors = appearance:section({name = "theme", side = "left"})

for _,key in ipairs({"accent", "bg", "panel", "text", "dim"}) do
    colors:color({name = key, key = key, default = ui.theme[key]})
end

local themeNotes = appearance:section({name = "notes", side = "right"})
themeNotes:label({
    name = "Theme colors are saved with the rest of the settings. Use the color field or paste a hex value.",
    wrap = true,
})

local menu = settings:section({name = "menu", side = "right"})

menu:keybind({
    name = "menu key",
    flag = "demo.menu_key",
    default = "Insert",
    callback = function(keyName)
        window:setbind(keyName)
    end,
})

menu:toggle({
    name = "sounds",
    flag = "demo.sounds",
    default = ui.sound == true,
    callback = function(enabled)
        ui.sound = enabled
    end,
})

menu:toggle({
    name = "notifications",
    flag = "demo.notifications",
    default = true,
    callback = function(enabled)
        ui:setnotices(enabled)
    end,
})

settings:configs({name = "configs", side = "left"})

menu:button({
    name = "unload",
    icon = "log-out",
    callback = function()
        ui:unload()
        environment.shitaro_ui_example = nil
    end,
})

refreshPreview()



