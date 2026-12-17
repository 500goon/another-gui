



local function appendPacked(destination, offset, ...)
    local values=table.pack(...)
    table.move(values,1,values.n,offset+1,destination)
end
local function unpackPacked(values) return table.unpack(values,1,values.n) end
local function readCapturedCell(cell,offset) return cell[5][cell[4]+offset] end

local createLibrary = function()
    return (function()
    cloneref = cloneref or (function(s)
        return s
    end)
    gethui = gethui or get_hidden_gui
    getcustomasset = getcustomasset or getsynasset
    getgenv = getgenv or getfenv
    local s = cloneref(game:GetService("TweenService"))
    local z = cloneref(game:GetService("TextService"))
    local C = cloneref(game:GetService("UserInputService"))
    local L = cloneref(game:GetService("RunService"))
    local v, D = cloneref(game:GetService("Players")), cloneref(game:GetService("GuiService"))
    local T = v.LocalPlayer
    local n = T:GetMouse()
    local x = (setclipboard or toclipboard) or (clipboard and clipboard.set)
    local j = (getclipboard or readclipboard) or (clipboard and clipboard.get)
    local A, e = T:FindFirstChildOfClass("PlayerGui") or T:WaitForChild("PlayerGui")
    pcall(function()
        e = C:GetPlatform()
    end)
    v = (e == Enum.Platform.Android) or (e == Enum.Platform.IOS)
    v = (rawget(getgenv(), "shitaro_mobile") == true) or v
    local e
    if v then
        e = v
    else
        local d = C.TouchEnabled
        if d then
            local c = C.KeyboardEnabled
            e = if c then not C.MouseEnabled else not c
        else
            e = d
        end
    end
    local d = rawget(getgenv(), "shitaro_compat") == true
    v = cloneref(game:GetService("CoreGui"))
    local c
    if d then
        c = A
    else
        if type(gethui) == "function" then
            local r, K = pcall(gethui)
            if r then
                c = if typeof(K) == "Instance" then K else c
            else
            end
        else
        end
    end
    local r = (c or v) or A
    local c, K = ((protect_gui or protectgui) or (syn and syn.protect_gui)) or (function(X)
        return X
    end), {ver = "67", wins = {}, conns = {}}
    local X, y = getgenv().shitaro_drawmask
    if type(X) ~= "table" then
        X = {}
        getgenv().shitaro_drawmask = X
        y = X
    else
        y = X
    end
    K.drawmask = y
    local function X(P)
        for _ = #y, 1, -1 do
            if y[_] == P then
                table.remove(y, _)
            end
        end
    end
    local function P(_)
        for u = #y, 1, -1 do
            local w = y[u]
            if w == _ then
                table.remove(y, u)
            elseif typeof(w) ~= "Instance" then
                table.remove(y, u)
            elseif not (w.Parent) then
                table.remove(y, u)
            end
        end
        y[#y + 1] = _
    end
    local function y()
        local _ = workspace.CurrentCamera
        local u = (_ and _.ViewportSize) or Vector2.zero
        return math.clamp(math.min((u.X - 16) / 528, (u.Y - 16) / 540), 0.6, 1)
    end
    K.forcemobile = false
    K.touch = e
    K.mobile = K.forcemobile or K.touch
    K.scale = (K.mobile and y()) or 1
    local _ = K.scale
    K.theme = {bg = Color3.fromRGB(6, 6, 8), side = Color3.fromRGB(12, 12, 15), panel = Color3.fromRGB(11, 11, 14), head = Color3.fromRGB(15, 15, 18), line = Color3.fromRGB(52, 52, 64), glow = Color3.fromRGB(150, 152, 175), text = Color3.fromRGB(240, 240, 245), dim = Color3.fromRGB(122, 122, 134), accent = Color3.fromRGB(255, 255, 255)}
    K.icons = {activity = 137527339160230, banknote = 113703117675594, bell = 84691420588185, book = 74111869099427, bot = 70979486241131, box = 117371753006597, boxes = 95055252135506, brain = 116902501990569, bug = 75649814233484, car = 91451724283877, ["car-front"] = 79993076477613, check = 86817768619372, ["chevron-down"] = 71457658246709, ["chevron-right"] = 101007429951147, ["chevron-up"] = 98648581502859, ["circle-dot"] = 122878673716704, ["clipboard-paste"] = 79192963603923, clock = 136533241128438, code = 75851496262862, copy = 116378866141355, pipette = 104047428948587, cog = 123222732420633, coins = 117341212186115, compass = 73836660434977, crosshair = 83752373575368, crown = 92253403464658, database = 99154172590159, dices = 116678154854810, ellipsis = 101330725759187, eye = 127234874352422, ["eye-off"] = 85207295981701, ["file-text"] = 92774566080911, fish = 114555142566431, flame = 125012650497883, folder = 77937190465422, footprints = 80792036653047, ["gamepad-2"] = 99293705721130, gauge = 128279962545721, ghost = 132705178126217, globe = 125685532120024, hand = 83088528355903, heart = 88525382655929, home = 109841253338329, image = 114022611279795, info = 120620848266512, key = 83474888140571, keyboard = 121978468376124, layers = 114499998778667, link = 86131768436965, list = 101699539545687, ["list-music"] = 88988800995482, lock = 119765975153029, ["log-out"] = 140299936053191, map = 131325044235094, ["map-pin"] = 137091405832737, minus = 95070996149109, monitor = 70520152532392, move = 77028714324861, ["mouse-pointer"] = 113428527051320, music = 132132095360900, package = 106101842173393, palette = 127369887384101, pause = 79610666871575, ["person-standing"] = 101118444346965, pickaxe = 111300940329486, play = 76386816441302, plus = 101123124881873, power = 89331085993646, radar = 132868138496209, radio = 99420757373028, ["refresh-cw"] = 106497040962250, ["repeat"] = 88751041821881, ["repeat-1"] = 83172378763568, rocket = 109537053598807, save = 122894934359450, ["scan-eye"] = 109514269737059, search = 72296609649861, send = 94849431195865, settings = 106205298246017, ["settings-2"] = 109485777305919, shield = 106509993556171, ["shield-check"] = 71867984579031, shirt = 128162112866809, ["shopping-cart"] = 79435149356304, shuffle = 103735725549548, ["skip-back"] = 137660494219613, ["skip-forward"] = 121822124041513, skull = 101060850237115, ["sliders-horizontal"] = 125396339381135, sparkles = 105634041692696, star = 72669221096319, ["swatch-book"] = 70990631477660, sword = 121406454377051, swords = 99199363807265, target = 121091323240554, terminal = 102379915564176, ["toggle-right"] = 129483325318573, ["trash-2"] = 126010725826757, user = 114567720540659, users = 85332511060401, ["users-round"] = 103880524805720, video = 99411215690870, ["volume-2"] = 129861259578431, ["wand-sparkles"] = 115623066336607, wifi = 104941258142372, wrench = 85345725497834, x = 116396312853810, zap = 109718589733073}
    local function u(w)
        if type(w) == "number" then
            return "rbxassetid://" .. w
        end
        if type(w) ~= "string" then
            return ""
        elseif w == "" then
            return ""
        end
        if string.find(w, "://", 1, true) then
            return w
        end
        if string.match(w, "^%d+$") then
            return "rbxassetid://" .. w
        end
        local m = K.icons[string.lower(w)]
        return (m and ("rbxassetid://" .. m)) or ""
    end
    local w, m = {asset = "rbxthumb://type=Asset&id=%d&w=150&h=150", bundlethumbnail = "rbxthumb://type=BundleThumbnail&id=%d&w=150&h=150", avatarheadshot = "rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", avatar = "rbxthumb://type=Avatar&id=%d&w=352&h=352", avatarbust = "rbxthumb://type=AvatarBust&id=%d&w=150&h=150", gameicon = "rbxthumb://type=GameIcon&id=%d&w=150&h=150", gamepass = "rbxthumb://type=GamePass&id=%d&w=150&h=150", badgeicon = "rbxthumb://type=BadgeIcon&id=%d&w=150&h=150", outfit = "rbxthumb://type=Outfit&id=%d&w=150&h=150", group = "rbxthumb://type=GroupIcon&id=%d&w=150&h=150"}, {LeftAlt = "LAlt", RightAlt = "RAlt", LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl", LeftSuper = "LWin", RightSuper = "RWin", LeftMeta = "LMeta", RightMeta = "RMeta", Backspace = "Bksp", CapsLock = "Caps", Insert = "Ins", Delete = "Del", PageUp = "PgUp", PageDown = "PgDn", Escape = "Esc", Return = "Enter", PrintScreen = "PrtSc", ScrollLock = "ScrLk", NumLock = "NumLk", Semicolon = ";", Comma = ",", Period = ".", Slash = "/", BackSlash = "\\", Quote = "'", LeftBracket = "[", RightBracket = "]", Minus = "-", Equals = "=", Backquote = "`", Unknown = "None"}
    local function E(b)
        if typeof(b) ~= "EnumItem" then
            return "None"
        end
        local U = b.Name
        if m[U] then
            return m[U]
        end
        b = string.match(U, "^Keypad(.+)$")
        if b then
            return "Num" .. b
        end
        return U
    end
    local m = TweenInfo.new(0.18)
    local b = TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local U = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local W = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local function B()
        local J = table.create(12)
        for f = 1, 12, 1 do
            J[f] = string.char(math.random(97, 122))
        end
        return table.concat(J)
    end
    local J = {}
    local function f()
        return {o = {}, c = {}, h = {}, d = {}, s = {}, f = {}}
    end
    local function M(G, g, ...)
        if not (G) then
            return g(...)
        end
        local a = J
        a[#a + 1] = G
        local a, H = table.pack(pcall(g, ...)), #J
        for g = H, 1, -1 do
            if J[g] == G then
                table.remove(J, g)
                break
            end
        end
        if not (a[1]) then
            error(a[2], 0)
        end
        return table.unpack(a, 2, a.n)
    end
    local G
    local function g(a, ...)
        local H = f()
        local f = table.pack(pcall(M, H, a, ...))
        if not (f[1]) then
            G(H)
            error(f[2], 0)
        end
        return H, table.unpack(f, 2, f.n)
    end
    local function f(a, ...)
        local H = J
        J = {}
        local t = table.pack(pcall(a, ...))
        J = H
        if not (t[1]) then
            error(t[2], 0)
        end
        return table.unpack(t, 2, t.n)
    end
    local function a(H, t, Y)
        local N = Instance.new(H)
        if H == "ImageButton" then
            N.AutoButtonColor = false
            N.Selectable = false
        elseif H == "TextButton" then
            N.AutoButtonColor = false
            N.Selectable = false
        end
        for O, h in next, t, nil do
            N[O] = h
        end
        if Y then
            N.Parent = Y
        end
        H = J
        Y = H[#J]
        if Y then
            Y.o[#Y.o + 1] = N
        end
        return N
    end
    v, e = setmetatable, {__mode = "k"}
    local H = v({}, e)
    local function t(Y, N)
        if not (d) then
            return a("CanvasGroup", Y, N)
        end
        local O = tonumber(Y.GroupTransparency) or 0
        Y.GroupTransparency = nil
        local h = a("Frame", Y, N)
        H[h] = O
        if O >= 0.999 then
            h.Visible = false
        end
        return h
    end
    local function Y(N)
        local O = H[N]
        if O ~= nil then
            return O
        end
        return N.GroupTransparency
    end
    local function N(O, h)
        h = math.clamp(tonumber(h) or 0, 0, 1)
        if H[O] ~= nil then
            H[O] = h
            O.Visible = h < 0.999
        else
            O.GroupTransparency = h
        end
    end
    local function H(O, h)
        local l = O:Connect(h)
        table.insert(K.conns, l)
        h = J
        O = h[#J]
        if O then
            O.c[#O.c + 1] = l
        end
        return l
    end
    local O = false
    local function h()
        if O then
            return
        end
        O = true
        task.defer(function()
            O = false
            local O, l = K.conns, 0
            for Z = 1, #O, 1 do
                local q = O[Z]
                if q.Connected then
                    l += 1
                    O[l] = q
                else
                end
            end
            for Z = #O, l + 1, -1 do
                O[Z] = nil
            end
        end)
    end
    G = function(O)
        if O then
            if O.dead then
                return
            end
        else
            return
        end
        O.dead = true
        for l = #O.f, 1, -1 do
            pcall(O.f[l])
        end
        for l, l in next, O.d, nil do
            pcall(l.kill, l)
        end
        for l, Z in next, O.s, nil do
            l = table.find(Z.col.slots, Z.rec)
            if l then
                table.remove(Z.col.slots, l)
            end
            for l = #Z.cards, 1, -1 do
                if Z.cards[l].slot == Z.rec then
                    table.remove(Z.cards, l)
                end
            end
        end
        for l, l in next, O.c, nil do
            pcall(function()
                l:Disconnect()
            end)
        end
        for l, l in next, O.h, nil do
            if K.pool[l[1]] == l[2] then
                K:unhook(l[1])
            end
        end
        for l = #O.o, 1, -1 do
            local Z = O.o[l]
            pcall(Z.Destroy, Z)
        end
        table.clear(O.o)
        table.clear(O.c)
        h()
    end
    local function O(h, l, Z)
        local q = s:Create(h, l, Z)
        q:Play()
        return q
    end
    local s = {}
    local function h(l)
        for Z in next, s, nil do
            if not (Z.Parent) then
                s[Z] = nil
            end
        end
        s[a("UIScale", {Scale = _}, l)] = true
        return l
    end
    local function l(Z)
        local q, o = Z.AbsolutePosition, _
        return q / o
    end
    local function Z(q)
        local o, V = q.AbsoluteSize, _
        return o / V
    end
    local function q(o)
        local V, p = o.AbsoluteContentSize, _
        return V / p
    end
    v, e = setmetatable, {__mode = "k"}
    local o, V, p = v({}, e), setmetatable, {__mode = "k"}
    local i = V({}, p)
    local function k(S)
        return 1 - ((1 - S) ^ 5)
    end
    local function S(I)
        return I * I
    end
    local function I(R, Q, Fo, so, zo)
        local Co = o[R]
        if Co then
            Co:Disconnect()
            o[R] = nil
        end
        local Co, Lo = -(zo or 0)
        Lo = L.RenderStepped:Connect(function(zo)
            if not (R.Parent) then
                Lo:Disconnect()
                if o[R] == Lo then
                    o[R] = nil
                end
                return
            end
            Co = math.min(Co + zo, Q)
            if Co < 0 then
                so(0)
                return
            end
            so(Fo(Co / Q))
            if Co >= Q then
                Lo:Disconnect()
                if o[R] == Lo then
                    o[R] = nil
                end
            end
        end)
        o[R] = Lo
        return Lo
    end
    local function R(Q, Fo)
        return a("UICorner", {CornerRadius = UDim.new(0, Fo)}, Q)
    end
    local function Q(Fo)
        return string.format("#%02X%02X%02X", math.floor((Fo.R * 255) + 0.5), math.floor((Fo.G * 255) + 0.5), math.floor((Fo.B * 255) + 0.5))
    end
    local function Fo(so)
        if type(so) ~= "string" then
            return nil
        end
        local zo = string.gsub(so, "[^%x]", "")
        zo = if #zo == 3 then string.gsub(zo, "%x", "%1%1") else zo
        if #zo ~= 6 then
            return nil
        end
        so = tonumber(zo, 16)
        if not so then
            return nil
        end
        return Color3.fromRGB(math.floor(so / 65536) % 256, math.floor(so / 256) % 256, so % 256)
    end
    local function so(zo, Co, Lo)
        return a("UIGradient", {Rotation = Co, Transparency = NumberSequence.new(Lo)}, zo)
    end
    local zo = {}
    appendPacked(zo, 0, Vector3.new(1, 1, 1), Vector3.new(1, 1, -1), Vector3.new(1, -1, 1), Vector3.new(1, -1, -1), Vector3.new(-1, 1, 1), Vector3.new(-1, 1, -1), Vector3.new(-1, -1, 1), Vector3.new(-1, -1, -1))
    local function Co(Lo)
        local vo = getgenv().shitaro_asset
        if type(vo) ~= "function" then
            return nil
        elseif type(Lo) ~= "string" then
            return nil
        elseif Lo == "" then
            return nil
        end
        local Do, To = pcall(vo, Lo)
        if Do then
            if type(To) == "string" then
                if To ~= "" then
                    return To
                end
            end
        end
    end
    local function Lo(vo)
        local Do = getgenv().shitaro_assetlist
        if type(Do) ~= "function" then
            return {}
        end
        local To, no = pcall(Do, vo)
        if To then
            if type(no) == "table" then
                return no
            end
        end
        return {}
    end
    local function vo(Do)
        if getcustomasset and isfile then
            for To, To in next, Do, nil do
                local no, xo = pcall(function()
                    return (isfile(To) and getcustomasset(To)) or nil
                end)
                if no then
                    if xo then
                        return xo
                    end
                end
            end
        end
        local To = Co(string.match(tostring(Do[1] or ""), "([^/\\]+)$"))
        if To then
            return To
        end
        return ""
    end
    local Do = 0
    local function To(no)
        Do = math.max(Do + no, 0)
    end
    local no, xo, jo
    local function Ao()
        local eo, co = pcall(function()
            return D:GetGuiInset()
        end)
        if eo then
            if typeof(co) == "Vector2" then
                return co
            end
        end
        return Vector2.zero
    end
    local function D(eo, co)
        if eo then
            if eo.Parent then
                if not (eo.Visible) then
                    return false
                end
            else
                return false
            end
        else
            return false
        end
        local ro = eo.AbsoluteSize
        if ro.X <= 0 then
            return false
        elseif ro.Y <= 0 then
            return false
        end
        local Ko = eo.AbsolutePosition + Ao()
        co = co or 0
        eo = C:GetMouseLocation()
        return (((eo.X >= (Ko.X - co)) and (eo.X <= ((Ko.X + ro.X) + co))) and (eo.Y >= (Ko.Y - co))) and (eo.Y <= ((Ko.Y + ro.Y) + co))
    end
    local function eo()
        local co = no
        if not (co) then
            return
        end
        no, xo = nil, nil
        co()
    end
    H(C.InputBegan, function(co, ro)
        if no then
            if ro then
                return
            end
        else
            return
        end
        if Do > 0 then
            return
        end
        if jo then
            if jo() then
                return
            end
        end
        if xo then
            if D(xo, 2) then
                return
            end
        end
        if co.UserInputType == Enum.UserInputType.MouseButton1 then
            eo()
        elseif co.UserInputType == Enum.UserInputType.Touch then
            eo()
        end
    end)
    local function co(ro, Ko, Xo)
        local yo, Po, _o, uo = TweenInfo.new(Xo or 0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), false
        H(ro.InputBegan, function(ro)
            if ro.UserInputType ~= Enum.UserInputType.MouseButton1 then
                if ro.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
            end
            local Xo, wo = ro.Position, Ko.Position
            task.wait()
            if Do > 0 then
                return
            elseif ro.UserInputState == Enum.UserInputState.End then
                return
            end
            Po, _o, uo = true, Xo, wo
            local Xo
            Xo = ro.Changed:Connect(function()
                if ro.UserInputState == Enum.UserInputState.End then
                    Po = false
                    Xo:Disconnect()
                end
            end)
        end)
        H(C.InputEnded, function(ro)
            if ro.UserInputType == Enum.UserInputType.MouseButton1 then
                Po = false
            elseif ro.UserInputType == Enum.UserInputType.Touch then
                Po = false
            end
        end)
        H(C.InputChanged, function(ro)
            if Po then
                if Do > 0 then
                    return
                end
            else
                return
            end
            if ro.UserInputType ~= Enum.UserInputType.MouseMovement then
                if ro.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
            end
            local Xo = ro.Position - _o
            O(Ko, yo, {Position = UDim2.new(uo.X.Scale, math.floor(uo.X.Offset + Xo.X), uo.Y.Scale, math.floor(uo.Y.Offset + Xo.Y))})
        end)
    end
    local function ro(Ko, Xo)
        local yo, Po = 0, false
        H(Ko.InputBegan, function(_o)
            if _o.UserInputType ~= Enum.UserInputType.MouseButton1 then
                if _o.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
            end
            Po = false
            if not (K.mobile) then
                return
            end
            yo += 1
            local uo = yo
            local wo = _o.UserInputType == Enum.UserInputType.Touch
            local mo = (wo and Vector2.new(_o.Position.X, _o.Position.Y)) or C:GetMouseLocation()
            task.delay(0.45, function()
                if uo ~= yo then
                    return
                elseif Do > 0 then
                    return
                elseif _o.UserInputState == Enum.UserInputState.End then
                    return
                end
                if not (wo) then
                    local uo = Enum.UserInputType.MouseButton1
                    if not (C:IsMouseButtonPressed(uo)) then
                        return
                    end
                end
                if (((wo and Vector2.new(_o.Position.X, _o.Position.Y)) or C:GetMouseLocation()) - mo).Magnitude > 10 then
                    return
                end
                Po = true
                Xo()
            end)
        end)
        H(Ko.InputEnded, function(Ko)
            if Ko.UserInputType == Enum.UserInputType.MouseButton1 then
                yo += 1
            elseif Ko.UserInputType == Enum.UserInputType.Touch then
                yo += 1
            end
        end)
        local function Ko()
            if Po then
                Po = false
                return true
            end
            return false
        end
        return Ko
    end
    local function Ko(Xo, yo, Po, _o, uo)
        local wo = K.theme
        local mo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = uo}, Xo)
        local Eo, bo, Uo, Wo = {layer = mo, on = true, veil = 0, marks = {}}, {}, {}, {}
        i[mo] = true
        local function Bo(Jo)
            local fo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = wo.glow, BackgroundTransparency = Jo, BorderSizePixel = 0, Size = UDim2.fromOffset(0, 1), Visible = false, ZIndex = uo}, mo)
            i[fo] = true
            return fo
        end
        for Jo = 1, yo, 1 do
            local fo, Mo = math.random(2, 4), 0.2 + (math.random() * 0.3)
            Xo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = wo.glow, BackgroundTransparency = Mo, BorderSizePixel = 0, Size = UDim2.fromOffset(fo, fo), ZIndex = uo + 1}, mo)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, Xo)
            i[Xo] = true
            bo[Jo] = {o = Xo, base = Mo, x = math.random(), y = math.random(), vx = (math.random() - 0.5) * _o, vy = (math.random() - 0.5) * _o, px = 0, py = 0, jam = 0}
        end
        for i = 1, yo, 1 do
            Uo[i] = {}
            for Xo = i + 1, yo, 1 do
                Uo[i][Xo] = Bo(1)
            end
            Wo[i] = Bo(1)
        end
        local function i(Xo, uo, wo, Bo, Jo, fo)
            local Mo, Go = Bo - uo, Jo - wo
            local go = math.sqrt((Mo * Mo) + (Go * Go))
            if go >= fo then
                if Xo.Visible then
                    Xo.Visible = false
                end
                return
            elseif go < 2 then
                if Xo.Visible then
                    Xo.Visible = false
                end
                return
            end
            local ao = go / fo
            fo = 0.35 + ((0.6 * ao) * ao)
            Xo.Size = UDim2.fromOffset(go, 1)
            Xo.Position = UDim2.fromOffset((uo + Bo) * 0.5, (wo + Jo) * 0.5)
            Xo.Rotation = math.deg(math.atan2(Go, Mo))
            Xo.BackgroundTransparency = fo + ((1 - fo) * Eo.veil)
            Xo.Visible = true
        end
        local Xo, uo = {}, {}
        Eo.conn = H(L.RenderStepped, function(wo)
            if not (Eo.on) then
                return
            end
            local Bo = Z(mo)
            local Jo, fo = Bo.X, Bo.Y
            if Jo < 1 then
                return
            elseif fo < 1 then
                return
            end
            local Mo, Go, go = math.min(wo, 0.05), Po * math.min(Jo, fo), l(mo)
            table.clear(Xo)
            table.clear(uo)
            for Po, mo in next, Eo.marks, nil do
                if mo.Parent and mo.Visible then
                    wo, Bo = l(mo) - go, Z(mo)
                    local mo, ao, Ho, to = wo.X, wo.Y, wo.X + Bo.X, wo.Y + Bo.Y
                    table.insert(Xo, {mo - 3, ao - 3, Ho + 3, to + 3})
                    Po = {{mo, ao}, {Ho, ao}, {mo, to}, {Ho, to}}
                    for mo, mo in next, Po, nil do
                        if mo[1] > 3 then
                            if mo[1] < (Jo - 3) then
                                if mo[2] > 3 then
                                    if mo[2] < (fo - 3) then
                                        table.insert(uo, mo)
                                    end
                                end
                            end
                        end
                    end
                end
            end
            for Po, mo in next, bo, nil do
                mo.x = mo.x + (mo.vx * Mo)
                mo.y = mo.y + (mo.vy * Mo)
                if (mo.x < 0.015) or (mo.x > 0.985) then
                    mo.vx = -mo.vx
                    mo.x = math.clamp(mo.x, 0.015, 0.985)
                end
                if (mo.y < 0.015) or (mo.y > 0.985) then
                    mo.vy = -mo.vy
                    mo.y = math.clamp(mo.y, 0.015, 0.985)
                end
                mo.px, mo.py = mo.x * Jo, mo.y * fo
                mo.hit = false
                for ao, Ho in next, Xo, nil do
                    if mo.px > Ho[1] then
                        if mo.px < Ho[3] then
                            if mo.py > Ho[2] then
                                if mo.py < Ho[4] then
                                    ao, go, wo, Po = mo.px - Ho[1], Ho[3] - mo.px, mo.py - Ho[2], Ho[4] - mo.py
                                    local Xo, to = math.min(ao, go, wo, Po), math.max(math.abs(mo.vx), math.abs(mo.vy), _o * 0.75)
                                    if (Xo == ao) and (Ho[1] > 4) then
                                        mo.vx = -to
                                    elseif (Xo == go) and (Ho[3] < (Jo - 4)) then
                                        mo.vx = to
                                    elseif (Xo == wo) and (Ho[2] > 4) then
                                        mo.vy = -to
                                    elseif (Xo == Po) and (Ho[4] < (fo - 4)) then
                                        mo.vy = to
                                    else
                                        mo.vx = ((mo.x < 0.5) and to) or -to
                                        mo.vy = ((mo.y < 0.5) and to) or -to
                                    end
                                    mo.hit = true
                                end
                            end
                        end
                    end
                end
                if mo.hit then
                    mo.jam = mo.jam + Mo
                    if mo.jam > 2.5 then
                        mo.jam = 0
                        mo.x, mo.y = 0.2 + (math.random() * 0.6), 0.2 + (math.random() * 0.6)
                        mo.vx = (math.random() - 0.5) * _o
                        mo.vy = (math.random() - 0.5) * _o
                        mo.px, mo.py = mo.x * Jo, mo.y * fo
                        mo.hit = false
                    end
                else
                    mo.jam = 0
                end
                mo.o.Position = UDim2.fromOffset(mo.px, mo.py)
                mo.o.BackgroundTransparency = mo.base + ((1 - mo.base) * Eo.veil)
            end
            for Xo = 1, yo, 1 do
                Jo, go = bo[Xo], Uo[Xo]
                for Po = Xo + 1, yo, 1 do
                    fo = bo[Po]
                    i(go[Po], Jo.px, Jo.py, fo.px, fo.py, Go)
                end
                Bo, Mo, wo = math.huge, 0, 0
                if Jo.hit then
                else
                    for yo, Po in next, uo, nil do
                        local _o, uo = Po[1] - Jo.px, Po[2] - Jo.py
                        yo = (_o * _o) + (uo * uo)
                        if yo < Bo then
                            Bo, Mo, wo = yo, Po[1], Po[2]
                        else
                        end
                    end
                end
                if Bo < math.huge then
                    i(Wo[Xo], Jo.px, Jo.py, Mo, wo, Go * 0.8)
                elseif Wo[Xo].Visible then
                    Wo[Xo].Visible = false
                end
            end
        end)
        Eo.mark = function(i, i)
            table.insert(Eo.marks, i)
        end
        return Eo
    end
    local function i(Xo, yo)
        Xo = Xo or {}
        for Po, _o in next, yo, nil do
            if Xo[Po] == nil then
                Xo[Po] = _o
            end
        end
        return Xo
    end
    K.logo = (d and u("code")) or vo({"logous.png", "assets/logous.png", "shitaroebet/logous.png"})
    local Xo = a("ScreenGui", {Name = B(), IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 1000})
    if r ~= A then
        pcall(c, Xo)
    end
    if pcall(function()
        Xo.Parent = r
    end) then
        if not (Xo.Parent) then
            Xo.Parent = A
        end
    else
        Xo.Parent = A
    end
    K.scr = Xo
    local r = {}
    H(Xo.DescendantAdded, function(yo)
        if yo:IsA("GuiObject") then
            table.insert(r, yo)
        elseif yo:IsA("UIStroke") then
            table.insert(r, yo)
        elseif yo:IsA("UIShadow") then
            table.insert(r, yo)
        end
    end)
    K.recolor = function(yo, Po, _o)
        yo = K.theme[Po]
        if typeof(_o) ~= "Color3" then
            return
        elseif typeof(yo) ~= "Color3" then
            return
        elseif _o == yo then
            return
        end
        K.theme[Po] = _o
        for uo = #r, 1, -1 do
            Po = r[uo]
            if Po.Parent then
                if Po:IsA("UIStroke") then
                    if Po.Color == yo then
                        Po.Color = _o
                    end
                elseif Po:IsA("UIShadow") then
                    if Po.Color == yo then
                        Po.Color = _o
                    end
                else
                    if Po.BackgroundColor3 == yo then
                        Po.BackgroundColor3 = _o
                    end
                    if Po:IsA("TextLabel") then
                        if Po.TextColor3 == yo then
                            Po.TextColor3 = _o
                        end
                    elseif Po:IsA("TextButton") then
                        if Po.TextColor3 == yo then
                            Po.TextColor3 = _o
                        end
                    elseif Po:IsA("TextBox") then
                        if Po.TextColor3 == yo then
                            Po.TextColor3 = _o
                        end
                    elseif Po:IsA("ImageLabel") then
                        if Po.ImageColor3 == yo then
                            Po.ImageColor3 = _o
                        end
                    elseif Po:IsA("ImageButton") then
                        if Po.ImageColor3 == yo then
                            Po.ImageColor3 = _o
                        end
                    end
                end
            else
                table.remove(r, uo)
            end
        end
    end
    K.dir = "shitarocfgs"
    K.pool = {}
    K.order = {}
    K.els = {}
    K.alive = true
    local r = {}
    for yo = 1, 64, 1 do
        r[string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", yo, yo)] = yo - 1
    end
    local function yo(Po)
        local _o = table.create(#Po)
        for uo = 1, #Po, 1 do
            local wo = ((string.byte("sh1t4r0::cfg::v1", ((uo - 1) % 16) + 1) + (uo * 31)) + 91) % 256
            _o[uo] = string.char(bit32.bxor(string.byte(Po, uo), wo))
        end
        return table.concat(_o)
    end
    local function Po(_o)
        local uo, wo = {}, 1
        while wo <= #_o do
            local mo, Eo, bo = string.byte(_o, wo), string.byte(_o, wo + 1), string.byte(_o, wo + 2)
            local _o = ((mo * 65536) + ((Eo or 0) * 256)) + (bo or 0)
            mo = {math.floor(_o / 262144) % 64, math.floor(_o / 4096) % 64, math.floor(_o / 64) % 64, _o % 64}
            uo[#uo + 1] = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", mo[1] + 1, mo[1] + 1)
            uo[#uo + 1] = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", mo[2] + 1, mo[2] + 1)
            uo[#uo + 1] = (Eo and string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", mo[3] + 1, mo[3] + 1)) or "="
            uo[#uo + 1] = (bo and string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", mo[4] + 1, mo[4] + 1)) or "="
            wo += 3
        end
        return table.concat(uo)
    end
    local function _o(uo)
        uo = string.gsub(uo, "[^%w%+/=]", "")
        local wo, mo = {}, 1
        while mo < #uo do
            local Eo, bo = 0, 0
            for Uo = 0, 3, 1 do
                local Wo = string.sub(uo, mo + Uo, mo + Uo)
                if Wo == "=" then
                    local uo, Bo = Eo * 64, bo + 1
                    Eo, bo = uo, Bo
                else
                    Uo = nil
                    if Wo == "" then
                        Uo = Eo * 64
                        local uo = bo + 1
                        Eo, bo = Uo, uo
                    else
                        Uo = (Eo * 64) + (r[Wo] or 0)
                        Eo = Uo
                    end
                end
            end
            wo[#wo + 1] = string.char(math.floor(Eo / 65536) % 256)
            if bo < 2 then
                wo[#wo + 1] = string.char(math.floor(Eo / 256) % 256)
            end
            if bo < 1 then
                wo[#wo + 1] = string.char(Eo % 256)
            end
            mo += 4
        end
        return table.concat(wo)
    end
    local function r(uo)
        return (string.gsub(tostring(uo), "[%%\001\002\013\n]", function(uo)
            return string.format("%%%02X", string.byte(uo))
        end))
    end
    local function uo(wo)
        return (string.gsub(wo, "%%(%x%x)", function(wo)
            return string.char(tonumber(wo, 16))
        end))
    end
    local function wo(mo, ...)
        if type(mo) ~= "function" then
            return nil
        end
        local Eo, bo = pcall(mo, ...)
        if Eo then
            return bo
        end
    end
    local function mo()
        if type(isfolder) ~= "function" then
            return false
        elseif type(makefolder) ~= "function" then
            return false
        end
        if not (wo(isfolder, K.dir)) then
            wo(makefolder, K.dir)
        end
        return (wo(isfolder, K.dir) and true) or false
    end
    local function Eo(bo)
        if type(bo) ~= "string" then
            return nil
        end
        bo = string.gsub(bo, "[^%w%s%-_%.]", "")
        bo = string.match(bo, "^%s*(.-)%s*$") or ""
        if #bo == 0 then
            return nil
        elseif #bo > 32 then
            return nil
        end
        return bo
    end
    local function bo(Uo)
        return K.dir .. ("/" .. (Uo .. ".shc"))
    end
    K.hook = function(Uo, Wo, Bo, Jo, fo)
        if type(Wo) ~= "string" then
            return
        elseif Wo == "" then
            return
        end
        if not (K.pool[Wo]) then
            table.insert(K.order, Wo)
        end
        Uo = {kind = Bo, get = Jo, set = fo}
        K.pool[Wo] = Uo
        fo = J
        Jo = fo[#J]
        if Jo then
            Jo.h[#Jo.h + 1] = {Wo, Uo}
        end
    end
    K.unhook = function(Uo, Wo)
        if type(Wo) ~= "string" then
            return
        elseif not (K.pool[Wo]) then
            return
        end
        K.pool[Wo] = nil
        Uo = table.find(K.order, Wo)
        if Uo then
            table.remove(K.order, Uo)
        end
    end
    K.freeze = function(Uo)
        Uo = {}
        for Wo, Bo in next, K.order, nil do
            Wo = K.pool[Bo]
            if Wo then
                local Jo = wo(Wo.get)
                local Wo
                if typeof(Jo) == "Color3" then
                    Jo, Wo = (Q(Jo)), "c"
                else
                    if type(Jo) == "boolean" then
                        Jo, Wo = (Jo and "1") or "0", "b"
                    else
                        if type(Jo) == "number" then
                            Jo, Wo = tostring(Jo), "n"
                        else
                            Wo = if type(Jo) == "string" then "s" else Wo
                        end
                    end
                end
                if Wo then
                    Uo[#Uo + 1] = "f\001" .. (r(Bo) .. ("\001" .. (Wo .. ("\001" .. r(Jo)))))
                end
            end
        end
        for Wo, Bo in next, K.theme, nil do
            if typeof(Bo) == "Color3" then
                Uo[#Uo + 1] = "t\001" .. (r(Wo) .. ("\001c\001" .. Q(Bo)))
            end
        end
        return "SHC1" .. Po(yo(table.concat(Uo, "\002")))
    end
    K.thaw = function(r, r)
        if type(r) ~= "string" then
            return nil
        elseif string.sub(r, 1, 4) ~= "SHC1" then
            return nil
        end
        local Po, Uo, Wo = yo(_o(string.sub(r, 5))), {}, {}
        for r in string.gmatch(Po, "[^\002]+") do
            local yo, Po, _o, Bo = string.match(r, "^(%a)\001([^\001]*)\001(%a)\001(.*)$")
            if yo then
                Po, Bo = uo(Po), uo(Bo)
                Bo = if _o == "b" then Bo == "1" else if _o == "n" then tonumber(Bo) else Bo
                if Bo ~= nil then
                    if yo == "f" then
                        Uo[Po] = Bo
                    elseif yo == "t" then
                        Wo[Po] = Bo
                    end
                end
            end
        end
        return {flags = Uo, theme = Wo}
    end
    K.apply = function(r, yo)
        if type(yo) ~= "table" then
            return false
        end
        K.quiet = true
        if type(yo.theme) == "table" then
            for Po, _o in next, yo.theme, nil do
                r = Fo(_o)
                if r then
                    if not (K.pool["theme|" .. Po]) then
                        K:recolor(Po, r)
                    end
                end
            end
        end
        if type(yo.flags) == "table" then
            for Po, _o in next, K.order, nil do
                Po, r = K.pool[_o], yo.flags[_o]
                if Po then
                    if r ~= nil then
                        wo(Po.set, r)
                    end
                end
            end
        end
        K.quiet = false
        return true
    end
    K.roster = function(r)
        r = {}
        if type(listfiles) ~= "function" then
            return r
        elseif not (mo()) then
            return r
        end
        for yo, Po in next, wo(listfiles, K.dir) or {}, nil do
            yo = string.match(string.gsub(tostring(Po), "\\", "/"), "([^/]+)%.shc$")
            if yo then
                table.insert(r, yo)
            end
        end
        table.sort(r, function(yo, Po)
            return string.lower(yo) < string.lower(Po)
        end)
        return r
    end
    K.store = function(r, r)
        r = Eo(r)
        if r then
            if type(writefile) ~= "function" then
                return nil
            elseif not (mo()) then
                return nil
            end
        else
            return nil
        end
        local yo, Po = pcall(K.freeze, K)
        if yo then
            if type(Po) ~= "string" then
                return nil
            end
        else
            return nil
        end
        if not (pcall(writefile, bo(r), Po)) then
            return nil
        end
        return r
    end
    K.fetch = function(r, yo)
        yo = Eo(yo)
        if yo then
            if type(readfile) ~= "function" then
                return nil
            end
        else
            return nil
        end
        local Po, _o = pcall(readfile, bo(yo))
        if Po then
            if type(_o) ~= "string" then
                return nil
            end
        else
            return nil
        end
        r, Po = pcall(K.thaw, K, _o)
        if r then
            if not Po then
                return nil
            end
        else
            return nil
        end
        return (K:apply(Po) and yo) or nil
    end
    K.erase = function(r, yo)
        yo = Eo(yo)
        r = delfile or delete_file
        if yo then
            if type(r) ~= "function" then
                return nil
            end
        else
            return nil
        end
        if not (pcall(r, bo(yo))) then
            return nil
        end
        return yo
    end
    K.retitle = function(r, r, yo)
        r, yo = Eo(r), Eo(yo)
        if r then
            if yo then
                if type(readfile) ~= "function" then
                    return nil
                elseif type(writefile) ~= "function" then
                    return nil
                end
            else
                return nil
            end
        else
            return nil
        end
        if r == yo then
            return yo
        end
        local Po, _o = pcall(readfile, bo(r))
        if Po then
            if type(_o) ~= "string" then
                return nil
            end
        else
            return nil
        end
        if not (pcall(writefile, bo(yo), _o)) then
            return nil
        end
        K:erase(r)
        return yo
    end
    local r, yo = {}
    local function Po()
        local _o = K:roster()
        local uo = table.concat(_o, "\001")
        if uo == yo then
            return
        end
        yo = uo
        for uo, uo in next, r, nil do
            task.spawn(uo, _o)
        end
    end
    K.watch = function(_o, uo)
        _o = K:roster()
        yo = table.concat(_o, "\001")
        table.insert(r, uo)
        task.spawn(uo, _o)
    end
    task.spawn(function()
        while K.alive do
            task.wait(1.25)
            if #r > 0 then
                Po()
            end
        end
    end)
    K.shown = false
    local yo = {Click = "click", Bubble = "bubble", Hentai = "hentai1"}
    K.tonelist = {"Click", "Bubble", "Hentai"}
    K.tones = {}
    K.tone = "Click"
    K.sound = false
    local _o, uo = {"shitaroebet/", "shitarosnd/", "assets/", ""}, {}
    local function mo(bo)
        if (type(isfile) == "function") and (type(getcustomasset) == "function") then
            for Uo, Wo in next, _o, nil do
                Uo = {".mp3", ".wav", ".ogg"}
                for _o, Bo in next, Uo, nil do
                    _o = Wo .. (bo .. Bo)
                    if wo(isfile, _o) then
                        Bo = wo(getcustomasset, _o)
                        if type(Bo) == "string" then
                            if Bo ~= "" then
                                return Bo
                            end
                        end
                    end
                end
            end
        end
        local _o, Uo, Wo = next, Lo("")
        for Bo, Jo in _o, Uo, Wo do
            local _o, Uo = string.match(Jo, "^([^/]+)(%.[^%.]+)$")
            if _o == bo then
                if Uo == ".mp3" then
                    Bo = Co(Jo)
                    if Bo then
                        return Bo
                    end
                elseif Uo == ".wav" then
                    local _o = Co(Jo)
                    if _o then
                        return _o
                    end
                elseif Uo == ".ogg" then
                    local _o = Co(Jo)
                    if _o then
                        return _o
                    end
                end
            end
        end
    end
    local function _o(bo)
        if uo[bo] ~= nil then
            return uo[bo] or nil
        end
        local Uo = yo[bo]
        local Wo = (Uo and mo(Uo)) or nil
        uo[bo] = Wo or false
        return Wo
    end
    local uo, mo = {}, 0
    for bo = 1, 4, 1 do
        uo[bo] = a("Sound", {Name = B(), SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 0.34}, Xo)
    end
    local bo = {on = {1.08, 0.4}, off = {0.86, 0.34}, tab = {1, 0.32}, flip = {1.18, 0.22}, open = {0.8, 0.42}, close = {1.32, 0.3}, tap = {1.22, 0.26}}
    K.chime = function(Uo, Uo)
        if K.sound then
            if K.quiet then
                return
            end
        else
            return
        end
        local Wo, Bo = bo[Uo] or bo.tap, mo
        mo = (Bo % #uo) + 1
        Uo = uo[mo]
        Uo.PlaybackSpeed = Wo[1]
        Uo.Volume = Wo[2]
        Uo.TimePosition = 0
        pcall(Uo.Play, Uo)
    end
    local function mo(bo)
        for Uo, Uo in next, uo, nil do
            if Uo.SoundId ~= bo then
                Uo.SoundId = bo
            end
        end
    end
    K.settone = function(uo, bo)
        if not (yo[bo]) then
            return
        end
        K.tone = bo
        uo = K.tones[bo]
        if uo then
            mo(uo)
            return
        end
        task.spawn(function()
            local yo = _o(bo)
            if K.tone ~= bo then
                return
            end
            K.tones[bo] = yo or "rbxasset://sounds/electronicpingshort.wav"
            mo(K.tones[bo])
        end)
    end
    K.setsound = function(yo, yo)
        K.sound = (yo and true) or false
    end
    K.cursors = {}
    K.cursorlist = {}
    K.style = nil
    K.cursor = false
    if not d then
        A, e, v = next, Lo("cursors/")
        for Lo, Lo in A, e, v do
            V = string.match(Lo, "([^/]+)%.png$")
            if V then
                if not (K.cursors[V]) then
                    p = Co(Lo)
                    if p then
                        K.cursors[V] = p
                        table.insert(K.cursorlist, V)
                    end
                end
            end
        end
        c = {"shitaroebet/cursors", "cursors"}
        for v, v in next, c, nil do
            if (wo(isfolder, v) and (type(listfiles) == "function")) and (type(getcustomasset) == "function") then
                for e, c in next, wo(listfiles, v) or {}, nil do
                    e = string.match(string.gsub(tostring(c), "\\", "/"), "([^/]+)%.png$")
                    if e then
                        if not (K.cursors[e]) then
                            c = wo(getcustomasset, v .. ("/" .. (e .. ".png")))
                            if type(c) == "string" then
                                if c ~= "" then
                                    K.cursors[e] = c
                                    table.insert(K.cursorlist, e)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    table.sort(K.cursorlist, function(v, e)
        return string.lower(v) < string.lower(e)
    end)
    K.style = K.cursorlist[1]
    local v = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(64, 64), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Stretch, Visible = false, ZIndex = 2147483647}, Xo)
    pcall(function()
        v.ResampleMode = Enum.ResamplerMode.Pixelated
    end)
    local e, c
    local function Co()
        local Lo = C:GetMouseLocation()
        v.Position = UDim2.fromOffset(Lo.X, Lo.Y)
        if C.MouseIconEnabled then
            C.MouseIconEnabled = false
        end
    end
    local function Lo()
        local yo = K.cursors[K.style]
        local _o = ((K.cursor and K.shown) and not K.mobile) and (yo ~= nil)
        if _o == (e ~= nil) then
            if _o then
                v.Image = yo
            end
            return
        end
        if _o then
            c = C.MouseIconEnabled
            v.Image = yo
            Co()
            v.Visible = true
            e = L.RenderStepped:Connect(Co)
            return
        end
        e:Disconnect()
        e = nil
        v.Visible = false
        if c ~= nil then
            C.MouseIconEnabled = c
            c = nil
        end
    end
    K.setstyle = function(v, v)
        if not (K.cursors[v]) then
            return
        end
        K.style = v
        Lo()
    end
    K.setcursor = function(v, v)
        K.cursor = (v and true) or false
        Lo()
    end
    K.wake = function(v)
        Lo()
    end
    local v, e, c = K.theme
    local function Co(yo, _o)
        if c then
            local uo = c
            c = nil
            uo()
        end
        if e then
            e:Disconnect()
            e = nil
        end
        if not yo then
            K.capturing = false
            return
        end
        c = _o
        K.capturing = true
        e = C.InputBegan:Connect(function(e)
            if e.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            elseif e.KeyCode == Enum.KeyCode.Unknown then
                return
            end
            local _o = e.KeyCode
            c = nil
            Co(nil)
            yo(((_o ~= Enum.KeyCode.Escape) and _o) or nil)
        end)
    end
    K.hotkeys = true
    local e = {}
    local function c(yo)
        for _o = #e, 1, -1 do
            local uo = e[_o]
            if uo ~= yo then
                uo:setopen(false)
            end
        end
    end
    local function yo(_o, uo)
        local wo, mo = pcall(function()
            local bo, Uo = Enum.Font.GothamBold, table.pack(Vector2.new(9000000000, 9000000000))
            return z:GetTextSize(_o, uo, bo, unpackPacked(Uo))
        end)
        if wo then
            if mo then
                return math.ceil(mo.X)
            end
        end
        return math.ceil((#tostring(_o) * uo) * 0.6)
    end
    local _o = pcall(Instance.new, "UIShadow")
    local uo = t({Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 900}, Xo)
    a("UIListLayout", {FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Left, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3)}, uo)
    a("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, uo)
    uo.Visible = false
    N(uo, 1)
    h(uo)
    local function wo(mo, bo, Uo, Wo, Bo)
        local Jo = a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = v.panel, BackgroundTransparency = 0.16, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = bo, ZIndex = 2}, mo)
        R(Jo, 8)
        bo = a("UIStroke", {Color = v.line, Thickness = 1, Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round}, Jo)
        if Bo then
            if _o then
                a("UIShadow", {Color = v.bg, BlurRadius = UDim.new(0, Bo), Offset = UDim2.fromOffset(0, 2), Spread = UDim2.fromOffset(-2, -2), Transparency = 0.6, ZIndex = -1}, Jo)
            end
        end
        mo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = v.glow, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 2}, Jo)
        R(mo, 8)
        so(mo, 90, {NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.6, 0.82), NumberSequenceKeypoint.new(1, 0.9)})
        Bo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -14, 0, 1), BackgroundColor3 = v.glow, BackgroundTransparency = 0.7, BorderSizePixel = 0, ZIndex = 3}, Jo)
        so(Bo, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1)})
        local fo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3}, Jo)
        if Uo then
            a("UIPadding", {PaddingLeft = UDim.new(0, Uo), PaddingRight = UDim.new(0, Uo)}, fo)
        end
        if Wo then
            a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, Wo)}, fo)
        end
        return Jo, bo, mo, fo, Bo
    end
    local mo, bo, bo, bo = wo(uo, 0, 14, 8, 10)
    mo.Active = true
    a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(17, 17), BackgroundTransparency = 1, Image = u("keyboard"), ImageColor3 = v.dim, ImageTransparency = 0, LayoutOrder = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 4}, bo)
    a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = "hotkeys", TextColor3 = v.text, TextSize = 14, LayoutOrder = 2, ZIndex = 4}, bo)
    local bo = 53 + yo("hotkeys", 14)
    co(mo, uo, 0.12)
    local Uo, Wo, Bo, Jo = {}, {}, false
    local function fo()
        local Mo = bo
        for bo = 1, #Wo, 1 do
            local Go = Uo[Wo[bo]]
            Mo = if Go then if Go.span then if Go.span > Mo then Go.span else Mo else Mo else Mo
        end
        if Mo == Jo then
            return
        end
        if Jo == nil then
            Jo = Mo
            mo.Size = UDim2.fromOffset(Mo, 36)
            return
        end
        Jo = Mo
        O(mo, W, {Size = UDim2.fromOffset(Mo, 36)})
    end
    local function mo()
        table.sort(Wo, function(bo, Jo)
            local Mo, Go = Uo[bo], Uo[Jo]
            if Mo then
                if not (Go) then
                    return false
                end
            else
                return false
            end
            if Mo.tw ~= Go.tw then
                return Mo.tw < Go.tw
            end
            return Mo.name < Go.name
        end)
        for bo = 1, #Wo, 1 do
            local Jo = Uo[Wo[bo]]
            if Jo then
                Jo.row.LayoutOrder = bo
            end
        end
    end
    local function bo()
        local Jo = K.hotkeys and (#Wo > 0)
        if Jo == Bo then
            return
        end
        Bo = Jo
        fo()
        if Jo then
            uo.Visible = true
        end
        local Mo = Y(uo)
        local Go = (Jo and 0) or 1
        I(uo, (Jo and 0.3) or 0.22, (Jo and k) or S, function(Jo)
            N(uo, Mo + ((Go - Mo) * Jo))
            if Jo >= 1 then
                if not (Bo) then
                    uo.Visible = false
                end
            end
        end)
    end
    local function Bo(Jo, Mo)
        Mo = (Mo and true) or false
        if Jo.rail then
            if Jo.on == Mo then
                return
            end
        else
            return
        end
        Jo.on = Mo
        local Go, go = Jo.rail, {}
        go.BackgroundColor3 = (Mo and v.accent) or v.bg
        O(Go, W, go)
        O(Jo.bead, W, {Position = UDim2.new((Mo and 0.68) or 0.32, 0, 0.5, 0), BackgroundColor3 = (Mo and v.bg) or Color3.new(1, 1, 1), BackgroundTransparency = (Mo and 0) or 0.45})
    end
    local function Jo(Mo)
        local Go = 28 + Mo.tw
        Go = if Mo.worth then (Go + Mo.vw) + 10 else Go
        local go = math.max(24 + Mo.kw, 32)
        if Go == Mo.iw then
            if go == Mo.kwide then
                return
            end
        end
        Mo.iw = Go
        Mo.kwide = go
        Mo.span = (((Go + 5) + go) + ((Mo.tumb and 37) or 0)) + 4
        if Mo.born then
            local ao, Ho = Mo.info, {}
            Ho.Size = UDim2.fromOffset(Go, 32)
            O(ao, W, Ho)
            ao, Ho = Mo.cue, {}
            Ho.Size = UDim2.fromOffset(go, 32)
            O(ao, W, Ho)
            ao, Ho = Mo.row, {}
            Ho.Size = UDim2.fromOffset(Mo.span, 36)
            O(ao, W, Ho)
        else
            Mo.info.Size = UDim2.fromOffset(Go, 32)
            Mo.cue.Size = UDim2.fromOffset(go, 32)
            Mo.row.Size = UDim2.fromOffset(Mo.span, 36)
        end
    end
    local function Mo(Go)
        if Go.gone then
            return
        elseif Go.open then
            return
        end
        Go.open = true
        Go.row.Visible = true
        local go = Y(Go.row)
        I(Go.row, 0.28, k, function(ao)
            N(Go.row, go * (1 - ao))
        end)
    end
    local function Go(go, ao)
        if go.gone then
            return
        elseif go.open then
        elseif ao then
        else
            return
        end
        go.gone = (ao and true) or false
        go.open = false
        local ao = Y(go.row)
        I(go.row, 0.22, S, function(Ho)
            N(go.row, ao + ((1 - ao) * Ho))
            if Ho < 1 then
                return
            end
            if go.gone then
                if go.row then
                    if go.row.Parent then
                        go.row:Destroy()
                    end
                end
                return
            end
            go.row.Visible = false
        end)
    end
    local function go(ao, Ho)
        local to = Uo[ao]
        if to then
            to.name = Ho.name
            to.tw = yo(Ho.name, 14)
            to.kw = yo(Ho.key, 14)
            to.tag.Text = Ho.name
            to.keyl.Text = Ho.key
            if to.worth then
                to.worth.Text = Ho.worth or ""
                to.vw = yo(to.worth.Text, 14)
            end
            Jo(to)
            Bo(to, Ho.lit)
            mo()
            fo()
            Mo(to)
            return
        end
        local to = {}
        to.name = Ho.name
        to.tw = yo(Ho.name, 14)
        to.kw = yo(Ho.key, 14)
        to.vw = 0
        to.row = t({Name = B(), Size = UDim2.fromOffset(0, 36), BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, Visible = false, ZIndex = 2}, uo)
        a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5)}, to.row)
        a("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2)}, to.row)
        if Ho.art then
            to.tumb, to.tumbedge, to.tumbskin = wo(to.row, 1)
            to.tumb.Size = UDim2.fromOffset(32, 32)
            to.rail = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 13), BackgroundColor3 = v.bg, BorderSizePixel = 0, ZIndex = 4}, to.tumb)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, to.rail)
            to.bead = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.3, 0, 0.5, 0), Size = UDim2.fromOffset(9, 9), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 5}, to.rail)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, to.bead)
            if Ho.press then
                to.hit = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 6}, to.tumb)
                H(to.hit.MouseButton1Click, function()
                    Ho.press()
                end)
            end
        end
        local Yo
        to.info, to.infoedge, to.infoskin, Yo = wo(to.row, 2, 14, 10)
        to.tag = a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Ho.name, TextColor3 = v.text, TextSize = 14, TextTransparency = 0.05, LayoutOrder = 1, ZIndex = 4}, Yo)
        if Ho.worth then
            to.worth = a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Ho.worth, TextColor3 = v.dim, TextSize = 14, TextTransparency = 0.25, LayoutOrder = 2, ZIndex = 4}, Yo)
            to.vw = yo(Ho.worth, 14)
        end
        local Yo, No, Oo, ho = wo(to.row, 3, 12, 0)
        to.cue = Yo
        to.cueedge = No
        to.cueskin = Oo
        to.keyl = a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Ho.key, TextColor3 = v.accent, TextSize = 14, TextTransparency = 0.1, LayoutOrder = 1, ZIndex = 4}, ho)
        Uo[ao] = to
        table.insert(Wo, ao)
        Jo(to)
        Bo(to, Ho.lit)
        mo()
        bo()
        fo()
        to.born = true
        task.spawn(function()
            L.Heartbeat:Wait()
            if to.row.Parent then
                Mo(to)
            end
        end)
    end
    local function Jo(Mo)
        local ao = Uo[Mo]
        if not (ao) then
            return
        end
        Uo[Mo] = nil
        local Ho = table.find(Wo, Mo)
        if Ho then
            table.remove(Wo, Ho)
        end
        mo()
        bo()
        fo()
        Go(ao, true)
    end
    local function mo(Wo, Mo)
        local Go = Uo[Wo]
        if Go then
            Bo(Go, Mo)
        end
    end
    jo = function()
        return D(uo, 6)
    end
    K.sethotkeys = function(Uo, Uo)
        K.hotkeys = (Uo and true) or false
        bo()
    end
    K.hotkeyspot = function(bo, bo)
        if typeof(bo) == "UDim2" then
            uo.Position = bo
        end
    end
    fo()
    K.watermark = true
    local function bo(Uo)
        return string.format("%.4f,%d,%.4f,%d", Uo.X.Scale, math.floor(Uo.X.Offset + 0.5), Uo.Y.Scale, math.floor(Uo.Y.Offset + 0.5))
    end
    local function Uo(Wo)
        if type(Wo) ~= "string" then
            return nil
        end
        local Bo, fo, Mo, Go = string.match(Wo, "^(-?[%d%.]+),(-?%d+),(-?[%d%.]+),(-?%d+)$")
        if not (Bo) then
            return nil
        end
        return UDim2.new(tonumber(Bo), tonumber(fo), tonumber(Mo), tonumber(Go))
    end
    local Wo = t({Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 900}, Xo)
    a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8)}, Wo)
    a("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, Wo)
    Wo.Visible = false
    N(Wo, 1)
    h(Wo)
    local function Bo(fo, Mo, Go)
        local ao = a("Frame", {Name = B(), Active = true, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = v.panel, BackgroundTransparency = 0.16, BorderSizePixel = 0, LayoutOrder = fo, ZIndex = 2}, Wo)
        R(ao, 8)
        a("UIStroke", {Color = v.line, Thickness = 1, Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round}, ao)
        if _o then
            a("UIShadow", {Color = v.bg, BlurRadius = UDim.new(0, 10), Offset = UDim2.fromOffset(0, 2), Spread = UDim2.fromOffset(-2, -2), Transparency = 0.6, ZIndex = -1}, ao)
        end
        fo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = v.glow, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 2}, ao)
        R(fo, 8)
        so(fo, 90, {NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.6, 0.82), NumberSequenceKeypoint.new(1, 0.9)})
        so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -14, 0, 1), BackgroundColor3 = v.glow, BackgroundTransparency = 0.7, BorderSizePixel = 0, ZIndex = 3}, ao), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1)})
        fo = a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3}, ao)
        a("UIPadding", {PaddingLeft = UDim.new(0, Mo), PaddingRight = UDim.new(0, Mo)}, fo)
        a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, Go)}, fo)
        co(ao, Wo, 0.12)
        return ao, fo
    end
    A, V = Bo(1, 13, 8)
    a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Image = u("code"), ImageColor3 = v.dim, ImageTransparency = 0, LayoutOrder = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 4}, V)
    a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = "shitaro.lol", TextColor3 = v.text, TextSize = 14, TextTransparency = 0.05, LayoutOrder = 2, ZIndex = 4}, V)
    local A, A = Bo(2, 13, 8)
    local V = a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = v.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, Image = ((K.logo ~= "") and K.logo) or string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", T.UserId), ImageTransparency = 0.02, LayoutOrder = 10, ScaleType = Enum.ScaleType.Crop, ZIndex = 4}, A)
    a("UICorner", {CornerRadius = UDim.new(1, 0)}, V)
    a("UIStroke", {Color = v.line, Thickness = 1, Transparency = 0.35, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, V)
    local function Bo(fo, Mo, Go, ao)
        if not (ao) then
            local ao = a("Frame", {Name = B(), Size = UDim2.fromOffset(14, 16), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = fo, ZIndex = 4}, A)
            so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1, 16), BackgroundColor3 = v.glow, BackgroundTransparency = 0.62, BorderSizePixel = 0, ZIndex = 4}, ao), 90, {NumberSequenceKeypoint.new(0, 0.85), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.85)})
        end
        if Mo then
            a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1, Image = u(Mo), ImageColor3 = v.text, ImageTransparency = 0.25, LayoutOrder = fo + 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 4}, A)
        end
        return a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Go, TextColor3 = v.text, TextSize = 14, TextTransparency = 0.05, LayoutOrder = fo + 2, ZIndex = 4}, A)
    end
    local A = Bo(20, nil, T.Name, true)
    local fo = Bo(30, "layers", "0")
    local Mo = Bo(40, "wifi", "0ms")
    local Go, ao = Bo(50, "clock", "00:00"), next
    p = {[fo] = yo("999", 14), [Mo] = yo("999ms", 14), [Go] = yo("00:00", 14)}
    for Bo, Ho in ao, p, nil do
        Bo.AutomaticSize = Enum.AutomaticSize.None
        Bo.Size = UDim2.fromOffset(Ho, 20)
        Bo.TextXAlignment = Enum.TextXAlignment.Left
    end
    local p = jo
    jo = function()
        return (p and p()) or D(Wo, 6)
    end
    local p = false
    local function Bo()
        local ao = (K.watermark and true) or false
        if ao == p then
            return
        end
        p = ao
        if ao then
            Wo.Visible = true
        end
        local Ho = Y(Wo)
        local to = (ao and 0) or 1
        I(Wo, (ao and 0.3) or 0.22, (ao and k) or S, function(ao)
            N(Wo, Ho + ((to - Ho) * ao))
            if ao >= 1 then
                if not (p) then
                    Wo.Visible = false
                end
            end
        end)
    end
    local p
    pcall(function()
        p = cloneref(game:GetService("Stats"))
    end)
    local function ao()
        if not (p) then
            return 0
        end
        local Ho, to = pcall(function()
            local Yo = p.Network.ServerStatsItem["Data Ping"]
            return Yo:GetValue()
        end)
        if Ho then
            if type(to) ~= "number" then
                return 0
            end
        else
            return 0
        end
        return math.floor(to + 0.5)
    end
    local p, Ho = 0, 0
    H(L.RenderStepped, function(to)
        p += 1
        Ho += to
        if Ho < 0.5 then
            return
        end
        to = math.floor((p / Ho) + 0.5)
        p, Ho = 0, 0
        if not (Wo.Visible) then
            return
        end
        if A.Text ~= T.Name then
            A.Text = T.Name
        end
        fo.Text = tostring(to)
        Mo.Text = tostring(ao()) .. "ms"
        Go.Text = os.date("%H:%M")
    end)
    K:hook("menu|hotkeyspot", "string", function()
        return bo(uo.Position)
    end, function(A)
        local p = Uo(A)
        if p then
            uo.Position = p
        end
    end)
    K:hook("menu|markspot2", "string", function()
        return bo(Wo.Position)
    end, function(A)
        local p = Uo(A)
        if p then
            Wo.Position = p
        end
    end)
    K.setwatermark = function(A, A)
        K.watermark = (A and true) or false
        Bo()
    end
    K.watermarkspot = function(A, A)
        if typeof(A) == "UDim2" then
            Wo.Position = A
        end
    end
    Go.Text = os.date("%H:%M")
    Bo()
    K.opener = K.mobile
    local A = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(54, 54), BackgroundTransparency = 1, BorderSizePixel = 0, Image = K.logo, ImageColor3 = v.accent, ScaleType = Enum.ScaleType.Fit, Visible = K.opener, Active = true, ZIndex = 950}, Xo)
    co(A, A, 0.1)
    local p
    local uo = 0
    H(A.InputBegan, function(Wo)
        if (Wo.UserInputType == Enum.UserInputType.MouseButton1) or (Wo.UserInputType == Enum.UserInputType.Touch) then
            local Bo, fo, Mo = Wo.Position, os
            Mo, p = fo.clock(), Bo
            uo = Mo
        end
    end)
    H(A.InputEnded, function(Wo)
        if Wo.UserInputType ~= Enum.UserInputType.MouseButton1 then
            if Wo.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
        end
        local Bo = p
        p = nil
        if Bo then
            if Do > 0 then
                return
            end
        else
            return
        end
        if (Wo.Position - Bo).Magnitude > 8 then
            return
        elseif (os.clock() - uo) > 0.7 then
            return
        end
        for p, p in next, K.wins, nil do
            pcall(function()
                p:toggle()
            end)
        end
    end)
    K:hook("menu|openerspot", "string", function()
        return bo(A.Position)
    end, function(p)
        local uo = Uo(p)
        if uo then
            A.Position = uo
        end
    end)
    K.setopener = function(p, p)
        K.opener = (p and true) or false
        A.Visible = K.opener
    end
    K.openerspot = function(p, p)
        if typeof(p) == "UDim2" then
            A.Position = p
        end
    end
    K.openericon = function(p, p)
        A.Image = tostring(p)
    end
    local p, uo = {}, 0
    K.setmobile = function(Wo, Wo)
        Wo = (Wo and true) or false
        if K.mobile == Wo then
            return
        end
        K.mobile = Wo
        K.scale = (Wo and y()) or 1
        _ = K.scale
        for y in next, s, nil do
            if y.Parent then
                y.Scale = _
            else
                s[y] = nil
            end
        end
        c()
        K:setopener(Wo)
        for s, s in next, p, nil do
            s()
        end
        Lo()
    end
    local s = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 18, 0, 18), Size = UDim2.fromOffset(268, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 400}, Xo)
    h(s)
    local y, Wo = {}, 0
    local function Bo(fo)
        local Mo = 0
        for Go = 1, #y, 1 do
            local ao = y[Go]
            Go = ao.husk
            if Go then
                if Go.Parent then
                    local Ho = UDim2.fromOffset(0, Mo)
                    if ao == fo then
                        Go.Position = Ho
                    elseif ao.spot == nil then
                        Go.Position = Ho
                    elseif ao.spot ~= Mo then
                        O(Go, W, {Position = Ho})
                    end
                    ao.spot = Mo
                    Mo += (ao.tall or Go.Size.Y.Offset) + 8
                else
                end
            else
            end
        end
    end
    K.notices = true
    K.noticecap = 5
    K.setnotices = function(fo, fo)
        K.notices = (fo and true) or false
    end
    K.notify = function(fo, Mo)
        if K.alive then
            if not (K.notices) then
                return
            end
        else
            return
        end
        Mo = i(Mo, {title = "shitaro", text = "", icon = "info", life = 5, tone = nil})
        local Go, ao, Ho = K.theme, tostring(Mo.title or ""), tostring(Mo.text or "")
        local to, Yo = ((typeof(Mo.tone) == "Color3") and Mo.tone) or Go.accent, if Ho ~= "" then math.clamp(math.ceil(yo(Ho, 11) / 216), 1, 4) else 0
        fo = 27 + (((Yo > 0) and ((Yo * 12) + 3)) or 0)
        Wo += 1
        local No = t({Name = B(), Size = UDim2.fromOffset(268, fo), BackgroundColor3 = Go.panel, BackgroundTransparency = 0, BorderSizePixel = 0, GroupTransparency = 1, LayoutOrder = Wo, ZIndex = 400}, s)
        R(No, 7)
        a("UIStroke", {Color = Go.line, Thickness = 1, Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round}, No)
        if _o then
            a("UIShadow", {Color = Go.bg, BlurRadius = UDim.new(0, 14), Offset = UDim2.fromOffset(0, 3), Spread = UDim2.fromOffset(-2, -2), Transparency = 0.3, ZIndex = -1}, No)
        end
        local s = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Go.glow, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 400}, No)
        R(s, 7)
        so(s, 90, {NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.6, 0.82), NumberSequenceKeypoint.new(1, 0.9)})
        so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -14, 0, 1), BackgroundColor3 = Go.glow, BackgroundTransparency = 0.7, BorderSizePixel = 0, ZIndex = 402}, No), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1)})
        so(a("Frame", {Name = B(), Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = to, BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 402}, No), 90, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        a("ImageLabel", {Name = B(), Position = UDim2.fromOffset(11, 7), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(Mo.icon), ImageColor3 = to, ImageTransparency = 0.05, ScaleType = Enum.ScaleType.Fit, ZIndex = 402}, No)
        a("TextLabel", {Name = B(), Position = UDim2.fromOffset(31, 5), Size = UDim2.new(1, -46, 0, 17), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = ao, TextColor3 = Go.text, TextSize = 13, TextTransparency = 0.05, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 402}, No)
        if Yo > 0 then
            a("TextLabel", {Name = B(), Position = UDim2.fromOffset(31, 21), Size = UDim2.new(1, -42, 0, Yo * 12), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Ho, TextColor3 = Go.dim, TextSize = 11, TextTransparency = 0.15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 402}, No)
        end
        Go = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = to, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 403}, No)
        so(Go, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        Ho = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 404}, No)
        local function Wo(Yo, Oo)
            local ho = Y(No)
            local lo = (Yo and 0) or 1
            I(No, (Yo and 0.3) or 0.22, (Yo and k) or S, function(Yo)
                N(No, ho + ((lo - ho) * Yo))
                if Yo >= 1 then
                    if Oo then
                        Oo()
                    end
                end
            end)
        end
        local Yo = {husk = No, tall = fo, dead = false}
        Yo.close = function(Oo)
            if Yo.dead then
                return
            end
            Yo.dead = true
            Wo(false, function()
                local Oo = table.find(y, Yo)
                if Oo then
                    table.remove(y, Oo)
                end
                No:Destroy()
                Bo()
            end)
        end
        table.insert(y, Yo)
        Bo(Yo)
        ao, fo = math.max(K.noticecap, 1), 0
        for Bo = #y, 1, -1 do
            to = y[Bo]
            if to.dead then
            else
                fo += 1
                if fo > ao then
                    to:close()
                end
            end
        end
        H(Ho.MouseButton1Click, function()
            K:chime("tap")
            Yo:close()
        end)
        H(Ho.MouseEnter, function()
            O(s, W, {BackgroundTransparency = 0.65})
        end)
        H(Ho.MouseLeave, function()
            O(s, W, {BackgroundTransparency = 0.82})
        end)
        Wo(true)
        ao, to, Ho = math.max(tonumber(Mo.life) or 5, 0.4), TweenInfo.new, Enum.EasingStyle
        local s, y = to(ao, Ho.Linear), {}
        y.Size = UDim2.new(0, 0, 0, 2)
        O(Go, s, y)
        task.delay(ao, function()
            Yo:close()
        end)
        return Yo
    end
    local function s(y, Wo)
        if y.kind == "button" then
            return
        elseif type(y.item.set) ~= "function" then
            return
        end
        y.hold = true
        pcall(y.item.set, y.item, Wo, true)
        y.hold = false
    end
    local function y(Wo)
        return function(...)
            if Wo.hold then
                return
            end
            local Bo, fo = select("#", ...), {...}
            local Mo, Go, ao, Ho = fo[1], next, table.clone(Wo.pre)
            for to, to in Go, ao, Ho do
                local Yo, No = pcall(to, table.unpack(fo, 1, Bo))
                if Yo then
                    if No == false then
                        if Wo.last ~= nil then
                            s(Wo, Wo.last)
                        end
                        return
                    elseif No ~= nil then
                        if No ~= true then
                            fo[1] = No
                            Bo = math.max(Bo, 1)
                        else
                        end
                    else
                    end
                else
                    warn("[shitaroebet] " .. tostring(No))
                end
            end
            if fo[1] ~= Mo then
                s(Wo, fo[1])
            end
            Wo.last = fo[1]
            if Wo.cb then
                task.spawn(Wo.cb, table.unpack(fo, 1, Bo))
            end
            Ho, ao, Go = next, table.clone(Wo.post)
            for s, s in Ho, ao, Go do
                task.spawn(s, table.unpack(fo, 1, Bo))
            end
            Ho = K.spy
            if Ho then
                task.spawn(Ho, Wo, table.unpack(fo, 1, Bo))
            end
        end
    end
    local function s(Wo)
        if Wo then
            if Wo.dead then
                return
            end
        else
            return
        end
        Wo.dead = true
        for Bo = #Wo.kids, 1, -1 do
            s(Wo.kids[Bo])
        end
        local Bo = Wo.item
        pcall(function()
            if type(Bo.setopen) == "function" then
                Bo:setopen(false)
            end
        end)
        pcall(function()
            if Bo.pod then
                Bo.pod:setopen(false)
            end
        end)
        if Wo.kind == "keybind" then
            if Bo.live then
                pcall(Co, nil)
            end
        end
        if Bo.sprig then
            G(Bo.sprig)
        end
        local fo = Wo.sec.seek.rows
        for Mo = #fo, 1, -1 do
            if fo[Mo].row == Bo.row then
                table.remove(fo, Mo)
            end
        end
        fo = table.find(Wo.sec.els, Wo)
        if fo then
            table.remove(Wo.sec.els, fo)
        end
        fo = table.find(K.els, Wo)
        if fo then
            table.remove(K.els, fo)
        end
        if Wo.up then
            fo = table.find(Wo.up.kids, Wo)
            if fo then
                table.remove(Wo.up.kids, fo)
            end
        end
        G(Wo.bag)
    end
    K.window = function(Wo, Bo)
        Bo = i(Bo, {logo = K.logo, size = UDim2.fromOffset(528, 540), side = 153, radius = 9, bind = "Insert"})
        local fo = K.theme
        local Mo, Go, ao = Bo.radius, Bo.side, {}
        ao.size = Bo.size
        ao.open = true
        ao.list = {}
        ao.bind = ((typeof(Bo.bind) == "EnumItem") and Bo.bind) or Enum.KeyCode[Bo.bind]
        local Ho = a("Frame", {Name = B(), Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = Bo.size, BackgroundTransparency = 1, BorderSizePixel = 0}, Xo)
        h(Ho)
        local to, Yo = {}, {}
        local No = pcall(Instance.new, "UIShadow")
        if No then
            Wo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1}, Ho)
            R(Wo, Mo)
            local Oo, ho = next, {{UDim.new(0, 16), UDim2.fromOffset(2, 2), 0.2}, {UDim.new(0, 38), UDim2.fromOffset(12, 12), 0.45}}
            for lo, Zo in Oo, ho, nil do
                to[lo] = a("UIShadow", {Color = fo.bg, BlurRadius = Zo[1], Spread = Zo[2], Offset = UDim2.new(), Transparency = 1, ZIndex = -lo}, Wo)
                Yo[lo] = Zo[3]
            end
        else
            local Oo = {0.35, 0.55, 0.72}
            for ho, lo in next, Oo, nil do
                local Oo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, ho * 5, 1, ho * 5), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1}, Ho)
                R(Oo, Mo + (ho * 3))
                to[ho] = a("UIStroke", {Color = fo.bg, Thickness = 3, Transparency = 1}, Oo)
                Yo[ho] = lo
            end
        end
        local Oo = t({Name = B(), Active = true, Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.bg, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, ZIndex = 2}, Ho)
        R(Oo, Mo)
        Wo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 20}, Oo)
        R(Wo, Mo)
        a("UIStroke", {Color = fo.line, Transparency = 0.6}, Wo)
        local ho = {}
        if not (d) then
            for lo = 1, 3, 1 do
                Wo = vo({"assets/furynew_sheet_" .. (lo .. ".png"), "furynew_sheet_" .. (lo .. ".png"), "shitaroebet/furynew_sheet_" .. (lo .. ".png")})
                if Wo ~= "" then
                    table.insert(ho, Wo)
                end
            end
        end
        local lo
        local Zo = true
        ao.setfury = function(qo, qo)
            Zo = (qo and true) or false
            if lo then
                lo.Visible = Zo
                lo.ImageTransparency = (Zo and Y(Oo)) or 1
            end
        end
        if #ho == 3 then
            lo = a("ImageLabel", {Name = B(), Active = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0, math.floor(Go / 2), 0, 18), Size = UDim2.fromOffset(176, 176), BackgroundTransparency = 1, BorderSizePixel = 0, Image = ho[1], ImageTransparency = 1, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.new(256, 256), ScaleType = Enum.ScaleType.Fit, ZIndex = 24}, Ho)
            H(Oo:GetPropertyChangedSignal("GroupTransparency"), function()
                if Zo then
                    lo.ImageTransparency = Y(Oo)
                end
            end)
            task.spawn(function()
                pcall(game:GetService("ContentProvider").PreloadAsync, game:GetService("ContentProvider"), ho)
            end)
            local qo, oo = 0, 0
            H(L.RenderStepped, function(Vo)
                if Zo then
                    if Ho.Visible then
                        if lo.ImageTransparency >= 0.999 then
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
                oo += Vo
                Vo = math.floor(oo * 12)
                if Vo < 1 then
                    return
                end
                local Zo = oo
                oo = Zo - (Vo / 12)
                qo = (qo + Vo) % 35
                Zo, Vo = math.floor(qo / 12) + 1, qo % 12
                lo.Image = ho[Zo]
                lo.ImageRectOffset = Vector2.new((Vo % 4) * 256, math.floor(Vo / 4) * 256)
            end)
        else
        end
        local ho, lo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 0, Active = true}, Oo), a("Frame", {Name = B(), Position = UDim2.fromOffset(Go, 0), Size = UDim2.new(1, -Go, 1, 0), BackgroundColor3 = fo.bg, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 1}, Oo)
        R(lo, Mo)
        a("Frame", {Name = B(), Size = UDim2.new(0, Mo, 1, 0), BackgroundColor3 = fo.bg, BorderSizePixel = 0, ZIndex = 1}, lo)
        local Zo = Ko(lo, 13, 0.44, 0.11, 2)
        local Ko = a("Frame", {Name = B(), Position = UDim2.fromOffset(16, 16), Size = UDim2.new(1, -32, 1, -32), BackgroundTransparency = 1, ZIndex = 4}, lo)
        Wo = a("Frame", {Name = B(), Size = UDim2.new(0, Go, 1, 0), BackgroundColor3 = fo.side, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5}, Oo)
        R(Wo, Mo)
        a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, Mo, 1, 0), BackgroundColor3 = fo.side, BorderSizePixel = 0, ZIndex = 5}, Wo)
        Mo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, Go, 0.5, 0), Size = UDim2.new(0, 16, 1, 0), BackgroundTransparency = 1, ZIndex = 8}, Oo)
        so(a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.glow, BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 8}, Mo), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})
        so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = fo.line, BorderSizePixel = 0, ZIndex = 9}, Mo), 90, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.25), NumberSequenceKeypoint.new(0.88, 0.25), NumberSequenceKeypoint.new(1, 1)})
        local qo = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(117, 117), BackgroundTransparency = 1, BorderSizePixel = 0, Image = Bo.logo, ImageColor3 = fo.accent, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, Wo)
        so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 140), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = fo.line, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 7}, Wo), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1)})
        local Bo = a("ScrollingFrame", {Name = B(), Active = false, Position = UDim2.fromOffset(6, 154), Size = UDim2.new(1, -12, 1, -222), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), ZIndex = 7}, Wo)
        local oo = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3)}, Bo)
        H(oo:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            Bo.CanvasSize = UDim2.fromOffset(0, q(oo).Y + 2)
        end)
        so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -60), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = fo.line, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 7}, Wo), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1)})
        Go = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(1, -12, 0, 44), BackgroundColor3 = fo.head, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 7}, Wo)
        R(Go, 8)
        a("UIStroke", {Color = fo.line, Transparency = 0.72}, Go)
        local oo = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = fo.panel, BorderSizePixel = 0, Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", T.UserId), ScaleType = Enum.ScaleType.Crop, ZIndex = 8}, Go)
        a("UICorner", {CornerRadius = UDim.new(1, 0)}, oo)
        a("UIStroke", {Color = fo.line, Transparency = 0.45}, oo)
        local oo = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(45, 6), Size = UDim2.new(1, -51, 0, 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = T.DisplayName, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, Go)
        a("TextLabel", {Name = B(), Position = UDim2.fromOffset(45, 22), Size = UDim2.new(1, -51, 0, 13), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "@" .. T.Name, TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.3, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, Go)
        H(T:GetPropertyChangedSignal("DisplayName"), function()
            oo.Text = T.DisplayName
        end)
        local Go, oo = 0
        local function Vo(po, io, ko)
            local So = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(10, 40), Size = UDim2.new(1, -20, 0, 98), BackgroundColor3 = Color3.fromHSV(0, 1, 1), BorderSizePixel = 0, ZIndex = 6}, po)
            R(So, 6)
            local Io = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 30}, So)
            R(Io, 6)
            a("UIGradient", {Color = ColorSequence.new(Color3.new(1, 1, 1)), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, Io)
            Io = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BorderSizePixel = 0, ZIndex = 30}, So)
            R(Io, 6)
            a("UIGradient", {Color = ColorSequence.new(Color3.new()), Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})}, Io)
            a("UIStroke", {Color = fo.panel, Thickness = 1.5}, So)
            local Ro = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(9, 9), BackgroundColor3 = fo.accent, BorderSizePixel = 0, ZIndex = 31}, So)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, Ro)
            a("UIStroke", {Color = fo.bg, Transparency = 0.25}, Ro)
            local Qo = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(10, 146), Size = UDim2.new(1, -20, 0, 10), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 6}, po)
            R(Qo, 5)
            a("UIStroke", {Color = fo.panel, Thickness = 1.5}, Qo)
            Io = {}
            for Fw = 0, 6, 1 do
                table.insert(Io, ColorSequenceKeypoint.new(Fw / 6, Color3.fromHSV(Fw / 6, 1, 1)))
            end
            a("UIGradient", {Color = ColorSequence.new(Io)}, Qo)
            local Io = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(4, 16), BackgroundColor3 = fo.accent, BorderSizePixel = 0, ZIndex = 31}, Qo)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, Io)
            a("UIStroke", {Color = fo.bg, Transparency = 0.25}, Io)
            local Fw = a("TextBox", {Name = B(), Position = UDim2.fromOffset(10, 164), Size = UDim2.new(1, -66, 0, 22), BackgroundColor3 = fo.head, BorderSizePixel = 0, ClearTextOnFocus = false, Font = Enum.Font.GothamBold, Text = Q(io.color), TextColor3 = fo.text, TextSize = 13, ZIndex = 6}, po)
            R(Fw, 5)
            local sw = {h = 0, s = 1, v = 1}
            sw.h, sw.s, sw.v = Color3.toHSV(io.color)
            local function zw(Cw, Lw)
                local vw, Dw, Tw = Color3.fromHSV(sw.h, sw.s, sw.v), UDim2.fromScale(sw.s, 1 - sw.v), UDim2.new(sw.h, 0, 0.5, 0)
                if Lw then
                    Ro.Position = Dw
                    Io.Position = Tw
                    Ro.BackgroundColor3 = vw
                    So.BackgroundColor3 = Color3.fromHSV(sw.h, 1, 1)
                    if io.chip then
                        io.chip.BackgroundColor3 = vw
                    end
                else
                    O(Ro, b, {Position = Dw, BackgroundColor3 = vw})
                    O(Io, b, {Position = Tw})
                    O(So, b, {BackgroundColor3 = Color3.fromHSV(sw.h, 1, 1)})
                    if io.chip then
                        O(io.chip, b, {BackgroundColor3 = vw})
                    end
                end
                if not (Fw:IsFocused()) then
                    Fw.Text = Q(vw)
                end
                io.apply(vw, Cw)
            end
            local io = (function()
                local Io = po.Parent
                while Io and (Io ~= Xo) do
                    if Io:IsA("ScrollingFrame") then
                        return Io
                    end
                    Io = Io.Parent
                end
            end)()
            local function po(Io, Ro)
                H(Io.InputBegan, function(Cw)
                    if Cw.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        if Cw.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
                    end
                    if sw.hold then
                        return
                    end
                    sw.hold = true
                    To(1)
                    if io then
                        io.ScrollingEnabled = false
                    end
                    while sw.hold and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (Cw.UserInputState ~= Enum.UserInputState.End)) do
                        Ro()
                        zw(true)
                        task.wait()
                    end
                    sw.hold = false
                    if io then
                        io.ScrollingEnabled = true
                    end
                    To(-1)
                end)
                H(Io.InputEnded, function(io)
                    if io.UserInputType == Enum.UserInputType.MouseButton1 then
                        sw.hold = false
                    elseif io.UserInputType == Enum.UserInputType.Touch then
                        sw.hold = false
                    end
                end)
            end
            po(So, function()
                local io, Io = So.AbsolutePosition, So.AbsoluteSize
                sw.s = math.clamp((n.X - io.X) / Io.X, 0, 1)
                sw.v = 1 - math.clamp((n.Y - io.Y) / Io.Y, 0, 1)
            end)
            po(Qo, function()
                local po, io = Qo.AbsolutePosition, Qo.AbsoluteSize
                sw.h = math.clamp((n.X - po.X) / io.X, 0, 1)
            end)
            H(C.InputEnded, function(po)
                if po.UserInputType == Enum.UserInputType.MouseButton1 then
                    sw.hold = false
                elseif po.UserInputType == Enum.UserInputType.Touch then
                    sw.hold = false
                end
            end)
            H(Fw.FocusLost, function()
                local po = Fo(Fw.Text)
                if po then
                    sw.h, sw.s, sw.v = Color3.toHSV(po)
                end
                zw(true)
            end)
            ko.pull = function(po)
                sw.h, sw.s, sw.v = Color3.toHSV(po)
                zw(true)
            end
            zw(false, true)
        end
        local function po(io, ko)
            local So, Io, Ro = {}, {}, {}
            local Qo = ko or "root"
            for ko = 1, 2, 1 do
                local Fw = a("ScrollingFrame", {Name = B(), Position = UDim2.new(0.5 * (ko - 1), ((ko == 1) and 0) or 4, 0, 34), Size = UDim2.new(0.5, -4, 1, -34), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ZIndex = 5}, io)
                local sw = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 9)}, Fw)
                H(sw:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                    Fw.CanvasSize = UDim2.fromOffset(0, q(sw).Y + 4)
                end)
                So[ko] = {frame = Fw, slots = {}, n = 0}
            end
            local function ko(Fw)
                if (Fw == "full") or (Fw == 3) then
                    if not (So[3]) then
                        f(function()
                            local f = a("ScrollingFrame", {Name = B(), Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 1, -34), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ZIndex = 5}, io)
                            local sw = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 9)}, f)
                            H(sw:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                                f.CanvasSize = UDim2.fromOffset(0, q(sw).Y + 4)
                            end)
                            So[3] = {frame = f, slots = {}, n = 0}
                            So[1].frame.Visible = false
                            So[2].frame.Visible = false
                        end)
                    end
                    return So[3]
                end
                return So[(((Fw == "right") or (Fw == 2)) and 2) or 1]
            end
            local f = a("Frame", {Name = B(), Position = UDim2.fromOffset(-16, -16), Size = UDim2.new(1, 32, 0, 42), BackgroundColor3 = fo.bg, BorderSizePixel = 0, ZIndex = 6}, io)
            local Fw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, ZIndex = 6}, f)
            so(a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.glow, BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 6}, Fw), 90, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})
            so(a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.line, BorderSizePixel = 0, ZIndex = 7}, Fw), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.25), NumberSequenceKeypoint.new(0.88, 0.25), NumberSequenceKeypoint.new(1, 1)})
            local sw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(17, 3), Size = UDim2.new(1, -110, 1, -8), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 14, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, f)
            local zw = a("TextBox", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -44, 0.5, -1), Size = UDim2.new(0, 0, 0, 27), BackgroundColor3 = fo.head, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = fo.dim, PlaceholderText = "search", Text = "", TextColor3 = fo.text, TextSize = 14, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Visible = false, ZIndex = 7}, f)
            R(zw, 8)
            a("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, zw)
            local Cw = a("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = fo.line, Transparency = 0.55}, zw)
            local Lw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 6, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, zw)
            so(Lw, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
            local vw = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -17, 0.5, 2), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u("search"), ImageColor3 = fo.dim, ImageTransparency = 0.2, ScaleType = Enum.ScaleType.Fit, ZIndex = 8}, f)
            R(vw, 6)
            local function f(Dw)
                local Tw, nw = string.match(string.lower(Dw or ""), "^%s*(.-)%s*$") or "", 0
                for Dw, xw in next, Io, nil do
                    local jw, Aw, ew = (Tw == "") or (string.find(string.lower(xw.name), Tw, 1, true) ~= nil), false, false
                    for dw, cw in next, xw.rows, nil do
                        Dw = (Tw ~= "") and (string.find(string.lower(cw.name), Tw, 1, true) ~= nil)
                        dw = jw or Dw
                        if cw.row.Visible ~= dw then
                            cw.row.Visible = dw
                            Aw = true
                        else
                        end
                        ew, nw = ew or dw, if Dw then nw + 1 else nw
                    end
                    if xw.gate then
                        xw.gate(((Tw ~= "") and ew) or nil)
                    end
                    if Aw then
                        if xw.fit then
                            xw.fit()
                        end
                    end
                    nw = if jw then if Tw ~= "" then nw + 1 else nw else nw
                    xw.slot.show(jw or ew)
                end
                return nw
            end
            local Dw, Tw = false, 0
            local function nw(xw)
                if Dw == xw then
                    return
                end
                Dw = xw
                if xw then
                    zw.Visible = true
                    vw.Image = u("x")
                    O(zw, W, {Size = UDim2.new(0.66, -44, 0, 27), TextTransparency = 0})
                    O(Cw, W, {Transparency = 0.35})
                    O(Lw, W, {BackgroundTransparency = 0.35})
                    O(vw, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.45})
                    task.delay(0.12, function()
                        if Dw then
                            zw:CaptureFocus()
                        end
                    end)
                else
                    Tw = os.clock()
                    vw.Image = u("search")
                    zw:ReleaseFocus()
                    if zw.Text ~= "" then
                        zw.Text = ""
                    end
                    O(zw, W, {Size = UDim2.new(0, 0, 0, 27), TextTransparency = 1})
                    O(Cw, W, {Transparency = 0.55})
                    O(Lw, W, {BackgroundTransparency = 1})
                    O(vw, W, {ImageTransparency = 0.2, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                    task.delay(0.28, function()
                        if not (Dw) then
                            zw.Visible = false
                        end
                    end)
                end
            end
            H(vw.MouseButton1Click, function()
                if not (Dw) then
                    if (os.clock() - Tw) < 0.25 then
                        return
                    end
                end
                nw(not Dw)
            end)
            H(vw.MouseEnter, function()
                O(vw, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.45})
            end)
            H(vw.MouseLeave, function()
                if not (Dw) then
                    O(vw, W, {ImageTransparency = 0.2, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                end
            end)
            H(zw:GetPropertyChangedSignal("Text"), function()
                local Cw, Lw = f(zw.Text), string.match(zw.Text, "%S") ~= nil
                sw.Text = (Lw and (Cw .. (((Cw == 1) and " result") or " results"))) or ""
                O(sw, W, {TextTransparency = (Lw and 0.2) or 1})
            end)
            H(zw.FocusLost, function()
                if not (string.match(zw.Text, "%S")) then
                    nw(false)
                end
            end)
            local f = {}
            local function sw(zw, Cw)
                zw.n = zw.n + 1
                local Lw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, Cw or 0), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = zw.n, ZIndex = 5}, zw.frame)
                local vw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, Cw or 0), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5}, Lw)
                local Dw = a("Frame", {Name = B(), Size = (Cw and UDim2.new(1, 0, 0, Cw)) or UDim2.new(1, 0, 0, 0), AutomaticSize = (if Cw then not Cw else Enum.AutomaticSize.Y) or Enum.AutomaticSize.None, BackgroundColor3 = fo.panel, BorderSizePixel = 0, ZIndex = 5}, vw)
                R(Dw, 7)
                a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, Dw)
                if No then
                    a("UIShadow", {Color = fo.bg, BlurRadius = UDim.new(0, 12), Offset = UDim2.fromOffset(0, 3), Spread = UDim2.fromOffset(-2, -2), Transparency = 0.45, ZIndex = -1}, Dw)
                end
                local Tw = {frame = Lw, curtain = vw, panel = Dw, live = true}
                Tw.show = function(nw)
                    local xw = (nw and true) or false
                    if Tw.live == xw then
                        return
                    end
                    Tw.live = xw
                    if xw then
                        Lw.Visible = true
                    end
                    I(vw, 0.26, (xw and k) or S, function(nw)
                        local jw, Aw = Z(Dw).Y, (xw and nw) or (1 - nw)
                        local ew = math.floor((jw * Aw) + 0.5)
                        Lw.Size = UDim2.new(1, 0, 0, ew)
                        vw.Size = UDim2.new(1, 0, 0, ew)
                        Dw.Position = UDim2.fromOffset(0, -math.floor((math.min(18, jw) * (1 - Aw)) + 0.5))
                        if nw >= 1 then
                            Dw.Position = UDim2.new()
                            Lw.Visible = xw
                            if xw then
                                Lw.Size = UDim2.new(1, 0, 0, jw)
                                vw.Size = UDim2.new(1, 0, 0, jw)
                            end
                        end
                    end)
                end
                table.insert(zw.slots, Tw)
                Cw = J
                local nw = Cw[#J]
                if nw then
                    nw.s[#nw.s + 1] = {col = zw, rec = Tw, cards = Io}
                end
                H(Dw:GetPropertyChangedSignal("AbsoluteSize"), function()
                    local zw = Z(Dw).Y
                    if not (Tw.live) then
                        return
                    end
                    Lw.Size = UDim2.new(1, 0, 0, zw)
                    if not (o[vw]) then
                        vw.Size = UDim2.new(1, 0, 0, zw)
                    end
                end)
                return Dw, Tw
            end
            f.reveal = function()
                for zw = #Ro, 1, -1 do
                    local Cw = Ro[zw]
                    if Cw.Parent then
                        local Lw = Cw.Text
                        Cw.Text = ""
                        Cw.Text = Lw
                    else
                        table.remove(Ro, zw)
                    end
                end
                for zw, Cw in next, So, nil do
                    for Lw, vw in next, Cw.slots, nil do
                        local Cw = Z(vw.panel).Y
                        if vw.live and (Cw > 0) then
                            local Dw = math.min(20, Cw)
                            vw.curtain.Size = UDim2.new(1, 0, 0, 0)
                            vw.panel.Position = UDim2.fromOffset(0, -Dw)
                            I(vw.curtain, 0.4, k, function(Cw)
                                vw.curtain.Size = UDim2.new(1, 0, 0, math.floor((Z(vw.panel).Y * Cw) + 0.5))
                                vw.panel.Position = UDim2.fromOffset(0, -math.floor((Dw * (1 - Cw)) + 0.5))
                            end, ((Lw - 1) * 0.075) + ((zw - 1) * 0.04))
                        end
                    end
                end
            end
            f.settle = function()
                for zw, zw in next, So, nil do
                    for Cw, Lw in next, zw.slots, nil do
                        if Lw.live then
                            Cw = o[Lw.curtain]
                            if Cw then
                                Cw:Disconnect()
                                o[Lw.curtain] = nil
                            end
                            Lw.panel.Position = UDim2.new()
                            Lw.curtain.Size = UDim2.new(1, 0, 0, Z(Lw.panel).Y)
                        end
                    end
                end
            end
            local function o(zw, Cw, Lw, vw, Dw)
                local Tw, nw = {on = false, live = false, key = nil, mode = "toggle", value = 0, w = 198, h = 0}, J
                local xw = nw[#J]
                local J = Dw.value
                if xw then
                    xw.d[#xw.d + 1] = Tw
                end
                if J then
                    Tw.value = (tonumber(J.default) or J.min) or 0
                end
                local jw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, Visible = false, ZIndex = 33}, Oo)
                local Aw = (No and a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 34}, Oo)) or nil
                local ew = (Aw and a("UIShadow", {Color = fo.bg, BlurRadius = UDim.new(0, 16), Offset = UDim2.fromOffset(0, 5), Spread = UDim2.fromOffset(-3, -3), Transparency = 1, ZIndex = -1}, Aw)) or nil
                if Aw then
                    R(Aw, 8)
                end
                local dw = t({Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, Visible = false, ZIndex = 35}, Oo)
                R(dw, 8)
                a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, dw)
                a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 1}, dw)
                nw = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 44}, dw)
                R(nw, 8)
                a("UIStroke", {Color = fo.line, Transparency = 0.6}, nw)
                nw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 36}, dw)
                R(nw, 8)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 36}, nw)
                local cw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -20, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 37}, nw)
                a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 7)}, cw)
                a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u("keyboard"), ImageColor3 = fo.accent, ImageTransparency = 0.12, LayoutOrder = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 38}, cw)
                a("TextLabel", {Name = B(), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = Cw, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, ZIndex = 38}, cw)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 31), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.line, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 37}, dw), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.18, 0.15), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.82, 0.15), NumberSequenceKeypoint.new(1, 1)})
                local rw = a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 36}, dw)
                a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4)}, rw)
                a("UIPadding", {PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7)}, rw)
                local Kw = 0
                local function Xw(yw)
                    Kw += 1
                    local Pw = {Name = B(), Size = UDim2.new(1, 0, 0, yw), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = Kw, ZIndex = 36}
                    return a("Frame", Pw, rw)
                end
                local function Kw(yw, Pw, _w, uw)
                    return a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, _w), Size = UDim2.new(uw or 0.4, -8, 0, 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = Pw, TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.4, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 37}, yw)
                end
                local yw = Xw(22)
                Kw(yw, "bind", 4)
                local Pw = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ZIndex = 38}, yw)
                R(Pw, 5)
                local _w = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Image = u("trash-2"), ImageColor3 = fo.dim, ImageTransparency = 0.65, ScaleType = Enum.ScaleType.Fit, ZIndex = 39}, Pw)
                local uw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -28, 0.5, 0), Size = UDim2.new(0.6, -33, 0, 21), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 37}, yw)
                R(uw, 6)
                local ww = a("UIStroke", {Color = fo.line, Transparency = 0.62}, uw)
                local mw = a("TextLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "None", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.1, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 38}, uw)
                local Ew = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 39}, uw)
                so(Ew, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
                nw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 40}, uw)
                local bw, Uw, Ww, Bw, Jw, fw, Mw
                if J then
                    cw = Xw(34)
                    Kw(cw, "value", 1)
                    Ww = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -5, 0, 1), Size = UDim2.fromOffset(70, 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.15, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 37}, cw)
                    bw = a("Frame", {Name = B(), Position = UDim2.fromOffset(5, 23), Size = UDim2.new(1, -10, 0, 6), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 37}, cw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, bw)
                    Uw = a("Frame", {Name = B(), Size = UDim2.new(0, 6, 1, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 38}, bw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, Uw)
                    Bw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 39}, cw)
                    Jw, fw, Mw = bw, Uw, Ww
                else
                    Jw, fw, Mw = bw, Uw, Ww
                end
                local bw, Uw, Ww = {}
                if Dw.mode then
                    cw = Xw(24)
                    local Gw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, 22), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 37}, cw)
                    R(Gw, 6)
                    a("UIStroke", {Color = fo.line, Transparency = 0.62}, Gw)
                    Uw = a("Frame", {Name = B(), Position = UDim2.new(0, 2, 0, 2), Size = UDim2.new(0.5, -3, 1, -4), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 38}, Gw)
                    R(Uw, 5)
                    so(Uw, 90, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.55)})
                    a("UIStroke", {Color = fo.accent, Transparency = 0.72}, Uw)
                    local gw = {"toggle", "hold"}
                    for aw, Hw in next, gw, nil do
                        local gw = {name = Hw, warm = false, slot = aw, btn = a("ImageButton", {Name = B(), Position = UDim2.new(0.5 * (aw - 1), 0, 0, 0), Size = UDim2.new(0.5, 0, 1, 0), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 40}, Gw)}
                        gw.lbl = a("TextLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = Hw, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.45, ZIndex = 39}, gw.btn)
                        bw[aw] = gw
                    end
                    Ww = Uw
                else
                    Ww = Uw
                end
                local Uw = (J and math.max(tonumber(J.step) or 1, 0)) or 0
                local Gw, gw = (J and J.dec) or 0, false
                local function aw(Hw)
                    if Gw > 0 then
                        return string.format("%." .. (Gw .. "f"), Hw) .. (J.suffix or "")
                    end
                    return string.format("%d", math.floor(Hw + 0.5)) .. (J.suffix or "")
                end
                local function Hw(tw)
                    tw = math.clamp(tw, J.min, J.max)
                    tw = if Uw > 0 then J.min + (math.floor(((tw - J.min) / Uw) + 0.5) * Uw) else tw
                    tw = if Gw > 0 then tonumber(string.format("%." .. (Gw .. "f"), tw)) or tw else tw
                    return math.clamp(tw, J.min, J.max)
                end
                local function Uw()
                    if not (J) then
                        return
                    end
                    local Gw = J.max - J.min
                    local tw = ((Gw > 0) and ((Tw.value - J.min) / Gw)) or 0
                    Mw.Text = aw(Tw.value)
                    local Mw, Gw = (gw and U) or b, {}
                    Gw.Size = UDim2.new(tw, math.floor((6 * (1 - tw)) + 0.5), 1, 0)
                    O(fw, Mw, Gw)
                end
                local function fw()
                    for Mw = 1, #bw, 1 do
                        local Gw = bw[Mw]
                        Mw = Tw.mode == Gw.name
                        O(Gw.lbl, b, {TextTransparency = (Mw and 0) or ((Gw.warm and 0.2) or 0.45), TextColor3 = (Mw and fo.text) or fo.dim})
                        if Mw then
                            if Ww then
                                O(Ww, W, {Position = UDim2.new(0.5 * (Gw.slot - 1), 2, 0, 2)})
                            end
                        end
                    end
                end
                local function Ww()
                    mw.Text = (Tw.hunting and "...") or E(Tw.key)
                    O(uw, W, {BackgroundTransparency = (Tw.hunting and 0) or 0.12})
                    O(ww, W, {Transparency = (Tw.hunting and 0.22) or 0.62})
                    O(Ew, W, {BackgroundTransparency = (Tw.hunting and 0.25) or 1})
                    O(mw, W, {TextTransparency = (Tw.key and 0.05) or 0.35, TextColor3 = (Tw.hunting and fo.accent) or ((Tw.key and fo.text) or fo.dim)})
                    O(_w, W, {ImageTransparency = (Tw.key and 0.25) or 0.7})
                end
                local function uw()
                    if not (Tw.key) then
                        Jo(Dw.id)
                        return
                    end
                    go(Dw.id, {name = Cw, key = E(Tw.key), art = Dw.art, press = Dw.press, worth = (Dw.show and Dw.show()) or nil, lit = (Dw.state and Dw.state()) or false})
                end
                local function go()
                    return 34 + math.max(math.floor(Z(rw).Y + 0.5), 24)
                end
                local function ww()
                    local mw, Ew, Mw, Gw, aw, tw = l(Oo), Z(Oo), l(Lw), Z(Lw), l(zw), Z(zw)
                    local Yw, Nw = ((Mw.X - mw.X) + Gw.X) + 8, ((Mw.X - mw.X) - Tw.w) - 8
                    Mw, Gw = if (Yw + Tw.w) > (Ew.X - 8) then ((Nw >= 8) and Nw) or math.max(8, (Ew.X - 8) - Tw.w) else Yw, math.clamp(((aw.Y - mw.Y) + (tw.Y * 0.5)) - (Tw.h * 0.5), 8, math.max(8, (Ew.Y - Tw.h) - 8))
                    dw.Position = UDim2.fromOffset(math.floor(Mw + 0.5), math.floor(Gw + 0.5))
                    if Aw then
                        Aw.Position = dw.Position
                    end
                end
                local function mw()
                    Tw.h = go()
                    dw.Size = UDim2.fromOffset(Tw.w, Tw.h)
                    if Aw then
                        Aw.Size = dw.Size
                    end
                end
                local function go()
                    local Ew = Y(dw)
                    local Mw = (Tw.on and 0) or 1
                    I(dw, (Tw.on and 0.34) or 0.26, (Tw.on and k) or S, function(Gw)
                        local aw = Ew + ((Mw - Ew) * Gw)
                        N(dw, aw)
                        if Aw then
                            Aw.BackgroundTransparency = aw
                            ew.Transparency = 0.35 + (0.65 * aw)
                        end
                        if Gw >= 1 then
                            dw.Visible = Tw.on
                            if Aw then
                                Aw.Visible = Tw.on
                            end
                        end
                    end)
                end
                local ew
                local function Ew()
                    if ew then
                        ew:Disconnect()
                        ew = nil
                    end
                end
                local function Mw()
                    Tw:setopen(false)
                end
                local function Gw()
                    if Do > 0 then
                        ww()
                        return
                    end
                    local aw = ao.open
                    if (if aw then not io.Visible else not aw) or not zw.Visible then
                        Tw:setopen(false)
                        return
                    end
                    local tw, Yw, Nw, Ow, hw, lw = Lw.AbsolutePosition, Lw.AbsoluteSize, vw.AbsolutePosition, vw.AbsoluteSize, zw.AbsolutePosition, zw.AbsoluteSize
                    aw = hw.Y + (lw.Y * 0.5)
                    if (((aw < tw.Y) or (aw > (tw.Y + Yw.Y))) or (aw < Nw.Y)) or (aw > (Nw.Y + Ow.Y)) then
                        Tw:setopen(false)
                        return
                    end
                    ww()
                end
                Tw.setopen = function(zw, zw)
                    zw = (zw and true) or false
                    if Tw.on == zw then
                        return
                    end
                    Tw.on = zw
                    if zw then
                        eo()
                        c(Tw)
                        mw()
                        jw.Visible = true
                        dw.Visible = true
                        if Aw then
                            Aw.Visible = true
                        end
                        ww()
                        no, xo = Mw, dw
                        Ew()
                        ew = L.RenderStepped:Connect(Gw)
                    else
                        Ew()
                        jw.Visible = false
                        if Tw.hunting then
                            Tw.hunting = false
                            Co(nil)
                            Ww()
                        end
                        if no == Mw then
                            no, xo = nil, nil
                        end
                    end
                    go()
                end
                local go = 0
                Tw.flip = function(zw)
                    zw = os.clock()
                    if (zw - go) < 0.2 then
                        return false
                    end
                    go = zw
                    if Tw.on then
                        if D(dw, 2) then
                            return false
                        elseif Aw then
                            if D(Aw, 2) then
                                return false
                            end
                        end
                    end
                    Tw:setopen(not Tw.on)
                    return true
                end
                local function zw()
                    if jo() then
                        return
                    end
                    go = os.clock()
                    Tw:setopen(false)
                end
                H(jw.MouseButton1Click, zw)
                H(jw.MouseButton2Click, zw)
                Tw.setkey = function(go, Lw)
                    go = if type(Lw) == "string" then select(2, pcall(function()
                        return Enum.KeyCode[Lw]
                    end)) else Lw
                    go = if typeof(go) ~= "EnumItem" then nil else if go == Enum.KeyCode.Unknown then nil else go
                    if Tw.key == go then
                        return
                    end
                    if Tw.live then
                        Tw.live = false
                        Dw.fire(false)
                    end
                    Tw.key = go
                    Ww()
                    uw()
                end
                Tw.setmode = function(go, go)
                    if go ~= "toggle" then
                        if go ~= "hold" then
                            return
                        end
                    end
                    if Tw.mode == go then
                        return
                    end
                    if Tw.live then
                        Tw.live = false
                        Dw.fire(false)
                    end
                    Tw.mode = go
                    fw()
                end
                Tw.setvalue = function(go, go)
                    if not (J) then
                        return
                    end
                    go = Hw(tonumber(go) or J.min)
                    if Tw.value == go then
                        return
                    end
                    Tw.value = go
                    Uw()
                    if Tw.key then
                        uw()
                    end
                end
                local go, Lw, vw, jw, ew, uw, Ew, Mw, Gw, aw, tw, Yw, Nw, Ow = false
                Tw.pad = false
                Tw.padsize = 100
                Tw.padround = 100
                Tw.spot = nil
                local function hw()
                    if not (Lw) then
                        return
                    end
                    local lw, Zw = Lw, {}
                    Zw.BackgroundTransparency = (go and 0.22) or 0.4
                    O(lw, W, Zw)
                    Zw, lw = vw, {}
                    lw.BackgroundTransparency = (go and 0.6) or 0.82
                    O(Zw, W, lw)
                    O(Ew, W, {TextColor3 = (go and fo.text) or fo.dim, TextTransparency = (go and 0) or 0.15})
                    if uw then
                        O(uw, W, {ImageColor3 = (go and fo.text) or fo.dim, ImageTransparency = (go and 0) or 0.15})
                    end
                end
                local function lw()
                    if not (Lw) then
                        return
                    end
                    local Zw = Tw.padsize / 100
                    local qw, ow, Vw, pw, iw = math.floor((38 * Zw) + 0.5), math.floor((12 * Zw) + 0.5), math.floor((13 * Zw) + 0.5), (uw and math.floor((16 * Zw) + 0.5)) or 0, (uw and math.floor((7 * Zw) + 0.5)) or 0
                    local kw, Sw, Iw = math.min(yo(Cw, Vw), math.floor((150 * Zw) + 0.5)), math.floor(((qw * Tw.padround) / 200) + 0.5), Lw
                    Iw.Size = UDim2.fromOffset((((ow * 2) + pw) + iw) + kw, qw)
                    Iw = Ew
                    Iw.Position = UDim2.new(0, (ow + pw) + iw, 0.5, 0)
                    Zw = Ew
                    Zw.Size = UDim2.fromOffset(kw + 2, qw)
                    Ew.TextSize = Vw
                    iw = jw
                    iw.Size = UDim2.new(1, -math.max(14, Sw * 2), 0, 1)
                    iw = ew
                    for Zw, Zw in next, iw, nil do
                        Zw.CornerRadius = UDim.new(0, Sw)
                    end
                    if uw then
                        kw = uw
                        kw.Position = UDim2.new(0, ow, 0.5, 0)
                        Vw = uw
                        Vw.Size = UDim2.fromOffset(pw, pw)
                    end
                end
                local function Zw(qw, ow)
                    if not (Dw.mode) then
                        if qw then
                        elseif ow then
                        else
                            Dw.fire(true)
                        end
                        return
                    end
                    if Tw.mode == "hold" then
                        if Tw.live ~= qw then
                            Tw.live = qw
                            Dw.fire(qw)
                        end
                        return
                    end
                    if qw then
                    elseif ow then
                    else
                        Tw.live = not Tw.live
                        Dw.fire(Tw.live)
                    end
                end
                local function qw()
                    if Lw then
                        return
                    end
                    local ow
                    Lw, ow, vw, ow, jw = wo(Xo, 0, nil, nil, 10)
                    local wo, jw = {}, Lw:FindFirstChildOfClass("UICorner")
                    appendPacked(wo, 0, jw, vw:FindFirstChildOfClass("UICorner"))
                    ew = wo
                    Lw.Active = true
                    wo = Lw
                    wo.AnchorPoint = Vector2.new(0.5, 0.5)
                    Lw.BackgroundTransparency = 0.4
                    Lw.Visible = false
                    Lw.ZIndex = 800
                    jw = u(Dw.icon)
                    if jw ~= "" then
                        uw = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1, Image = jw, ImageColor3 = fo.dim, ImageTransparency = 0.15, ScaleType = Enum.ScaleType.Fit, ZIndex = 4}, ow)
                    end
                    Ew = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = Cw, TextColor3 = fo.dim, TextTransparency = 0.15, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4}, ow)
                    if not (Tw.spot) then
                        uo += 1
                        Tw.spot = bo(UDim2.new(0.7, 0, 0.2, ((uo - 1) % 5) * 52))
                    end
                    ow = Lw
                    ow.Position = Uo(Tw.spot) or UDim2.fromScale(0.5, 0.5)
                    lw()
                    hw()
                    local uo, wo, Cw
                    local jw = false
                    local function ew(uw)
                        if uw.UserInputType == Enum.UserInputType.Touch then
                            return Vector2.new(uw.Position.X, uw.Position.Y)
                        end
                        return C:GetMouseLocation()
                    end
                    H(Lw.InputBegan, function(uw)
                        if uo then
                            return
                        elseif uw.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if uw.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                        end
                        local Ew, ow
                        Ew, ow, uo = ew(uw), Lw.Position, uw
                        wo, Cw, jw = Ew, ow, false
                        O(vw, b, {BackgroundTransparency = 0.5})
                        Zw(true)
                    end)
                    H(C.InputChanged, function(vw)
                        if not (uo) then
                            return
                        end
                        if uo.UserInputType == Enum.UserInputType.Touch then
                            if vw ~= uo then
                                return
                            end
                        elseif vw.UserInputType ~= Enum.UserInputType.MouseMovement then
                            return
                        end
                        vw = ew(uo) - wo
                        if not (jw) then
                            if vw.Magnitude < 8 then
                                return
                            end
                            jw = true
                            Zw(false, true)
                        end
                        local wo = Xo.AbsoluteSize
                        local ew, uw = Cw.X.Scale * wo.X, Cw.Y.Scale * wo.Y
                        local Ew, ow, Vw = math.clamp((ew + Cw.X.Offset) + vw.X, 0, wo.X), math.clamp((uw + Cw.Y.Offset) + vw.Y, 0, wo.Y), Lw
                        Vw.Position = UDim2.new(Cw.X.Scale, math.floor((Ew - ew) + 0.5), Cw.Y.Scale, math.floor((ow - uw) + 0.5))
                    end)
                    H(C.InputEnded, function(wo)
                        if not (uo) then
                            return
                        end
                        if wo ~= uo then
                            if wo.UserInputType ~= Enum.UserInputType.MouseButton1 then
                                return
                            elseif uo.UserInputType ~= Enum.UserInputType.MouseButton1 then
                                return
                            end
                        end
                        wo = jw
                        uo = nil
                        if wo then
                            Tw.spot = bo(Lw.Position)
                        end
                        Zw(false, wo)
                        hw()
                    end)
                end
                local function uo()
                    if not (Lw) then
                        if not (Tw.dead) then
                            M(((xw and not xw.dead) and xw) or nil, qw)
                        end
                    end
                end
                local function wo()
                    if not (Gw) then
                        return
                    end
                    local bo, Cw = Gw, {}
                    Cw.BackgroundColor3 = (Tw.pad and fo.accent) or fo.head
                    O(bo, W, Cw)
                    O(aw, W, {Position = UDim2.new((Tw.pad and 0.7) or 0.3, 0, 0.5, 0), BackgroundColor3 = (Tw.pad and fo.bg) or Color3.new(1, 1, 1), BackgroundTransparency = (Tw.pad and 0) or 0.45})
                end
                local function bo(Cw, vw, jw, ew, uw, Ew)
                    local Zw = Xw(34)
                    Zw.LayoutOrder = vw
                    Kw(Zw, Cw, 1)
                    local Cw = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -5, 0, 1), Size = UDim2.fromOffset(70, 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.15, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 37}, Zw)
                    local vw = a("Frame", {Name = B(), Position = UDim2.fromOffset(5, 23), Size = UDim2.new(1, -10, 0, 6), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 37}, Zw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, vw)
                    local qw = a("Frame", {Name = B(), Size = UDim2.new(0, 6, 1, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 38}, vw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, qw)
                    local ow, Vw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 39}, Zw), false
                    local function pw()
                        local iw = (uw() - jw) / (ew - jw)
                        Cw.Text = uw() .. "%"
                        local Cw, uw = (Vw and U) or b, {}
                        uw.Size = UDim2.new(iw, math.floor((6 * (1 - iw)) + 0.5), 1, 0)
                        O(qw, Cw, uw)
                    end
                    H(ow.InputBegan, function(Cw)
                        if Vw then
                            return
                        elseif Cw.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if Cw.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                        end
                        Vw = true
                        To(1)
                        K:chime("tap")
                        while true do
                            local uw = Vw and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (Cw.UserInputState ~= Enum.UserInputState.End))
                            if not uw then
                                break
                            end
                            local Cw, uw = vw.AbsolutePosition, vw.AbsoluteSize
                            if uw.X > 0 then
                                Ew(jw + ((ew - jw) * math.clamp((n.X - Cw.X) / uw.X, 0, 1)))
                            end
                            task.wait()
                        end
                        Vw = false
                        To(-1)
                        pw()
                    end)
                    H(C.InputEnded, function(Cw)
                        if Cw.UserInputType == Enum.UserInputType.MouseButton1 then
                            Vw = false
                        elseif Cw.UserInputType == Enum.UserInputType.Touch then
                            Vw = false
                        end
                    end)
                    pw()
                    return Zw, pw
                end
                local function Cw()
                    if Mw then
                        return
                    end
                    Mw = Xw(22)
                    Mw.LayoutOrder = -3
                    Kw(Mw, "button", 4)
                    Gw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(26, 14), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 37}, Mw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, Gw)
                    a("UIStroke", {Color = fo.line, Transparency = 0.62}, Gw)
                    aw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.3, 0, 0.5, 0), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 38}, Gw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, aw)
                    local vw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 40}, Mw)
                    H(vw.MouseButton1Click, function()
                        Tw:setpad(not Tw.pad)
                        K:chime((Tw.pad and "on") or "off")
                    end)
                    tw, Yw = bo("size", -2, 70, 150, function()
                        return Tw.padsize
                    end, function(vw)
                        Tw:setpadsize(vw)
                    end)
                    Nw, Ow = bo("round", -1, 0, 100, function()
                        return Tw.padround
                    end, function(bo)
                        Tw:setpadround(bo)
                    end)
                    wo()
                end
                local function bo()
                    if not (Mw) then
                        if not (Tw.dead) then
                            M(((xw and not xw.dead) and xw) or nil, Cw)
                        end
                    end
                end
                local function M()
                    local Cw = K.mobile
                    yw.Visible = not Cw
                    if Cw then
                        bo()
                    end
                    if Mw then
                        Mw.Visible = Cw
                        tw.Visible = Cw
                        Nw.Visible = Cw
                    end
                    if Cw then
                        if Tw.pad then
                            uo()
                        end
                    end
                    if Lw then
                        local uo = Lw
                        uo.Visible = Cw and Tw.pad
                    end
                end
                Tw.setpad = function(uo, uo)
                    uo = (uo and true) or false
                    if Tw.pad == uo then
                        return
                    end
                    Tw.pad = uo
                    wo()
                    M()
                end
                Tw.setpadsize = function(uo, uo)
                    uo = math.clamp(math.floor(((tonumber(uo) or 100) / 5) + 0.5) * 5, 70, 150)
                    if Tw.padsize == uo then
                        return
                    end
                    Tw.padsize = uo
                    if Yw then
                        Yw()
                    end
                    lw()
                end
                Tw.setpadround = function(uo, uo)
                    uo = math.clamp(math.floor(((tonumber(uo) or 100) / 5) + 0.5) * 5, 0, 100)
                    if Tw.padround == uo then
                        return
                    end
                    Tw.padround = uo
                    if Ow then
                        Ow()
                    end
                    lw()
                end
                Tw.sync = function(uo, uo)
                    Tw.live = (uo and true) or false
                end
                Tw.lit = function(uo, uo)
                    mo(Dw.id, uo)
                    go = (uo and true) or false
                    hw()
                end
                Tw.fire = Dw.fire
                local function uo()
                    Tw.hunting = false
                    Ww()
                end
                H(nw.MouseButton1Click, function()
                    if Tw.hunting then
                        Co(nil)
                        uo()
                        return
                    end
                    Tw.hunting = true
                    Ww()
                    K:chime("flip")
                    Co(function(wo)
                        uo()
                        if wo then
                            Tw:setkey(wo)
                            K:chime("tap")
                        end
                    end, uo)
                end)
                H(Pw.MouseButton1Click, function()
                    if Tw.hunting then
                        Co(nil)
                        uo()
                    end
                    if not (Tw.key) then
                        return
                    end
                    Tw:setkey(nil)
                    _w.ImageColor3 = fo.accent
                    O(_w, W, {ImageColor3 = fo.dim})
                    K:chime("off")
                end)
                H(Pw.MouseEnter, function()
                    O(Pw, W, {BackgroundTransparency = 0.4})
                    O(_w, W, {ImageTransparency = 0, ImageColor3 = fo.text})
                end)
                H(Pw.MouseLeave, function()
                    O(Pw, W, {BackgroundTransparency = 1})
                    O(_w, W, {ImageTransparency = (Tw.key and 0.25) or 0.7, ImageColor3 = fo.dim})
                end)
                for uo = 1, #bw, 1 do
                    local wo = bw[uo]
                    H(wo.btn.MouseEnter, function()
                        wo.warm = true
                        fw()
                    end)
                    H(wo.btn.MouseLeave, function()
                        wo.warm = false
                        fw()
                    end)
                    H(wo.btn.MouseButton1Click, function()
                        Tw:setmode(wo.name)
                        K:chime("tap")
                    end)
                end
                fw()
                if J then
                    H(Bw.InputBegan, function(uo)
                        if uo.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if uo.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                        end
                        if gw then
                            return
                        end
                        gw = true
                        To(1)
                        K:chime("tap")
                        while true do
                            local wo = gw and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (uo.UserInputState ~= Enum.UserInputState.End))
                            if not wo then
                                break
                            end
                            local uo, wo = Jw.AbsolutePosition, Jw.AbsoluteSize
                            if wo.X > 0 then
                                Tw:setvalue(J.min + ((J.max - J.min) * math.clamp((n.X - uo.X) / wo.X, 0, 1)))
                            end
                            task.wait()
                        end
                        gw = false
                        To(-1)
                        Uw()
                    end)
                    H(Bw.InputEnded, function(uo)
                        if uo.UserInputType == Enum.UserInputType.MouseButton1 then
                            gw = false
                        elseif uo.UserInputType == Enum.UserInputType.Touch then
                            gw = false
                        end
                    end)
                    H(C.InputEnded, function(uo)
                        if uo.UserInputType == Enum.UserInputType.MouseButton1 then
                            gw = false
                        elseif uo.UserInputType == Enum.UserInputType.Touch then
                            gw = false
                        end
                    end)
                    Tw.value = Hw(Tw.value)
                    Uw()
                end
                H(rw:GetPropertyChangedSignal("AbsoluteSize"), function()
                    if Tw.on then
                        mw()
                        ww()
                    end
                end)
                H(C.InputBegan, function(uo)
                    if Tw.on then
                        if Do > 0 then
                            return
                        elseif jo() then
                            return
                        end
                    else
                        return
                    end
                    if uo.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        if uo.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
                    end
                    if D(dw, 2) then
                        return
                    elseif Aw then
                        if D(Aw, 2) then
                            return
                        end
                    end
                    task.defer(function()
                        if Tw.on then
                            Tw:setopen(false)
                        end
                    end)
                end)
                H(C.InputBegan, function(jo, uo)
                    if uo then
                        return
                    elseif K.capturing then
                        return
                    elseif Tw.key then
                        if not (K.alive) then
                            return
                        end
                    else
                        return
                    end
                    if jo.UserInputType ~= Enum.UserInputType.Keyboard then
                        return
                    elseif jo.KeyCode ~= Tw.key then
                        return
                    end
                    if not (Dw.mode) then
                        Dw.fire(true)
                        return
                    end
                    if Tw.mode == "hold" then
                        if Tw.live then
                            return
                        end
                        Tw.live = true
                        Dw.fire(true)
                    else
                        Tw.live = not Tw.live
                        Dw.fire(Tw.live)
                    end
                end)
                H(C.InputEnded, function(jo)
                    if Tw.mode ~= "hold" then
                        return
                    elseif Tw.key then
                        if not (Tw.live) then
                            return
                        end
                    else
                        return
                    end
                    if jo.UserInputType ~= Enum.UserInputType.Keyboard then
                        return
                    elseif jo.KeyCode ~= Tw.key then
                        return
                    end
                    Tw.live = false
                    Dw.fire(false)
                end)
                Ww()
                table.insert(e, Tw)
                nw, cw, zw = Dw.id, function()
                    return (Tw.key and Tw.key.Name) or nil
                end, function(jo)
                    Tw:setkey(jo)
                end
                K:hook(nw .. "|bind", "key", cw, zw)
                if Dw.mode then
                    nw, zw, cw = Dw.id, function()
                        return Tw.mode
                    end, function(jo)
                        Tw:setmode(jo)
                    end
                    K:hook(nw .. "|bindmode", "list", zw, cw)
                end
                if J then
                    nw, zw, cw = Dw.id, function()
                        return Tw.value
                    end, function(J)
                        Tw:setvalue(J)
                    end
                    K:hook(nw .. "|bindvalue", "number", zw, cw)
                end
                zw, nw, cw = Dw.id, function()
                    return Tw.pad
                end, function(J)
                    Tw:setpad(((J == true) or (J == "true")) or (J == 1))
                end
                K:hook(zw .. "|pad", "toggle", nw, cw)
                cw, zw, nw = Dw.id, function()
                    return Tw.padsize
                end, function(J)
                    Tw:setpadsize(J)
                end
                K:hook(cw .. "|padsize", "number", zw, nw)
                zw, nw, cw = Dw.id, function()
                    return Tw.padround
                end, function(J)
                    Tw:setpadround(J)
                end
                K:hook(zw .. "|padround", "number", nw, cw)
                K:hook(Dw.id .. "|padspot", "string", function()
                    return Tw.spot
                end, function(J)
                    local jo = Uo(J)
                    if not (jo) then
                        return
                    end
                    Tw.spot = J
                    if Lw then
                        Lw.Position = jo
                    end
                end)
                table.insert(p, M)
                M()
                Tw.kill = function(J)
                    if Tw.dead then
                        return
                    end
                    Tw.dead = true
                    pcall(Tw.setopen, Tw, false)
                    if Tw.hunting then
                        Tw.hunting = false
                        pcall(Co, nil)
                    end
                    pcall(Jo, Dw.id)
                    J = table.find(e, Tw)
                    if J then
                        table.remove(e, J)
                    end
                    J = table.find(p, M)
                    if J then
                        table.remove(p, J)
                    end
                    if Lw then
                        pcall(Lw.Destroy, Lw)
                    end
                end
                return Tw
            end
            f.section = function(J, M)
                M = i(M, {name = "section", side = "left"})
                J = ko(M.side)
                local jo, uo = sw(J)
                local wo = {slot = uo}
                wo.name = M.name
                wo.rows = {}
                local mo = Qo .. ("|" .. M.name)
                table.insert(Io, wo)
                a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0)}, jo)
                uo = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = fo.head, BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 5}, jo)
                R(uo, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 5}, uo)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -38, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = M.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, uo)
                local bo = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u("chevron-down"), ImageColor3 = fo.dim, ImageTransparency = 0.35, Rotation = 180, ZIndex = 6}, uo)
                local Uo = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 7}, uo)
                so(a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, LayoutOrder = 2, ZIndex = 6}, jo), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local uo = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = 3, ZIndex = 5}, jo)
                local Jo = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 5}, uo)
                a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, Jo)
                a("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, Jo)
                local go = {panel = jo, items = Jo, n = 0, open = true}
                H(Jo:GetPropertyChangedSignal("AbsoluteSize"), function()
                    if go.open then
                        if not (go.glide) then
                            uo.Size = UDim2.new(1, 0, 0, Z(Jo).Y)
                        end
                    end
                end)
                go.refit = function()
                    local jo = uo.Size.Y.Offset
                    go.glide = true
                    task.defer(function()
                        local zw = (go.open and Z(Jo).Y) or 0
                        I(uo, 0.32, ((zw >= jo) and k) or S, function(Cw)
                            uo.Size = UDim2.new(1, 0, 0, math.floor((jo + ((zw - jo) * Cw)) + 0.5))
                            if Cw >= 1 then
                                go.glide = false
                                uo.Size = UDim2.new(1, 0, 0, (go.open and Z(Jo).Y) or 0)
                            end
                        end)
                    end)
                end
                go.setopen = function(jo, jo)
                    go.open = (jo and true) or false
                    local jo = bo.Rotation
                    local zw = (go.open and 180) or 0
                    I(bo, 0.34, k, function(Cw)
                        bo.Rotation = jo + ((zw - jo) * Cw)
                    end)
                    go.refit()
                end
                wo.fit = go.refit
                wo.gate = function(jo)
                    if jo == nil then
                        if wo.kept ~= nil then
                            local zw = wo.kept
                            wo.kept = nil
                            if go.open ~= zw then
                                go:setopen(zw)
                            end
                        end
                        return
                    end
                    if jo then
                        if not (go.open) then
                            if wo.kept == nil then
                                wo.kept = false
                            end
                            go:setopen(true)
                        end
                    end
                end
                H(Uo.MouseButton1Click, function()
                    go:setopen(not go.open)
                    K:chime("flip")
                end)
                H(Uo.MouseEnter, function()
                    O(bo, W, {ImageTransparency = 0.1})
                end)
                H(Uo.MouseLeave, function()
                    O(bo, W, {ImageTransparency = 0.35})
                end)
                local jo = {frame = Jo}
                jo.va = J.frame
                jo.vb = uo
                local J = {"toggle", "slider", "keybind", "dropdown", "combo", "color", "button", "label", "input", "player"}
                local function uo(bo, Uo, Jo)
                    local zw = {}
                    for Cw, Cw in next, J, nil do
                        zw[Cw] = function(Lw, Lw)
                            local vw, Dw, Tw, nw = jo.frame, jo.va, jo.vb, jo.up
                            jo.frame, jo.va, jo.vb, jo.up = bo, Uo, Jo, zw.up
                            local bo, Uo = pcall(go[Cw], go, Lw)
                            jo.frame = vw
                            jo.va = Dw
                            jo.vb = Tw
                            jo.up = nw
                            if not (bo) then
                                error(Uo, 2)
                            end
                            table.remove(wo.rows)
                            return Uo
                        end
                    end
                    return zw
                end
                local function bo(Uo, Jo, zw, Cw)
                    local Lw = {on = false, w = 0, h = 0}
                    local vw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, Visible = false, ZIndex = 22}, Oo)
                    local Dw = (No and a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 23}, Oo)) or nil
                    local Tw = (Dw and a("UIShadow", {Color = fo.bg, BlurRadius = UDim.new(0, 14), Offset = UDim2.fromOffset(0, 4), Spread = UDim2.fromOffset(-2, -2), Transparency = 1, ZIndex = -1}, Dw)) or nil
                    if Dw then
                        R(Dw, 7)
                    end
                    local nw = t({Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, Visible = false, ZIndex = 24}, Oo)
                    R(nw, 7)
                    a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, nw)
                    local xw = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 26}, nw)
                    R(xw, 7)
                    a("UIStroke", {Color = fo.line, Transparency = 0.6}, xw)
                    xw = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 24}, nw)
                    local jw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 24}, xw)
                    R(jw, 7)
                    a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 24}, jw)
                    a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u("sliders-horizontal"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 25}, jw)
                    a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -36, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = Jo, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 25}, jw)
                    so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 25}, xw), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                    local Jo = a("ScrollingFrame", {Name = B(), Active = false, Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 1, -32), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 24}, xw)
                    local xw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 24}, Jo)
                    a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, xw)
                    a("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, xw)
                    local function jw()
                        local Aw, ew = Z(Oo), math.floor(Z(zw).X + 0.5)
                        return math.clamp(ew, 160, math.max(math.floor(Aw.X) - 24, 160))
                    end
                    local function Aw()
                        local ew, dw = Z(Oo), math.max(math.floor(Z(xw).Y + 0.5), 26)
                        return math.clamp(32 + dw, 64, math.max(math.floor(ew.Y) - 24, 64))
                    end
                    local function ew()
                        local dw, cw, rw, Kw, Xw, yw = l(Oo), Z(Oo), l(zw), Z(zw), l(Uo), Z(Uo)
                        local Pw, _w = ((rw.X - dw.X) + Kw.X) + 8, ((rw.X - dw.X) - Lw.w) - 8
                        Kw, rw = if (Pw + Lw.w) > (cw.X - 8) then ((_w >= 8) and _w) or math.max(8, (cw.X - 8) - Lw.w) else Pw, math.clamp(((Xw.Y - dw.Y) + (yw.Y * 0.5)) - (Lw.h * 0.5), 8, math.max(8, (cw.Y - Lw.h) - 8))
                        nw.Position = UDim2.fromOffset(math.floor(Kw + 0.5), math.floor(rw + 0.5))
                        if Dw then
                            Dw.Position = nw.Position
                        end
                    end
                    local function dw()
                        local cw = Y(nw)
                        local rw = (Lw.on and 0) or 1
                        I(nw, (Lw.on and 0.34) or 0.26, (Lw.on and k) or S, function(Kw)
                            local Xw = cw + ((rw - cw) * Kw)
                            N(nw, Xw)
                            if Dw then
                                Dw.BackgroundTransparency = Xw
                                Tw.Transparency = 0.4 + (0.6 * Xw)
                            end
                            if Kw >= 1 then
                                nw.Visible = Lw.on
                                if Dw then
                                    Dw.Visible = Lw.on
                                end
                            end
                        end)
                    end
                    local function Tw()
                        Lw.w = jw()
                        Lw.h = Aw()
                        nw.Size = UDim2.fromOffset(Lw.w, Lw.h)
                        if Dw then
                            Dw.Size = nw.Size
                        end
                    end
                    local jw
                    local function Aw()
                        if jw then
                            jw:Disconnect()
                            jw = nil
                        end
                    end
                    local function cw()
                        if Do > 0 then
                            ew()
                            return
                        end
                        local rw = ao.open
                        if (if rw then not io.Visible else not rw) or not Uo.Visible then
                            Lw:setopen(false)
                            return
                        end
                        local Kw, Xw, yw, Pw, _w, uw = zw.AbsolutePosition, zw.AbsoluteSize, Cw.AbsolutePosition, Cw.AbsoluteSize, Uo.AbsolutePosition, Uo.AbsoluteSize
                        rw = _w.Y + (uw.Y * 0.5)
                        if (((rw < Kw.Y) or (rw > (Kw.Y + Xw.Y))) or (rw < yw.Y)) or (rw > (yw.Y + Pw.Y)) then
                            Lw:setopen(false)
                            return
                        end
                        ew()
                    end
                    Lw.setopen = function(Uo, Uo)
                        Uo = (Uo and true) or false
                        if Lw.on == Uo then
                            return
                        end
                        Lw.on = Uo
                        if Uo then
                            Tw()
                            nw.Visible = true
                            vw.Visible = true
                            Jo.CanvasPosition = Vector2.new()
                            if Dw then
                                Dw.Visible = true
                            end
                            ew()
                            Aw()
                            P(nw)
                            jw = L.RenderStepped:Connect(cw)
                        else
                            Aw()
                            eo()
                            X(nw)
                            vw.Visible = false
                        end
                        dw()
                    end
                    H(xw:GetPropertyChangedSignal("AbsoluteSize"), function()
                        Jo.CanvasSize = UDim2.fromOffset(0, math.floor(Z(xw).Y + 0.5))
                        if Lw.on then
                            Tw()
                            ew()
                        end
                    end)
                    H(vw.MouseButton1Click, function()
                        if Do > 0 then
                            return
                        end
                        Lw:setopen(false)
                    end)
                    Lw.frame = nw
                    Lw.body = xw
                    Lw.api = uo(xw, Jo, Jo)
                    return Lw
                end
                go.toggle = function(X, P)
                    local uo = i(P, {name = "toggle", icon = nil, default = false, options = false, flag = nil, callback = nil})
                    go.n = go.n + 1
                    local P, Uo = jo.frame, jo.va
                    local Jo = jo.vb
                    local zw = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, P)
                    local Cw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 5, 0.5, 0), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, zw)
                    R(Cw, 4)
                    local Lw = a("UIStroke", {Color = fo.line, Transparency = 0.2}, Cw)
                    local vw = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(6, 6), BackgroundTransparency = 1, Image = u("check"), ImageColor3 = fo.bg, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, Cw)
                    local Dw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(29, 0), Size = UDim2.new(1, (uo.options and -60) or -35, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = uo.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, zw)
                    X, P = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 8}, zw), a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, zw)
                    table.insert(wo.rows, {row = zw, name = uo.name})
                    local Tw, nw = {row = zw, on = false}, false
                    local function xw()
                        local jw = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(21, 21), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u("ellipsis"), ImageColor3 = fo.dim, ImageTransparency = 0.35, ScaleType = Enum.ScaleType.Fit, ZIndex = 10}, zw)
                        R(jw, 6)
                        Dw.Size = UDim2.new(1, -60, 1, 0)
                        local Aw = bo(zw, uo.name, Uo, Jo)
                        Tw.pod = Aw
                        Tw.dots = jw
                        Tw.options = Aw.api
                        function Tw.setoptions(bo, bo)
                            Aw:setopen(bo)
                        end
                        H(jw.MouseButton1Click, function()
                            Aw:setopen(not Aw.on)
                            K:chime("flip")
                        end)
                        H(jw.MouseEnter, function()
                            O(jw, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.45})
                        end)
                        H(jw.MouseLeave, function()
                            O(jw, W, {ImageTransparency = 0.35, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                        end)
                        return Aw.api
                    end
                    if uo.options then
                        xw()
                    end
                    Tw.grow = function(bo)
                        if Tw.options then
                            return Tw.options
                        end
                        local bo, jw = g(xw)
                        Tw.sprig = bo
                        jw.up = Tw.rec
                        return jw
                    end
                    Tw.shrink = function(bo)
                        bo = Tw.sprig
                        if bo then
                            if Tw.rec then
                                if #Tw.rec.kids > 0 then
                                    return false
                                end
                            end
                        else
                            return false
                        end
                        pcall(Tw.pod.setopen, Tw.pod, false)
                        Tw.sprig = nil
                        Tw.pod = nil
                        Tw.dots = nil
                        Tw.options = nil
                        Tw.setoptions = nil
                        Dw.Size = UDim2.new(1, -35, 1, 0)
                        G(bo)
                        return true
                    end
                    local function bo()
                        local xw, jw = {}, (Tw.on and 0.05) or ((nw and 0.88) or 1)
                        xw.BackgroundTransparency = jw
                        O(Cw, W, xw)
                        xw, jw = {}, (Tw.on and 1) or ((nw and 0.05) or 0.2)
                        xw.Transparency = jw
                        O(Lw, W, xw)
                        O(vw, W, {ImageTransparency = (Tw.on and 0) or 1, Size = UDim2.fromOffset((Tw.on and 12) or 6, (Tw.on and 12) or 6)})
                        O(Dw, W, {TextTransparency = (Tw.on and 0) or 0.35, TextColor3 = (Tw.on and fo.text) or fo.dim})
                    end
                    Tw.set = function(Cw, Cw, Lw)
                        Cw = (Cw and true) or false
                        if Tw.on == Cw then
                            return
                        end
                        Tw.on = Cw
                        bo()
                        if Tw.bind then
                            Tw.bind:sync(Cw)
                            Tw.bind:lit(Cw)
                        end
                        if not (Lw) then
                            K:chime((Cw and "on") or "off")
                            if uo.callback then
                                task.spawn(uo.callback, Cw)
                            end
                        end
                    end
                    Tw.get = function(Cw)
                        return Tw.on
                    end
                    local Cw, Lw
                    H(X.MouseButton1Click, function()
                        if Cw() then
                            return
                        end
                        Tw:set(not Tw.on)
                    end)
                    H(P.MouseButton1Click, function()
                        if Lw() then
                            return
                        end
                        Tw:set(not Tw.on)
                    end)
                    H(P.MouseEnter, function()
                        nw = true
                        bo()
                    end)
                    H(P.MouseLeave, function()
                        nw = false
                        bo()
                    end)
                    if uo.default then
                        Tw.on = true
                        bo()
                    end
                    local bo = uo.flag or (mo .. ("|" .. uo.name))
                    local vw = o(zw, uo.name, Uo, Jo, {id = bo, art = "toggle-right", icon = uo.icon, mode = true, fire = function(uo)
                        Tw:set(uo)
                    end, press = function()
                        Tw:set(not Tw.on)
                    end, state = function()
                        return Tw.on
                    end})
                    Tw.bind = vw
                    vw:lit(Tw.on)
                    local function uo()
                        if not (vw:flip()) then
                            return
                        end
                        K:chime("flip")
                    end
                    H(X.MouseButton2Click, uo)
                    H(P.MouseButton2Click, uo)
                    Cw = ro(X, uo)
                    Lw = ro(P, uo)
                    K:hook(bo, "toggle", function()
                        return Tw.on
                    end, function(X)
                        Tw:set(((X == true) or (X == "true")) or (X == 1))
                    end)
                    return Tw
                end
                go.slider = function(X, P)
                    local uo = i(P, {name = "slider", icon = nil, min = 0, max = 100, default = nil, step = 1, suffix = "", flag = nil, callback = nil})
                    go.n = go.n + 1
                    local P, bo = jo.frame, jo.va
                    local Uo, Jo = jo.vb, math.max(tonumber(uo.step) or 1, 0)
                    local zw = (((Jo > 0) and (Jo < 1)) and #(string.match(tostring(Jo), "%.(%d+)") or "")) or 0
                    X = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, P)
                    local Cw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, 1), Size = UDim2.new(1, -74, 0, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = uo.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, X)
                    local Lw = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -5, 0, 1), Size = UDim2.fromOffset(64, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.2, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6}, X)
                    local vw = a("Frame", {Name = B(), Position = UDim2.fromOffset(5, 22), Size = UDim2.new(1, -10, 0, 6), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 6}, X)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, vw)
                    local Dw = a("Frame", {Name = B(), Size = UDim2.new(0, 6, 1, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 7}, vw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, Dw)
                    local Tw, nw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(0, 15), Size = UDim2.new(1, 0, 0, 17), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, X), {row = X}
                    nw.value = uo.min
                    local xw, jw = false, false
                    table.insert(wo.rows, {row = X, name = uo.name})
                    local function Aw(ew)
                        if zw > 0 then
                            return string.format("%." .. (zw .. "f"), ew) .. uo.suffix
                        end
                        return string.format("%d", math.floor(ew + 0.5)) .. uo.suffix
                    end
                    local function ew(dw)
                        dw = math.clamp(dw, uo.min, uo.max)
                        dw = if Jo > 0 then uo.min + (math.floor(((dw - uo.min) / Jo) + 0.5) * Jo) else dw
                        dw = if zw > 0 then tonumber(string.format("%." .. (zw .. "f"), dw)) or dw else dw
                        return math.clamp(dw, uo.min, uo.max)
                    end
                    local function dw(cw)
                        return UDim2.new(cw, math.floor((6 * (1 - cw)) + 0.5), 1, 0)
                    end
                    local function cw()
                        local rw = uo.max - uo.min
                        local Kw = ((rw > 0) and ((nw.value - uo.min) / rw)) or 0
                        Lw.Text = Aw(nw.value)
                        O(Dw, (jw and U) or b, {Size = dw(Kw)})
                    end
                    local function U()
                        O(vw, W, {BackgroundTransparency = ((jw or xw) and 0) or 0.12})
                        local dw, rw = {}, (jw and 0) or ((xw and 0.04) or 0.1)
                        dw.BackgroundTransparency = rw
                        O(Dw, W, dw)
                        O(Cw, W, {TextTransparency = ((jw or xw) and 0.1) or 0.35})
                        O(Lw, W, {TextTransparency = ((jw or xw) and 0) or 0.2})
                    end
                    nw.set = function(Cw, Cw, Lw)
                        Cw = ew(tonumber(Cw) or uo.min)
                        if nw.value == Cw then
                            return
                        end
                        nw.value = Cw
                        cw()
                        if not (Lw) then
                            if uo.callback then
                                task.spawn(uo.callback, Cw)
                            end
                        end
                    end
                    nw.get = function(Cw)
                        return nw.value
                    end
                    local function Cw()
                        local Lw, Dw = vw.AbsolutePosition, vw.AbsoluteSize
                        if Dw.X <= 0 then
                            return nw.value
                        end
                        return uo.min + ((uo.max - uo.min) * math.clamp((n.X - Lw.X) / Dw.X, 0, 1))
                    end
                    H(Tw.InputBegan, function(Lw)
                        if Lw.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if Lw.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                        end
                        if jw then
                            return
                        end
                        jw = true
                        To(1)
                        U()
                        bo.ScrollingEnabled = false
                        K:chime("tap")
                        while true do
                            local vw = jw and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (Lw.UserInputState ~= Enum.UserInputState.End))
                            if not vw then
                                break
                            end
                            nw:set(Cw())
                            task.wait()
                        end
                        jw = false
                        bo.ScrollingEnabled = true
                        To(-1)
                        cw()
                        U()
                    end)
                    H(Tw.InputEnded, function(Cw)
                        if Cw.UserInputType == Enum.UserInputType.MouseButton1 then
                            jw = false
                        elseif Cw.UserInputType == Enum.UserInputType.Touch then
                            jw = false
                        end
                    end)
                    H(C.InputEnded, function(Cw)
                        if Cw.UserInputType == Enum.UserInputType.MouseButton1 then
                            jw = false
                        elseif Cw.UserInputType == Enum.UserInputType.Touch then
                            jw = false
                        end
                    end)
                    H(X.MouseEnter, function()
                        xw = true
                        U()
                    end)
                    H(X.MouseLeave, function()
                        xw = false
                        U()
                    end)
                    nw.value = ew(tonumber(uo.default) or uo.min)
                    cw()
                    local U, Cw, Lw = uo.flag or (mo .. ("|" .. uo.name))
                    Lw = o(X, uo.name, bo, Uo, {id = U, art = "sliders-horizontal", icon = uo.icon, mode = true, value = {min = uo.min, max = uo.max, step = Jo, dec = zw, suffix = uo.suffix, default = nw.value}, show = function()
                        return Aw(Lw.value)
                    end, fire = function(uo)
                        if uo then
                            if Cw == nil then
                                Cw = nw.value
                            end
                            nw:set(Lw.value)
                        elseif Cw ~= nil then
                            nw:set(Cw)
                            Cw = nil
                        end
                        Lw:lit(Cw ~= nil)
                    end, press = function()
                        Lw.live = not Lw.live
                        Lw.fire(Lw.live)
                    end, state = function()
                        local uo = Cw
                        return uo ~= nil
                    end})
                    nw.bind = Lw
                    P = a("ImageButton", {Name = B(), Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 7}, X)
                    local function X()
                        if not (Lw:flip()) then
                            return
                        end
                        K:chime("flip")
                    end
                    H(P.MouseButton2Click, X)
                    ro(P, X)
                    H(Tw.InputBegan, function(P)
                        if P.UserInputType == Enum.UserInputType.MouseButton2 then
                            X()
                        end
                    end)
                    K:hook(U, "number", function()
                        return nw.value
                    end, function(X)
                        nw:set(X)
                    end)
                    return nw
                end
                go.keybind = function(X, P)
                    local U = i(P, {name = "keybind", default = nil, flag = nil, callback = nil})
                    go.n = go.n + 1
                    X = jo.frame
                    local P = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, X)
                    local X = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, 0), Size = UDim2.new(0.56, -8, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = U.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, P)
                    local uo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.new(0.42, -5, 0, 21), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, P)
                    R(uo, 6)
                    local bo = a("UIStroke", {Color = fo.line, Transparency = 0.62}, uo)
                    local Uo = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 5, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u("keyboard"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, uo)
                    local Jo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 22, 0.5, 0), Size = UDim2.new(0, 1, 0, 13), BackgroundColor3 = fo.line, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 7}, uo)
                    so(Jo, 90, {NumberSequenceKeypoint.new(0, 0.85), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.85)})
                    local zw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -33, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "None", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7}, uo)
                    local Cw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, uo)
                    so(Cw, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
                    local Lw, vw, Dw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, P), {row = P, key = nil, live = false}, false
                    table.insert(wo.rows, {row = P, name = U.name})
                    local function P()
                        zw.Text = (vw.live and "...") or E(vw.key)
                    end
                    local function Tw()
                        local nw, xw = {}, (vw.live and 0) or ((Dw and 0.04) or 0.12)
                        nw.BackgroundTransparency = xw
                        O(uo, W, nw)
                        xw, nw = {}, (vw.live and 0.22) or ((Dw and 0.45) or 0.62)
                        xw.Transparency = nw
                        O(bo, W, xw)
                        O(Cw, W, {BackgroundTransparency = (vw.live and 0.25) or 1})
                        O(Jo, W, {BackgroundTransparency = (vw.live and 0.1) or 0.35})
                        O(zw, W, {TextTransparency = (vw.live and 0) or 0.1, TextColor3 = (vw.live and fo.accent) or fo.text})
                        xw, nw = {}, (vw.live and 0) or ((Dw and 0.1) or 0.3)
                        xw.ImageTransparency = nw
                        xw.ImageColor3 = (vw.live and fo.accent) or fo.dim
                        O(Uo, W, xw)
                        O(X, W, {TextTransparency = ((vw.live or Dw) and 0.1) or 0.35})
                    end
                    vw.set = function(X, uo, bo)
                        X = if type(uo) == "string" then select(2, pcall(function()
                            return Enum.KeyCode[uo]
                        end)) else uo
                        if typeof(X) ~= "EnumItem" then
                            return
                        elseif X == vw.key then
                            return
                        end
                        vw.key = X
                        P()
                        if not (bo) then
                            if U.callback then
                                task.spawn(U.callback, X.Name)
                            end
                        end
                    end
                    vw.get = function(X)
                        return (vw.key and vw.key.Name) or nil
                    end
                    local function X()
                        vw.live = false
                        P()
                        Tw()
                    end
                    H(Lw.MouseButton1Click, function()
                        if vw.live then
                            Co(nil)
                            X()
                            return
                        end
                        vw.live = true
                        P()
                        Tw()
                        K:chime("flip")
                        Co(function(uo)
                            X()
                            if uo then
                                vw:set(uo)
                                K:chime("tap")
                            end
                        end, X)
                    end)
                    H(Lw.MouseEnter, function()
                        Dw = true
                        Tw()
                    end)
                    H(Lw.MouseLeave, function()
                        Dw = false
                        Tw()
                    end)
                    vw:set(U.default)
                    P()
                    Tw()
                    K:hook(U.flag or (mo .. ("|" .. U.name)), "key", function()
                        return vw:get()
                    end, function(X)
                        vw:set(X)
                    end)
                    return vw
                end
                go.dropdown = function(X, P)
                    local U = i(P, {name = "dropdown", list = {}, default = nil, flag = nil, callback = nil})
                    go.n = go.n + 1
                    X = jo.frame
                    local P = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = go.n, ZIndex = 5}, X)
                    X = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5}, P)
                    local uo = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, 0), Size = UDim2.new(0.44, -8, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = U.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, X)
                    local bo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.new(0.56, -5, 0, 21), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 6}, X)
                    R(bo, 6)
                    local Uo = a("UIStroke", {Color = fo.line, Transparency = 0.62}, bo)
                    local Jo = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(9, 0), Size = UDim2.new(1, -27, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, bo)
                    local zw = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Image = u("chevron-down"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, bo)
                    local Cw, Lw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, X), a("Frame", {Name = B(), Position = UDim2.fromOffset(5, 28), Size = UDim2.new(1, -10, 0, 0), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.28, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, P)
                    R(Lw, 6)
                    a("UIStroke", {Color = fo.line, Transparency = 0.74}, Lw)
                    local X = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, Lw)
                    a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, X)
                    a("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, X)
                    local vw = {row = P, on = false, pick = nil, leaf = {}}
                    table.insert(wo.rows, {row = P, name = U.name})
                    local function Dw(Tw)
                        local nw = vw.pick == Tw.name
                        local xw, jw, Aw = Tw.tint, {}, (nw and 0.12) or ((Tw.warm and 0.5) or 1)
                        jw.BackgroundTransparency = Aw
                        O(xw, b, jw)
                        jw, Aw = Tw.dot, {BackgroundTransparency = (nw and 0.05) or 1}
                        Aw.Size = UDim2.fromOffset((nw and 7) or 4, (nw and 7) or 4)
                        O(jw, b, Aw)
                        O(Tw.lbl, b, {TextTransparency = (nw and 0) or ((Tw.warm and 0.18) or 0.45), TextColor3 = (nw and fo.text) or fo.dim})
                    end
                    local function Tw()
                        local nw = Lw.Size.Y.Offset
                        local xw = (vw.on and Z(X).Y) or 0
                        local jw = P.Size.Y.Offset
                        local Aw = 26 + ((vw.on and (xw + 6)) or 0)
                        local ew = zw.Rotation
                        local dw = (vw.on and 180) or 0
                        I(Lw, 0.3, (vw.on and k) or S, function(cw)
                            Lw.Size = UDim2.new(1, -10, 0, math.floor((nw + ((xw - nw) * cw)) + 0.5))
                            P.Size = UDim2.new(1, 0, 0, math.floor((jw + ((Aw - jw) * cw)) + 0.5))
                        end)
                        I(zw, 0.3, k, function(P)
                            zw.Rotation = ew + ((dw - ew) * P)
                        end)
                        O(Uo, W, {Transparency = (vw.on and 0.38) or 0.62})
                    end
                    vw.setopen = function(P, P)
                        vw.on = (P and true) or false
                        Tw()
                    end
                    vw.set = function(P, P, Uo)
                        if type(P) ~= "string" then
                            return
                        elseif P == vw.pick then
                            return
                        end
                        if not (table.find(U.list, P)) then
                            return
                        end
                        vw.pick = P
                        Jo.Text = P
                        for Jo, Jo in next, vw.leaf, nil do
                            Dw(Jo)
                        end
                        if not (Uo) then
                            if U.callback then
                                task.spawn(U.callback, P)
                            end
                        end
                    end
                    vw.get = function(P)
                        return vw.pick
                    end
                    for P, Uo in next, U.list, nil do
                        local Jo = {name = Uo, warm = false}
                        Jo.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 21), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = P, ZIndex = 6}, X)
                        Jo.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, Jo.head)
                        R(Jo.tint, 5)
                        so(Jo.tint, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 0.55)})
                        Jo.dot = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.fromOffset(4, 4), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, Jo.head)
                        a("UICorner", {CornerRadius = UDim.new(1, 0)}, Jo.dot)
                        Jo.lbl = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(22, 0), Size = UDim2.new(1, -30, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = Uo, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.45, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, Jo.head)
                        Jo.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 8}, Jo.head)
                        H(Jo.btn.MouseEnter, function()
                            Jo.warm = true
                            Dw(Jo)
                        end)
                        H(Jo.btn.MouseLeave, function()
                            Jo.warm = false
                            Dw(Jo)
                        end)
                        H(Jo.btn.MouseButton1Click, function()
                            vw:set(Jo.name)
                            vw:setopen(false)
                            K:chime("tap")
                        end)
                        vw.leaf[P] = Jo
                    end
                    H(Cw.MouseButton1Click, function()
                        vw:setopen(not vw.on)
                        K:chime("flip")
                    end)
                    H(Cw.MouseEnter, function()
                        O(uo, W, {TextTransparency = 0.1})
                        O(zw, W, {ImageTransparency = 0.05})
                        O(bo, W, {BackgroundTransparency = 0})
                    end)
                    H(Cw.MouseLeave, function()
                        O(uo, W, {TextTransparency = 0.35})
                        O(zw, W, {ImageTransparency = 0.3})
                        O(bo, W, {BackgroundTransparency = 0.12})
                    end)
                    vw:set(U.default or U.list[1])
                    K:hook(U.flag or (mo .. ("|" .. U.name)), "list", function()
                        return vw.pick
                    end, function(X)
                        vw:set(X)
                    end)
                    return vw
                end
                go.combo = function(X, X)
                    local P = i(X, {name = "combo", list = {}, default = nil, max = 8, multi = false, flag = nil, callback = nil})
                    go.n = go.n + 1
                    local X, U = jo.frame, jo.va
                    local uo = jo.vb
                    local bo = math.max(math.floor(tonumber(P.max) or 8), 1)
                    local Uo = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, X)
                    local Jo = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, 0), Size = UDim2.new(0.42, -8, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = P.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, Uo)
                    local zw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.new(0.58, -5, 0, 22), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, Uo)
                    R(zw, 6)
                    local Cw = a("UIStroke", {Color = fo.line, Transparency = 0.62}, zw)
                    local Lw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(9, 0), Size = UDim2.new(1, -28, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, zw)
                    local vw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 9}, zw)
                    so(vw, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
                    local Dw = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -7, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u("chevron-down"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, zw)
                    local Tw, nw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 10}, zw), a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, Visible = false, ZIndex = 29}, Oo)
                    local xw = (No and a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 30}, Oo)) or nil
                    local jw = (xw and a("UIShadow", {Color = fo.bg, BlurRadius = UDim.new(0, 16), Offset = UDim2.fromOffset(0, 5), Spread = UDim2.fromOffset(-3, -3), Transparency = 1, ZIndex = -1}, xw)) or nil
                    if xw then
                        R(xw, 8)
                    end
                    local Aw = t({Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, Visible = false, ZIndex = 31}, Oo)
                    R(Aw, 8)
                    a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, Aw)
                    a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 1}, Aw)
                    X = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 40}, Aw)
                    R(X, 8)
                    a("UIStroke", {Color = fo.line, Transparency = 0.6}, X)
                    local X = a("ScrollingFrame", {Name = B(), Active = false, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 32}, Aw)
                    local ew = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, X)
                    a("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, X)
                    local dw, cw, rw = {row = Uo, on = false, pick = nil, tick = {}, leaf = {}, up = false, w = 0, h = 0}, false, 0
                    table.insert(wo.rows, {row = Uo, name = P.name})
                    local function Kw(Xw)
                        if P.multi then
                            return dw.tick[Xw] == true
                        end
                        return dw.pick == Xw
                    end
                    local function Xw()
                        local yw = {}
                        for Pw = 1, #P.list, 1 do
                            if dw.tick[P.list[Pw]] then
                                table.insert(yw, P.list[Pw])
                            end
                        end
                        return yw
                    end
                    local function yw(Pw, _w)
                        local uw, ww, mw = Kw(Pw.name), Pw.warm or (dw.leaf[rw] == Pw), (_w and b) or W
                        local Kw, Ew, bw = Pw.head, {}, (uw and 0.08) or ((ww and 0.4) or 1)
                        Ew.BackgroundTransparency = bw
                        O(Kw, mw, Ew)
                        _w, Ew = Pw.edge, {}
                        Ew.Transparency = (uw and 0.7) or 1
                        O(_w, mw, Ew)
                        _w, Ew = Pw.tint, {}
                        Ew.BackgroundTransparency = (uw and 0.86) or 1
                        O(_w, mw, Ew)
                        O(Pw.bar, mw, {Size = UDim2.new(0, 3, 0, (uw and 13) or 0), BackgroundTransparency = (uw and 0.05) or 1})
                        O(Pw.lbl, mw, {TextTransparency = (uw and 0) or ((ww and 0.15) or 0.45), TextColor3 = (uw and fo.text) or fo.dim})
                        if P.multi then
                            Kw, Ew = Pw.knob, {}
                            Ew.BackgroundTransparency = (uw and 0.05) or 1
                            O(Kw, mw, Ew)
                            local Kw, Ew, Uw = Pw.pin, {}, (uw and 1) or ((ww and 0.05) or 0.3)
                            Ew.Transparency = Uw
                            O(Kw, mw, Ew)
                            Uw, Ew = Pw.nod, {ImageTransparency = (uw and 0) or 1}
                            Ew.Size = UDim2.fromOffset((uw and 10) or 4, (uw and 10) or 4)
                            O(Uw, mw, Ew)
                        else
                            _w, bw = Pw.mark, {ImageTransparency = (uw and 0) or 1}
                            bw.Size = UDim2.fromOffset((uw and 12) or 7, (uw and 12) or 7)
                            O(_w, mw, bw)
                        end
                    end
                    local function Kw()
                        if not (P.multi) then
                            Lw.Text = dw.pick or "None"
                            return
                        end
                        local Pw = Xw()
                        Lw.Text = ((#Pw > 0) and table.concat(Pw, ", ")) or "None"
                    end
                    local function Lw()
                        O(zw, W, {BackgroundTransparency = ((dw.on or cw) and 0) or 0.12})
                        local Pw, _w = {}, (dw.on and 0.3) or ((cw and 0.45) or 0.62)
                        Pw.Transparency = _w
                        O(Cw, W, Pw)
                        O(vw, W, {BackgroundTransparency = (dw.on and 0.2) or 1})
                        O(Jo, W, {TextTransparency = ((dw.on or cw) and 0.1) or 0.35})
                        O(Dw, W, {ImageTransparency = ((dw.on or cw) and 0.05) or 0.3, ImageColor3 = (dw.on and fo.text) or fo.dim})
                    end
                    local function Jo()
                        Kw()
                        for Cw = 1, #dw.leaf, 1 do
                            yw(dw.leaf[Cw], true)
                        end
                    end
                    local function Cw()
                        return (math.clamp(#dw.leaf, 1, bo) * 27) + 10
                    end
                    local function bo()
                        local vw = 0
                        for Pw = 1, #P.list, 1 do
                            local _w, uw = pcall(function()
                                local ww, mw, Ew = P.list[Pw], Enum.Font.GothamBold, table.pack(Vector2.new(4096, 24))
                                return z:GetTextSize(ww, 12, mw, unpackPacked(Ew))
                            end)
                            vw = if _w then if uw then math.max(vw, uw.X) else vw else vw
                        end
                        return math.ceil(vw) + ((P.multi and 56) or 52)
                    end
                    local function F()
                        local z, vw, Pw, _w = l(Oo), Z(Oo), l(zw), Z(zw)
                        local uw, ww = Pw.X - z.X, (dw.up and ((Pw.Y - z.Y) - 6)) or (((Pw.Y - z.Y) + _w.Y) + 6)
                        uw = if (uw + dw.w) > (vw.X - 8) then math.max(8, ((Pw.X - z.X) + _w.X) - dw.w) else uw
                        Aw.Position = UDim2.fromOffset(math.floor(uw + 0.5), math.floor(ww + 0.5))
                        if xw then
                            xw.Position = Aw.Position
                        end
                    end
                    local function z()
                        dw.h = Cw()
                        Aw.Size = UDim2.fromOffset(dw.w, dw.h)
                        if xw then
                            xw.Size = Aw.Size
                        end
                        F()
                    end
                    local function vw()
                        local Pw = Y(Aw)
                        local _w = (dw.on and 0) or 1
                        local uw = Dw.Rotation
                        local ww = (dw.on and 180) or 0
                        I(Aw, (dw.on and 0.34) or 0.26, (dw.on and k) or S, function(mw)
                            local Ew = Pw + ((_w - Pw) * mw)
                            N(Aw, Ew)
                            if xw then
                                xw.BackgroundTransparency = Ew
                                jw.Transparency = 0.35 + (0.65 * Ew)
                            end
                            if mw >= 1 then
                                Aw.Visible = dw.on
                                if xw then
                                    xw.Visible = dw.on
                                end
                            end
                        end)
                        I(Dw, 0.3, k, function(jw)
                            Dw.Rotation = uw + ((ww - uw) * jw)
                        end)
                    end
                    local function Dw(jw)
                        local Pw, _w, uw = X.AbsoluteWindowSize.Y / _, q(ew).Y + 12, table.find(dw.leaf, jw)
                        if uw then
                            if Pw <= 0 then
                                return
                            elseif _w <= Pw then
                                return
                            end
                        else
                            return
                        end
                        _w, jw = 6 + ((uw - 1) * 27), X.CanvasPosition.Y
                        if _w < jw then
                            X.CanvasPosition = Vector2.new(0, math.max(_w - 6, 0))
                        elseif (_w + 25) > (jw + Pw) then
                            X.CanvasPosition = Vector2.new(0, (_w + 31) - Pw)
                        end
                    end
                    local function jw(Pw)
                        local _w = dw.leaf[rw]
                        rw = Pw
                        if _w then
                            yw(_w, true)
                        end
                        _w = dw.leaf[rw]
                        if _w then
                            yw(_w, true)
                            Dw(_w)
                        end
                    end
                    local function Pw(_w)
                        if #dw.leaf == 0 then
                            return
                        end
                        local uw = rw + _w
                        jw(if uw < 1 then #dw.leaf else if uw > #dw.leaf then 1 else uw)
                        K:chime("tap")
                    end
                    local function jw(_w)
                        if not (_w) then
                            return
                        end
                        if P.multi then
                            local uw, ww, mw = dw.tick, _w.name, dw.tick[_w.name]
                            uw[ww] = if mw then nil else not mw
                            Jo()
                            K:chime((dw.tick[_w.name] and "on") or "off")
                            if P.callback then
                                task.spawn(P.callback, dw:get())
                            end
                            return
                        end
                        dw:set(_w.name)
                        dw:setopen(false)
                        K:chime("tap")
                    end
                    local function _w()
                        for uw = 1, #dw.leaf, 1 do
                            local ww = dw.leaf[uw]
                            for uw, uw in next, ww.cx, nil do
                                uw:Disconnect()
                            end
                            ww.head:Destroy()
                        end
                        table.clear(dw.leaf)
                        local uw, ww, mw = (P.multi and 30) or 11, (P.multi and 10) or 28, #P.list
                        for Ew = 1, mw, 1 do
                            local mw = P.list[Ew]
                            local bw = {name = mw, warm = false, cx = {}}
                            bw.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 25), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = Ew, ZIndex = 32}, X)
                            R(bw.head, 6)
                            bw.edge = a("UIStroke", {Color = fo.line, Transparency = 1}, bw.head)
                            bw.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 32}, bw.head)
                            R(bw.tint, 6)
                            so(bw.tint, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.62), NumberSequenceKeypoint.new(1, 1)})
                            bw.bar = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 1, 0.5, 0), Size = UDim2.new(0, 3, 0, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 33}, bw.head)
                            a("UICorner", {CornerRadius = UDim.new(1, 0)}, bw.bar)
                            if P.multi then
                                bw.knob = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 33}, bw.head)
                                R(bw.knob, 4)
                                bw.pin = a("UIStroke", {Color = fo.line, Transparency = 0.3}, bw.knob)
                                bw.nod = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, Image = u("check"), ImageColor3 = fo.bg, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 34}, bw.knob)
                            else
                                bw.mark = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(7, 7), BackgroundTransparency = 1, Image = u("check"), ImageColor3 = fo.accent, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 33}, bw.head)
                            end
                            bw.lbl = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(uw, 0), Size = UDim2.new(1, -uw - ww, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = mw, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.45, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 33}, bw.head)
                            bw.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 34}, bw.head)
                            table.insert(bw.cx, bw.btn.MouseEnter:Connect(function()
                                local uw = dw.leaf[rw]
                                bw.warm = true
                                rw = 0
                                if uw then
                                    if uw ~= bw then
                                        yw(uw, true)
                                    end
                                end
                                yw(bw, true)
                            end))
                            table.insert(bw.cx, bw.btn.MouseLeave:Connect(function()
                                bw.warm = false
                                yw(bw, true)
                            end))
                            table.insert(bw.cx, bw.btn.MouseButton1Click:Connect(function()
                                jw(bw)
                            end))
                            dw.leaf[Ew] = bw
                            yw(bw, true)
                        end
                    end
                    local uw, ww
                    local function mw()
                        if uw then
                            uw:Disconnect()
                            uw = nil
                        end
                    end
                    local function Ew()
                        if ww then
                            ww:Disconnect()
                            ww = nil
                        end
                    end
                    local function bw()
                        dw:setopen(false)
                    end
                    local function Uw()
                        if Do > 0 then
                            F()
                            return
                        end
                        if ao.open then
                            if io.Visible then
                                if not (Uo.Visible) then
                                    bw()
                                    return
                                end
                            else
                                bw()
                                return
                            end
                        else
                            bw()
                            return
                        end
                        local Uo, Ww, Bw, Jw, fw, Mw = U.AbsolutePosition, U.AbsoluteSize, uo.AbsolutePosition, uo.AbsoluteSize, zw.AbsolutePosition, zw.AbsoluteSize
                        local U = fw.Y + (Mw.Y * 0.5)
                        if U < Uo.Y then
                            bw()
                            return
                        elseif U > (Uo.Y + Ww.Y) then
                            bw()
                            return
                        elseif U < Bw.Y then
                            bw()
                            return
                        elseif U > (Bw.Y + Jw.Y) then
                            bw()
                            return
                        end
                        F()
                    end
                    local function F(U)
                        if K.capturing then
                            return
                        elseif U.UserInputType ~= Enum.UserInputType.Keyboard then
                            return
                        end
                        local uo = U.KeyCode
                        if uo == Enum.KeyCode.Down then
                            Pw(1)
                        elseif uo == Enum.KeyCode.Up then
                            Pw(-1)
                        elseif (uo == Enum.KeyCode.Return) or (uo == Enum.KeyCode.KeypadEnter) then
                            jw(dw.leaf[rw])
                        elseif uo == Enum.KeyCode.Escape then
                            bw()
                        end
                    end
                    dw.setopen = function(U, U)
                        U = (U and true) or false
                        if dw.on == U then
                            return
                        end
                        dw.on = U
                        if U then
                            eo()
                            local U, uo, Uo, jw = l(Oo), Z(Oo), l(zw), Z(zw)
                            dw.w = math.clamp(math.max(bo(), math.floor(jw.X + 0.5)), 130, math.max(math.floor(uo.X) - 16, 130))
                            dw.h = Cw()
                            local bo, zw = (uo.Y - (((Uo.Y - U.Y) + jw.Y) + 6)) - 6, (Uo.Y - U.Y) - 12
                            dw.up = (bo < dw.h) and (zw > bo)
                            Aw.AnchorPoint = Vector2.new(0, (dw.up and 1) or 0)
                            Aw.Visible = true
                            nw.Visible = true
                            X.CanvasPosition = Vector2.new()
                            if xw then
                                xw.AnchorPoint = Aw.AnchorPoint
                                xw.Visible = true
                            end
                            z()
                            Jo()
                            if not (P.multi) then
                                jw = #dw.leaf
                                for U = 1, jw, 1 do
                                    if dw.leaf[U].name == dw.pick then
                                        rw = U
                                        yw(dw.leaf[U], true)
                                        Dw(dw.leaf[U])
                                        break
                                    end
                                end
                            end
                            no, xo = bw, Aw
                            mw()
                            Ew()
                            uw = L.RenderStepped:Connect(Uw)
                            ww = C.InputBegan:Connect(F)
                        else
                            mw()
                            Ew()
                            nw.Visible = false
                            rw = 0
                            if no == bw then
                                no, xo = nil, nil
                            end
                            for F = 1, #dw.leaf, 1 do
                                dw.leaf[F].warm = false
                                yw(dw.leaf[F], true)
                            end
                        end
                        Lw()
                        vw()
                    end
                    dw.get = function(F)
                        if not (P.multi) then
                            return dw.pick
                        end
                        return Xw()
                    end
                    dw.set = function(F, U, uo)
                        if P.multi then
                            F = {}
                            if type(U) == "table" then
                                for bo, bo in next, U, nil do
                                    F[bo] = true
                                end
                            elseif type(U) == "string" then
                                for bo in string.gmatch(U, "[^,]+") do
                                    F[string.match(bo, "^%s*(.-)%s*$")] = true
                                end
                            else
                                return
                            end
                            table.clear(dw.tick)
                            for bo = 1, #P.list, 1 do
                                if F[P.list[bo]] then
                                    dw.tick[P.list[bo]] = true
                                end
                            end
                            Jo()
                            if not (uo) then
                                if P.callback then
                                    task.spawn(P.callback, dw:get())
                                end
                            end
                            return
                        end
                        if type(U) ~= "string" then
                            return
                        elseif U == dw.pick then
                            return
                        elseif not (table.find(P.list, U)) then
                            return
                        end
                        dw.pick = U
                        Jo()
                        if not (uo) then
                            if P.callback then
                                task.spawn(P.callback, U)
                            end
                        end
                    end
                    dw.setlist = function(F, U)
                        if type(U) ~= "table" then
                            return
                        end
                        F = (P.multi and dw:get()) or dw.pick
                        P.list = U
                        dw.pick = nil
                        table.clear(dw.tick)
                        _w()
                        if P.multi then
                            dw:set(F, true)
                        elseif F and table.find(U, F) then
                            dw:set(F, true)
                        else
                            dw:set(U[1], true)
                        end
                        Kw()
                        if not (dw.on) then
                            return
                        end
                        if #U == 0 then
                            bw()
                            return
                        end
                        z()
                    end
                    H(ew:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                        X.CanvasSize = UDim2.fromOffset(0, q(ew).Y + 12)
                    end)
                    H(nw.MouseButton1Click, bw)
                    H(Tw.MouseButton1Click, function()
                        if #P.list == 0 then
                            return
                        end
                        dw:setopen(not dw.on)
                        K:chime("flip")
                    end)
                    H(Tw.MouseEnter, function()
                        cw = true
                        Lw()
                    end)
                    H(Tw.MouseLeave, function()
                        cw = false
                        Lw()
                    end)
                    _w()
                    if P.multi then
                        if P.default ~= nil then
                            dw:set(P.default)
                        end
                    else
                        dw:set(P.default or P.list[1])
                    end
                    Kw()
                    Lw()
                    K:hook(P.flag or (mo .. ("|" .. P.name)), "list", function()
                        if P.multi then
                            return table.concat(dw:get(), ", ")
                        end
                        return dw.pick
                    end, function(F)
                        dw:set(F)
                    end)
                    return dw
                end
                go.button = function(F, z)
                    local X = i(z, {name = "button", icon = nil, flag = nil, callback = nil})
                    go.n = go.n + 1
                    local z, P, U = jo.frame, jo.va, jo.vb
                    F = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, z)
                    local uo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 0, 24), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, F)
                    R(uo, 6)
                    local bo = a("UIStroke", {Color = fo.line, Transparency = 0.62}, uo)
                    local Uo = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, uo)
                    R(Uo, 6)
                    so(Uo, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.62), NumberSequenceKeypoint.new(1, 1)})
                    local Jo = (X.icon and a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(X.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, uo)) or nil
                    local zw = a("TextLabel", {Name = B(), Position = UDim2.fromOffset((X.icon and 27) or 9, 0), Size = UDim2.new(1, (X.icon and -36) or -18, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = X.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.25, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = (X.icon and Enum.TextXAlignment.Left) or Enum.TextXAlignment.Center, ZIndex = 7}, uo)
                    local Cw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, uo)
                    so(Cw, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
                    z = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, uo)
                    table.insert(wo.rows, {row = F, name = X.name})
                    local Lw, vw = {row = F}, false
                    local function Dw()
                        O(uo, W, {BackgroundTransparency = (vw and 0) or 0.12})
                        O(bo, W, {Transparency = (vw and 0.4) or 0.62})
                        O(Uo, W, {BackgroundTransparency = (vw and 0.88) or 1})
                        O(zw, W, {TextTransparency = (vw and 0) or 0.25, TextColor3 = (vw and fo.text) or fo.dim})
                        if Jo then
                            O(Jo, W, {ImageTransparency = (vw and 0) or 0.25, ImageColor3 = (vw and fo.text) or fo.dim})
                        end
                    end
                    Lw.fire = function(uo)
                        Uo.BackgroundTransparency = 0.72
                        Cw.BackgroundTransparency = 0.15
                        O(Uo, W, {BackgroundTransparency = (vw and 0.88) or 1})
                        O(Cw, W, {BackgroundTransparency = 1})
                        K:chime("tap")
                        if X.callback then
                            task.spawn(X.callback)
                        end
                    end
                    local uo
                    H(z.MouseButton1Click, function()
                        if uo() then
                            return
                        end
                        Lw:fire()
                    end)
                    H(z.MouseEnter, function()
                        vw = true
                        Dw()
                    end)
                    H(z.MouseLeave, function()
                        vw = false
                        Dw()
                    end)
                    local bo = o(F, X.name, P, U, {id = X.flag or (mo .. ("|" .. X.name)), art = nil, icon = X.icon, mode = false, fire = function(F)
                        if F then
                            Lw:fire()
                        end
                    end})
                    Lw.bind = bo
                    local function F()
                        if not (bo:flip()) then
                            return
                        end
                        K:chime("flip")
                    end
                    H(z.MouseButton2Click, F)
                    uo = ro(z, F)
                    Dw()
                    return Lw
                end
                go.label = function(F, z)
                    z = i(if type(z) == "string" then {name = z} else z, {name = "label", icon = nil, wrap = false, tone = nil})
                    go.n = go.n + 1
                    F = jo.frame
                    local X = a("Frame", {Name = B(), Size = (z.wrap and UDim2.new(1, 0, 0, 0)) or UDim2.new(1, 0, 0, 22), AutomaticSize = (z.wrap and Enum.AutomaticSize.Y) or Enum.AutomaticSize.None, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, F)
                    table.insert(wo.rows, {row = X, name = z.name})
                    F = 5
                    if z.icon then
                        a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0), Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u(z.icon), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 6}, X)
                        F = 24
                    else
                    end
                    local P, U = {Name = B(), Position = UDim2.fromOffset(F, 0), Size = (z.wrap and UDim2.new(1, -(F + 8), 0, 0)) or UDim2.new(1, -(F + 8), 1, 0), AutomaticSize = (z.wrap and Enum.AutomaticSize.Y) or Enum.AutomaticSize.None, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(z.name), TextColor3 = z.tone or fo.dim, TextSize = 12, TextTransparency = 0.15}, z.wrap
                    P.TextTruncate = (if U then not U else Enum.TextTruncate.AtEnd) or Enum.TextTruncate.None
                    P.TextWrapped = (z.wrap and true) or false
                    P.TextXAlignment = Enum.TextXAlignment.Left
                    P.TextYAlignment = (z.wrap and Enum.TextYAlignment.Top) or Enum.TextYAlignment.Center
                    P.ZIndex = 6
                    local F = a("TextLabel", P, X)
                    if z.wrap then
                        a("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)}, X)
                        Ro[#Ro + 1] = F
                    end
                    return {row = X, text = F, set = function(z, z)
                        F.Text = tostring(z)
                    end, get = function(z)
                        return F.Text
                    end, settone = function(z, z)
                        if typeof(z) == "Color3" then
                            F.TextColor3 = z
                        end
                    end}
                end
                go.input = function(F, F)
                    local z = i(F, {name = "input", icon = nil, hint = "", default = "", flag = nil, callback = nil})
                    go.n = go.n + 1
                    local F, X = jo.frame, tostring(z.name) == ""
                    local P, U, o = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, F), {Name = B(), Position = UDim2.fromOffset(5, 0), Size = UDim2.new(0.42, -8, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(z.name), TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left}, not X
                    U.Visible = o
                    U.ZIndex = 6
                    local ro = a("TextLabel", U, P)
                    local uo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = (X and UDim2.new(1, -10, 0, 22)) or UDim2.new(0.58, -5, 0, 22), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, P)
                    R(uo, 6)
                    local X = a("UIStroke", {Color = fo.line, Transparency = 0.62}, uo)
                    U = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ImageTransparency = 1, ZIndex = 8}, uo)
                    local bo = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u(z.icon or "keyboard"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 9}, U)
                    local Uo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 24, 0.5, 0), Size = UDim2.new(0, 1, 0, 13), BackgroundColor3 = fo.line, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 7}, uo)
                    so(Uo, 90, {NumberSequenceKeypoint.new(0, 0.85), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.85)})
                    local Jo = a("TextBox", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -38, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = fo.dim, PlaceholderText = tostring(z.hint), Text = tostring(z.default or ""), TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.1, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, uo)
                    local Ro = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, uo)
                    so(Ro, 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
                    F = a("ImageButton", {Name = B(), Size = UDim2.new(0.42, 0, 1, 0), BackgroundTransparency = 1, ImageTransparency = 1, Visible = o, ZIndex = 9}, P)
                    table.insert(wo.rows, {row = P, name = z.name})
                    local o, zw, Cw, Lw = {row = P, field = Jo}, false, false, false
                    local function vw()
                        return string.match(Jo.Text, "%S") ~= nil
                    end
                    local function Dw()
                        local Tw, nw = vw(), {}
                        local xw = (((Tw or Lw) or Cw) and 0) or ((zw and 0.1) or 0.3)
                        nw.ImageTransparency = xw
                        xw = ((Tw or Lw) and fo.text) or ((Cw and fo.accent) or fo.dim)
                        nw.ImageColor3 = xw
                        O(bo, W, nw)
                    end
                    local function bo()
                        local Tw, nw = {}, (Cw and 0) or ((zw and 0.04) or 0.12)
                        Tw.BackgroundTransparency = nw
                        O(uo, W, Tw)
                        nw, Tw = {}, (Cw and 0.22) or ((zw and 0.45) or 0.62)
                        nw.Transparency = Tw
                        O(X, W, nw)
                        O(Ro, W, {BackgroundTransparency = (Cw and 0.25) or 1})
                        O(Uo, W, {BackgroundTransparency = (Cw and 0.1) or 0.35})
                        O(ro, W, {TextTransparency = ((Cw or zw) and 0.1) or 0.35})
                        Dw()
                    end
                    o.refuse = function(ro)
                        X.Color = fo.accent
                        X.Transparency = 0.1
                        O(X, W, {Color = fo.line, Transparency = (Cw and 0.22) or 0.62})
                        I(uo, 0.26, k, function(X)
                            uo.Position = UDim2.new(1, -5 + math.floor(((math.sin((X * 3.141592653589793) * 3) * 4) * (1 - X)) + 0.5), 0.5, 0)
                        end)
                    end
                    local function X()
                        local ro = string.match(Jo.Text, "^%s*(.-)%s*$") or ""
                        if ro == "" then
                            o:refuse()
                            return
                        end
                        K:chime("tap")
                        if z.callback then
                            task.spawn(z.callback, ro)
                        end
                    end
                    o.set = function(ro, ro, Uo)
                        Jo.Text = tostring(ro or "")
                        Dw()
                        if not (Uo) then
                            if z.callback then
                                task.spawn(z.callback, Jo.Text)
                            end
                        end
                    end
                    o.get = function(ro)
                        return Jo.Text
                    end
                    o.focus = function(ro)
                        Jo:CaptureFocus()
                    end
                    H(Jo.Focused, function()
                        Cw = true
                        bo()
                    end)
                    H(Jo.FocusLost, function(ro)
                        Cw = false
                        bo()
                        if ro then
                            X()
                        end
                    end)
                    H(Jo:GetPropertyChangedSignal("Text"), Dw)
                    H(U.MouseButton1Click, function()
                        if vw() then
                            X()
                        else
                            Jo:CaptureFocus()
                        end
                    end)
                    H(U.MouseEnter, function()
                        Lw = true
                        Dw()
                    end)
                    H(U.MouseLeave, function()
                        Lw = false
                        Dw()
                    end)
                    H(F.MouseButton1Click, function()
                        Jo:CaptureFocus()
                    end)
                    P = {uo, F}
                    for F, F in next, P, nil do
                        H(F.MouseEnter, function()
                            zw = true
                            bo()
                        end)
                        H(F.MouseLeave, function()
                            zw = false
                            bo()
                        end)
                    end
                    bo()
                    if z.flag then
                        K:hook(z.flag, "string", function()
                            return Jo.Text
                        end, function(F)
                            o:set(F, true)
                        end)
                    end
                    return o
                end
                go.player = function(F, z)
                    local X = i(z, {name = "player", icon = "music", empty = "nothing playing", hint = "", clock = nil, callback = nil})
                    go.n = go.n + 1
                    local z, P = jo.frame, jo.va
                    local U = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 146), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, z)
                    F = a("Frame", {Name = B(), Position = UDim2.fromOffset(5, 4), Size = UDim2.fromOffset(64, 64), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.45, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, U)
                    R(F, 6)
                    a("UIStroke", {Color = fo.line, Transparency = 0.62}, F)
                    local z = a("ImageLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 7}, F)
                    R(z, 6)
                    local o = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Image = u(X.icon), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, F)
                    local function F(ro, uo, bo, Uo, Jo, Ro)
                        return a("TextLabel", {Name = B(), Position = UDim2.fromOffset(ro, uo), Size = UDim2.new(1, -(ro + 5), 0, bo), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = Jo, TextSize = Uo, TextTransparency = Ro, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, U)
                    end
                    local ro = F(79, 9, 17, 13, fo.text, 0)
                    local uo = a("ImageLabel", {Name = B(), Position = UDim2.fromOffset(79, 31), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Image = u("user"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, Visible = false, ZIndex = 6}, U)
                    local bo = F(95, 29, 15, 12, fo.dim, 0.15)
                    local Uo = F(79, 49, 14, 11, fo.dim, 0.35)
                    local function F(Jo)
                        return a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(Jo, 0), Position = UDim2.new(Jo, ((Jo == 0) and 5) or -5, 0, 77), Size = UDim2.fromOffset(44, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "0:00", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.2, TextXAlignment = ((Jo == 0) and Enum.TextXAlignment.Left) or Enum.TextXAlignment.Right, ZIndex = 6}, U)
                    end
                    local Jo = F(0)
                    local Ro = F(1)
                    local F = a("Frame", {Name = B(), Position = UDim2.fromOffset(54, 82), Size = UDim2.new(1, -108, 0, 6), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 6}, U)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, F)
                    local zw = a("Frame", {Name = B(), Size = UDim2.new(0, 6, 1, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 7}, F)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, zw)
                    local Cw, Lw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(48, 72), Size = UDim2.new(1, -96, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, U), a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 104), Size = UDim2.fromOffset(0, 40), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, U)
                    a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8)}, Lw)
                    table.insert(wo.rows, {row = U, name = X.name})
                    local vw, Dw, Tw, nw, xw, jw = {row = U, phase = "idle"}, {}, false, 0, 0
                    local U = true
                    local function Aw(ew, dw, cw, rw)
                        local Kw = a("Frame", {Name = B(), Size = UDim2.fromOffset(cw, cw), BackgroundColor3 = (rw and fo.accent) or fo.head, BackgroundTransparency = (rw and 0.05) or 0.12, BorderSizePixel = 0, LayoutOrder = #Dw + 1, ZIndex = 6}, Lw)
                        R(Kw, (rw and 7) or 6)
                        local Lw = a("UIStroke", {Color = fo.line, Transparency = (rw and 1) or 0.62}, Kw)
                        local cw = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset((rw and 18) or 15, (rw and 18) or 15), BackgroundTransparency = 1, Image = u(dw), ImageColor3 = (rw and fo.bg) or fo.dim, ImageTransparency = (rw and 0) or 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, Kw)
                        local dw, Xw = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, Kw), {img = cw, warm = false, lit = false}
                        Xw.paint = function()
                            if rw then
                                O(Kw, W, {BackgroundTransparency = (Xw.warm and 0) or 0.05})
                                return
                            end
                            local yw = Xw.lit or Xw.warm
                            O(Kw, W, {BackgroundTransparency = (Xw.warm and 0) or 0.12})
                            O(Lw, W, {Color = (Xw.lit and fo.accent) or fo.line, Transparency = (Xw.lit and 0.35) or ((Xw.warm and 0.4) or 0.62)})
                            O(cw, W, {ImageColor3 = (yw and fo.text) or fo.dim, ImageTransparency = (yw and 0) or 0.25})
                        end
                        H(dw.MouseEnter, function()
                            Xw.warm = true
                            Xw.paint()
                        end)
                        H(dw.MouseLeave, function()
                            Xw.warm = false
                            Xw.paint()
                        end)
                        H(dw.MouseButton1Click, function()
                            cw.ImageColor3 = (rw and fo.bg) or fo.accent
                            if not (rw) then
                                O(cw, W, {ImageColor3 = ((Xw.lit or Xw.warm) and fo.text) or fo.dim})
                            end
                            K:chime("tap")
                            if X.callback then
                                task.spawn(X.callback, ew)
                            end
                        end)
                        Dw[#Dw + 1] = Xw
                        Dw[ew] = Xw
                        return Xw
                    end
                    Aw("mix", "shuffle", 30)
                    Aw("prev", "skip-back", 30)
                    Aw("toggle", "play", 38, true)
                    Aw("next", "skip-forward", 30)
                    Aw("loop", "repeat", 30)
                    local function Lw(Aw)
                        Aw = math.max(math.floor(tonumber(Aw) or 0), 0)
                        if Aw >= 3600 then
                            return string.format("%d:%02d:%02d", Aw // 3600, (Aw // 60) % 60, Aw % 60)
                        end
                        return string.format("%d:%02d", Aw // 60, Aw % 60)
                    end
                    local function Aw(ew)
                        return UDim2.new(ew, math.floor((6 * (1 - ew)) + 0.5), 1, 0)
                    end
                    local function ew()
                        local dw = jw or (((xw > 0) and math.clamp(nw / xw, 0, 1)) or 0)
                        Jo.Text = Lw(dw * xw)
                        Ro.Text = Lw(xw)
                        zw.Size = Aw(dw)
                    end
                    local function Jo()
                        local Ro, zw = F.AbsolutePosition, F.AbsoluteSize
                        if zw.X <= 0 then
                            return 0
                        end
                        return math.clamp((n.X - Ro.X) / zw.X, 0, 1)
                    end
                    local Ro = {loading = "loading", playing = "playing", paused = "paused", ended = "finished", failed = "can't play this"}
                    vw.load = function(zw, Lw)
                        Lw = ((type(Lw) == "table") and Lw) or nil
                        zw = if Lw and tonumber(Lw.asset) then string.format(w.asset, tonumber(Lw.asset)) else if Lw then if Lw.image then u(Lw.image) else "" else ""
                        if z.Image ~= zw then
                            z.Image = zw
                        end
                        o.Visible = zw == ""
                        ro.Text = (Lw and tostring(Lw.title or "")) or X.empty
                        zw = (Lw and tostring(Lw.author or "")) or ""
                        bo.Text = zw
                        bo.Visible = zw ~= ""
                        uo.Visible = zw ~= ""
                    end
                    vw.status = function(z, z, o)
                        z = tostring(z or "idle")
                        vw.phase = z
                        Uo.Text = (o or Ro[z]) or X.hint
                        Dw.toggle.img.Image = u((((z == "playing") or (z == "loading")) and "pause") or "play")
                    end
                    vw.modes = function(z, z, o)
                        o = tonumber(o) or 0
                        Dw.mix.lit = (z and true) or false
                        Dw.loop.lit = o > 0
                        Dw.loop.img.Image = u(((o == 2) and "repeat-1") or "repeat")
                        Dw.mix.paint()
                        Dw.loop.paint()
                    end
                    vw.progress = function(z, z, o)
                        local ro, uo = math.max(tonumber(z) or 0, 0), math.max(tonumber(o) or 0, 0)
                        nw, xw = ro, uo
                        ew()
                    end
                    vw.scrub = function(z, z)
                        U = z ~= false
                    end
                    H(Cw.InputBegan, function(z)
                        if z.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if z.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                        end
                        if Tw then
                            return
                        elseif xw <= 0 then
                            return
                        elseif not (U) then
                            return
                        end
                        Tw = true
                        To(1)
                        P.ScrollingEnabled = false
                        O(F, W, {BackgroundTransparency = 0})
                        K:chime("tap")
                        while true do
                            local U = Tw and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (z.UserInputState ~= Enum.UserInputState.End))
                            if not U then
                                break
                            end
                            jw = Jo()
                            ew()
                            task.wait()
                        end
                        Tw = false
                        P.ScrollingEnabled = true
                        To(-1)
                        O(F, W, {BackgroundTransparency = 0.12})
                        z = jw
                        jw = nil
                        if z then
                            nw = z * xw
                            ew()
                            if X.callback then
                                task.spawn(X.callback, "seek", z)
                            end
                        end
                    end)
                    H(Cw.InputEnded, function(F)
                        if F.UserInputType == Enum.UserInputType.MouseButton1 then
                            Tw = false
                        elseif F.UserInputType == Enum.UserInputType.Touch then
                            Tw = false
                        end
                    end)
                    H(C.InputEnded, function(F)
                        if F.UserInputType == Enum.UserInputType.MouseButton1 then
                            Tw = false
                        elseif F.UserInputType == Enum.UserInputType.Touch then
                            Tw = false
                        end
                    end)
                    local F = 0
                    H(L.Heartbeat, function()
                        if Tw then
                            return
                        elseif type(X.clock) ~= "function" then
                            return
                        elseif io.Visible then
                            if not (K.shown) then
                                return
                            end
                        else
                            return
                        end
                        local z = os.clock()
                        if (z - F) < 0.1 then
                            return
                        end
                        F = z
                        local F, z, P = pcall(X.clock)
                        if F then
                            vw:progress(z, P)
                        end
                    end)
                    vw:load(nil)
                    vw:status("idle")
                    vw:modes(false, 0)
                    ew()
                    return vw
                end
                go.color = function(F, z)
                    local X = i(z, {name = "color", default = fo.accent, flag = nil, callback = nil})
                    if X.key and (typeof(fo[X.key]) == "Color3") then
                        local z = X.callback
                        X.default = fo[X.key]
                        X.callback = function(P)
                            K:recolor(X.key, P)
                            if z then
                                z(P)
                            end
                        end
                    end
                    go.n = go.n + 1
                    local z, P = jo.frame, jo.va
                    local U, o, ro = jo.vb, 178, 178
                    local uo = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = go.n, ZIndex = 5}, z)
                    local bo = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(5, 0), Size = UDim2.new(1, -42, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = X.name, TextColor3 = fo.dim, TextSize = 13, TextTransparency = 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, uo)
                    local Uo = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(26, 16), BackgroundColor3 = X.default, BorderSizePixel = 0, ZIndex = 6}, uo)
                    R(Uo, 4)
                    local Jo = a("UIStroke", {Color = fo.line, Transparency = 0.25}, Uo)
                    F = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, Uo)
                    R(F, 4)
                    so(F, 90, {NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)})
                    local Ro, zw = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -3, 0.5, 0), Size = UDim2.fromOffset(32, 22), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, uo), a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, Visible = false, ZIndex = 29}, Oo)
                    local Cw = (No and a("Frame", {Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 30}, Oo)) or nil
                    local No = (Cw and a("UIShadow", {Color = fo.bg, BlurRadius = UDim.new(0, 16), Offset = UDim2.fromOffset(0, 5), Spread = UDim2.fromOffset(-3, -3), Transparency = 1, ZIndex = -1}, Cw)) or nil
                    if Cw then
                        R(Cw, 8)
                    end
                    local Lw = t({Name = B(), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = fo.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, Visible = false, ZIndex = 31}, Oo)
                    R(Lw, 8)
                    a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, Lw)
                    a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 1}, Lw)
                    z = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 40}, Lw)
                    R(z, 8)
                    a("UIStroke", {Color = fo.line, Transparency = 0.6}, z)
                    local vw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 0, 110), BackgroundColor3 = Color3.fromHSV(0, 1, 1), BorderSizePixel = 0, ZIndex = 32}, Lw)
                    R(vw, 6)
                    z = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 33}, vw)
                    R(z, 6)
                    a("UIGradient", {Color = ColorSequence.new(Color3.new(1, 1, 1)), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, z)
                    F = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BorderSizePixel = 0, ZIndex = 33}, vw)
                    R(F, 6)
                    a("UIGradient", {Color = ColorSequence.new(Color3.new()), Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})}, F)
                    a("UIStroke", {Color = fo.panel, Thickness = 1.5}, vw)
                    local F = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(9, 9), BackgroundColor3 = fo.accent, BorderSizePixel = 0, ZIndex = 34}, vw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, F)
                    a("UIStroke", {Color = fo.bg, Transparency = 0.25}, F)
                    local Dw = a("Frame", {Name = B(), Active = true, Position = UDim2.fromOffset(10, 128), Size = UDim2.new(1, -20, 0, 10), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 32}, Lw)
                    R(Dw, 5)
                    a("UIStroke", {Color = fo.panel, Thickness = 1.5}, Dw)
                    z = {}
                    for Tw = 0, 6, 1 do
                        table.insert(z, ColorSequenceKeypoint.new(Tw / 6, Color3.fromHSV(Tw / 6, 1, 1)))
                    end
                    a("UIGradient", {Color = ColorSequence.new(z)}, Dw)
                    local Tw = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(4, 16), BackgroundColor3 = fo.accent, BorderSizePixel = 0, ZIndex = 34}, Dw)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, Tw)
                    a("UIStroke", {Color = fo.bg, Transparency = 0.25}, Tw)
                    local nw = a("TextBox", {Name = B(), Position = UDim2.fromOffset(10, 146), Size = UDim2.new(1, -78, 0, 22), BackgroundColor3 = fo.head, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, Text = Q(X.default), TextColor3 = fo.text, TextSize = 13, ZIndex = 32}, Lw)
                    R(nw, 5)
                    local xw = a("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = fo.line, Transparency = 0.65}, nw)
                    local function jw(Aw, ew)
                        local dw = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, Aw, 0, 147), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u(ew), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 32}, Lw)
                        R(dw, 5)
                        H(dw.MouseEnter, function()
                            O(dw, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.4})
                        end)
                        H(dw.MouseLeave, function()
                            O(dw, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                        end)
                        return dw
                    end
                    local Aw = jw(-34, "copy")
                    local ew, dw = jw(-10, "clipboard-paste"), {row = uo, on = false}
                    dw.color = X.default
                    dw.up = false
                    local jw, cw = {h = 0, s = 1, v = 1, hold = false}, false
                    table.insert(wo.rows, {row = uo, name = X.name})
                    jw.h, jw.s, jw.v = Color3.toHSV(X.default)
                    local function rw()
                        O(Jo, W, {Transparency = ((dw.on or cw) and 0) or 0.25})
                        O(bo, W, {TextTransparency = ((dw.on or cw) and 0.1) or 0.35})
                        O(Uo, W, {Size = UDim2.fromOffset(((dw.on or cw) and 28) or 26, ((dw.on or cw) and 17) or 16)})
                    end
                    local function bo(Jo, Kw)
                        local Xw, yw, Pw = Color3.fromHSV(jw.h, jw.s, jw.v), UDim2.fromScale(jw.s, 1 - jw.v), UDim2.new(jw.h, 0, 0.5, 0)
                        if Kw then
                            F.Position = yw
                            Tw.Position = Pw
                            F.BackgroundColor3 = Xw
                            vw.BackgroundColor3 = Color3.fromHSV(jw.h, 1, 1)
                            Uo.BackgroundColor3 = Xw
                        else
                            O(F, b, {Position = yw, BackgroundColor3 = Xw})
                            O(Tw, b, {Position = Pw})
                            O(vw, b, {BackgroundColor3 = Color3.fromHSV(jw.h, 1, 1)})
                            O(Uo, b, {BackgroundColor3 = Xw})
                        end
                        if not (nw:IsFocused()) then
                            nw.Text = Q(Xw)
                        end
                        dw.color = Xw
                        if Jo then
                            if X.callback then
                                task.spawn(X.callback, Xw)
                            end
                        end
                    end
                    local function F()
                        local Jo, Tw, Kw, Xw = l(Oo), Z(Oo), l(Uo), Z(Uo)
                        local yw, Pw = ((Kw.X - Jo.X) + Xw.X) - o, (dw.up and ((Kw.Y - Jo.Y) - 6)) or (((Kw.Y - Jo.Y) + Xw.Y) + 6)
                        yw = if (yw + o) > (Tw.X - 8) then (Tw.X - 8) - o else yw
                        Lw.Position = UDim2.fromOffset(math.floor(math.max(yw, 8) + 0.5), math.floor(Pw + 0.5))
                        if Cw then
                            Cw.Position = Lw.Position
                        end
                    end
                    local function Jo()
                        local Tw = Y(Lw)
                        local Kw = (dw.on and 0) or 1
                        I(Lw, (dw.on and 0.34) or 0.26, (dw.on and k) or S, function(Xw)
                            local yw = Tw + ((Kw - Tw) * Xw)
                            N(Lw, yw)
                            if Cw then
                                Cw.BackgroundTransparency = yw
                                No.Transparency = 0.35 + (0.65 * yw)
                            end
                            if Xw >= 1 then
                                Lw.Visible = dw.on
                                if Cw then
                                    Cw.Visible = dw.on
                                end
                            end
                        end)
                    end
                    local No
                    local function Tw()
                        if No then
                            No:Disconnect()
                            No = nil
                        end
                    end
                    local function Kw()
                        if Do > 0 then
                            return
                        end
                        dw:setopen(false)
                    end
                    local function Xw()
                        if Do > 0 then
                            F()
                            return
                        end
                        local Do = ao.open
                        if (if Do then not io.Visible else not Do) or not uo.Visible then
                            dw:setopen(false)
                            return
                        end
                        local uo, yw, Pw, _w, uw, ww = P.AbsolutePosition, P.AbsoluteSize, U.AbsolutePosition, U.AbsoluteSize, Uo.AbsolutePosition, Uo.AbsoluteSize
                        Do = uw.Y + (ww.Y * 0.5)
                        if (((Do < uo.Y) or (Do > (uo.Y + yw.Y))) or (Do < Pw.Y)) or (Do > (Pw.Y + _w.Y)) then
                            dw:setopen(false)
                            return
                        end
                        F()
                    end
                    dw.setopen = function(U, U)
                        U = (U and true) or false
                        if dw.on == U then
                            return
                        end
                        dw.on = U
                        if U then
                            eo()
                            local U, Do, eo, uo = l(Oo), Z(Oo), l(Uo), Z(Uo)
                            local l, Uo = (Do.Y - (((eo.Y - U.Y) + uo.Y) + 6)) - 6, (eo.Y - U.Y) - 12
                            dw.up = (l < ro) and (Uo > l)
                            Lw.AnchorPoint = Vector2.new(0, (dw.up and 1) or 0)
                            Lw.Size = UDim2.fromOffset(o, ro)
                            Lw.Visible = true
                            zw.Visible = true
                            if Cw then
                                Cw.AnchorPoint = Lw.AnchorPoint
                                Cw.Size = Lw.Size
                                Cw.Visible = true
                            end
                            F()
                            no, xo = Kw, Lw
                            Tw()
                            No = L.RenderStepped:Connect(Xw)
                        else
                            Tw()
                            zw.Visible = false
                            if no == Kw then
                                no, xo = nil, nil
                            end
                            if nw:IsFocused() then
                                nw:ReleaseFocus()
                            end
                        end
                        rw()
                        Jo()
                    end
                    dw.set = function(F, F)
                        F = if typeof(F) == "string" then Fo(F) else F
                        if typeof(F) ~= "Color3" then
                            return
                        end
                        jw.h, jw.s, jw.v = Color3.toHSV(F)
                        bo(true)
                    end
                    dw.get = function(F)
                        return dw.color
                    end
                    local function F(U, l)
                        H(U.InputBegan, function(o)
                            if o.UserInputType ~= Enum.UserInputType.MouseButton1 then
                                if o.UserInputType ~= Enum.UserInputType.Touch then
                                    return
                                end
                            end
                            if jw.hold then
                                return
                            end
                            jw.hold = true
                            To(1)
                            P.ScrollingEnabled = false
                            while jw.hold and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (o.UserInputState ~= Enum.UserInputState.End)) do
                                l()
                                bo(true)
                                task.wait()
                            end
                            jw.hold = false
                            P.ScrollingEnabled = true
                            To(-1)
                        end)
                        H(U.InputEnded, function(P)
                            if P.UserInputType == Enum.UserInputType.MouseButton1 then
                                jw.hold = false
                            elseif P.UserInputType == Enum.UserInputType.Touch then
                                jw.hold = false
                            end
                        end)
                    end
                    F(vw, function()
                        local P, U = vw.AbsolutePosition, vw.AbsoluteSize
                        jw.s = math.clamp((n.X - P.X) / U.X, 0, 1)
                        jw.v = 1 - math.clamp((n.Y - P.Y) / U.Y, 0, 1)
                    end)
                    F(Dw, function()
                        local F, P = Dw.AbsolutePosition, Dw.AbsoluteSize
                        jw.h = math.clamp((n.X - F.X) / P.X, 0, 1)
                    end)
                    H(C.InputEnded, function(F)
                        if F.UserInputType == Enum.UserInputType.MouseButton1 then
                            jw.hold = false
                        elseif F.UserInputType == Enum.UserInputType.Touch then
                            jw.hold = false
                        end
                    end)
                    H(nw.Focused, function()
                        To(1)
                        O(xw, W, {Transparency = 0.35})
                    end)
                    H(nw.FocusLost, function()
                        To(-1)
                        O(xw, W, {Transparency = 0.65})
                        local F = Fo(nw.Text)
                        if F then
                            jw.h, jw.s, jw.v = Color3.toHSV(F)
                        end
                        bo(true)
                    end)
                    local function F(n)
                        n.ImageColor3 = fo.accent
                        n.ImageTransparency = 0
                        O(n, W, {ImageColor3 = fo.dim, ImageTransparency = 0.25})
                    end
                    H(Aw.MouseButton1Click, function()
                        if x then
                            pcall(x, Q(dw.color))
                        end
                        F(Aw)
                        K:chime("tap")
                    end)
                    H(ew.MouseButton1Click, function()
                        local n = Fo(j and select(2, pcall(j)))
                        if n then
                            jw.h, jw.s, jw.v = Color3.toHSV(n)
                            bo(true)
                            F(ew)
                            K:chime("tap")
                        end
                    end)
                    H(zw.MouseButton1Click, Kw)
                    H(Ro.MouseButton1Click, function()
                        dw:setopen(not dw.on)
                        K:chime("flip")
                    end)
                    H(Ro.MouseEnter, function()
                        cw = true
                        rw()
                    end)
                    H(Ro.MouseLeave, function()
                        cw = false
                        rw()
                    end)
                    bo(false, true)
                    rw()
                    z = X.flag or (X.key and ("theme|" .. X.key))
                    K:hook(z or (mo .. ("|" .. X.name)), "color", function()
                        return dw.color
                    end, function(F)
                        dw:set(F)
                    end)
                    return dw
                end
                go.name = M.name
                go.trail = Qo
                go.seek = wo
                go.els = {}
                for F, F in next, J, nil do
                    local z = go[F]
                    go[F] = function(n, X)
                        X = if type(X) ~= "table" then {name = X} else X
                        local P, U, J = jo.up, g(z, n, X)
                        local z = {kind = F}
                        z.name = X.name
                        z.id = (X.flag or (((F == "color") and X.key) and ("theme|" .. X.key))) or (mo .. ("|" .. tostring(X.name)))
                        z.item = J
                        z.sec = go
                        z.tab = Qo
                        z.bag = U
                        z.up = P
                        z.cb = X.callback
                        z.kids = {}
                        z.pre = {}
                        z.post = {}
                        if F ~= "label" then
                            z.fire = y(z)
                            X.callback = z.fire
                        end
                        if type(J.get) == "function" then
                            U, n = pcall(J.get, J)
                            if U then
                                z.last = n
                            end
                        end
                        J.rec = z
                        if J.options then
                            J.options.up = z
                        end
                        J.kill = function(F)
                            s(z)
                        end
                        if P then
                            P.kids[#P.kids + 1] = z
                        end
                        go.els[#go.els + 1] = z
                        K.els[#K.els + 1] = z
                        return J
                    end
                end
                return go
            end
            f.color = function(F, z)
                local n = i(z, {name = "color", default = fo.accent, side = "left", flag = nil, callback = nil})
                if n.key and (typeof(fo[n.key]) == "Color3") then
                    local z = n.callback
                    n.default = fo[n.key]
                    n.callback = function(X)
                        K:recolor(n.key, X)
                        if z then
                            z(X)
                        end
                    end
                end
                F = ko(n.side)
                local z, X = sw(F, 196)
                table.insert(Io, {slot = X, name = n.name, rows = {}})
                F = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, z)
                R(F, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, F)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, z), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -38, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, F)
                X = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = n.default, BorderSizePixel = 0, ZIndex = 7}, F)
                a("UICorner", {CornerRadius = UDim.new(1, 0)}, X)
                a("UIStroke", {Color = fo.line, Transparency = 0.35}, X)
                local y = {card = z}
                y.color = n.default
                y.chip = X
                local X = {}
                y.apply = function(P, U)
                    y.color = P
                    if U then
                        if n.callback then
                            task.spawn(n.callback, P)
                        end
                    end
                end
                y.set = function(P, P)
                    P = if typeof(P) == "string" then Fo(P) else P
                    if typeof(P) == "Color3" then
                        X.pull(P)
                    end
                end
                y.get = function(P)
                    return y.color
                end
                local function P(U, J)
                    local M = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, U, 0, 175), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u(J), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, z)
                    R(M, 5)
                    H(M.MouseEnter, function()
                        O(M, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.4})
                    end)
                    H(M.MouseLeave, function()
                        O(M, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                    end)
                    return M
                end
                local U = P(-32, "copy")
                local J = P(-10, "clipboard-paste")
                local function P(M)
                    M.ImageColor3 = fo.accent
                    M.ImageTransparency = 0
                    O(M, W, {ImageColor3 = fo.dim, ImageTransparency = 0.25})
                end
                H(U.MouseButton1Click, function()
                    if x then
                        pcall(x, Q(y.color))
                    end
                    P(U)
                end)
                H(J.MouseButton1Click, function()
                    local x = Fo(j and select(2, pcall(j)))
                    if x then
                        X.pull(x)
                        P(J)
                    end
                end)
                Vo(z, y, X)
                F = n.flag or (n.key and ("theme|" .. n.key))
                K:hook(F or (Qo .. ("|" .. n.name)), "color", function()
                    return y.color
                end, function(F)
                    y:set(F)
                end)
                return y
            end
            f.configs = function(F, z)
                z = i(z, {name = "Configs", side = "left"})
                F = ko(z.side)
                local n, x = sw(F, 266)
                table.insert(Io, {slot = x, name = z.name, rows = {}})
                F = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, n)
                R(F, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, F)
                a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u("save"), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, F)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = z.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, F)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, n), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local F = a("ScrollingFrame", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, 128), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ZIndex = 6}, n)
                R(F, 6)
                a("UIStroke", {Color = fo.line, Transparency = 0.74}, F)
                local z = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, F)
                a("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, F)
                H(z:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                    F.CanvasSize = UDim2.fromOffset(0, q(z).Y + 8)
                end)
                local z = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, 128), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "no configs yet", TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.5, Visible = false, ZIndex = 7}, n)
                local x = a("TextBox", {Name = B(), Position = UDim2.fromOffset(10, 174), Size = UDim2.new(1, -20, 0, 26), BackgroundColor3 = fo.head, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = fo.dim, PlaceholderText = "config name", Text = "", TextColor3 = fo.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, n)
                R(x, 6)
                a("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, x)
                local j = a("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = fo.line, Transparency = 0.6}, x)
                local X = a("Frame", {Name = B(), Position = UDim2.fromOffset(10, 208), Size = UDim2.new(1, -20, 0, 28), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, n)
                a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6)}, X)
                local y, P, U = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(11, 242), Size = UDim2.new(1, -22, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, n), 0, false
                local function J(M, l, o)
                    P += 1
                    U = (o and true) or false
                    local Q = P
                    y.Text = M
                    y.TextColor3 = l or fo.dim
                    O(y, b, {TextTransparency = 0.2})
                    if o then
                        return
                    end
                    task.delay(1.9, function()
                        if P == Q then
                            O(y, W, {TextTransparency = 1})
                        end
                    end)
                end
                local function M()
                    if not (U) then
                        return
                    end
                    P += 1
                    U = false
                    O(y, W, {TextTransparency = 1})
                end
                local y, P, U = {}
                local function l(o)
                    local Q = P
                    local Fo, Do, no = Q == o.name, o.head, {}
                    no.BackgroundTransparency = (Fo and 0.02) or 0.06
                    O(Do, W, no)
                    Do, Q, no = o.tint, {}, (Fo and 0.12) or ((o.warm and 0.5) or 1)
                    Q.BackgroundTransparency = no
                    O(Do, W, Q)
                    Do, Q = o.edge, {}
                    Q.Transparency = (Fo and 0.72) or 1
                    O(Do, W, Q)
                    O(o.bar, W, {Size = UDim2.new(0, 3, 0, (Fo and 13) or 0), BackgroundTransparency = (Fo and 0.05) or 1})
                    O(o.img, W, {ImageTransparency = (Fo and 0) or ((o.warm and 0.15) or 0.4), ImageColor3 = (Fo and fo.text) or fo.dim})
                    O(o.lbl, W, {TextTransparency = (Fo and 0) or ((o.warm and 0.15) or 0.4), TextColor3 = (Fo and fo.text) or fo.dim})
                end
                local function o()
                    for Q, Q in next, y, nil do
                        l(Q)
                    end
                end
                local function Q(Fo)
                    P = Fo
                    x.Text = Fo or ""
                    o()
                end
                local function o()
                    local Fo = Eo(x.Text) or P
                    if not (Fo) then
                        J("type a name first")
                        return
                    end
                    if K:store(Fo) then
                        P = Fo
                        J("saved " .. Fo, fo.text)
                        Po()
                    else
                        J("could not write the file")
                    end
                end
                local function Fo(Do)
                    local no = Eo(Do) or P
                    if not (no) then
                        J("select a config first")
                        return
                    end
                    if K:fetch(no) then
                        Q(no)
                        J("loaded " .. no, fo.text)
                    else
                        J("could not read the file")
                    end
                end
                local function Do()
                    local no = P or Eo(x.Text)
                    if not (no) then
                        J("select a config first")
                        return
                    end
                    if K:erase(no) then
                        P = nil
                        x.Text = ""
                        J("deleted " .. no, fo.text)
                        Po()
                    else
                        J("could not delete the file")
                    end
                end
                local function no()
                    local xo = Eo(x.Text)
                    if not (P) then
                        J("select a config first")
                        return
                    end
                    if not (xo) then
                        J("type a new name")
                        return
                    end
                    local jo = K:retitle(P, xo)
                    if jo then
                        Q(jo)
                        J("renamed to " .. jo, fo.text)
                        Po()
                    else
                        J("could not rename the file")
                    end
                end
                local function xo(jo)
                    for eo, eo in next, y, nil do
                        for ro, ro in next, eo.cx, nil do
                            ro:Disconnect()
                        end
                        eo.head:Destroy()
                    end
                    table.clear(y)
                    if P then
                        if not (table.find(jo, P)) then
                            P = nil
                        end
                    end
                    z.Visible = #jo == 0
                    for z, eo in next, jo, nil do
                        local jo = {name = eo, warm = false, cx = {}}
                        jo.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 25), BackgroundColor3 = fo.side, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = z, ZIndex = 6}, F)
                        R(jo.head, 6)
                        jo.edge = a("UIStroke", {Color = fo.line, Transparency = 1}, jo.head)
                        jo.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, jo.head)
                        R(jo.tint, 6)
                        so(jo.tint, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 0.55)})
                        jo.bar = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 1, 0.5, 0), Size = UDim2.new(0, 3, 0, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, jo.head)
                        a("UICorner", {CornerRadius = UDim.new(1, 0)}, jo.bar)
                        jo.img = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u("file-text"), ImageColor3 = fo.dim, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, jo.head)
                        jo.lbl = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -36, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = eo, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, jo.head)
                        jo.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 8}, jo.head)
                        table.insert(jo.cx, jo.btn.MouseEnter:Connect(function()
                            jo.warm = true
                            l(jo)
                        end))
                        table.insert(jo.cx, jo.btn.MouseLeave:Connect(function()
                            jo.warm = false
                            l(jo)
                        end))
                        table.insert(jo.cx, jo.btn.MouseButton1Click:Connect(function()
                            local eo, ro = os.clock(), P
                            if ro == jo.name then
                                if (eo - (U or 0)) < 0.4 then
                                    U = nil
                                    Fo(jo.name)
                                    return
                                end
                            end
                            U = eo
                            Q(jo.name)
                        end))
                        y[z] = jo
                        task.delay((z - 1) * 0.03, function()
                            if jo.head.Parent then
                                l(jo)
                            end
                        end)
                    end
                end
                local z = 0
                local function y(U, l, jo)
                    z += 1
                    local eo = a("ImageButton", {Name = B(), Size = UDim2.new(0.25, -4.5, 1, 0), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, Image = "", LayoutOrder = z, ZIndex = 6}, X)
                    R(eo, 6)
                    local z = a("UIStroke", {Color = fo.line, Transparency = 0.78}, eo)
                    local X = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1, Image = u(U), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, eo)
                    H(eo.MouseEnter, function()
                        O(eo, W, {BackgroundTransparency = 0})
                        O(z, W, {Transparency = 0.45})
                        O(X, W, {ImageTransparency = 0, ImageColor3 = fo.text})
                        J(l, fo.dim, true)
                    end)
                    H(eo.MouseLeave, function()
                        O(eo, W, {BackgroundTransparency = 0.12})
                        O(z, W, {Transparency = 0.78})
                        O(X, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim})
                        M()
                    end)
                    H(eo.MouseButton1Click, function()
                        X.ImageColor3 = fo.accent
                        O(X, W, {ImageColor3 = fo.text})
                        K:chime("tap")
                        jo()
                    end)
                    return eo
                end
                y("save", "save current settings", o)
                y("folder", "load selected config", Fo)
                y("file-text", "rename selected config", no)
                y("trash-2", "delete selected config", Do)
                H(x.Focused, function()
                    O(j, W, {Transparency = 0.35})
                end)
                H(x.FocusLost, function(z)
                    O(j, W, {Transparency = 0.6})
                    if z then
                        o()
                    end
                end)
                K:watch(xo)
                y = {card = n, list = F, refresh = function()
                    xo(K:roster())
                end, get = function(F)
                    F = P
                    return F
                end, select = function(F, F)
                    Q(Eo(F))
                end}
                return y
            end
            f.files = function(F, z)
                local n = i(z, {name = "Files", icon = "file-text", side = "left", height = 150, empty = "nothing here", list = nil, state = nil, pick = nil, open = nil, tap = nil, buttons = {}})
                local z, x = math.max(math.floor(tonumber(n.height) or 150), 60), ko(n.side)
                local j, X = sw(x, z + 100)
                local y = Color3.fromRGB(255, 96, 96)
                table.insert(Io, {slot = X, name = n.name, rows = {}})
                X = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, j)
                R(X, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, X)
                a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(n.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, X)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -96, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, X)
                local P = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 56, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, X)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, j), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local U = a("ScrollingFrame", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, z), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ZIndex = 6}, j)
                R(U, 6)
                a("UIStroke", {Color = fo.line, Transparency = 0.74}, U)
                local J = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, U)
                a("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, U)
                H(J:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                    U.CanvasSize = UDim2.fromOffset(0, q(J).Y + 8)
                end)
                local J = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, z), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.empty, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.5, TextWrapped = true, Visible = false, ZIndex = 7}, j)
                F = a("Frame", {Name = B(), Position = UDim2.fromOffset(10, 46 + z), Size = UDim2.new(1, -20, 0, 28), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, j)
                a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6)}, F)
                local M, l, o = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(11, 80 + z), Size = UDim2.new(1, -22, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, j), 0, false
                local function Q(Fo, Do, no)
                    l += 1
                    o = (no and true) or false
                    local xo = l
                    M.Text = tostring(Fo)
                    M.TextColor3 = Do or fo.dim
                    O(M, b, {TextTransparency = 0.2})
                    if no then
                        return
                    end
                    task.delay(2.4, function()
                        if l == xo then
                            O(M, W, {TextTransparency = 1})
                        end
                    end)
                end
                local function Fo()
                    if not (o) then
                        return
                    end
                    l += 1
                    o = false
                    O(M, W, {TextTransparency = 1})
                end
                local function M(l)
                    if type(n.state) ~= "function" then
                        return nil
                    end
                    local o, Do = pcall(n.state, l)
                    return (o and Do) or nil
                end
                local l, o, Do = {}
                local function no()
                    local xo = 0
                    for jo, jo in next, l, nil do
                        xo = if jo.st == "on" then xo + 1 else xo
                    end
                    P.Text = ((#l > 0) and (xo .. ("/" .. #l))) or ""
                end
                local function P(xo)
                    local jo = o
                    local eo, ro = jo == xo.name, M(xo.name)
                    jo = (ro == "on") or (ro == "err")
                    xo.st = ro
                    local M, Po = xo.head, {}
                    Po.BackgroundTransparency = (eo and 0.02) or 0.06
                    O(M, W, Po)
                    local M, uo, wo = xo.tint, {}, (eo and 0.12) or ((xo.warm and 0.5) or 1)
                    uo.BackgroundTransparency = wo
                    O(M, W, uo)
                    wo, M = xo.edge, {}
                    M.Transparency = (eo and 0.72) or 1
                    O(wo, W, M)
                    O(xo.bar, W, {Size = UDim2.new(0, 3, 0, (eo and 13) or 0), BackgroundTransparency = (eo and 0.05) or 1})
                    O(xo.img, W, {ImageTransparency = (eo and 0) or ((xo.warm and 0.15) or 0.4), ImageColor3 = (eo and fo.text) or fo.dim})
                    O(xo.lbl, W, {TextTransparency = (eo and 0) or ((xo.warm and 0.15) or 0.4), TextColor3 = (eo and fo.text) or fo.dim})
                    Po, uo = xo.dot, {BackgroundColor3 = ((ro == "err") and y) or fo.accent, BackgroundTransparency = (jo and 0.05) or 0.8}
                    uo.Size = UDim2.fromOffset((jo and 7) or 4, (jo and 7) or 4)
                    O(Po, W, uo)
                end
                local function M()
                    for xo, xo in next, l, nil do
                        P(xo)
                    end
                    no()
                end
                local function xo(jo)
                    o = jo
                    M()
                    if type(n.pick) == "function" then
                        task.spawn(n.pick, jo)
                    end
                end
                local function jo(eo)
                    for ro, ro in next, l, nil do
                        for Po, Po in next, ro.cx, nil do
                            Po:Disconnect()
                        end
                        ro.head:Destroy()
                    end
                    table.clear(l)
                    if o then
                        if not (table.find(eo, o)) then
                            o = nil
                        end
                    end
                    J.Visible = #eo == 0
                    for J, ro in next, eo, nil do
                        local eo = {name = ro, warm = false, cx = {}}
                        eo.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 25), BackgroundColor3 = fo.side, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = J, ZIndex = 6}, U)
                        R(eo.head, 6)
                        eo.edge = a("UIStroke", {Color = fo.line, Transparency = 1}, eo.head)
                        eo.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, eo.head)
                        R(eo.tint, 6)
                        so(eo.tint, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 0.55)})
                        eo.bar = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 1, 0.5, 0), Size = UDim2.new(0, 3, 0, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, eo.head)
                        a("UICorner", {CornerRadius = UDim.new(1, 0)}, eo.bar)
                        eo.img = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u("code"), ImageColor3 = fo.dim, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, eo.head)
                        eo.lbl = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -50, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = ro, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, eo.head)
                        eo.dot = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -13, 0.5, 0), Size = UDim2.fromOffset(4, 4), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, eo.head)
                        a("UICorner", {CornerRadius = UDim.new(1, 0)}, eo.dot)
                        eo.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 8}, eo.head)
                        table.insert(eo.cx, eo.btn.MouseEnter:Connect(function()
                            eo.warm = true
                            P(eo)
                        end))
                        table.insert(eo.cx, eo.btn.MouseLeave:Connect(function()
                            eo.warm = false
                            P(eo)
                        end))
                        table.insert(eo.cx, eo.btn.MouseButton1Click:Connect(function()
                            local ro = os.clock()
                            if type(n.tap) == "function" then
                                if (ro - (Do or 0)) < 0.3 then
                                    return
                                end
                                Do = ro
                                K:chime("tap")
                                xo(eo.name)
                                task.spawn(n.tap, eo.name)
                                return
                            end
                            local Po = o
                            if Po == eo.name then
                                if (ro - (Do or 0)) < 0.4 then
                                    Do = nil
                                    if type(n.open) == "function" then
                                        task.spawn(n.open, eo.name)
                                    end
                                    return
                                end
                            end
                            Do = ro
                            K:chime("tap")
                            xo(eo.name)
                        end))
                        l[J] = eo
                        task.delay((J - 1) * 0.03, function()
                            if eo.head.Parent then
                                P(eo)
                                no()
                            end
                        end)
                    end
                    no()
                end
                x, X, z = math.max(#n.buttons, 1), next, n.buttons
                for P, J in X, z, nil do
                    local z = a("ImageButton", {Name = B(), Size = UDim2.new(1 / x, -math.ceil((6 * (x - 1)) / x), 1, 0), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, Image = "", LayoutOrder = P, ZIndex = 6}, F)
                    R(z, 6)
                    local F = a("UIStroke", {Color = fo.line, Transparency = 0.78}, z)
                    local X = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1, Image = u(J.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, z)
                    H(z.MouseEnter, function()
                        O(z, W, {BackgroundTransparency = 0})
                        O(F, W, {Transparency = 0.45})
                        O(X, W, {ImageTransparency = 0, ImageColor3 = fo.text})
                        Q(J.tip or "", fo.dim, true)
                    end)
                    H(z.MouseLeave, function()
                        O(z, W, {BackgroundTransparency = 0.12})
                        O(F, W, {Transparency = 0.78})
                        O(X, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim})
                        Fo()
                    end)
                    H(z.MouseButton1Click, function()
                        X.ImageColor3 = fo.accent
                        O(X, W, {ImageColor3 = fo.text})
                        K:chime("tap")
                        local F = J.fn or J.callback
                        if type(F) == "function" then
                            task.spawn(F, o)
                        end
                    end)
                end
                x = {card = j, list = U, bad = y, refresh = function(F, F)
                    if type(F) ~= "table" then
                        F = {}
                        if type(n.list) == "function" then
                            local z, j = pcall(n.list)
                            F = if z then if type(j) == "table" then j else F else F
                        else
                        end
                    else
                    end
                    jo(F)
                end, paint = function(F)
                    M()
                end, get = function(F)
                    F = o
                    return F
                end, select = function(F, F)
                    xo(F)
                end, say = function(F, F, z, n)
                    Q(F, z, n)
                end}
                x:refresh()
                return x
            end
            f.chat = function(F, z)
                local n = i(z, {name = "chat", icon = "users", side = "full", hint = "type a message", empty = "no messages yet", max = 200, keep = 100, send = nil, pick = nil, context = nil})
                local z = ko(n.side)
                local x = math.max(math.floor(Z(z.frame).Y) - 4, 220)
                local j, X = sw(z, x)
                table.insert(Io, {slot = X, name = n.name, rows = {}})
                F = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, j)
                R(F, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, F)
                a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(n.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, F)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -150, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, F)
                local y = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 120, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.3, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, F)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, j), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local P = a("ScrollingFrame", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 1, -84), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 6}, j)
                R(P, 6)
                a("UIStroke", {Color = fo.line, Transparency = 0.74}, P)
                local U = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, P)
                a("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, P)
                local J = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 1, -84), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.empty, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.5, TextWrapped = true, ZIndex = 7}, j)
                local M = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.new(1, -66, 0, 28), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, j)
                R(M, 6)
                local l = a("UIStroke", {Color = fo.line, Transparency = 0.62}, M)
                local o = a("TextBox", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = fo.dim, PlaceholderText = n.hint, Text = "", TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, M)
                a("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, o)
                local Q = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -10), Size = UDim2.fromOffset(40, 28), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, Image = "", ZIndex = 6}, j)
                R(Q, 6)
                local Fo = a("UIStroke", {Color = fo.line, Transparency = 0.62}, Q)
                local Do, no, xo, jo, eo, ro, Po = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1, Image = u("send"), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, Q), {}, 0, 0, true, false, false
                local function uo()
                    return math.max(P.CanvasSize.Y.Offset - Z(P).Y, 0)
                end
                local function wo()
                    O(M, W, {BackgroundTransparency = ((ro or Po) and 0) or 0.12})
                    local mo, Eo = {}, (ro and 0.3) or ((Po and 0.45) or 0.62)
                    mo.Transparency = Eo
                    O(l, W, mo)
                end
                local function mo(Eo, bo, Uo)
                    jo += 1
                    local Jo = jo
                    y.Text = tostring(Eo)
                    y.TextColor3 = bo or fo.text
                    O(y, b, {TextTransparency = 0.05})
                    task.delay(Uo or 2.6, function()
                        if jo == Jo then
                            if y.Parent then
                                y.Text = X.base or ""
                                y.TextColor3 = fo.dim
                                O(y, W, {TextTransparency = 0.3})
                            end
                        end
                    end)
                end
                local function Eo()
                    l.Color = fo.accent
                    l.Transparency = 0.1
                    O(l, W, {Color = fo.line, Transparency = (ro and 0.3) or 0.62})
                    I(M, 0.26, k, function(l)
                        M.Position = UDim2.new(0, 10 + math.floor(((math.sin((l * 3.141592653589793) * 3) * 4) * (1 - l)) + 0.5), 1, -10)
                    end)
                end
                local function l()
                    local bo = string.match(o.Text, "^%s*(.-)%s*$") or ""
                    if bo == "" then
                        Eo()
                        return
                    end
                    Do.ImageColor3 = fo.accent
                    O(Do, W, {ImageColor3 = (Po and fo.text) or fo.dim})
                    K:chime("tap")
                    local Uo = true
                    if type(n.send) == "function" then
                        local Jo, go = pcall(n.send, bo)
                        Uo = Jo and (go ~= false)
                    else
                    end
                    if Uo then
                        o.Text = ""
                    else
                        Eo()
                    end
                end
                H(U:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                    P.CanvasSize = UDim2.fromOffset(0, q(U).Y + 8)
                    if eo then
                        P.CanvasPosition = Vector2.new(0, uo())
                    end
                end)
                H(P:GetPropertyChangedSignal("CanvasPosition"), function()
                    eo = P.CanvasPosition.Y >= (uo() - 12)
                end)
                H(z.frame:GetPropertyChangedSignal("AbsoluteSize"), function()
                    local U = math.max(math.floor(Z(z.frame).Y) - 4, 220)
                    if U ~= x then
                        x = U
                        j.Size = UDim2.new(1, 0, 0, U)
                    end
                end)
                H(o:GetPropertyChangedSignal("Text"), function()
                    if #o.Text > n.max then
                        o.Text = string.sub(o.Text, 1, n.max)
                    end
                end)
                H(o.Focused, function()
                    ro = true
                    wo()
                end)
                H(o.FocusLost, function(z)
                    ro = false
                    wo()
                    if z then
                        l()
                    end
                end)
                H(M.MouseEnter, function()
                    Po = true
                    wo()
                end)
                H(M.MouseLeave, function()
                    Po = false
                    wo()
                end)
                H(Q.MouseEnter, function()
                    O(Q, W, {BackgroundTransparency = 0})
                    O(Fo, W, {Transparency = 0.45})
                    O(Do, W, {ImageTransparency = 0, ImageColor3 = fo.text})
                end)
                H(Q.MouseLeave, function()
                    O(Q, W, {BackgroundTransparency = 0.12})
                    O(Fo, W, {Transparency = 0.62})
                    O(Do, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim})
                end)
                H(Q.MouseButton1Click, l)
                local function z(x)
                    local U, M = pcall(os.date, "%H:%M", tonumber(x) or os.time())
                    return (U and M) or ""
                end
                local function x(U, M)
                    local l = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 7}, U.body)
                    a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 4)}, l)
                    if M.a then
                        a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Image = u("crown"), ImageColor3 = fo.accent, LayoutOrder = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, l)
                    end
                    U.who = a("TextLabel", {Name = B(), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring((M.d or M.n) or "?"), TextColor3 = fo.text, TextSize = 12, TextTransparency = 0.05, LayoutOrder = 2, ZIndex = 7}, l)
                    a("TextLabel", {Name = B(), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "(" .. (tostring(M.n or "?") .. ")"), TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.25, LayoutOrder = 3, ZIndex = 7}, l)
                    a("TextLabel", {Name = B(), Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = z(M.t), TextColor3 = fo.dim, TextSize = 10, TextTransparency = 0.5, LayoutOrder = 4, ZIndex = 7}, l)
                end
                F = {card = j, list = P, field = o, push = function(z, U)
                    if type(U) ~= "table" then
                        return
                    elseif not (j.Parent) then
                        return
                    end
                    xo += 1
                    local j = {m = U, cx = {}}
                    j.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = fo.side, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = xo, ZIndex = 6}, P)
                    R(j.head, 6)
                    a("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 8)}, j.head)
                    j.face = a("ImageLabel", {Name = B(), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, Image = ((tonumber(U.u) and (tonumber(U.u) > 0)) and string.format(w.avatarheadshot, tonumber(U.u))) or "", ScaleType = Enum.ScaleType.Crop, ZIndex = 7}, j.head)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, j.face)
                    j.edge = a("UIStroke", {Color = (U.a and fo.accent) or fo.line, Transparency = (U.a and 0.35) or 0.6}, j.face)
                    j.body = a("Frame", {Name = B(), Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -38, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 7}, j.head)
                    a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, j.body)
                    x(j, U)
                    a("TextLabel", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = tostring(U.m or ""), TextColor3 = fo.text, TextSize = 13, TextTransparency = 0.12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, ZIndex = 7}, j.body)
                    j.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 8}, j.head)
                    local function x()
                        if type(n.context) ~= "function" then
                            return
                        end
                        local P = j.head.AbsolutePosition + Ao()
                        task.spawn(n.context, j.m, P.X + 40, P.Y + 14, j.head)
                    end
                    table.insert(j.cx, j.btn.MouseEnter:Connect(function()
                        O(j.head, W, {BackgroundTransparency = 0.45})
                    end))
                    table.insert(j.cx, j.btn.MouseLeave:Connect(function()
                        O(j.head, W, {BackgroundTransparency = 1})
                    end))
                    table.insert(j.cx, j.btn.MouseButton1Click:Connect(function()
                        if j.skip then
                            j.skip = nil
                            return
                        end
                        K:chime("tap")
                        if type(n.pick) == "function" then
                            task.spawn(n.pick, j.m)
                        end
                    end))
                    table.insert(j.cx, j.btn.MouseButton2Click:Connect(x))
                    table.insert(j.cx, j.btn.InputBegan:Connect(function(P)
                        if P.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
                        local P = os.clock()
                        j.hold = P
                        task.delay(0.45, function()
                            if j.hold == P then
                                j.hold = nil
                                j.skip = true
                                x()
                            end
                        end)
                    end))
                    table.insert(j.cx, j.btn.InputChanged:Connect(function(x)
                        if x.UserInputType == Enum.UserInputType.Touch then
                            j.hold = nil
                        end
                    end))
                    table.insert(j.cx, j.btn.InputEnded:Connect(function(x)
                        if x.UserInputType == Enum.UserInputType.Touch then
                            j.hold = nil
                        end
                    end))
                    no[#no + 1] = j
                    while true do
                        z, U = #no, n.keep
                        if not (z > U) then
                            break
                        end
                        local z = table.remove(no, 1)
                        for x, x in next, z.cx, nil do
                            x:Disconnect()
                        end
                        z.head:Destroy()
                    end
                    J.Visible = false
                end, clear = function(z)
                    for z, z in next, no, nil do
                        for x, x in next, z.cx, nil do
                            x:Disconnect()
                        end
                        z.head:Destroy()
                    end
                    table.clear(no)
                    J.Visible = true
                    eo = true
                end, drop = function(z, x)
                    for j = #no, 1, -1 do
                        z = no[j]
                        if x(z.m) then
                            for x, x in next, z.cx, nil do
                                x:Disconnect()
                            end
                            z.head:Destroy()
                            table.remove(no, j)
                        end
                    end
                    J.Visible = #no == 0
                end, count = function(z, z)
                    X.base = tostring(z or "")
                    if jo == 0 then
                        y.Text = X.base
                    elseif y.TextColor3 == fo.dim then
                        y.Text = X.base
                    end
                end, say = function(z, z, x, j)
                    mo(z, x, j)
                end, empty = function(z, z)
                    J.Text = tostring(z or n.empty)
                end, focus = function(z)
                    o:CaptureFocus()
                end, refuse = function(z)
                    Eo()
                end, rows = function(z)
                    z = {}
                    for n, x in next, no, nil do
                        z[n] = x.m
                    end
                    return z
                end}
                wo()
                return F
            end
            f.gallery = function(F, z)
                local n = i(z, {name = "Gallery", icon = "image", side = "left", height = 250, list = {}, default = nil, multi = false, thumb = "Asset", blank = "image", cell = 76, gap = 6, search = true, tools = true, reset = false, buttons = nil, action = nil, context = nil, empty = "nothing here", save = true, flag = nil, callback = nil})
                local z, x, j = math.clamp(math.floor(tonumber(n.height) or 250), 110, 560), (n.search and true) or false, ((type(n.buttons) == "table") and n.buttons) or {}
                local X, y = ((n.tools and true) or false) or (#j > 0), w[string.lower(tostring(n.thumb))]
                F = 38 + ((x and 32) or 0)
                local P = (F + z) + 8
                local w, U = P + ((X and 34) or 0), ko(n.side)
                local J, M = sw(U, w + 20)
                table.insert(Io, {slot = M, name = n.name, rows = {}})
                U = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, J)
                R(U, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, U)
                a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(n.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, U)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -96, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, U)
                local l = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(60, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "0", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, U)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, J), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local U, o, Q, Fo
                if x then
                    U = a("TextBox", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, 26), BackgroundColor3 = fo.head, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = fo.dim, PlaceholderText = "search", Text = "", TextColor3 = fo.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, J)
                    R(U, 6)
                    a("UIPadding", {PaddingLeft = UDim.new(0, 30), PaddingRight = UDim.new(0, 10)}, U)
                    o = a("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = fo.line, Transparency = 0.6}, U)
                    a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 20, 0, 51), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u("search"), ImageColor3 = fo.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 8}, J)
                    Q, Fo = U, o
                else
                    Q, Fo = U, o
                end
                local U = a("ScrollingFrame", {Name = B(), Position = UDim2.fromOffset(10, F), Size = UDim2.new(1, -20, 0, z), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, CanvasSize = UDim2.new(), ClipsDescendants = true, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 6}, J)
                R(U, 6)
                local o = a("UIStroke", {Color = fo.line, Transparency = 0.74}, U)
                local Do = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(10, F), Size = UDim2.new(1, -20, 0, z), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.empty, TextColor3 = fo.dim, TextSize = 12, TextTransparency = 0.5, Visible = false, ZIndex = 7}, J)
                x = nil
                if X then
                    x = a("Frame", {Name = B(), Position = UDim2.fromOffset(10, P), Size = UDim2.new(1, -20, 0, 28), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, J)
                    a("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6)}, x)
                else
                end
                local F, X, no = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(11, w), Size = UDim2.new(1, -22, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, J), 0, false
                local function xo(jo, eo, ro)
                    X += 1
                    no = (ro and true) or false
                    local Po = X
                    F.Text = jo
                    F.TextColor3 = eo or fo.dim
                    O(F, b, {TextTransparency = 0.2})
                    if ro then
                        return
                    end
                    task.delay(1.9, function()
                        if X == Po then
                            O(F, W, {TextTransparency = 1})
                        end
                    end)
                end
                local function b()
                    if not (no) then
                        return
                    end
                    X += 1
                    no = false
                    O(F, W, {TextTransparency = 1})
                end
                local F
                local X, no, jo = {}, {}
                local eo, ro, Po, uo, wo = {}, {}, 0, 0, {}
                local mo = math.clamp(math.floor(tonumber(n.cell) or 76), 44, 220)
                local Eo, bo, Uo = math.max(math.floor(tonumber(n.gap) or 6), 2), 1, mo
                local Jo = mo + 14
                local go, No, Vo, Ro = mo + 20, "", true, false
                local function zw(Cw)
                    if type(Cw) == "string" then
                        if Cw == "" then
                            return nil
                        end
                        return {name = Cw, label = Cw}
                    end
                    if type(Cw) ~= "table" then
                        return nil
                    end
                    local Lw = ((((Cw.name or Cw.Name) or Cw.label) or Cw.Label) or Cw.id) or Cw.Id
                    if Lw == nil then
                        return nil
                    end
                    Lw = tostring(Lw)
                    local vw, Dw = tonumber((((((((Cw.id or Cw.Id) or Cw.ID) or Cw.asset) or Cw.Asset) or Cw.assetid) or Cw.AssetId) or Cw.userid) or Cw.UserId), (((((Cw.image or Cw.Image) or Cw.icon) or Cw.Icon) or Cw.art) or Cw.thumb) or Cw.Thumb
                    return {name = Lw, label = tostring((((Cw.display or Cw.Display) or Cw.label) or Cw.Label) or Lw), id = vw, art = (((type(Dw) == "string") or (type(Dw) == "number")) and Dw) or nil}
                end
                local function Cw(Lw)
                    if Lw.art then
                        return u(Lw.art)
                    end
                    if y then
                        if Lw.id then
                            if Lw.id > 0 then
                                return string.format(y, Lw.id)
                            end
                        end
                    end
                    return ""
                end
                local function y(Lw)
                    if n.multi then
                        return eo[Lw] == true
                    end
                    local vw = jo
                    return vw == Lw
                end
                local function Lw()
                    if not (n.multi) then
                        local vw = (jo and 1) or 0
                        return vw
                    end
                    local vw = 0
                    for Dw in next, eo, nil do
                        vw += 1
                    end
                    return vw
                end
                local function vw()
                    local Dw, Tw = #no, #X
                    if Dw == Tw then
                        l.Text = (n.multi and (Lw() .. ("/" .. Tw))) or tostring(Tw)
                    else
                        l.Text = Dw .. ("/" .. Tw)
                    end
                end
                local function l()
                    if not (n.multi) then
                        local Lw = jo
                        return Lw
                    end
                    local Lw = {}
                    for Dw = 1, #X, 1 do
                        local Tw = X[Dw].name
                        if eo[Tw] then
                            Lw[#Lw + 1] = Tw
                        end
                    end
                    return Lw
                end
                local function Lw()
                    if n.callback then
                        if not (K.quiet) then
                            task.spawn(n.callback, l())
                        end
                    end
                end
                local function Dw(Tw, nw)
                    if Tw.head.Visible then
                    elseif nw then
                    else
                        return
                    end
                    local xw = (Tw.name ~= nil) and y(Tw.name)
                    local y, jw = Tw.warm and not xw, (xw and 0.02) or 0.07
                    local Aw, ew, dw, cw, rw, Kw = (xw and 0.1) or ((y and 0.45) or 1), (xw and 0.35) or ((y and 0.6) or 1), (xw and fo.accent) or fo.line, (xw and 0) or ((y and 0.12) or 0.4), (xw and fo.text) or fo.dim, (xw and 0) or ((y and 0.06) or 0.22)
                    Tw.mark.Visible = xw
                    if nw then
                        Tw.head.BackgroundTransparency = jw
                        Tw.tint.BackgroundTransparency = Aw
                        Tw.edge.Transparency = ew
                        Tw.edge.Color = dw
                        Tw.lbl.TextTransparency = cw
                        Tw.lbl.TextColor3 = rw
                        Tw.shot.ImageTransparency = Kw
                        return
                    end
                    O(Tw.head, W, {BackgroundTransparency = jw})
                    O(Tw.tint, W, {BackgroundTransparency = Aw})
                    O(Tw.edge, W, {Transparency = ew, Color = dw})
                    O(Tw.lbl, W, {TextTransparency = cw, TextColor3 = rw})
                    O(Tw.shot, W, {ImageTransparency = Kw})
                end
                local function y(Tw)
                    if not (Tw.name) then
                        return
                    end
                    K:chime("tap")
                    if n.multi then
                        if eo[Tw.name] then
                            eo[Tw.name] = nil
                        else
                            eo[Tw.name] = true
                        end
                    else
                        local nw = jo
                        jo = if nw == Tw.name then if n.reset then nil else Tw.name else Tw.name
                    end
                    Tw = Po
                    for nw = 1, Tw, 1 do
                        Dw(ro[nw])
                    end
                    vw()
                    Lw()
                end
                local function Tw()
                    local nw = {warm = false}
                    nw.head = a("Frame", {Name = B(), Size = UDim2.fromOffset(Uo, Jo), BackgroundColor3 = fo.side, BackgroundTransparency = 0.07, BorderSizePixel = 0, Visible = false, ZIndex = 6}, U)
                    R(nw.head, 6)
                    nw.edge = a("UIStroke", {Color = fo.line, Transparency = 1}, nw.head)
                    nw.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6}, nw.head)
                    R(nw.tint, 6)
                    so(nw.tint, 90, {NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 0.6)})
                    nw.shot = a("ImageLabel", {Name = B(), Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(Uo - 8, Uo - 8), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.45, BorderSizePixel = 0, Image = "", ImageColor3 = Color3.new(1, 1, 1), ImageTransparency = 0.22, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, nw.head)
                    R(nw.shot, 5)
                    nw.mark = a("Frame", {Name = B(), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = fo.accent, BorderSizePixel = 0, Visible = false, ZIndex = 8}, nw.head)
                    a("UICorner", {CornerRadius = UDim.new(1, 0)}, nw.mark)
                    a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(9, 9), BackgroundTransparency = 1, Image = u("check"), ImageColor3 = fo.bg, ScaleType = Enum.ScaleType.Fit, ZIndex = 9}, nw.mark)
                    nw.lbl = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(4, Uo - 3), Size = UDim2.new(1, -8, 0, 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "", TextColor3 = fo.dim, TextSize = 11, TextTransparency = 0.4, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, nw.head)
                    nw.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, nw.head)
                    H(nw.btn.MouseEnter, function()
                        nw.warm = true
                        Dw(nw)
                        if nw.name then
                            xo(nw.label or nw.name, fo.dim, true)
                        end
                    end)
                    H(nw.btn.MouseLeave, function()
                        nw.warm = false
                        Dw(nw)
                        b()
                    end)
                    H(nw.btn.MouseButton1Click, function()
                        if nw.skip then
                            nw.skip = nil
                            return
                        end
                        y(nw)
                    end)
                    if type(n.context) == "function" then
                        local function y()
                            if not (nw.name) then
                                return
                            end
                            K:chime("tap")
                            local xw = nw.head.AbsolutePosition + Ao()
                            task.spawn(n.context, nw.name, F, xw.X + (nw.head.AbsoluteSize.X * 0.5), xw.Y + 12, nw.head)
                        end
                        H(nw.btn.MouseButton2Click, y)
                        H(nw.btn.InputBegan, function(xw)
                            if xw.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                            local xw = os.clock()
                            nw.hold = xw
                            task.delay(0.35, function()
                                if nw.hold == xw then
                                    nw.hold = nil
                                    nw.skip = true
                                    y()
                                end
                            end)
                        end)
                        H(nw.btn.InputChanged, function(y)
                            if y.UserInputType == Enum.UserInputType.Touch then
                                nw.hold = nil
                            end
                        end)
                        H(nw.btn.InputEnded, function(y)
                            if y.UserInputType == Enum.UserInputType.Touch then
                                nw.hold = nil
                            end
                        end)
                    end
                    if type(n.action) == "table" then
                        nw.act = a("ImageButton", {Name = B(), Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(19, 19), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.2, BorderSizePixel = 0, Image = "", ZIndex = 10}, nw.head)
                        R(nw.act, 5)
                        a("UIStroke", {Color = fo.line, Transparency = 0.6}, nw.act)
                        local y = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u(n.action.icon or "sliders-horizontal"), ImageColor3 = fo.text, ImageTransparency = 0.15, ScaleType = Enum.ScaleType.Fit, ZIndex = 11}, nw.act)
                        H(nw.act.MouseEnter, function()
                            O(nw.act, W, {BackgroundTransparency = 0})
                            O(y, W, {ImageTransparency = 0, ImageColor3 = fo.accent})
                        end)
                        H(nw.act.MouseLeave, function()
                            O(nw.act, W, {BackgroundTransparency = 0.2})
                            O(y, W, {ImageTransparency = 0.15, ImageColor3 = fo.text})
                        end)
                        H(nw.act.MouseButton1Click, function()
                            if not (nw.name) then
                                return
                            end
                            K:chime("tap")
                            local y = n.action.callback
                            if type(y) == "function" then
                                local xw = nw.head.AbsolutePosition + Ao()
                                task.spawn(y, nw.name, F, xw.X + 22, xw.Y + 20, nw.head)
                            end
                        end)
                    end
                    return nw
                end
                local function y(nw)
                    nw.head.Size = UDim2.fromOffset(Uo, Jo)
                    nw.shot.Size = UDim2.fromOffset(Uo - 8, Uo - 8)
                    nw.lbl.Position = UDim2.fromOffset(4, Uo - 3)
                end
                local function nw()
                    local xw = Z(U).X - 10
                    if xw < 20 then
                        return false
                    end
                    local jw = math.max(math.floor((xw + Eo) / (mo + Eo)), 1)
                    local mo = math.max(math.floor((xw - (Eo * (jw - 1))) / jw), 30)
                    if jw == bo then
                        if mo == Uo then
                            return false
                        end
                    end
                    bo, Uo = jw, mo
                    Jo = Uo + 14
                    go = Jo + Eo
                    for mo = 1, #ro, 1 do
                        y(ro[mo])
                    end
                    return true
                end
                local function y()
                    local mo = #no
                    U.CanvasSize = UDim2.fromOffset(0, math.max(((math.ceil(mo / bo) * go) - Eo) + 10, 0))
                    local Jo, xw = U.CanvasPosition.Y, Z(U).Y
                    local jw = math.max(math.floor((Jo - 5) / go), 0)
                    local Aw, ew = math.max(math.ceil(((Jo + xw) - 5) / go), jw + 1), (jw * bo) + 1
                    xw, Jo = math.min(Aw * bo, mo), bo
                    mo = Jo * math.max((Aw - jw) + 2, 3)
                    if mo ~= uo then
                        uo = mo
                        for uo = 1, #ro, 1 do
                            ro[uo].name = nil
                            ro[uo].head.Visible = false
                        end
                    end
                    table.clear(wo)
                    for uo = ew, xw, 1 do
                        Jo = no[uo]
                        if Jo then
                            Aw = ((uo - 1) % mo) + 1
                            jw = ro[Aw]
                            if jw then
                            else
                                jw = Tw()
                                ro[Aw] = jw
                            end
                            wo[Aw] = true
                            local mo, Tw, xw = jw.name ~= Jo.name, math.floor((uo - 1) / bo), (uo - 1) % bo
                            jw.name = Jo.name
                            jw.label = Jo.label
                            jw.head.Position = UDim2.fromOffset(5 + (xw * (Uo + Eo)), 5 + (Tw * go))
                            if mo then
                                jw.lbl.Text = Jo.label
                                jw.shot.Image = Cw(Jo)
                                if jw.shot.Image == "" then
                                    jw.shot.Image = u(n.blank)
                                    jw.shot.ImageColor3 = fo.dim
                                else
                                    jw.shot.ImageColor3 = Color3.new(1, 1, 1)
                                end
                            end
                            if not (jw.head.Visible) then
                                jw.head.Visible = true
                            end
                            Dw(jw, mo)
                        end
                    end
                    for uo = 1, #ro, 1 do
                        if not (wo[uo]) then
                            Jo = ro[uo]
                            Jo.name = nil
                            Jo.head.Visible = false
                        end
                    end
                    Po = #ro
                end
                local function uo()
                    if Ro then
                        return
                    end
                    Ro = true
                    task.defer(function()
                        Ro = false
                        if not (M.live) then
                            Vo = true
                            return
                        end
                        Vo = false
                        nw()
                        y()
                    end)
                end
                local function y()
                    table.clear(no)
                    if No == "" then
                        for wo = 1, #X, 1 do
                            no[wo] = X[wo]
                        end
                    else
                        local wo = #X
                        for mo = 1, wo, 1 do
                            local wo = X[mo]
                            if string.find(string.lower(wo.label), No, 1, true) then
                                no[#no + 1] = wo
                            elseif string.find(string.lower(wo.name), No, 1, true) then
                                no[#no + 1] = wo
                            end
                        end
                    end
                    Do.Visible = #no == 0
                    U.CanvasPosition = Vector2.new(0, math.min(U.CanvasPosition.Y, math.max((math.ceil(#no / math.max(bo, 1)) * go) - Z(U).Y, 0)))
                    vw()
                    uo()
                end
                local function Do(wo)
                    table.clear(X)
                    local mo = {}
                    if type(wo) == "table" then
                        for bo, Uo in next, wo, nil do
                            bo = zw(Uo)
                            if bo then
                                if not (mo[bo.name]) then
                                    mo[bo.name] = true
                                    X[#X + 1] = bo
                                end
                            end
                        end
                    end
                    if n.multi then
                        for wo in next, eo, nil do
                            if not (mo[wo]) then
                                eo[wo] = nil
                            end
                        end
                    elseif jo then
                        if not (mo[jo]) then
                            jo = nil
                        end
                    end
                    y()
                end
                H(U:GetPropertyChangedSignal("CanvasPosition"), uo)
                H(U:GetPropertyChangedSignal("AbsoluteSize"), uo)
                H(U.MouseEnter, function()
                    O(o, W, {Transparency = 0.5})
                end)
                H(U.MouseLeave, function()
                    O(o, W, {Transparency = 0.74})
                end)
                if Q then
                    H(Q.Focused, function()
                        O(Fo, W, {Transparency = 0.35})
                    end)
                    H(Q.FocusLost, function()
                        O(Fo, W, {Transparency = 0.6})
                    end)
                    H(Q:GetPropertyChangedSignal("Text"), function()
                        local o = string.lower(string.match(Q.Text, "^%s*(.-)%s*$") or "")
                        if o == No then
                            return
                        end
                        No = o
                        y()
                    end)
                end
                F = {card = J, list = U, data = X, get = function(U)
                    return l()
                end, set = function(U, J, o)
                    if n.multi then
                        table.clear(eo)
                        if type(J) == "table" then
                            for Fo, wo in next, J, nil do
                                if (wo == true) and (type(Fo) == "string") then
                                    eo[Fo] = true
                                elseif type(wo) == "string" then
                                    if wo ~= "" then
                                        eo[wo] = true
                                    end
                                end
                            end
                        elseif (type(J) == "string") and (J ~= "") then
                            for Fo in string.gmatch(J, "[^,]+") do
                                U = string.match(Fo, "^%s*(.-)%s*$")
                                if U ~= "" then
                                    eo[U] = true
                                end
                            end
                        end
                    else
                        J = if type(J) == "table" then J.name or J.Name else J
                        jo = (((type(J) == "string") and (J ~= "")) and J) or nil
                    end
                    J = Po
                    for U = 1, J, 1 do
                        Dw(ro[U])
                    end
                    vw()
                    if not (o) then
                        Lw()
                    end
                end, setdata = function(U, U)
                    Do(U)
                end}
                F.setdefault = function(U, U)
                    F:set(U, true)
                end
                F.clear = function(U)
                    table.clear(eo)
                    jo = nil
                    U = Po
                    for J = 1, U, 1 do
                        Dw(ro[J])
                    end
                    vw()
                    Lw()
                end
                F.all = function(U)
                    if not (n.multi) then
                        return
                    end
                    for J = 1, #no, 1 do
                        eo[no[J].name] = true
                    end
                    U = Po
                    for J = 1, U, 1 do
                        Dw(ro[J])
                    end
                    vw()
                    Lw()
                end
                F.refresh = function(U)
                    y()
                end
                F.values = function(U)
                    U = {}
                    for J = 1, #X, 1 do
                        U[J] = X[J].name
                    end
                    return U
                end
                F.search = function(X, X)
                    if Q then
                        Q.Text = tostring(X or "")
                    end
                end
                if x then
                    z = {}
                    if n.multi then
                        z[#z + 1] = {icon = "check", tip = "select everything shown", callback = function()
                            F:all()
                        end}
                        z[#z + 1] = {icon = "x", tip = "clear selection", callback = function()
                            F:clear()
                        end}
                    elseif n.tools then
                        z[#z + 1] = {icon = "x", tip = "clear selection", callback = function()
                            F:clear()
                        end}
                    end
                    if n.tools then
                        z[#z + 1] = {icon = "refresh-cw", tip = "reload the list", callback = function()
                            y()
                        end}
                    end
                    for X, X in next, j, nil do
                        if type(X) == "table" then
                            z[#z + 1] = X
                        end
                    end
                    P, w = math.max(#z, 1), 0
                    for j, j in next, z, nil do
                        w += 1
                        local z = a("ImageButton", {Name = B(), Size = UDim2.new(1 / P, -(Eo * (P - 1)) / P, 1, 0), BackgroundColor3 = fo.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, Image = "", LayoutOrder = w, ZIndex = 6}, x)
                        R(z, 6)
                        local x = a("UIStroke", {Color = fo.line, Transparency = 0.78}, z)
                        local X = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1, Image = u((j.icon or j.Icon) or "circle-dot"), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, z)
                        local y = ((j.tip or j.Tip) or j.name) or j.Name
                        H(z.MouseEnter, function()
                            O(z, W, {BackgroundTransparency = 0})
                            O(x, W, {Transparency = 0.45})
                            O(X, W, {ImageTransparency = 0, ImageColor3 = fo.text})
                            if y then
                                xo(y, fo.dim, true)
                            end
                        end)
                        H(z.MouseLeave, function()
                            O(z, W, {BackgroundTransparency = 0.12})
                            O(x, W, {Transparency = 0.78})
                            O(X, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim})
                            b()
                        end)
                        H(z.MouseButton1Click, function()
                            X.ImageColor3 = fo.accent
                            O(X, W, {ImageColor3 = fo.text})
                            K:chime("tap")
                            local z = j.callback or j.Callback
                            if type(z) == "function" then
                                task.spawn(z, F)
                            end
                        end)
                    end
                end
                H(M.frame:GetPropertyChangedSignal("Visible"), function()
                    if M.frame.Visible then
                        if Vo then
                            uo()
                        end
                    end
                end)
                Do(n.list)
                if n.default ~= nil then
                    F:set(n.default, true)
                end
                if n.save ~= false then
                    K:hook(n.flag or (Qo .. ("|" .. n.name)), (n.multi and "list") or "string", function()
                        if n.multi then
                            return table.concat(l(), ", ")
                        end
                        local z = jo or ""
                        return z
                    end, function(z)
                        F:set(z, true)
                        if n.callback then
                            task.spawn(n.callback, l())
                        end
                    end)
                end
                task.defer(uo)
                return F
            end
            f.clone = function(F, z)
                local n = i(z, {name = "Clone", icon = "person-standing", side = "left", height = 208, fov = 45, zoom = 1, yaw = 18, pitch = -6, spin = 24, delay = 0.45, warm = 1.1, sens = 0.5, rotate = true, reset = true, callback = nil})
                local z, x = math.clamp(math.floor(tonumber(n.height) or 208), 90, 560), ko(n.side)
                local j, X = sw(x, z + 48)
                table.insert(Io, {slot = X, name = n.name, rows = {}})
                F = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, j)
                R(F, 7)
                a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = fo.head, BorderSizePixel = 0, ZIndex = 6}, F)
                a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(n.icon), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 7}, F)
                a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -66, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, F)
                so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = fo.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 7}, j), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
                local y = a("Frame", {Name = B(), Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, z), BackgroundColor3 = fo.bg, BackgroundTransparency = 0.3, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6}, j)
                R(y, 6)
                local P = a("UIStroke", {Color = fo.line, Transparency = 0.74}, y)
                z = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0.6, 0), BackgroundColor3 = fo.glow, BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 6}, y)
                R(z, 6)
                so(z, 90, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.3)})
                local z = a("ViewportFrame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Ambient = Color3.fromRGB(148, 148, 160), LightColor = Color3.fromRGB(255, 255, 255), LightDirection = Vector3.new(-0.35, -1, -0.55), ZIndex = 7}, y)
                R(z, 6)
                local w
                if pcall(Instance.new, "WorldModel") then
                    local b = a("WorldModel", {Name = B()}, z)
                    w = b
                else
                    w = z
                end
                local b = a("Camera", {Name = B(), FieldOfView = math.clamp(tonumber(n.fov) or 45, 10, 100)}, z)
                z.CurrentCamera = b
                local U, J = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 8}, y), a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, y)
                local M = {card = j, stage = y, viewport = z, world = w, camera = b, overlay = U, model = nil, root = nil, parts = {}, active = false}
                M.yaw = tonumber(n.yaw) or 0
                M.pitch = math.clamp(tonumber(n.pitch) or 0, -80, 80)
                M.zoom = math.clamp(tonumber(n.zoom) or 1, 0.35, 4)
                local j = {}
                local y = Vector3.new(4, 5.5, 4)
                local U = Vector3.new(0, 2.75, 0)
                local l, o, Q, Fo, Do, no = Vector3.new(0, 2.75, 0), 12, false, false, 0
                local xo, jo, eo, ro = 0, 0, false, 0
                local function Po()
                    local uo, wo = math.tan(math.rad(b.FieldOfView * 0.5)), z.AbsoluteSize
                    local mo, Eo = ((wo.Y > 1) and (wo.X / wo.Y)) or 1, math.abs(U.Y - l.Y)
                    local wo, bo = (y.Y * 0.5) + Eo, math.sqrt((y.X * y.X) + (y.Z * y.Z)) * 0.5
                    o = math.max(wo / uo, bo / (uo * math.max(mo, 0.05))) * 1.12
                end
                local function uo()
                    local wo, mo, Eo = CFrame.new(l) * CFrame.fromEulerAnglesYXZ(math.rad(M.pitch), math.rad(M.yaw), 0), CFrame.new, o
                    b.CFrame = wo * mo(0, 0, Eo * M.zoom)
                end
                local function o()
                    local wo = z.Parent
                    if not (wo) then
                        return
                    end
                    z.Parent = nil
                    z.Parent = wo
                end
                local function wo()
                    return z.AbsolutePosition + Ao(), z.AbsoluteSize
                end
                local function mo(Eo)
                    local bo, Uo = wo()
                    if Uo.X < 1 then
                        return 0, 0, false
                    elseif Uo.Y < 1 then
                        return 0, 0, false
                    end
                    local Jo = b.CFrame:PointToObjectSpace(Eo)
                    if Jo.Z > -0.05 then
                        return 0, 0, false
                    end
                    local Eo, go = math.tan(math.rad(b.FieldOfView * 0.5)), -Jo.Z
                    local No, Vo = Jo.X / ((go * Eo) * (Uo.X / Uo.Y)), Jo.Y / (go * Eo)
                    return bo.X + (Uo.X * (0.5 + (No * 0.5))), bo.Y + (Uo.Y * (0.5 - (Vo * 0.5))), true
                end
                local function Eo(bo)
                    for Uo = #j, 1, -1 do
                        local Jo = j[Uo]
                        if type(Jo) ~= "function" then
                            table.remove(j, Uo)
                        elseif not (pcall(Jo, M, bo)) then
                            table.remove(j, Uo)
                        end
                    end
                end
                local function bo()
                    if no then
                        no:Disconnect()
                        no = nil
                    end
                    if M.model then
                        M.model:Destroy()
                        M.model = nil
                    end
                    table.clear(M.parts)
                    M.root = nil
                    Q = false
                end
                local function Uo(Jo, go, No)
                    local Vo, ko = Jo:GetChildren(), go:GetChildren()
                    for Jo = 1, #Vo, 1 do
                        local Io, Ro = Vo[Jo], ko[Jo]
                        Ro = if (if Ro then Ro.Name ~= Io.Name else not Ro) or (Ro.ClassName ~= Io.ClassName) then go:FindFirstChild(Io.Name) else Ro
                        if Ro then
                            if Io:IsA("BasePart") then
                                if Ro:IsA("BasePart") then
                                    No[#No + 1] = {Io, Ro}
                                end
                            end
                            Uo(Io, Ro, No)
                        end
                    end
                end
                local function Jo(go)
                    local No, Vo, ko = next, go:GetDescendants()
                    for Io, Io in No, Vo, ko do
                        if Io:IsA("BasePart") then
                            Io.Anchored = true
                            Io.CanCollide = false
                            Io.Massless = true
                            Io.CastShadow = false
                            Io.LocalTransparencyModifier = 0
                        elseif Io:IsA("Humanoid") then
                            go = Io:FindFirstChildOfClass("Animator")
                            if go then
                                go:Destroy()
                            end
                            pcall(function()
                                Io.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                                Io.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                                Io.NameDisplayDistance = 0
                                Io.HealthDisplayDistance = 0
                                Io.AutoRotate = false
                                Io.BreakJointsOnDeath = false
                                Io.RequiresNeck = false
                                Io.EvaluateStateMachine = false
                                Io.Health = Io.MaxHealth
                            end)
                        elseif Io:IsA("LuaSourceContainer") then
                            Io:Destroy()
                        elseif Io:IsA("Sound") then
                            Io:Destroy()
                        elseif Io:IsA("BodyMover") then
                            Io:Destroy()
                        elseif Io:IsA("Camera") then
                            Io:Destroy()
                        elseif Io:IsA("Fire") then
                            Io:Destroy()
                        elseif Io:IsA("Smoke") then
                            Io:Destroy()
                        end
                    end
                end
                local function go()
                    if not (eo) then
                        eo = true
                        ro = os.clock()
                    end
                    Do = os.clock() + 0.35
                end
                local function No()
                    local Vo = T.Character
                    if not Vo or not Vo.Parent then
                        return
                    end
                    local ko = (((Vo.PrimaryPart or Vo:FindFirstChild("HumanoidRootPart")) or Vo:FindFirstChild("UpperTorso")) or Vo:FindFirstChild("Torso")) or Vo:FindFirstChildWhichIsA("BasePart")
                    if not (ko) then
                        return
                    end
                    local Io, Ro, sw = {}, Vo.Archivable, next
                    local zw, Cw = Vo:GetDescendants()
                    for Lw, Lw in sw, zw, Cw do
                        if not (Lw.Archivable) then
                            Io[#Io + 1] = Lw
                            pcall(function()
                                Lw.Archivable = true
                            end)
                        end
                    end
                    pcall(function()
                        Vo.Archivable = true
                    end)
                    Cw, zw = pcall(function()
                        return Vo:Clone()
                    end)
                    pcall(function()
                        Vo.Archivable = Ro
                    end)
                    for Ro, Ro in next, Io, nil do
                        pcall(function()
                            Ro.Archivable = false
                        end)
                    end
                    if Cw then
                        if not zw then
                            return
                        end
                    else
                        return
                    end
                    Io = {}
                    Uo(Vo, zw, Io)
                    Jo(zw)
                    if #Io == 0 then
                        zw:Destroy()
                        return
                    end
                    zw.Name = B()
                    bo()
                    zw.Parent = w
                    M.model = zw
                    M.parts = Io
                    M.root = ko
                    Cw = ko.CFrame:Inverse()
                    for w = 1, #Io, 1 do
                        ko = Io[w]
                        if ko[1].Parent then
                            if ko[2].Parent then
                                ko[2].CFrame = Cw * ko[1].CFrame
                            end
                        end
                    end
                    Io, sw, Cw = pcall(zw.GetBoundingBox, zw)
                    if Io then
                        if typeof(Cw) == "Vector3" then
                            if Cw.Y > 0 then
                                y = Cw
                            end
                        end
                    end
                    if Io then
                        if typeof(sw) == "CFrame" then
                            U = Vector3.new(0, sw.Position.Y, 0)
                            l = Vector3.new(0, U.Y - (y.Y * 0.08), 0)
                        end
                    end
                    Q, eo = true, false
                    Po()
                    uo()
                    task.defer(o)
                    no = H(Vo.DescendantAdded, function(y)
                        if y:IsA("BasePart") then
                            go()
                        elseif y:IsA("Accoutrement") then
                            go()
                        elseif y:IsA("Clothing") then
                            go()
                        elseif y:IsA("ShirtGraphic") then
                            go()
                        elseif y:IsA("CharacterMesh") then
                            go()
                        end
                    end)
                    if n.callback then
                        task.spawn(n.callback, zw, M)
                    end
                end
                local function y()
                    local w = M.root
                    if w then
                        if not (w.Parent) then
                            go()
                            return
                        end
                    else
                        go()
                        return
                    end
                    local U, l = w.CFrame:Inverse(), M.parts
                    for no = 1, #l, 1 do
                        w = l[no]
                        local l, no = w[1], w[2]
                        if l.Parent then
                            if no.Parent then
                                no.CFrame = U * l.CFrame
                            end
                        end
                    end
                end
                H(z:GetPropertyChangedSignal("AbsoluteSize"), function()
                    Po()
                    if Q then
                        uo()
                    end
                end)
                H(L.RenderStepped, function(z)
                    local w = ((((K.alive and ao.open) and io.Visible) and X.live) and true) or false
                    if w ~= M.active then
                        M.active = w
                        if w then
                            task.defer(o)
                        else
                            Eo(0)
                        end
                    end
                    if not (w) then
                        return
                    end
                    if (if Q then not M.model else not Q) or not M.model.Parent then
                        if os.clock() >= Do then
                            Do = os.clock() + 0.4
                            No()
                        end
                        return
                    end
                    w = eo and ((os.clock() >= Do) or ((os.clock() - ro) >= 2))
                    if w then
                        Do = os.clock() + 0.4
                        No()
                    end
                    y()
                    if Fo then
                        jo = 0
                        local X, y = math.max, xo
                        xo = X(y - (z * 7), 0)
                    else
                        jo += z
                        w = jo
                        if w > n.delay then
                            local X, y = math.min, xo
                            xo = X(y + (z / math.max(n.warm, 0.05)), 1)
                        end
                    end
                    if n.spin ~= 0 then
                        if xo > 0 then
                            w = (xo * xo) * (3 - (2 * xo))
                            M.yaw = (M.yaw + ((n.spin * w) * z)) % 360
                        end
                    end
                    uo()
                    Eo(z)
                end)
                H(J.InputBegan, function(z)
                    if n.rotate then
                        if Fo then
                            return
                        end
                    else
                        return
                    end
                    if z.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        if z.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
                    end
                    Fo = true
                    To(1)
                    x.frame.ScrollingEnabled = false
                    K:chime("tap")
                    O(P, W, {Transparency = 0.4})
                    local X = (C:GetMouseLocation())
                    while true do
                        local y = Fo and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (z.UserInputState ~= Enum.UserInputState.End))
                        if not y then
                            break
                        end
                        y = C:GetMouseLocation()
                        local z = y - X
                        if (z.X ~= 0) or (z.Y ~= 0) then
                            M.yaw = (M.yaw - (z.X * n.sens)) % 360
                            M.pitch = math.clamp(M.pitch - (z.Y * n.sens), -80, 80)
                            if Q then
                                uo()
                            end
                        end
                        task.wait()
                        X = y
                    end
                    Fo = false
                    x.frame.ScrollingEnabled = true
                    To(-1)
                    O(P, W, {Transparency = 0.74})
                end)
                H(J.InputEnded, function(z)
                    if z.UserInputType == Enum.UserInputType.MouseButton1 then
                        Fo = false
                    elseif z.UserInputType == Enum.UserInputType.Touch then
                        Fo = false
                    end
                end)
                H(C.InputEnded, function(z)
                    if z.UserInputType == Enum.UserInputType.MouseButton1 then
                        Fo = false
                    elseif z.UserInputType == Enum.UserInputType.Touch then
                        Fo = false
                    end
                end)
                H(J.MouseEnter, function()
                    O(P, W, {Transparency = 0.55})
                end)
                H(J.MouseLeave, function()
                    if not (Fo) then
                        O(P, W, {Transparency = 0.74})
                    end
                end)
                M.set = function(z, z, x)
                    if tonumber(z) then
                        M.yaw = tonumber(z) % 360
                    end
                    if tonumber(x) then
                        M.pitch = math.clamp(tonumber(x), -80, 80)
                    end
                    if Q then
                        uo()
                    end
                end
                M.get = function(z)
                    return M.yaw, M.pitch, M.zoom
                end
                M.setzoom = function(z, z)
                    M.zoom = math.clamp(tonumber(z) or 1, 0.35, 4)
                    if Q then
                        uo()
                    end
                end
                M.setspin = function(z, z)
                    n.spin = tonumber(z) or 0
                end
                M.setfov = function(z, z)
                    b.FieldOfView = math.clamp(tonumber(z) or 45, 10, 100)
                    Po()
                    if Q then
                        uo()
                    end
                end
                M.reset = function(z)
                    M.yaw = tonumber(n.yaw) or 0
                    M.pitch = math.clamp(tonumber(n.pitch) or 0, -80, 80)
                    M.zoom = math.clamp(tonumber(n.zoom) or 1, 0.35, 4)
                    Po()
                    if Q then
                        uo()
                    end
                end
                M.refresh = function(z)
                    Do = 0
                    bo()
                end
                M.redraw = function(z)
                    o()
                end
                M.onrender = function(z, z)
                    if type(z) ~= "function" then
                        return function()
                        end
                    end
                    table.insert(j, z)
                    return function()
                        local x = table.find(j, z)
                        if x then
                            table.remove(j, x)
                        end
                    end
                end
                M.project = function(z, z)
                    if typeof(z) ~= "Vector3" then
                        return Vector2.new(), false
                    end
                    local x, j, X = mo(z)
                    if not (X) then
                        return Vector2.new(), false
                    end
                    z, X = wo()
                    return Vector2.new(x, j), (((x >= z.X) and (j >= z.Y)) and (x <= (z.X + X.X))) and (j <= (z.Y + X.Y))
                end
                M.rect = function(z, x, j)
                    z = x or M.model
                    if M.active then
                        if z then
                            if not (z.Parent) then
                                return nil
                            end
                        else
                            return nil
                        end
                    else
                        return nil
                    end
                    local X = math.huge
                    local y = math.huge
                    local P = -math.huge
                    local w, b = -math.huge, false
                    local function U(J)
                        if J.Transparency >= 1 then
                            return true
                        elseif J.Size.Magnitude <= 0 then
                            return true
                        end
                        local l = J.Size * 0.5
                        for o = 1, 8, 1 do
                            local Q, Fo, Do = mo(J.CFrame * (zo[o] * l))
                            if not (Do) then
                                return false
                            end
                            o, Do = math.min(X, Q), math.min(y, Fo)
                            X, y = o, Do
                            Do, o = math.max(P, Q), math.max(w, Fo)
                            P, w = Do, o
                        end
                        b = true
                        return true
                    end
                    if z:IsA("BasePart") then
                        if not (U(z)) then
                            return nil
                        end
                    elseif z == M.model then
                        x = M.parts
                        for J = 1, #x, 1 do
                            local l = x[J][2]
                            if l.Parent then
                                if not (U(l)) then
                                    return nil
                                end
                            end
                        end
                    else
                        local J, l, o = next, z:GetDescendants()
                        for Q, Q in J, l, o do
                            if Q:IsA("BasePart") then
                                if not (U(Q)) then
                                    return nil
                                end
                            end
                        end
                    end
                    if not b then
                        return nil
                    end
                    if j then
                    else
                        U, z = wo()
                        X = math.max(X, U.X)
                        y = math.max(y, U.Y)
                        P = math.min(P, U.X + z.X)
                        w = math.min(w, U.Y + z.Y)
                        if (P - X) < 1 then
                            return nil
                        elseif (w - y) < 1 then
                            return nil
                        end
                    end
                    U, j, x, z = X, y, P - X, w - y
                    return U, j, x, z
                end
                M.onscreen = function(z)
                    local z, x = wo()
                    return z, x, M.active
                end
                if n.reset then
                    local z = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = fo.head, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u("refresh-cw"), ImageColor3 = fo.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 8}, F)
                    R(z, 5)
                    H(z.MouseEnter, function()
                        O(z, W, {ImageTransparency = 0, ImageColor3 = fo.text, BackgroundTransparency = 0.4})
                    end)
                    H(z.MouseLeave, function()
                        O(z, W, {ImageTransparency = 0.25, ImageColor3 = fo.dim, BackgroundTransparency = 1})
                    end)
                    H(z.MouseButton1Click, function()
                        z.ImageColor3 = fo.accent
                        O(z, W, {ImageColor3 = fo.dim})
                        K:chime("tap")
                        M:reset()
                        M:refresh()
                    end)
                end
                H(T.CharacterAdded, go)
                H(T.CharacterRemoving, go)
                return M
            end
            f.secs = {}
            f.trail = Qo
            Fw = {"section", "color", "configs", "gallery", "clone", "files", "chat"}
            for F, F in next, Fw, nil do
                local z = f[F]
                f[F] = function(T, n)
                    n = if type(n) ~= "table" then {name = n} else n
                    local x, j = g(z, T, n)
                    local z = {kind = F}
                    z.name = n.name
                    z.obj = j
                    z.bag = x
                    f.secs[#f.secs + 1] = z
                    j.kill = function()
                        if z.dead then
                            return
                        end
                        z.dead = true
                        if j.els then
                            local T, n, X = next, table.clone(j.els)
                            for y, y in T, n, X do
                                s(y)
                            end
                        end
                        pcall(function()
                            if type(j.setopen) == "function" then
                                if F ~= "section" then
                                    j:setopen(false)
                                end
                            end
                        end)
                        local F = table.find(f.secs, z)
                        if F then
                            table.remove(f.secs, F)
                        end
                        G(x)
                        F = So[3]
                        if F then
                            if #F.slots == 0 then
                                So[3] = nil
                                pcall(F.frame.Destroy, F.frame)
                                So[1].frame.Visible = true
                                So[2].frame.Visible = true
                            end
                        end
                    end
                    return j
                end
            end
            return f
        end
        local function F(s)
            local z = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 4}, Ko)
            return z, po(z, s)
        end
        local function s(z)
            if oo == z then
                return
            end
            if oo then
                oo.hit(false)
                K:chime("tab")
            end
            oo = z
            ao.active = z
            z.hit(true)
        end
        local function z(T, n, x, j)
            local X = x > 0
            local y = ((n.tip ~= "") and ((X and 32) or 40)) or ((X and 24) or 30)
            local P, w = 8 + (x * 9), (X and 13) or 16
            local x, b = (P + w) + 7, {pad = 8}
            b.head = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, y), BackgroundColor3 = fo.side, BackgroundTransparency = 0.06, BorderSizePixel = 0, LayoutOrder = j, ZIndex = 7}, T)
            R(b.head, 6)
            b.edge = a("UIStroke", {Color = fo.line, Transparency = 1}, b.head)
            b.tint = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = fo.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 7}, b.head)
            R(b.tint, 6)
            so(b.tint, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 0.55)})
            b.bar = a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 1, 0.5, 0), Size = UDim2.new(0, 3, 0, 0), BackgroundColor3 = fo.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8}, b.head)
            a("UICorner", {CornerRadius = UDim.new(1, 0)}, b.bar)
            b.img = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, P, 0.5, 0), Size = UDim2.fromOffset(w, w), BackgroundTransparency = 1, Image = u(n.icon), ImageColor3 = fo.dim, ImageTransparency = 0.35, ZIndex = 8}, b.head)
            if n.tip ~= "" then
                b.nm = a("TextLabel", {Name = B(), Position = UDim2.new(0, x, 0, (X and 3) or 5), Size = UDim2.new(1, -x - b.pad, 0, (X and 14) or 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.dim, TextSize = (X and 12) or 13, TextTransparency = 0.4, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, b.head)
                b.ds = a("TextLabel", {Name = B(), Position = UDim2.new(0, x, 0, (X and 16) or 21), Size = UDim2.new(1, -x - b.pad, 0, 11), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.tip, TextColor3 = fo.dim, TextSize = 9, TextTransparency = 0.7, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, b.head)
            else
                b.nm = a("TextLabel", {Name = B(), Position = UDim2.new(0, x, 0, 0), Size = UDim2.new(1, -x - b.pad, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n.name, TextColor3 = fo.dim, TextSize = (X and 12) or 13, TextTransparency = 0.4, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, b.head)
            end
            b.btn = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 9}, b.head)
            b.reserve = function(T)
                b.pad = T
                local n = math.max(T - 2, 7)
                local j = (b.mark and ((n + b.mark.Size.X.Offset) + 5)) or T
                b.nm.Size = UDim2.new(1, -x - j, b.nm.Size.Y.Scale, b.nm.Size.Y.Offset)
                if b.ds then
                    b.ds.Size = UDim2.new(1, -x - T, 0, 11)
                end
                if b.mark then
                    b.mark.Position = (b.ds and UDim2.new(1, -n, 0, b.nm.Position.Y.Offset + math.floor(b.nm.Size.Y.Offset / 2))) or UDim2.new(1, -n, 0.5, 0)
                end
            end
            b.badge = function(T)
                local n = u(T)
                if n == "" then
                    if b.mark then
                        b.mark:Destroy()
                        b.mark = nil
                    end
                elseif b.mark then
                    b.mark.Image = n
                else
                    T = (X and 11) or 12
                    b.mark = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(T, T), BackgroundTransparency = 1, Image = n, ImageColor3 = (b.sel and fo.text) or fo.dim, ImageTransparency = (b.sel and 0.3) or 0.55, ScaleType = Enum.ScaleType.Fit, ZIndex = 8}, b.head)
                end
                b.reserve(b.pad)
            end
            b.paint = function(T)
                b.sel = T
                local n, x = b.tint, {}
                x.BackgroundTransparency = (T and 0.12) or 1
                O(n, W, x)
                n, x = b.edge, {}
                x.Transparency = (T and 0.72) or 1
                O(n, W, x)
                O(b.bar, W, {Size = UDim2.new(0, 3, 0, (T and math.floor(y * 0.55)) or 0), BackgroundTransparency = (T and 0.05) or 1})
                O(b.img, W, {ImageTransparency = (T and 0) or 0.35, ImageColor3 = (T and fo.text) or fo.dim})
                O(b.nm, W, {TextTransparency = (T and 0) or 0.4, TextColor3 = (T and fo.text) or fo.dim})
                if b.ds then
                    n, x = b.ds, {}
                    x.TextTransparency = (T and 0.4) or 0.7
                    O(n, W, x)
                end
                if b.mark then
                    O(b.mark, W, {ImageTransparency = (T and 0.3) or 0.55, ImageColor3 = (T and fo.text) or fo.dim})
                end
            end
            H(b.head.MouseEnter, function()
                if not (b.sel) then
                    O(b.tint, W, {BackgroundTransparency = 0.55})
                    O(b.nm, W, {TextTransparency = 0.15})
                    O(b.img, W, {ImageTransparency = 0.15})
                    if b.mark then
                        O(b.mark, W, {ImageTransparency = 0.35})
                    end
                end
            end)
            H(b.head.MouseLeave, function()
                if not (b.sel) then
                    O(b.tint, W, {BackgroundTransparency = 1})
                    O(b.nm, W, {TextTransparency = 0.4})
                    O(b.img, W, {ImageTransparency = 0.35})
                    if b.mark then
                        O(b.mark, W, {ImageTransparency = 0.55})
                    end
                end
            end)
            return b
        end
        local function T(n)
            local x = i(n, {name = "tab", icon = "", tip = "", open = false})
            Go += 1
            local n = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = Go, ZIndex = 7}, Bo)
            a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, n)
            local j = z(n, x, 0, 1)
            local X = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -7, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u("chevron-down"), ImageColor3 = fo.dim, ImageTransparency = 1, Rotation = 0, Visible = false, ZIndex = 8}, j.head)
            local y = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = 2, ZIndex = 7}, n)
            local n = a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}, y)
            local P, w = F(x.name)
            local b = {}
            b.name = x.name
            b.page = P
            b.subs = {}
            b.open = false
            b.head = j.head
            b.px = w
            b.section = function(U, U)
                return w:section(U)
            end
            b.color = function(U, U)
                return w:color(U)
            end
            b.configs = function(U, U)
                return w:configs(U)
            end
            b.clone = function(U, U)
                return w:clone(U)
            end
            b.gallery = function(U, U)
                return w:gallery(U)
            end
            b.files = function(U, U)
                return w:files(U)
            end
            b.chat = function(U, U)
                return w:chat(U)
            end
            b.setbadge = function(U, U)
                j.badge(U)
            end
            b.hit = function(U)
                j.paint(U)
                if U then
                    P.Visible = true
                    w.reveal()
                else
                    P.Visible = false
                    w.settle()
                end
            end
            local function P(U)
                local J = (b.open and q(n).Y) or 0
                if U then
                    y.Size = UDim2.new(1, 0, 0, J)
                    return
                end
                local U = y.Size.Y.Offset
                I(y, 0.34, (b.open and k) or S, function(f)
                    y.Size = UDim2.new(1, 0, 0, U + ((J - U) * f))
                end)
            end
            H(n:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                if b.open then
                    P(true)
                end
            end)
            b.setopen = function(n, n)
                b.open = (n and true) or false
                P(false)
                local n = X.Rotation
                local P = (b.open and 180) or 0
                I(X, 0.36, k, function(U)
                    X.Rotation = n + ((P - n) * U)
                end)
            end
            b.select = function(n)
                s(b)
            end
            local function n(P)
                P = i(P, {name = "sub", icon = "", tip = ""})
                local U = z(y, P, 1, #b.subs + 1)
                local z, y = F(x.name .. ("|" .. P.name))
                local F = {}
                F.name = P.name
                F.page = z
                F.head = U.head
                F.px = y
                F.up = b
                F.section = function(P, P)
                    return y:section(P)
                end
                F.color = function(P, P)
                    return y:color(P)
                end
                F.configs = function(P, P)
                    return y:configs(P)
                end
                F.clone = function(P, P)
                    return y:clone(P)
                end
                F.gallery = function(P, P)
                    return y:gallery(P)
                end
                F.files = function(P, P)
                    return y:files(P)
                end
                F.chat = function(P, P)
                    return y:chat(P)
                end
                F.setbadge = function(P, P)
                    U.badge(P)
                end
                F.kill = function(P)
                    if F.dead then
                        return
                    end
                    F.dead = true
                    for J = #y.secs, 1, -1 do
                        P = y.secs[J]
                        if P then
                            P.obj.kill()
                        end
                    end
                    P = table.find(b.subs, F)
                    if P then
                        table.remove(b.subs, P)
                    end
                    if oo == F then
                        oo = nil
                        ao.active = nil
                        if not (b.dead) then
                            s(b)
                        end
                    end
                    G(F.bag)
                    if #b.subs == 0 then
                        if not (b.dead) then
                            if X.Visible then
                                X.Visible = false
                                X.ImageTransparency = 1
                                j.reserve(8)
                                if b.open then
                                    b:setopen(false)
                                end
                            end
                        end
                    end
                end
                F.hit = function(P)
                    U.paint(P)
                    if P then
                        z.Visible = true
                        y.reveal()
                    else
                        z.Visible = false
                        y.settle()
                    end
                end
                F.select = function(z)
                    s(F)
                end
                H(U.btn.MouseButton1Click, function()
                    s(F)
                end)
                table.insert(b.subs, F)
                if not (X.Visible) then
                    X.Visible = true
                    j.reserve(26)
                    O(X, W, {ImageTransparency = 0.35})
                end
                if x.open then
                    if not (b.open) then
                        b:setopen(true)
                    end
                end
                return F
            end
            b.sub = function(F, F)
                local z, x = g(n, F)
                x.bag = z
                return x
            end
            b.kill = function(F)
                if b.dead then
                    return
                end
                b.dead = true
                F = (oo == b) or ((oo ~= nil) and (oo.up == b))
                for z = #b.subs, 1, -1 do
                    b.subs[z]:kill()
                end
                for z = #w.secs, 1, -1 do
                    local n = w.secs[z]
                    if n then
                        n.obj.kill()
                    end
                end
                local z = table.find(ao.list, b)
                if z then
                    table.remove(ao.list, z)
                end
                if F or (oo == nil) then
                    oo = nil
                    ao.active = nil
                    if ao.list[1] then
                        s(ao.list[1])
                    end
                end
                G(b.bag)
            end
            H(j.btn.MouseButton1Click, function()
                s(b)
                if #b.subs > 0 then
                    b:setopen(not b.open)
                end
            end)
            if not (oo) then
                s(b)
            end
            table.insert(ao.list, b)
            return b
        end
        ao.tab = function(F, F)
            local s, z = g(T, F)
            z.bag = s
            return z
        end
        Zo:mark(Mo)
        co(ho, Ho, 0.14)
        ao.shell = Ho
        ao.root = Oo
        ao.side = Wo
        ao.body = lo
        ao.pages = Ko
        ao.tabs = Bo
        ao.net = Zo
        ao.mark = function(F, F)
            Zo:mark(F)
        end
        ao.render = function(F, F)
            ao.open = (F and true) or false
            local F = Y(Oo)
            local s = (ao.open and 0) or 1
            K.shown = ao.open
            K:chime((ao.open and "open") or "close")
            K:wake()
            if ao.open then
                Ho.Visible = true
                Zo.on = true
            end
            I(Oo, (ao.open and 0.34) or 0.26, (ao.open and k) or S, function(z)
                local T = F + ((s - F) * z)
                N(Oo, T)
                for F, s in next, to, nil do
                    s.Transparency = Yo[F] + ((1 - Yo[F]) * T)
                end
                if z >= 1 then
                    if not (ao.open) then
                        Ho.Visible = false
                        Zo.on = false
                    end
                end
            end)
        end
        ao.toggle = function(F)
            if not (K.hold) then
                ao:render(not ao.open)
            end
        end
        ao.setlogo = function(F, F)
            qo.Image = tostring(F)
        end
        ao.setsize = function(F, F)
            ao.size = F
            if ao.open then
                O(Ho, m, {Size = F})
            else
                Ho.Size = F
            end
        end
        ao.setbind = function(F, F)
            if typeof(F) == "EnumItem" then
                ao.bind = F
                return
            end
            if type(F) == "string" then
                local s, z = pcall(function()
                    return Enum.KeyCode[F]
                end)
                if s then
                    if typeof(z) == "EnumItem" then
                        ao.bind = z
                    end
                end
            end
        end
        H(C.InputBegan, function(F, s)
            if s then
                return
            elseif K.capturing then
                return
            elseif not (ao.bind) then
                return
            end
            if F.KeyCode == ao.bind then
                ao:toggle()
            end
        end)
        H(lo.MouseEnter, function()
            K.hover = true
        end)
        H(lo.MouseLeave, function()
            K.hover = false
        end)
        table.insert(K.wins, ao)
        if K.hold then
            ao.open = false
            Ho.Visible = false
            Zo.on = false
        else
            task.defer(ao.render, ao, true)
        end
        return ao
    end
    K.browsers = {}
    local F = pcall(Instance.new, "UIShadow")
    local s
    local function z(T)
        if s then
            local n, x = pcall(s, T)
            return ((n and (type(x) == "string")) and x) or nil
        end
        local n, x = getgenv(), next
        local j = {crypt and crypt.base64decode, (crypt and crypt.base64) and crypt.base64.decode, crypt and crypt.base64_decode, n.base64 and n.base64.decode, n.base64_decode, n.base64decode}
        for X, y in x, j, nil do
            if type(y) == "function" then
                n, X = pcall(y, T)
                if n then
                    if type(X) == "string" then
                        s = y
                        return X
                    end
                end
            end
        end
        return nil
    end
    local function s(T)
        local n, x = getgenv(), next
        local j = {n.WebSocket and n.WebSocket.connect, (n.syn and n.syn.websocket) and n.syn.websocket.connect, n.websocket and n.websocket.connect}
        for X, y in x, j, nil do
            if type(y) == "function" then
                n, X = pcall(y, T)
                if n then
                    if X then
                        return X
                    end
                end
            end
        end
        return nil
    end
    K.browser = function(T, n)
        local x = K.theme
        local j = i(n, {name = "browser", url = "https://shitaro.lol", size = Vector2.new(580, 430), min = Vector2.new(340, 260), host = "ws://127.0.0.1:8787", fps = 30, retry = 3, callback = nil})
        local n, X = math.max(math.floor(j.size.X), j.min.X), math.max(math.floor(j.size.Y), j.min.Y)
        local y = a("Frame", {Name = B(), Active = true, Position = UDim2.new(0.5, -math.floor(n * 0.5), 0.5, -math.floor(X * 0.5)), Size = UDim2.fromOffset(n, X), BackgroundColor3 = x.bg, BorderSizePixel = 0, Visible = false, ZIndex = 60}, Xo)
        h(y)
        R(y, 9)
        a("UIStroke", {Color = x.line, Transparency = 0.55}, y)
        if F then
            a("UIShadow", {Color = x.bg, BlurRadius = UDim.new(0, 26), Offset = UDim2.fromOffset(0, 6), Spread = UDim2.fromOffset(-4, -4), Transparency = 0.4, ZIndex = -1}, y)
        end
        local F = a("Frame", {Name = B(), Active = true, Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = x.head, BorderSizePixel = 0, ZIndex = 61}, y)
        R(F, 9)
        a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 9), BackgroundColor3 = x.head, BorderSizePixel = 0, ZIndex = 61}, F)
        so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = x.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 62}, y), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        local function n(P, w, m)
            local b = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new((m and 1) or 0, 0.5), Position = UDim2.new((m and 1) or 0, P, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = x.panel, BackgroundTransparency = 1, BorderSizePixel = 0, Image = u(w), ImageColor3 = x.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 63}, F)
            R(b, 6)
            H(b.MouseEnter, function()
                O(b, W, {ImageTransparency = 0, ImageColor3 = x.text, BackgroundTransparency = 0.35})
            end)
            H(b.MouseLeave, function()
                O(b, W, {ImageTransparency = 0.25, ImageColor3 = x.dim, BackgroundTransparency = 1})
            end)
            return b
        end
        local P, w, m, b = n(8, "chevron-right"), n(32, "chevron-right"), n(56, "refresh-cw"), n(-8, "x", true)
        P.Rotation = 180
        local n = a("TextBox", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 82, 0.5, 0), Size = UDim2.new(1, -118, 0, 24), BackgroundColor3 = x.bg, BackgroundTransparency = 0.25, BorderSizePixel = 0, ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, PlaceholderText = "type a link", PlaceholderColor3 = x.dim, Text = j.url, TextColor3 = x.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 63}, F)
        R(n, 6)
        pcall(function()
            n.FontFace = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Medium)
        end)
        a("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, n)
        local U = a("UIStroke", {Color = x.line, Transparency = 0.6}, n)
        local J = a("Frame", {Name = B(), Position = UDim2.fromOffset(8, 42), Size = UDim2.new(1, -16, 1, -68), BackgroundColor3 = x.bg, BackgroundTransparency = 0.2, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 61}, y)
        R(J, 7)
        a("UIStroke", {Color = x.line, Transparency = 0.72}, J)
        local f = a("ImageLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ImageTransparency = 1, ResampleMode = Enum.ResamplerMode.Default, ScaleType = Enum.ScaleType.Stretch, ZIndex = 62}, J)
        R(f, 7)
        local M = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -40, 0, 40), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "host offline", TextColor3 = x.dim, TextSize = 12, TextTransparency = 0.25, TextWrapped = true, ZIndex = 63}, J)
        local G, g = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 64}, J), a("TextBox", {Name = B(), Position = UDim2.fromOffset(-40, -40), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, ClearTextOnFocus = false, Text = "", TextTransparency = 1, ZIndex = 61}, y)
        local l = a("TextLabel", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -6), Size = UDim2.new(1, -46, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = "idle", TextColor3 = x.dim, TextSize = 11, TextTransparency = 0.3, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 62}, y)
        local q, o = a("ImageButton", {Name = B(), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -4, 1, -4), Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, Image = u("move"), ImageColor3 = x.dim, ImageTransparency = 0.45, Rotation = 45, ScaleType = Enum.ScaleType.Fit, ZIndex = 63}, y), {shell = y, stage = J, image = f}
        o.url = j.url
        o.open = false
        o.live = false
        o.host = j.host
        local Q, Fo
        local zo, Do, no, xo, jo = Vector2.zero, false, 0, 0
        local eo, ro = {}
        local function Ko(Po)
            if Po:IsA("UIStroke") or Po:IsA("UIShadow") then
                table.insert(eo, {o = Po, k = "Transparency", b = Po.Transparency})
            elseif (Po:IsA("TextLabel") or Po:IsA("TextBox")) or Po:IsA("TextButton") then
                table.insert(eo, {o = Po, k = "BackgroundTransparency", b = Po.BackgroundTransparency})
                table.insert(eo, {o = Po, k = "TextTransparency", b = Po.TextTransparency})
            elseif Po:IsA("ImageLabel") or Po:IsA("ImageButton") then
                table.insert(eo, {o = Po, k = "BackgroundTransparency", b = Po.BackgroundTransparency})
                local uo = {o = Po, k = "ImageTransparency", b = Po.ImageTransparency}
                table.insert(eo, uo)
                if Po == f then
                    ro = uo
                end
            elseif Po:IsA("GuiObject") then
                table.insert(eo, {o = Po, k = "BackgroundTransparency", b = Po.BackgroundTransparency})
            end
        end
        local function Po(uo)
            for wo = 1, #eo, 1 do
                local mo = eo[wo]
                if mo.o.Parent then
                    mo.o[mo.k] = mo.b + ((1 - mo.b) * uo)
                end
            end
        end
        pcall(function()
            jo = cloneref(game:GetService("AssetService"))
        end)
        local function eo(uo)
            if l.Text ~= uo then
                l.Text = uo
            end
        end
        local function l(uo)
            if not (Q) then
                return false
            end
            local wo = pcall(function()
                Q:Send(uo)
            end)
            if not (wo) then
                o.live = false
            end
            return wo
        end
        local function uo(wo, mo)
            if not (jo) then
                return false
            end
            local Eo, bo = pcall(function()
                local Uo, Wo = jo, {Size = Vector2.new(wo, mo)}
                return Uo:CreateEditableImage(Wo)
            end)
            if Eo then
                if not bo then
                    return false
                end
            else
                return false
            end
            if not (pcall(function()
                f.ImageContent = Content.fromObject(bo)
            end)) then
                if not (pcall(function()
                    bo.Parent = f
                end)) then
                    pcall(function()
                        bo:Destroy()
                    end)
                    return false
                end
            end
            if Fo then
                pcall(function()
                    Fo:Destroy()
                end)
            end
            Fo = bo
            zo = Vector2.new(wo, mo)
            f.ImageTransparency = 0
            M.Visible = false
            return true
        end
        local function jo(wo, mo, Eo, bo, Uo)
            if not (Fo) then
                return
            end
            local Wo = z(Uo)
            Uo = (Eo * bo) * 4
            if Wo then
                if #Wo < Uo then
                    return
                end
            else
                return
            end
            local z
            if #Wo > Uo then
                Wo = string.sub(Wo, 1, Uo)
                z = Wo
            else
                z = Wo
            end
            pcall(function()
                local Uo = Fo
                Uo:WritePixelsBuffer(Vector2.new(wo, mo), Vector2.new(Eo, bo), buffer.fromstring(z))
            end)
        end
        local function z()
            local wo = J.AbsoluteSize
            return math.clamp(math.floor(wo.X / 8) * 8, 128, 1024), (math.clamp(math.floor(wo.Y / 8) * 8, 128, 1024))
        end
        local function J()
            local wo, mo = z()
            if (zo.X ~= wo) or (zo.Y ~= mo) then
                l("size\001" .. (wo .. ("\001" .. mo)))
            end
        end
        local function wo(mo)
            local Eo = string.match(mo, "^(%a+)")
            if Eo == "f" then
                local bo, Uo, Wo, Bo, Jo = string.match(mo, "^f\001(%-?%d+)\001(%-?%d+)\001(%d+)\001(%d+)\001(.*)$")
                if Jo then
                    jo(tonumber(bo), tonumber(Uo), tonumber(Wo), tonumber(Bo), Jo)
                end
            elseif Eo == "s" then
                local jo, bo = string.match(mo, "^s\001(%d+)\001(%d+)$")
                if jo then
                    uo(tonumber(jo), tonumber(bo))
                end
            elseif Eo == "u" then
                local jo = string.sub(mo, 3)
                o.url = jo
                if not (n:IsFocused()) then
                    n.Text = jo
                end
            elseif Eo == "t" then
                eo(string.sub(mo, 3))
            elseif Eo == "e" then
                eo(string.sub(mo, 3))
            end
        end
        local function jo()
            if Q then
                local uo = Q
                Q = nil
                pcall(function()
                    uo:Close()
                end)
            end
            o.live = false
            zo = Vector2.zero
            if Fo then
                pcall(function()
                    Fo:Destroy()
                end)
                Fo = nil
            end
            f.ImageTransparency = 1
            M.Visible = true
        end
        local function Fo()
            if Q then
                return
            elseif not (o.open) then
                return
            end
            M.Text = "connecting to " .. o.host
            M.Visible = true
            local zo = s(o.host)
            if not zo then
                M.Text = "no host at " .. (o.host .. "\nstart webhost.py and reopen")
                return
            end
            Q = zo
            o.live = true
            pcall(function()
                zo.OnMessage:Connect(wo)
            end)
            pcall(function()
                zo.OnClose:Connect(function()
                    if Q == zo then
                        jo()
                        M.Text = "host closed the link"
                    end
                end)
            end)
            local s, M = z()
            l("fps\001" .. math.clamp(math.floor(j.fps), 1, 60))
            l("size\001" .. (s .. ("\001" .. M)))
            l("nav\001" .. o.url)
            eo("linked")
        end
        local function s()
            local z, M, zo = C:GetMouseLocation(), f.AbsolutePosition + Ao(), f.AbsoluteSize
            if zo.X < 1 then
                return nil
            elseif zo.Y < 1 then
                return nil
            end
            return math.clamp((z.X - M.X) / zo.X, 0, 1), math.clamp((z.Y - M.Y) / zo.Y, 0, 1)
        end
        o.go = function(z, z)
            z = tostring(z or "")
            if not (string.match(z, "%S")) then
                return
            end
            z = if string.find(z, "://", 1, true) then z else ((string.find(z, "%.") and not string.find(z, "%s")) and ("https://" .. z)) or ("https://www.google.com/search?q=" .. string.gsub(z, "%s+", "+"))
            o.url = z
            n.Text = z
            eo("loading")
            l("nav\001" .. z)
        end
        o.render = function(z, M)
            M = (M and true) or false
            if o.open == M then
                return
            end
            o.open = M
            K:chime((M and "open") or "close")
            if ro then
                z = ro
                z.b = f.ImageTransparency
            end
            if M then
                Po(1)
                y.Visible = true
                task.defer(Fo)
                I(y, 0.34, k, function(z)
                    Po(1 - z)
                end)
            else
                I(y, 0.26, S, function(z)
                    Po(z)
                    if z >= 1 then
                        y.Visible = false
                        Po(0)
                    end
                end)
                task.delay(0.26, jo)
            end
            if j.callback then
                task.spawn(j.callback, M)
            end
        end
        o.toggle = function(z)
            o:render(not o.open)
        end
        o.sethost = function(z, z)
            o.host = tostring(z or o.host)
            if o.open then
                jo()
                task.defer(Fo)
            end
        end
        o.kill = function(z)
            jo()
            y:Destroy()
        end
        H(b.MouseButton1Click, function()
            o:render(false)
        end)
        H(P.MouseButton1Click, function()
            K:chime("flip")
            l("back")
        end)
        H(w.MouseButton1Click, function()
            K:chime("flip")
            l("fwd")
        end)
        H(m.MouseButton1Click, function()
            K:chime("tap")
            l("reload")
        end)
        H(n.FocusLost, function(z)
            O(U, W, {Transparency = 0.6})
            if z then
                o:go(n.Text)
            end
        end)
        H(n.Focused, function()
            O(U, W, {Transparency = 0.3})
        end)
        H(G.MouseButton1Click, function()
            local z, n = s()
            if z then
                K:chime("tap")
                l("click\001" .. (string.format("%.5f\001%.5f", z, n) .. "\001l"))
                pcall(function()
                    g:CaptureFocus()
                end)
            end
        end)
        H(G.MouseButton2Click, function()
            local z, n = s()
            if z then
                l("click\001" .. (string.format("%.5f\001%.5f", z, n) .. "\001r"))
            end
        end)
        H(G.InputChanged, function(z)
            if not (o.live) then
                return
            end
            if z.UserInputType == Enum.UserInputType.MouseWheel then
                local n, P = s()
                if n then
                    l("wheel\001" .. (string.format("%.5f\001%.5f", n, P) .. ("\001" .. (((z.Position.Z > 0) and -120) or 120))))
                end
                return
            end
            if z.UserInputType == Enum.UserInputType.MouseMovement then
                local z = os.clock()
                if (z - xo) < 0.06 then
                    return
                end
                xo = z
                local z, n = s()
                if z then
                    l("move\001" .. string.format("%.5f\001%.5f", z, n))
                end
            end
        end)
        H(G.InputBegan, function(z)
            if z.UserInputType ~= Enum.UserInputType.Touch then
                return
            elseif not (o.live) then
                return
            end
            local n, P = C:GetMouseLocation(), os.clock()
            local w = 0
            while true do
                local m, U = z.UserInputState, Enum
                if not (m ~= U.UserInputState.End) then
                    break
                end
                U = C:GetMouseLocation()
                m = U - n
                if math.abs(m.Y) >= 2 then
                    local z, f = s()
                    if z then
                        l("wheel\001" .. (string.format("%.5f\001%.5f", z, f) .. ("\001" .. math.floor(-m.Y * 3))))
                    end
                    n, w = U, w + math.abs(m.Y)
                else
                end
                task.wait()
            end
            if w < 6 then
                if (os.clock() - P) < 0.5 then
                    local z, n = s()
                    if z then
                        l("click\001" .. (string.format("%.5f\001%.5f", z, n) .. "\001l"))
                    end
                end
            end
        end)
        H(g:GetPropertyChangedSignal("Text"), function()
            local s = g.Text
            if s == "" then
                return
            elseif not (o.live) then
                return
            end
            g.Text = ""
            l("text\001" .. s)
        end)
        H(C.InputBegan, function(s, z)
            if o.open then
                if o.live then
                    if not (g:IsFocused()) then
                        return
                    end
                else
                    return
                end
            else
                return
            end
            z = E(s.KeyCode)
            if (((z == "Enter") or (z == "Bksp")) or (z == "Tab")) or (z == "Del") then
                l("key\001" .. z)
            elseif z == "Up" then
                l("key\001" .. z)
            elseif z == "Down" then
                l("key\001" .. z)
            elseif z == "Left" then
                l("key\001" .. z)
            elseif z == "Right" then
                l("key\001" .. z)
            end
        end)
        H(q.InputBegan, function(s)
            if s.UserInputType ~= Enum.UserInputType.MouseButton1 then
                if s.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
            end
            if Do then
                return
            end
            Do = true
            To(1)
            local z, n = C:GetMouseLocation(), Z(y)
            local P, w, m = n.X, n.Y, ((workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)) / _
            O(q, W, {ImageTransparency = 0, ImageColor3 = x.text})
            while true do
                n = Do and (C:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (s.UserInputState ~= Enum.UserInputState.End))
                if not n then
                    break
                end
                local s = (C:GetMouseLocation() - z) / _
                y.Size = UDim2.fromOffset(math.clamp(P + s.X, j.min.X, math.max(j.min.X, m.X - 16)), math.clamp(w + s.Y, j.min.Y, math.max(j.min.Y, m.Y - 16)))
                task.wait()
            end
            Do = false
            To(-1)
            O(q, W, {ImageTransparency = 0.45, ImageColor3 = x.dim})
            J()
        end)
        H(q.InputEnded, function(s)
            if s.UserInputType == Enum.UserInputType.MouseButton1 then
                Do = false
            elseif s.UserInputType == Enum.UserInputType.Touch then
                Do = false
            end
        end)
        H(L.Heartbeat, function()
            if not (o.open) then
                return
            end
            local s = os.clock()
            if (s - no) < j.retry then
                return
            end
            no = s
            if Q then
                if not (Do) then
                    J()
                end
            else
                Fo()
            end
        end)
        Ko(y)
        T, b, X = next, y:GetDescendants()
        for s, s in T, b, X do
            Ko(s)
        end
        Po(1)
        co(F, y, 0.1)
        table.insert(K.browsers, o)
        return o
    end
    local F
    K.closepopup = function(s)
        if F then
            F.kill()
            F = nil
        end
    end
    K.popup = function(s, z)
        z = ((type(z) == "table") and z) or {}
        s = ((type(z.items) == "table") and z.items) or {}
        K:closepopup()
        if #s == 0 then
            return
        elseif not (K.alive) then
            return
        end
        local T = Xo.AbsoluteSize
        local n = T / _
        local x, j = math.clamp(math.floor(tonumber(z.width) or 170), 140, math.max(math.floor(n.X) - 24, 140)), (#s * 27) + 14
        local X, y = math.clamp(32 + j, 64, math.max(math.floor(n.Y) - 24, 64)), C:GetMouseLocation()
        local P, w = math.floor(tonumber(z.x) or y.X), math.floor(tonumber(z.y) or y.Y)
        local m = math.clamp(P, 8, math.max((T.X - (x * _)) - 8, 8))
        local P = math.clamp(w, 8, math.max((T.Y - (X * _)) - 8, 8))
        local T = (_o and a("Frame", {Name = B(), Position = UDim2.fromOffset(m, P), Size = UDim2.fromOffset(x, X), BackgroundColor3 = v.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 399}, Xo)) or nil
        local _ = (T and a("UIShadow", {Color = v.bg, BlurRadius = UDim.new(0, 14), Offset = UDim2.fromOffset(0, 4), Spread = UDim2.fromOffset(-2, -2), Transparency = 1, ZIndex = -1}, T)) or nil
        if T then
            R(T, 7)
            h(T)
        end
        local w = t({Name = B(), Position = UDim2.fromOffset(m, P), Size = UDim2.fromOffset(x, X), BackgroundColor3 = v.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, ZIndex = 400}, Xo)
        R(w, 7)
        h(w)
        a("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 190))})}, w)
        y = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 406}, w)
        R(y, 7)
        a("UIStroke", {Color = v.line, Transparency = 0.6}, y)
        y = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 401}, w)
        X = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 401}, y)
        R(X, 7)
        a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 401}, X)
        a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = u(z.icon or "ellipsis"), ImageColor3 = v.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 402}, X)
        a("TextLabel", {Name = B(), Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -36, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(z.title or ""), TextColor3 = v.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 402}, X)
        so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = v.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 402}, y), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        local x = a("ScrollingFrame", {Name = B(), Active = false, Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 1, -32), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 401}, y)
        local y = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 401}, x)
        a("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, y)
        a("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, y)
        local E = {alive = true, frame = w}
        local function b(U)
            local J = Y(w)
            I(w, 0.26, S, function(f)
                local M = J + ((1 - J) * f)
                N(w, M)
                w.Position = UDim2.fromOffset(m, P + math.floor((7 * f) + 0.5))
                if T then
                    T.BackgroundTransparency = M
                    T.Position = w.Position
                    _.Transparency = 0.4 + (0.6 * M)
                end
                if f >= 1 then
                    w.Visible = false
                    if T then
                        T.Visible = false
                    end
                    if U then
                        U()
                    end
                end
            end)
        end
        E.kill = function()
            if not (E.alive) then
                return
            end
            E.alive = false
            if E.watch then
                pcall(function()
                    E.watch:Disconnect()
                end)
                E.watch = nil
            end
            if E.spin then
                pcall(function()
                    E.spin:Disconnect()
                end)
                E.spin = nil
            end
            if E.trail then
                pcall(function()
                    E.trail:Disconnect()
                end)
                E.trail = nil
            end
            b(function()
                pcall(function()
                    w:Destroy()
                end)
                if T then
                    pcall(function()
                        T:Destroy()
                    end)
                end
            end)
        end
        X = #s
        for b = 1, X, 1 do
            local X = s[b]
            local s = X.on ~= nil
            local U = X.on == true
            n = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = b, ZIndex = 402}, y)
            local b, J, f = (s and a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 5, 0.5, 0), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = v.accent, BackgroundTransparency = (U and 0.05) or 1, BorderSizePixel = 0, ZIndex = 403}, n)) or nil
            if b then
                R(b, 4)
                J = a("UIStroke", {Color = v.line, Transparency = (U and 1) or 0.2}, b)
                f = a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset((U and 12) or 6, (U and 12) or 6), BackgroundTransparency = 1, Image = u("check"), ImageColor3 = v.bg, ImageTransparency = (U and 0) or 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 404}, b)
            else
            end
            local M = (not s and a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 7, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(X.icon or "circle-dot"), ImageColor3 = v.dim, ImageTransparency = 0.3, ScaleType = Enum.ScaleType.Fit, ZIndex = 403}, n)) or nil
            local G = a("TextLabel", {Name = B(), Position = UDim2.fromOffset(29, 0), Size = UDim2.new(1, -35, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(X.name or ""), TextColor3 = (U and v.text) or v.dim, TextSize = 13, TextTransparency = (U and 0) or 0.35, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 403}, n)
            local g, h = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 405}, n), false
            local function n()
                if b then
                    local l, q = {}, (U and 0.05) or ((h and 0.88) or 1)
                    l.BackgroundTransparency = q
                    O(b, W, l)
                    l, q = {}, (U and 1) or ((h and 0.05) or 0.2)
                    l.Transparency = q
                    O(J, W, l)
                    O(f, W, {ImageTransparency = (U and 0) or 1, Size = UDim2.fromOffset((U and 12) or 6, (U and 12) or 6)})
                end
                if M then
                    O(M, W, {ImageTransparency = (h and 0) or 0.3, ImageColor3 = (h and v.text) or v.dim})
                end
                O(G, W, {TextTransparency = ((U or h) and 0) or 0.35, TextColor3 = ((U or h) and v.text) or v.dim})
            end
            H(g.MouseEnter, function()
                h = true
                n()
            end)
            H(g.MouseLeave, function()
                h = false
                n()
            end)
            H(g.MouseButton1Click, function()
                local b = X.callback
                if not (s) then
                    K:chime("tap")
                    if F == E then
                        F = nil
                    end
                    E.kill()
                    if type(b) == "function" then
                        task.spawn(b, X)
                    end
                    return
                end
                K:chime((U and "off") or "on")
                local s
                if type(b) == "function" then
                    local J, f = pcall(b, X)
                    s = if J then f else s
                else
                end
                U = if type(s) == "boolean" then s else not U
                X.on = U
                if not (E.alive) then
                    return
                end
                n()
            end)
        end
        H(y:GetPropertyChangedSignal("AbsoluteSize"), function()
            x.CanvasSize = UDim2.fromOffset(0, math.floor(Z(y).Y + 0.5))
        end)
        x.CanvasSize = UDim2.fromOffset(0, j)
        local function s()
            w.Visible = true
            if T then
                T.Visible = true
            end
            I(w, 0.34, k, function(n)
                local x = 1 - n
                N(w, x)
                w.Position = UDim2.fromOffset(m, P + math.floor((7 * (1 - n)) + 0.5))
                if T then
                    T.BackgroundTransparency = x
                    T.Position = w.Position
                    _.Transparency = 0.4 + (0.6 * x)
                end
            end)
        end
        local T = os.clock()
        local function n(x)
            if E.alive then
                if (os.clock() - T) < 0.2 then
                    return false
                end
            else
                return false
            end
            if x ~= Enum.UserInputType.MouseButton1 then
                if x ~= Enum.UserInputType.MouseButton2 then
                    if x ~= Enum.UserInputType.Touch then
                        if x ~= Enum.UserInputType.MouseWheel then
                            return false
                        end
                    end
                end
            end
            return not D(w, 4)
        end
        E.watch = H(C.InputBegan, function(T)
            if not (n(T.UserInputType)) then
                return
            end
            if F == E then
                F = nil
            end
            E.kill()
        end)
        E.spin = H(C.InputChanged, function(T)
            if T.UserInputType ~= Enum.UserInputType.MouseWheel then
                return
            end
            if not (n(T.UserInputType)) then
                return
            end
            if F == E then
                F = nil
            end
            E.kill()
        end)
        if (typeof(z.follow) == "Instance") and z.follow:IsA("GuiObject") then
            local T = z.follow
            local z = T.AbsolutePosition
            E.trail = H(L.RenderStepped, function()
                if not (E.alive) then
                    return
                end
                local L = T.Parent
                local n = if L then not T.Visible else not L
                if n or ((T.AbsolutePosition - z).Magnitude > 4) then
                    if F == E then
                        F = nil
                    end
                    E.kill()
                end
            end)
        end
        task.spawn(function()
            while E.alive do
                local z = K.alive
                if if z then not K.shown else not z then
                    if F == E then
                        F = nil
                    end
                    E.kill()
                    break
                end
                task.wait(0.12)
            end
        end)
        F = E
        s()
        return E
    end
    local F
    K.closeask = function(s)
        if F then
            F.kill()
            F = nil
        end
    end
    K.ask = function(s, z)
        local L = i(z, {title = "input", icon = "keyboard", hint = "", text = "", accept = "ok", deny = "cancel", width = 268, callback = nil})
        K:closeask()
        K:closepopup()
        if not (K.alive) then
            return nil
        end
        local z
        local T, n = next, K.wins
        for x, x in T, n, nil do
            if (x.root and x.root.Parent) and x.open then
                z = x
            else
            end
        end
        if not z then
            return nil
        end
        local x, j = math.clamp(math.floor(tonumber(L.width) or 268), 200, 420), a("ImageButton", {Name = B(), Active = true, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ImageTransparency = 1, ZIndex = 40}, z.shell or z.root)
        local X = (_o and a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(x, 122), BackgroundColor3 = v.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 42}, j)) or nil
        local y = (X and a("UIShadow", {Color = v.bg, BlurRadius = UDim.new(0, 22), Offset = UDim2.fromOffset(0, 6), Spread = UDim2.fromOffset(-3, -3), Transparency = 1, ZIndex = -1}, X)) or nil
        if X then
            R(X, 8)
        end
        local P = t({Name = B(), Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(x, 122), BackgroundColor3 = v.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, ZIndex = 43}, j)
        R(P, 8)
        s = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 310}, P)
        R(s, 8)
        a("UIStroke", {Color = v.line, Transparency = 0.55}, s)
        n = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 303}, P)
        R(n, 8)
        a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 303}, n)
        a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(L.icon), ImageColor3 = v.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 304}, n)
        a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(L.title), TextColor3 = v.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 304}, n)
        so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = v.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 304}, P), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        local s = a("TextBox", {Name = B(), Position = UDim2.fromOffset(10, 42), Size = UDim2.new(1, -20, 0, 28), BackgroundColor3 = v.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClearTextOnFocus = false, ClipsDescendants = true, Font = Enum.Font.GothamBold, PlaceholderColor3 = v.dim, PlaceholderText = tostring(L.hint), Text = tostring(L.text), TextColor3 = v.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 303}, P)
        R(s, 6)
        a("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, s)
        local n, _ = a("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = v.line, Transparency = 0.6}, s), {alive = true, frame = P, field = s}
        local function w(m, E, b, U)
            local J = a("Frame", {Name = B(), Position = UDim2.fromOffset(m, 82), Size = UDim2.fromOffset(E, 28), BackgroundColor3 = v.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 303}, P)
            R(J, 6)
            local m = a("UIStroke", {Color = v.line, Transparency = 0.62}, J)
            local E = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = v.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 304}, J)
            R(E, 6)
            so(E, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.62), NumberSequenceKeypoint.new(1, 1)})
            local f = a("TextLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(b), TextColor3 = (U and v.text) or v.dim, TextSize = 13, TextTransparency = (U and 0.05) or 0.25, ZIndex = 305}, J)
            local b, M = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 306}, J), false
            local function G()
                O(J, W, {BackgroundTransparency = (M and 0) or 0.12})
                O(m, W, {Transparency = (M and 0.4) or 0.62})
                O(E, W, {BackgroundTransparency = (M and 0.88) or 1})
                local m, J = {}, (M and 0) or ((U and 0.05) or 0.25)
                m.TextTransparency = J
                m.TextColor3 = ((M or U) and v.text) or v.dim
                O(f, W, m)
            end
            H(b.MouseEnter, function()
                M = true
                G()
            end)
            H(b.MouseLeave, function()
                M = false
                G()
            end)
            return b, E
        end
        T = math.floor(((x - 20) - 6) / 2)
        local m, E = w(10, T, L.deny, false)
        local b, U = w((10 + T) + 6, ((x - 20) - T) - 6, L.accept, true)
        local function T(x)
            N(P, x)
            if X then
                X.BackgroundTransparency = x
                y.Transparency = 0.35 + (0.65 * x)
            end
        end
        local function x(X)
            local y = Y(P)
            I(P, 0.26, S, function(w)
                T(y + ((1 - y) * w))
                if w >= 1 then
                    if X then
                        X()
                    end
                end
            end)
        end
        _.kill = function()
            if not (_.alive) then
                return
            end
            _.alive = false
            To(-1)
            if _.watch then
                pcall(function()
                    _.watch:Disconnect()
                end)
                _.watch = nil
            end
            if _.guard then
                pcall(function()
                    _.guard:Disconnect()
                end)
                _.guard = nil
            end
            pcall(function()
                s:ReleaseFocus(false)
            end)
            if F == _ then
                F = nil
            end
            x(function()
                pcall(function()
                    j:Destroy()
                end)
            end)
        end
        local function x()
            n.Color = v.accent
            n.Transparency = 0.1
            O(n, W, {Color = v.line, Transparency = 0.6})
            I(s, 0.26, k, function(X)
                s.Position = UDim2.fromOffset(10 + math.floor(((math.sin((X * 3.141592653589793) * 3) * 4) * (1 - X)) + 0.5), 42)
            end)
            task.defer(function()
                if _.alive then
                    s:CaptureFocus()
                end
            end)
        end
        local function X()
            if not (_.alive) then
                return
            end
            U.BackgroundTransparency = 0.72
            O(U, W, {BackgroundTransparency = 1})
            K:chime("tap")
            local y = string.match(s.Text, "^%s*(.-)%s*$") or ""
            if y == "" then
                x()
                return
            end
            if type(L.callback) == "function" then
                local w, U = pcall(L.callback, y)
                if w then
                    if U == false then
                        x()
                        return
                    end
                end
            end
            _.kill()
        end
        local function L()
            if not (_.alive) then
                return
            end
            E.BackgroundTransparency = 0.72
            O(E, W, {BackgroundTransparency = 1})
            K:chime("tap")
            _.kill()
        end
        H(b.MouseButton1Click, X)
        H(m.MouseButton1Click, L)
        H(j.MouseButton1Click, function()
            if D(P, 2) then
                return
            end
            L()
        end)
        H(s.Focused, function()
            O(n, W, {Transparency = 0.3})
        end)
        H(s.FocusLost, function(x)
            O(n, W, {Transparency = 0.6})
            if x then
                X()
            end
        end)
        _.watch = H(C.InputBegan, function(n)
            if _.alive then
                if n.KeyCode ~= Enum.KeyCode.Escape then
                    return
                end
            else
                return
            end
            L()
        end)
        _.guard = (z.shell and H(z.shell:GetPropertyChangedSignal("Visible"), function()
            if not (z.shell.Visible) then
                _.kill()
            end
        end)) or nil
        To(1)
        T(1)
        I(P, 0.34, k, function(z)
            T(1 - z)
        end)
        task.defer(function()
            if _.alive then
                s:CaptureFocus()
            end
        end)
        F = _
        return _
    end
    K.confirm = function(s, z)
        local L = i(z, {title = "confirm", icon = "info", text = "", accept = "yes", deny = "no", width = 268, callback = nil})
        K:closeask()
        K:closepopup()
        if not (K.alive) then
            return nil
        end
        local z
        local T, n = next, K.wins
        for x, x in T, n, nil do
            if (x.root and x.root.Parent) and x.open then
                z = x
            else
            end
        end
        if not z then
            return nil
        end
        s, n = math.clamp(math.floor(tonumber(L.width) or 268), 200, 420), tostring(L.text or "")
        T = ((n ~= "") and math.clamp(math.ceil(yo(n, 12) / (s - 24)), 1, 5)) or 0
        local x = ((T > 0) and ((T * 15) + 14)) or 4
        local j, X = (30 + x) + 48, a("ImageButton", {Name = B(), Active = true, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ImageTransparency = 1, ZIndex = 40}, z.shell or z.root)
        local y = (_o and a("Frame", {Name = B(), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(s, j), BackgroundColor3 = v.panel, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 42}, X)) or nil
        local P = (y and a("UIShadow", {Color = v.bg, BlurRadius = UDim.new(0, 22), Offset = UDim2.fromOffset(0, 6), Spread = UDim2.fromOffset(-3, -3), Transparency = 1, ZIndex = -1}, y)) or nil
        if y then
            R(y, 8)
        end
        local _ = t({Name = B(), Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(s, j), BackgroundColor3 = v.panel, BorderSizePixel = 0, ClipsDescendants = true, GroupTransparency = 1, ZIndex = 43}, X)
        R(_, 8)
        j = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 310}, _)
        R(j, 8)
        a("UIStroke", {Color = v.line, Transparency = 0.55}, j)
        j = a("Frame", {Name = B(), Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 303}, _)
        R(j, 8)
        a("Frame", {Name = B(), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = v.head, BorderSizePixel = 0, ZIndex = 303}, j)
        a("ImageLabel", {Name = B(), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = u(L.icon), ImageColor3 = v.dim, ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 304}, j)
        a("TextLabel", {Name = B(), Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(L.title), TextColor3 = v.text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 304}, j)
        so(a("Frame", {Name = B(), Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = v.accent, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 304}, _), 0, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.2), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.88, 0.2), NumberSequenceKeypoint.new(1, 1)})
        if T > 0 then
            a("TextLabel", {Name = B(), Position = UDim2.fromOffset(12, 39), Size = UDim2.new(1, -24, 0, T * 15), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = n, TextColor3 = v.dim, TextSize = 12, TextTransparency = 0.1, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 304}, _)
        end
        local T = {alive = true, frame = _}
        local n = (30 + x) + 8
        local function x(u, w, m, E)
            local b = a("Frame", {Name = B(), Position = UDim2.fromOffset(u, n), Size = UDim2.fromOffset(w, 28), BackgroundColor3 = v.head, BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 303}, _)
            R(b, 6)
            local n = a("UIStroke", {Color = v.line, Transparency = 0.62}, b)
            local u = a("Frame", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundColor3 = v.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 304}, b)
            R(u, 6)
            so(u, 0, {NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.62), NumberSequenceKeypoint.new(1, 1)})
            local w = a("TextLabel", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(m), TextColor3 = (E and v.text) or v.dim, TextSize = 13, TextTransparency = (E and 0.05) or 0.25, ZIndex = 305}, b)
            local m, U = a("ImageButton", {Name = B(), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ZIndex = 306}, b), false
            local function B()
                O(b, W, {BackgroundTransparency = (U and 0) or 0.12})
                O(n, W, {Transparency = (U and 0.4) or 0.62})
                O(u, W, {BackgroundTransparency = (U and 0.88) or 1})
                local n, b = {}, (U and 0) or ((E and 0.05) or 0.25)
                n.TextTransparency = b
                n.TextColor3 = ((U or E) and v.text) or v.dim
                O(w, W, n)
            end
            H(m.MouseEnter, function()
                U = true
                B()
            end)
            H(m.MouseLeave, function()
                U = false
                B()
            end)
            return m, u
        end
        j = math.floor(((s - 20) - 6) / 2)
        local v, n = x(10, j, L.deny, false)
        local u, w = x((10 + j) + 6, ((s - 20) - j) - 6, L.accept, true)
        local function s(x)
            N(_, x)
            if y then
                y.BackgroundTransparency = x
                P.Transparency = 0.35 + (0.65 * x)
            end
        end
        T.kill = function()
            if not (T.alive) then
                return
            end
            T.alive = false
            To(-1)
            if T.watch then
                pcall(function()
                    T.watch:Disconnect()
                end)
                T.watch = nil
            end
            if T.guard then
                pcall(function()
                    T.guard:Disconnect()
                end)
                T.guard = nil
            end
            if F == T then
                F = nil
            end
            local x = Y(_)
            I(_, 0.26, S, function(j)
                s(x + ((1 - x) * j))
                if j >= 1 then
                    pcall(function()
                        X:Destroy()
                    end)
                end
            end)
        end
        local function x(j, y)
            if not (T.alive) then
                return
            end
            y.BackgroundTransparency = 0.72
            O(y, W, {BackgroundTransparency = 1})
            K:chime("tap")
            T.kill()
            if type(L.callback) == "function" then
                task.spawn(L.callback, j)
            end
        end
        H(u.MouseButton1Click, function()
            x(true, w)
        end)
        H(v.MouseButton1Click, function()
            x(false, n)
        end)
        H(X.MouseButton1Click, function()
            if D(_, 2) then
                return
            end
            x(false, n)
        end)
        T.watch = H(C.InputBegan, function(C)
            if not (T.alive) then
                return
            end
            if C.KeyCode == Enum.KeyCode.Escape then
                x(false, n)
            elseif C.KeyCode == Enum.KeyCode.Return then
                x(true, w)
            elseif C.KeyCode == Enum.KeyCode.KeypadEnter then
                x(true, w)
            end
        end)
        T.guard = (z.shell and H(z.shell:GetPropertyChangedSignal("Visible"), function()
            if not (z.shell.Visible) then
                T.kill()
            end
        end)) or nil
        To(1)
        s(1)
        I(_, 0.34, k, function(z)
            s(1 - z)
        end)
        F = T
        return T
    end
    K.unload = function(F)
        K:closeask()
        K:closepopup()
        for F, F in next, K.browsers, nil do
            pcall(function()
                F:kill()
            end)
        end
        table.clear(K.browsers)
        K.alive = false
        K.cursor = false
        K.shown = false
        pcall(Lo)
        pcall(Co, nil)
        pcall(c)
        table.clear(r)
        table.clear(e)
        table.clear(p)
        table.clear(K.pool)
        table.clear(K.order)
        table.clear(K.els)
        K.spy = nil
        for F, F in next, K.conns, nil do
            pcall(function()
                F:Disconnect()
            end)
        end
        table.clear(K.conns)
        table.clear(K.wins)
        if Xo then
            Xo:Destroy()
        end
    end
    local function F(s)
        if type(s) ~= "string" then
            return
        elseif s == "" then
            return
        end
        K.logo = s
        if V then
            if V.Parent then
                V.Image = s
            end
        end
        if A then
            if A.Parent then
                A.Image = s
            end
        end
        for z, z in next, K.wins, nil do
            if type(z.setlogo) == "function" then
                pcall(z.setlogo, z, s)
            end
        end
    end
    if d then
        task.delay(0.75, function()
            local s
            for z = 1, 3, 1 do
                if not (K.alive) then
                    return
                end
                s = vo({"logous.png", "assets/logous.png", "shitaroebet/logous.png"})
                if type(s) == "string" then
                    if s ~= "" then
                        break
                    end
                end
                task.wait(0.75)
            end
            if K.alive then
                if type(s) ~= "string" then
                    return
                elseif s == "" then
                    return
                end
            else
                return
            end
            F(s)
            task.delay(0.75, function()
                if K.alive then
                    F(s)
                end
            end)
        end)
    end
    getgenv().shitaroebet = K
    return K
end)()
end
return createLibrary()



