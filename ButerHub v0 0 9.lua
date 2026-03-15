--[[
    ╔══════════════════════════════════════════════════════════════╗
    ║           BUTER HUB v0.0.6 — ROST ALPHA                     ║
    ║           Beautiful Custom GUI — Full Rewrite                ║
    ║           Made with love, butter & professional craft        ║
    ╚══════════════════════════════════════════════════════════════╝
--]]

-- BUTER HUB — KEY SYSTEM — Powered by Junkie
do

local _ksPlayers  = game:GetService("Players")
local _ksUIS      = game:GetService("UserInputService")
local _ksCoreGui  = game:GetService("CoreGui")
local _ksLocalPlr = _ksPlayers.LocalPlayer

local _KC = {
    bg      = Color3.fromRGB(25,  25,  35),
    bgPanel = Color3.fromRGB(20,  20,  30),
    bgCard  = Color3.fromRGB(33,  33,  47),
    bgDark  = Color3.fromRGB(15,  15,  22),
    accent  = Color3.fromRGB(100, 150, 255),
    white   = Color3.fromRGB(220, 220, 230),
    grey    = Color3.fromRGB(130, 130, 155),
    outline = Color3.fromRGB(55,  55,  75),
    red     = Color3.fromRGB(255, 75,  75),
    green   = Color3.fromRGB(75,  220, 110),
}

-- ── JUNKIE CONFIG ─────────────────────────────────────────────
local JUNKIE_SERVICE  = "Buter Rost"
local JUNKIE_ID       = "1049852"
local JUNKIE_PROVIDER = "Buter rost"

-- Load Junkie SDK
local Junkie
local sdkOk, sdkErr = pcall(function()
    Junkie = loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))()
end)
if not sdkOk or not Junkie then
    warn("Buter Hub: Failed to load Junkie SDK — " .. tostring(sdkErr))
    return
end
Junkie.service    = JUNKIE_SERVICE
Junkie.identifier = JUNKIE_ID
Junkie.provider   = JUNKIE_PROVIDER

-- ── BUILD GUI ─────────────────────────────────────────────────
pcall(function()
    local old = _ksCoreGui:FindFirstChild("ButerHubKeySystem")
    if old then old:Destroy() end
end)

local _ksGUI = Instance.new("ScreenGui")
_ksGUI.Name = "ButerHubKeySystem"
_ksGUI.DisplayOrder = 9999
_ksGUI.IgnoreGuiInset = true
_ksGUI.ResetOnSpawn = false
pcall(function() _ksGUI.Parent = _ksCoreGui end)
if not _ksGUI.Parent then _ksGUI.Parent = _ksLocalPlr:WaitForChild("PlayerGui") end

-- Overlay
local _ksBD = Instance.new("Frame", _ksGUI)
_ksBD.Size = UDim2.new(1,0,1,0)
_ksBD.BackgroundColor3 = Color3.fromRGB(10,10,18)
_ksBD.BackgroundTransparency = 0.3
_ksBD.BorderSizePixel = 0
_ksBD.ZIndex = 1

-- Window
local _ksWin = Instance.new("Frame", _ksGUI)
_ksWin.Name = "KeyWindow"
_ksWin.Size = UDim2.new(0, 360, 0, 350)
_ksWin.Position = UDim2.new(0.5, -180, 0.5, -155)
_ksWin.BackgroundColor3 = _KC.bg
_ksWin.BorderSizePixel = 0
_ksWin.ZIndex = 10
Instance.new("UICorner", _ksWin).CornerRadius = UDim.new(0, 8)
local _ksWinStroke = Instance.new("UIStroke", _ksWin)
_ksWinStroke.Color = _KC.outline; _ksWinStroke.Thickness = 1

-- Title bar
local _ksTB = Instance.new("Frame", _ksWin)
_ksTB.Size = UDim2.new(1,0,0,36)
_ksTB.BackgroundColor3 = _KC.bgPanel
_ksTB.BorderSizePixel = 0; _ksTB.ZIndex = 11
Instance.new("UICorner", _ksTB).CornerRadius = UDim.new(0, 8)
local _ksTBFix = Instance.new("Frame", _ksTB)
_ksTBFix.Size = UDim2.new(1,0,0,8); _ksTBFix.Position = UDim2.new(0,0,1,-8)
_ksTBFix.BackgroundColor3 = _KC.bgPanel; _ksTBFix.BorderSizePixel = 0; _ksTBFix.ZIndex = 11
local _ksTBLine = Instance.new("Frame", _ksTB)
_ksTBLine.Size = UDim2.new(1,0,0,1); _ksTBLine.Position = UDim2.new(0,0,1,-1)
_ksTBLine.BackgroundColor3 = _KC.accent; _ksTBLine.BorderSizePixel = 0; _ksTBLine.ZIndex = 12
local _ksDot = Instance.new("Frame", _ksTB)
_ksDot.Size = UDim2.new(0,7,0,7); _ksDot.Position = UDim2.new(0,12,0.5,-3)
_ksDot.BackgroundColor3 = _KC.accent; _ksDot.BorderSizePixel = 0; _ksDot.ZIndex = 12
Instance.new("UICorner", _ksDot).CornerRadius = UDim.new(1,0)
local _ksTitleLbl = Instance.new("TextLabel", _ksTB)
_ksTitleLbl.Size = UDim2.new(1,-24,1,0); _ksTitleLbl.Position = UDim2.new(0,24,0,0)
_ksTitleLbl.BackgroundTransparency = 1; _ksTitleLbl.Text = "Buter Hub  —  Key Authentication"
_ksTitleLbl.TextColor3 = _KC.white; _ksTitleLbl.Font = Enum.Font.GothamBold
_ksTitleLbl.TextSize = 13; _ksTitleLbl.TextXAlignment = Enum.TextXAlignment.Left; _ksTitleLbl.ZIndex = 12

-- Content
local _ksContent = Instance.new("Frame", _ksWin)
_ksContent.Size = UDim2.new(1,-32,1,-52); _ksContent.Position = UDim2.new(0,16,0,44)
_ksContent.BackgroundTransparency = 1; _ksContent.ZIndex = 11

-- Status label
local _ksStatus = Instance.new("TextLabel", _ksContent)
_ksStatus.Size = UDim2.new(1,0,0,16)
_ksStatus.BackgroundTransparency = 1
_ksStatus.Text = "Enter your key to continue"
_ksStatus.TextColor3 = _KC.grey; _ksStatus.Font = Enum.Font.Gotham
_ksStatus.TextSize = 11; _ksStatus.TextXAlignment = Enum.TextXAlignment.Center; _ksStatus.ZIndex = 12

-- Input
local _ksInputWrap = Instance.new("Frame", _ksContent)
_ksInputWrap.Size = UDim2.new(1,0,0,38); _ksInputWrap.Position = UDim2.new(0,0,0,24)
_ksInputWrap.BackgroundColor3 = _KC.bgDark; _ksInputWrap.BorderSizePixel = 0; _ksInputWrap.ZIndex = 12
Instance.new("UICorner", _ksInputWrap).CornerRadius = UDim.new(0,6)
local _ksInputStroke = Instance.new("UIStroke", _ksInputWrap)
_ksInputStroke.Color = _KC.outline; _ksInputStroke.Thickness = 1
local _ksPrefix = Instance.new("TextLabel", _ksInputWrap)
_ksPrefix.Size = UDim2.new(0,28,1,0); _ksPrefix.Position = UDim2.new(0,8,0,0)
_ksPrefix.BackgroundTransparency = 1; _ksPrefix.Text = "›"
_ksPrefix.TextColor3 = _KC.accent; _ksPrefix.Font = Enum.Font.GothamBold
_ksPrefix.TextSize = 18; _ksPrefix.ZIndex = 13
local _ksInput = Instance.new("TextBox", _ksInputWrap)
_ksInput.Size = UDim2.new(1,-38,1,0); _ksInput.Position = UDim2.new(0,34,0,0)
_ksInput.BackgroundTransparency = 1; _ksInput.Text = ""
_ksInput.PlaceholderText = "Enter key here..."; _ksInput.PlaceholderColor3 = _KC.grey
_ksInput.TextColor3 = _KC.white; _ksInput.Font = Enum.Font.Gotham; _ksInput.TextSize = 13
_ksInput.TextXAlignment = Enum.TextXAlignment.Left; _ksInput.ClearTextOnFocus = false; _ksInput.ZIndex = 13
_ksInput.Focused:Connect(function() _ksInputStroke.Color = _KC.accent; _ksInputStroke.Thickness = 1.5 end)
_ksInput.FocusLost:Connect(function() _ksInputStroke.Color = _KC.outline; _ksInputStroke.Thickness = 1 end)

-- Verify button
local _ksSubmitBtn = Instance.new("TextButton", _ksContent)
_ksSubmitBtn.Size = UDim2.new(1,0,0,36); _ksSubmitBtn.Position = UDim2.new(0,0,0,72)
_ksSubmitBtn.BackgroundColor3 = _KC.bgCard; _ksSubmitBtn.BorderSizePixel = 0
_ksSubmitBtn.Text = "Verify Key"; _ksSubmitBtn.TextColor3 = _KC.accent
_ksSubmitBtn.Font = Enum.Font.GothamBold; _ksSubmitBtn.TextSize = 13
_ksSubmitBtn.AutoButtonColor = false; _ksSubmitBtn.ZIndex = 12
Instance.new("UICorner", _ksSubmitBtn).CornerRadius = UDim.new(0,6)
local _ksSubmitStroke = Instance.new("UIStroke", _ksSubmitBtn)
_ksSubmitStroke.Color = _KC.accent; _ksSubmitStroke.Thickness = 1; _ksSubmitStroke.Transparency = 0.3
_ksSubmitBtn.MouseEnter:Connect(function() _ksSubmitBtn.BackgroundColor3 = Color3.fromRGB(40,40,58); _ksSubmitStroke.Transparency = 0 end)
_ksSubmitBtn.MouseLeave:Connect(function() _ksSubmitBtn.BackgroundColor3 = _KC.bgCard; _ksSubmitStroke.Transparency = 0.3 end)

-- Get Key button (3 checkpoint flow)
local _ksGetBtn = Instance.new("TextButton", _ksContent)
_ksGetBtn.Size = UDim2.new(1,0,0,36); _ksGetBtn.Position = UDim2.new(0,0,0,116)
_ksGetBtn.BackgroundColor3 = _KC.bgCard; _ksGetBtn.BorderSizePixel = 0
_ksGetBtn.Text = "🔗  Get Free Key (1 checkpoint)"
_ksGetBtn.TextColor3 = _KC.grey; _ksGetBtn.Font = Enum.Font.Gotham
_ksGetBtn.TextSize = 12; _ksGetBtn.AutoButtonColor = false; _ksGetBtn.ZIndex = 12
Instance.new("UICorner", _ksGetBtn).CornerRadius = UDim.new(0,6)
local _ksGetStroke = Instance.new("UIStroke", _ksGetBtn)
_ksGetStroke.Color = _KC.outline; _ksGetStroke.Thickness = 1
_ksGetBtn.MouseEnter:Connect(function() _ksGetBtn.TextColor3 = _KC.white; _ksGetStroke.Color = _KC.accent end)
_ksGetBtn.MouseLeave:Connect(function() _ksGetBtn.TextColor3 = _KC.grey; _ksGetStroke.Color = _KC.outline end)

-- Discord button
local _ksDiscordBtn = Instance.new("TextButton", _ksContent)
_ksDiscordBtn.Size = UDim2.new(1,0,0,34); _ksDiscordBtn.Position = UDim2.new(0,0,0,160)
_ksDiscordBtn.BackgroundColor3 = _KC.bgCard; _ksDiscordBtn.BorderSizePixel = 0
_ksDiscordBtn.Text = "🔗  Join Discord — discord.gg/WBypQ39J7"
_ksDiscordBtn.TextColor3 = _KC.grey; _ksDiscordBtn.Font = Enum.Font.Gotham
_ksDiscordBtn.TextSize = 11; _ksDiscordBtn.AutoButtonColor = false; _ksDiscordBtn.ZIndex = 12
Instance.new("UICorner", _ksDiscordBtn).CornerRadius = UDim.new(0,6)
local _ksDscStroke = Instance.new("UIStroke", _ksDiscordBtn)
_ksDscStroke.Color = _KC.outline; _ksDscStroke.Thickness = 1
_ksDiscordBtn.MouseEnter:Connect(function() _ksDiscordBtn.TextColor3 = _KC.white; _ksDscStroke.Color = _KC.accent end)
_ksDiscordBtn.MouseLeave:Connect(function() _ksDiscordBtn.TextColor3 = _KC.grey; _ksDscStroke.Color = _KC.outline end)
_ksDiscordBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard("https://discord.gg/WBypQ39J7") end)
    local orig = _ksDiscordBtn.Text
    _ksDiscordBtn.Text = "✅  Copied to clipboard!"
    _ksDiscordBtn.TextColor3 = _KC.green; _ksDscStroke.Color = _KC.green
    task.wait(2)
    _ksDiscordBtn.Text = orig; _ksDiscordBtn.TextColor3 = _KC.grey; _ksDscStroke.Color = _KC.outline
end)

-- Footer
local _ksFooter = Instance.new("TextLabel", _ksWin)
_ksFooter.Size = UDim2.new(1,0,0,14); _ksFooter.Position = UDim2.new(0,0,1,-16)
_ksFooter.BackgroundTransparency = 1; _ksFooter.Text = "Buter Hub v0.0.6  •  Rost Alpha"
_ksFooter.TextColor3 = Color3.fromRGB(55,55,75); _ksFooter.Font = Enum.Font.Gotham
_ksFooter.TextSize = 10; _ksFooter.TextXAlignment = Enum.TextXAlignment.Center; _ksFooter.ZIndex = 12

-- Draggable
local _ksDragging, _ksDragStart, _ksDragPos = false, nil, nil
_ksTB.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        _ksDragging = true; _ksDragStart = inp.Position; _ksDragPos = _ksWin.Position
        inp.Changed:Connect(function() if inp.UserInputState == Enum.UserInputState.End then _ksDragging = false end end)
    end
end)
_ksUIS.InputChanged:Connect(function(inp)
    if _ksDragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - _ksDragStart
        _ksWin.Position = UDim2.new(_ksDragPos.X.Scale, _ksDragPos.X.Offset+d.X, _ksDragPos.Y.Scale, _ksDragPos.Y.Offset+d.Y)
    end
end)

-- ── LOGIC ─────────────────────────────────────────────────────
local _ksPassedEvent = Instance.new("BindableEvent")
local _ksBusy = false

-- Get Key button logic
_ksGetBtn.MouseButton1Click:Connect(function()
    if _ksBusy then return end
    _ksBusy = true
    _ksGetBtn.Text = "Fetching link..."
    _ksGetBtn.TextColor3 = _KC.grey

    local link, err = Junkie.get_key_link()

    if link then
        pcall(function() setclipboard(link) end)
        _ksGetBtn.Text = "✅  Link copied! Complete the checkpoint"
        _ksGetBtn.TextColor3 = _KC.green
        _ksGetStroke.Color = _KC.green
        _ksStatus.Text = "Complete the link, then paste your key above"
        _ksStatus.TextColor3 = _KC.accent
        task.wait(4)
        _ksGetBtn.Text = "🔗  Get Free Key (1 checkpoint)"
        _ksGetBtn.TextColor3 = _KC.grey
        _ksGetStroke.Color = _KC.outline
        _ksStatus.Text = "Enter your key to continue"
        _ksStatus.TextColor3 = _KC.grey
    else
        if err == "RATE_LIMITTED" then
            _ksGetBtn.Text = "⏳  Wait 5 min before trying again"
        else
            _ksGetBtn.Text = "❌  Failed — try again"
        end
        _ksGetBtn.TextColor3 = _KC.red
        _ksGetStroke.Color = _KC.red
        task.wait(3)
        _ksGetBtn.Text = "🔗  Get Free Key (1 checkpoint)"
        _ksGetBtn.TextColor3 = _KC.grey
        _ksGetStroke.Color = _KC.outline
    end
    _ksBusy = false
end)

local function _ksShakeInput()
    local orig = _ksInputWrap.Position
    for i = 1,6 do _ksInputWrap.Position = orig + UDim2.new(0,(i%2==0 and 6 or -6),0,0); task.wait(0.04) end
    _ksInputWrap.Position = orig
end

local function _ksNukeGui()
    pcall(function() _ksGUI:Destroy() end)
    pcall(function() local g = _ksCoreGui:FindFirstChild("ButerHubKeySystem"); if g then g:Destroy() end end)
end

local ERROR_MESSAGES = {
    KEY_INVALID       = "Key not found — check spelling",
    KEY_EXPIRED       = "Key expired — contact seller",
    HWID_BANNED       = "Your device is banned",
    KEY_INVALIDATED   = "Key has been disabled",
    ALREADY_USED      = "One-time key already used",
    HWID_MISMATCH     = "Key locked to another device",
    SERVICE_NOT_FOUND = "Service error — contact dev",
    PREMIUM_REQUIRED  = "Premium key required",
}

local OWNER_KEY = "Buter"

local function _ksCheckKey()
    if _ksBusy then return end
    local key = _ksInput.Text:match("^%s*(.-)%s*$")
    if key == "" then task.spawn(_ksShakeInput); return end
    _ksBusy = true
    _ksSubmitBtn.Text = "Checking..."
    _ksSubmitBtn.TextColor3 = _KC.grey

    -- Owner key bypass — always works
    if key == OWNER_KEY then
        _ksSubmitBtn.Text = "Access Granted ✓"
        _ksSubmitBtn.TextColor3 = _KC.green
        _ksSubmitStroke.Color = _KC.green
        _ksTBLine.BackgroundColor3 = _KC.green
        _ksDot.BackgroundColor3 = _KC.green
        _ksWinStroke.Color = _KC.green
        _ksStatus.Text = "✅  Welcome back, Owner!"
        _ksStatus.TextColor3 = _KC.green
        task.wait(1.2)
        _ksNukeGui()
        _ksPassedEvent:Fire()
        return
    end

    local result = Junkie.check_key(key)

    if result and result.valid then
        -- ✅ Success
        _ksSubmitBtn.Text = "Access Granted ✓"
        _ksSubmitBtn.TextColor3 = _KC.green
        _ksSubmitStroke.Color = _KC.green
        _ksTBLine.BackgroundColor3 = _KC.green
        _ksDot.BackgroundColor3 = _KC.green
        _ksWinStroke.Color = _KC.green
        _ksStatus.Text = "✅  Key verified!"
        _ksStatus.TextColor3 = _KC.green
        task.wait(1.2)
        _ksNukeGui()
        _ksPassedEvent:Fire()
    else
        -- ❌ Fail
        local errCode = (result and result.error) or "ERROR"
        local display = ERROR_MESSAGES[errCode] or ("Error: " .. errCode)

        _ksStatus.Text = "❌  " .. display
        _ksStatus.TextColor3 = _KC.red
        _ksInputStroke.Color = _KC.red
        _ksSubmitStroke.Color = _KC.red
        _ksWinStroke.Color = _KC.red
        _ksSubmitBtn.Text = "Verify Key"
        _ksSubmitBtn.TextColor3 = _KC.red

        if errCode == "HWID_BANNED" then
            task.wait(1)
            _ksLocalPlr:Kick("Buter Hub: Your device is banned.")
            return
        end

        task.wait(0.8)
        _ksInputStroke.Color = _KC.outline
        _ksSubmitStroke.Color = _KC.accent; _ksSubmitStroke.Transparency = 0.3
        _ksWinStroke.Color = _KC.outline
        _ksSubmitBtn.TextColor3 = _KC.accent
        _ksStatus.Text = "Enter your key to continue"
        _ksStatus.TextColor3 = _KC.grey
        _ksBusy = false
    end
end

_ksSubmitBtn.MouseButton1Click:Connect(_ksCheckKey)
_ksInput.FocusLost:Connect(function(enter) if enter then _ksCheckKey() end end)

_ksPassedEvent.Event:Wait()
_ksPassedEvent:Destroy()
end -- end key system scope


-- BUTER HUB — ANTI-TAMPER v0.0.1 (8 checks)
-- Runs during loading screen, prints styled results to F9
local _securityPassed = true

do
    local _blocked   = false
    local _failMsg   = ""
    local _checksDone = 0
    local TOTAL = 8

    local function _sec(label)
        return "BUTER SECURITY  [" .. _checksDone .. "/" .. TOTAL .. "]  " .. label
    end

    local function _pass(label)
        _checksDone = _checksDone + 1
        warn("✅ " .. _sec(label))
        task.wait(0.18)
    end

    local function _fail(label, reason)
        _blocked          = true
        _securityPassed   = false
        _failMsg          = reason
        warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
        warn("🚫 BUTER SECURITY  —  CHECK FAILED")
        warn("🚫 Check  : " .. label)
        warn("🚫 Reason : " .. tostring(reason))
        warn("🚫 Script will not load. Aborting.")
        warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
        -- Nuke any GUI we already created
        pcall(function()
            for _, v in ipairs(game:GetService("CoreGui"):GetChildren()) do
                local n = tostring(v.Name)
                if n:find("BUTER") or n:find("Buter") then v:Destroy() end
            end
        end)
    end

    warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    warn("   BUTER SECURITY  —  Starting Anti-Tamper Scan")
    warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    task.wait(0.1)

    -- ── CHECK 1: Core Roblox services reachable ─────────────
    if not _blocked then
        pcall(function()
            local ok = game:GetService("Players") ~= nil
                   and game:GetService("RunService") ~= nil
                   and game:GetService("UserInputService") ~= nil
            if not ok then _fail("Service Integrity", "One or more core services returned nil") end
        end)
        if not _blocked then _pass("Service Integrity — All services reachable") end
    end

    -- ── CHECK 2: Core Lua functions not replaced ─────────────
    if not _blocked then
        pcall(function()
            for _, f in ipairs({pcall, error, warn, pairs, ipairs, tostring, tonumber, rawget, rawset}) do
                if type(f) ~= "function" then
                    _fail("Core Function Integrity", "A core Lua function has been replaced or hooked")
                    break
                end
            end
        end)
        if not _blocked then _pass("Core Function Integrity — No replacements detected") end
    end

    -- ── CHECK 3: __namecall metamethod is a real function ────
    if not _blocked then
        pcall(function()
            local mt = getrawmetatable and getrawmetatable(game)
            if mt then
                local nc = rawget(mt, "__namecall")
                if nc ~= nil and type(nc) ~= "function" then
                    _fail("Metamethod Integrity", "__namecall replaced with non-function — hook detected")
                end
            end
        end)
        if not _blocked then _pass("Metamethod Integrity — __namecall looks clean") end
    end

    -- ── CHECK 4: __index metamethod is a real function ───────
    if not _blocked then
        pcall(function()
            local mt = getrawmetatable and getrawmetatable(game)
            if mt then
                local idx = rawget(mt, "__index")
                if idx ~= nil and type(idx) ~= "function" then
                    _fail("Index Hook Check", "__index replaced with non-function — indexing tampered")
                end
            end
        end)
        if not _blocked then _pass("Index Hook Check — __index intact") end
    end

    -- ── CHECK 5: debug.sethook not active ────────────────────
    if not _blocked then
        pcall(function()
            if debug and debug.gethook then
                local hook = debug.gethook()
                if hook ~= nil then
                    _fail("Debug Hook Check", "debug.sethook is active — debugger or injector detected")
                end
            end
        end)
        if not _blocked then _pass("Debug Hook Check — No active debug hooks") end
    end

    -- ── CHECK 6: Execution environment is Roblox ─────────────
    if not _blocked then
        pcall(function()
            local ok = typeof(Vector3.new()) == "Vector3"
                   and typeof(CFrame.new()) == "CFrame"
                   and typeof(UDim2.new()) == "UDim2"
            if not ok then
                _fail("Roblox Environment Check", "Roblox types are broken — sandbox may be compromised")
            end
        end)
        if not _blocked then _pass("Roblox Environment Check — Types are valid") end
    end

    -- ── CHECK 7: LocalPlayer exists and is valid ─────────────
    if not _blocked then
        pcall(function()
            local lp = game:GetService("Players").LocalPlayer
            if not lp or not lp:IsA("Player") then
                _fail("LocalPlayer Validity", "LocalPlayer is nil or not a Player instance")
            end
        end)
        if not _blocked then _pass("LocalPlayer Validity — Player instance confirmed") end
    end

    -- ── CHECK 8: Timing sanity (detects paused debuggers) ────
    if not _blocked then
        pcall(function()
            local t0 = tick()
            local s  = 0
            for i = 1, 25000 do s = s + i end
            local elapsed = tick() - t0
            if elapsed > 4.0 then
                _fail("Timing Sanity Check", "Execution took " .. string.format("%.2f", elapsed) .. "s — debugger breakpoint suspected")
            end
        end)
        if not _blocked then _pass("Timing Sanity Check — Execution speed nominal") end
    end

    -- ── RESULT ───────────────────────────────────────────────
    if not _blocked then
        task.wait(0.15)
        warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
        warn("✅ BUTER SECURITY  —  All " .. TOTAL .. "/" .. TOTAL .. " checks passed")
        warn("✅ BUTER SECURITY  —  Anti-tamper is ACTIVE")
        warn("✅ BUTER SECURITY  —  Loading hub...")
        warn("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    end
end

if not _securityPassed then error("BUTER HUB: Anti-tamper blocked load.", 0) end
-- ── End Anti-Tamper ──────────────────────────────────────────

do
    local _lsGui = Instance.new("ScreenGui")
    _lsGui.Name = "ButerHubLoader"
    _lsGui.DisplayOrder = 9998
    _lsGui.IgnoreGuiInset = true
    _lsGui.ResetOnSpawn = false
    pcall(function() _lsGui.Parent = game:GetService("CoreGui") end)
    if not _lsGui.Parent then _lsGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end

    local _LKC = {
        bg      = Color3.fromRGB(25,  25,  35),
        bgPanel = Color3.fromRGB(20,  20,  30),
        bgDark  = Color3.fromRGB(15,  15,  22),
        bgCard  = Color3.fromRGB(33,  33,  47),
        accent  = Color3.fromRGB(100, 150, 255),
        white   = Color3.fromRGB(220, 220, 230),
        grey    = Color3.fromRGB(130, 130, 155),
        outline = Color3.fromRGB(55,  55,  75),
        green   = Color3.fromRGB(75,  220, 110),
        yellow  = Color3.fromRGB(255, 210,  60),
    }

    -- Dark overlay
    local _lsBD = Instance.new("Frame", _lsGui)
    _lsBD.Size = UDim2.new(1,0,1,0)
    _lsBD.BackgroundColor3 = Color3.fromRGB(12,12,20)
    _lsBD.BackgroundTransparency = 0
    _lsBD.BorderSizePixel = 0
    _lsBD.ZIndex = 1

    -- Center container — Linoria style
    local _lsBox = Instance.new("Frame", _lsBD)
    _lsBox.Size = UDim2.new(0, 420, 0, 240)
    _lsBox.Position = UDim2.new(0.5,-210,0.5,-120)
    _lsBox.BackgroundColor3 = _LKC.bg
    _lsBox.BorderSizePixel = 0
    _lsBox.ZIndex = 2
    Instance.new("UICorner", _lsBox).CornerRadius = UDim.new(0,8)
    local _lsBoxStroke = Instance.new("UIStroke", _lsBox)
    _lsBoxStroke.Color = _LKC.outline
    _lsBoxStroke.Thickness = 1

    -- Top bar
    local _lsTopBar = Instance.new("Frame", _lsBox)
    _lsTopBar.Size = UDim2.new(1,0,0,36)
    _lsTopBar.BackgroundColor3 = _LKC.bgPanel
    _lsTopBar.BorderSizePixel = 0
    _lsTopBar.ZIndex = 3
    Instance.new("UICorner", _lsTopBar).CornerRadius = UDim.new(0,8)
    local _lsTopFix = Instance.new("Frame", _lsTopBar)
    _lsTopFix.Size = UDim2.new(1,0,0,8)
    _lsTopFix.Position = UDim2.new(0,0,1,-8)
    _lsTopFix.BackgroundColor3 = _LKC.bgPanel
    _lsTopFix.BorderSizePixel = 0
    _lsTopFix.ZIndex = 3
    -- Accent dot
    local _lsDot = Instance.new("Frame", _lsTopBar)
    _lsDot.Size = UDim2.new(0,7,0,7)
    _lsDot.Position = UDim2.new(0,12,0.5,-3)
    _lsDot.BackgroundColor3 = _LKC.accent
    _lsDot.BorderSizePixel = 0
    _lsDot.ZIndex = 4
    Instance.new("UICorner", _lsDot).CornerRadius = UDim.new(1,0)
    local _lsTitle = Instance.new("TextLabel", _lsTopBar)
    _lsTitle.Size = UDim2.new(1,-24,1,0)
    _lsTitle.Position = UDim2.new(0,24,0,0)
    _lsTitle.BackgroundTransparency = 1
    _lsTitle.Text = "Buter Hub  —  Loading"
    _lsTitle.TextColor3 = _LKC.white
    _lsTitle.Font = Enum.Font.GothamBold
    _lsTitle.TextSize = 13
    _lsTitle.TextXAlignment = Enum.TextXAlignment.Left
    _lsTitle.ZIndex = 4
    -- Accent line under top bar
    local _lsAccentLine = Instance.new("Frame", _lsTopBar)
    _lsAccentLine.Size = UDim2.new(1,0,0,1)
    _lsAccentLine.Position = UDim2.new(0,0,1,-1)
    _lsAccentLine.BackgroundColor3 = _LKC.accent
    _lsAccentLine.BorderSizePixel = 0
    _lsAccentLine.ZIndex = 4

    -- Version sub-label
    local _lsSubTitle = Instance.new("TextLabel", _lsBox)
    _lsSubTitle.Size = UDim2.new(1,0,0,14)
    _lsSubTitle.Position = UDim2.new(0,0,0,44)
    _lsSubTitle.BackgroundTransparency = 1
    _lsSubTitle.Text = "Rost Alpha  •  v0.0.8"
    _lsSubTitle.TextColor3 = _LKC.grey
    _lsSubTitle.Font = Enum.Font.Gotham
    _lsSubTitle.TextSize = 11
    _lsSubTitle.ZIndex = 3

    -- Progress bar track — Linoria style
    local _lsBarTrack = Instance.new("Frame", _lsBox)
    _lsBarTrack.Size = UDim2.new(1,-32,0,6)
    _lsBarTrack.Position = UDim2.new(0,16,0,68)
    _lsBarTrack.BackgroundColor3 = _LKC.bgDark
    _lsBarTrack.BorderSizePixel = 0
    _lsBarTrack.ZIndex = 3
    Instance.new("UICorner", _lsBarTrack).CornerRadius = UDim.new(0,3)
    local _lsBarStroke = Instance.new("UIStroke", _lsBarTrack)
    _lsBarStroke.Color = _LKC.outline; _lsBarStroke.Thickness = 1

    local _lsBarFill = Instance.new("Frame", _lsBarTrack)
    _lsBarFill.Size = UDim2.new(0.20,0,1,0)
    _lsBarFill.BackgroundColor3 = _LKC.accent
    _lsBarFill.BorderSizePixel = 0
    _lsBarFill.ZIndex = 4
    Instance.new("UICorner", _lsBarFill).CornerRadius = UDim.new(0,3)

    -- Percentage label
    local _lsPercent = Instance.new("TextLabel", _lsBox)
    _lsPercent.Size = UDim2.new(1,-32,0,14)
    _lsPercent.Position = UDim2.new(0,16,0,78)
    _lsPercent.BackgroundTransparency = 1
    _lsPercent.Text = "20%"
    _lsPercent.TextColor3 = _LKC.accent
    _lsPercent.Font = Enum.Font.GothamBold
    _lsPercent.TextSize = 10
    _lsPercent.TextXAlignment = Enum.TextXAlignment.Right
    _lsPercent.ZIndex = 3

    -- Log area — dark card Linoria style
    local _lsLogFrame = Instance.new("Frame", _lsBox)
    _lsLogFrame.Size = UDim2.new(1,-32,0,110)
    _lsLogFrame.Position = UDim2.new(0,16,0,98)
    _lsLogFrame.BackgroundColor3 = _LKC.bgDark
    _lsLogFrame.BorderSizePixel = 0
    _lsLogFrame.ClipsDescendants = true
    _lsLogFrame.ZIndex = 3
    Instance.new("UICorner", _lsLogFrame).CornerRadius = UDim.new(0,6)
    local _lsLogStroke = Instance.new("UIStroke", _lsLogFrame)
    _lsLogStroke.Color = _LKC.outline; _lsLogStroke.Thickness = 1

    local _lsLogInner = Instance.new("Frame", _lsLogFrame)
    _lsLogInner.Size = UDim2.new(1,-16,1,0)
    _lsLogInner.Position = UDim2.new(0,8,0,0)
    _lsLogInner.BackgroundTransparency = 1
    _lsLogInner.ZIndex = 4
    local _lsLogLayout = Instance.new("UIListLayout", _lsLogInner)
    _lsLogLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _lsLogLayout.Padding = UDim.new(0,2)
    _lsLogLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    local _lsLogPad = Instance.new("UIPadding", _lsLogInner)
    _lsLogPad.PaddingTop = UDim.new(0,6)
    _lsLogPad.PaddingBottom = UDim.new(0,6)

    local _lsLogLines = {}
    local function _lsAddLog(text, col)
        local lbl = Instance.new("TextLabel", _lsLogInner)
        lbl.Size = UDim2.new(1,0,0,13)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = col or _LKC.grey
        lbl.Font = Enum.Font.Code
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 5
        lbl.TextTransparency = 1
        lbl.LayoutOrder = #_lsLogLines + 1
        table.insert(_lsLogLines, lbl)
        local ts = game:GetService("TweenService")
        ts:Create(lbl, TweenInfo.new(0.2), {TextTransparency = 0}):Play()
        if #_lsLogLines > 6 then
            local oldest = _lsLogLines[1]
            ts:Create(oldest, TweenInfo.new(0.15), {TextTransparency = 1}):Play()
            table.remove(_lsLogLines, 1)
        end
    end

    local _lsCurrentPct = 20
    local function _lsSetProgress(target)
        local ts = game:GetService("TweenService")
        ts:Create(_lsBarFill, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Size = UDim2.new(target/100, 0, 1, 0)}):Play()
        local steps = 20
        local startPct = _lsCurrentPct
        local diff = target - startPct
        for i = 1, steps do
            task.wait(0.6 / steps)
            local pct = math.floor(startPct + (diff * (i/steps)))
            if _lsPercent and _lsPercent.Parent then
                _lsPercent.Text = pct .. "%"
            end
        end
        _lsCurrentPct = target
    end

    local _lsSteps = {
        { "[SYS]  Initializing environment...",         _LKC.grey,   28,  0.35 },
        { "[SEC]  Anti-tamper scan starting...",        _LKC.yellow, 35,  0.3  },
        { "[SEC]  Checking service integrity...",       _LKC.yellow, 40,  0.28 },
        { "[SEC]  Verifying core functions...",         _LKC.yellow, 46,  0.28 },
        { "[SEC]  Scanning metamethods...",             _LKC.yellow, 52,  0.28 },
        { "[SEC]  Checking debug hooks...",             _LKC.yellow, 57,  0.28 },
        { "[SEC]  Validating environment...",           _LKC.yellow, 62,  0.28 },
        { "[SEC]  Confirming player session...",        _LKC.yellow, 67,  0.28 },
        { "[SEC]  Running timing sanity check...",      _LKC.yellow, 72,  0.28 },
        { "[OK]   Anti-tamper passed — 8/8 checks",    _LKC.green,  78,  0.3  },
        { "[SYS]  Injecting ESP module...",             _LKC.grey,   83,  0.28 },
        { "[SYS]  Injecting combat module...",          _LKC.grey,   88,  0.28 },
        { "[SYS]  Building GUI...",                     _LKC.grey,   94,  0.3  },
        { "[OK]   Buter Hub ready",                     _LKC.accent, 100, 0.5  },
    }

    for _, step in ipairs(_lsSteps) do
        task.spawn(_lsAddLog, step[1], step[2])
        task.spawn(_lsSetProgress, step[3])
        task.wait(step[4])
    end

    -- Flash accent then fade out
    local ts = game:GetService("TweenService")
    _lsBarFill.BackgroundColor3 = _LKC.green
    task.wait(0.3)
    ts:Create(_lsBD, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    ts:Create(_lsBox, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    task.wait(0.5)
    pcall(function() _lsGui:Destroy() end)
end

-- KEY SYSTEM PASSED — MAIN SCRIPT BELOW

warn("=========================================================")
warn("             BUTER HUB v0.0.1 - ROST ALPHA               ")
warn("                 Made with love and butter               ")
warn("=========================================================")
warn("Loading Beautiful GUI...")
task.wait(0.1)

-- SERVICES
Players          = game:GetService("Players")
RunService       = game:GetService("RunService")
UserInputService = game:GetService("UserInputService")
Lighting         = game:GetService("Lighting")
CoreGui          = game:GetService("CoreGui")
SoundService     = game:GetService("SoundService")
LocalPlayer      = Players.LocalPlayer

function GetCamera() return workspace.CurrentCamera end

-- SETTINGS
S = {
    PlayerBoxEsp          = false,
    BoxFillEnabled        = false,
    NameTagsEnabled       = false,
    ShowDistances         = false,
    PlayerEspDistance     = 600,
    SkeletonEnabled       = false,
    HealthBarEnabled      = false,
    HealthNumberEnabled   = false,
    TracerEnabled         = false,
    TracerVisibleOnly     = true,
    ItemEspEnabled        = false,
    ItemEspWeapons        = true,
    ItemEspBodyBags       = true,
    ItemEspMaxDist        = 300,
    ChamsEnabled          = false,
    ChamsColor            = Color3.fromRGB(255, 0, 255),
    ChamsRainbow          = false,
    LocalChamsEnabled     = false,
    LocalChamsColor       = Color3.fromRGB(255, 100, 0),
    LocalChamsTransparency= 0.3,
    LocalChamsRainbow     = false,
    ThemeColor            = Color3.fromRGB(255, 255, 255),
    RainbowEffect         = false,
    FovCircleVisible      = false,
    FovCircleRadius       = 150,
    HeadExpandEnabled     = false,
    HeadExpandSize        = 3,
    HeadExpandDebug       = false,
    NoRecoilEnabled       = false,
    TriggerbotActive      = false,
    TriggerbotDelay       = 0.1,
    FireRateEnabled       = false,
    FireRateSpeed         = 0.05,
    BrightMode            = false,
    WorldFOV              = 70,
    VelHopEnabled         = false,
    VelHopMultiplier      = 2.0,
    TeamCheck             = false,
    MinimapEnabled        = false,
    MinimapSize           = 180,
    PerfHudEnabled        = false,
    WatermarkEnabled      = false,
    HitSoundEnabled       = false,
    HitSoundIndex         = 1,
    KillNotifEnabled      = false,
    RemoveGrassEnabled    = false,
    PotatoGraphicsEnabled = false,
    InvPanelEnabled       = false,
    InvPanelSize          = 420,
    WaterSpeedEnabled     = false,
    WaterSpeedAmount      = 80,
    SpeedBoostEnabled     = false,
    SpeedBoostAmount      = 60,
    SpeedBoostLocked      = false,
    SpeedBoostDuration    = 2.0,  -- seconds
    BulletTracerEnabled   = false,
    BulletTracerColor     = Color3.fromRGB(255, 255, 0),
    BulletTracerMaterial  = "Neon",
    BulletTracerDuration  = 0.5,
    BulletTracerThickness = 0.05,
    NoBulletFlash         = false,
    -- Silent Aim
    -- FOV Snap Line
    FovSnapEnabled        = false,
    FovAutoFire           = false,
    FovAutoFireDelay      = 0.1,
    -- No Stop (shoot in water + air)
    NoStopEnabled         = false,
    -- Crosshair
    CrosshairEnabled      = false,
    CrosshairTemplate     = 1,
    CrosshairGap          = 6,
    CrosshairLength       = 10,
    CrosshairThickness    = 2,
    CrosshairSpin         = false,
    CrosshairSpinSpeed    = 2,
    -- Viewmodel offset (sliders store x10 ints, real values divided at use)
    ViewmodelEnabled      = false,
    ViewmodelX            = 0,
    ViewmodelY            = 0,
    ViewmodelZ            = 0,
    ViewmodelPitch        = 0,
    ViewmodelYaw          = 0,
    ViewmodelRoll         = 0,
    -- Config name persistence
    LastConfigName        = "",
}

-- HIT SOUND — plays every time YOU fire a shot
local HIT_SOUNDS = {
    { name = "Fortnite Skeet",   id = "rbxassetid://5934804534" },
    { name = "Rust Hit",         id = "rbxassetid://5800804879" },
    { name = "Headshot Ding",    id = "rbxassetid://166423207"  },
    { name = "Cash Register",    id = "rbxassetid://159726030"  },
    { name = "Arcade Kill",      id = "rbxassetid://4612368718" },
}

hitSound = Instance.new("Sound")
hitSound.Parent = game:GetService("SoundService")
hitSound.Volume = 1
hitSound.RollOffMaxDistance = 0
hitSound.SoundId = HIT_SOUNDS[1].id

local function PlayHitSound()
    if not S.HitSoundEnabled then return end
    hitSound.SoundId = HIT_SOUNDS[S.HitSoundIndex].id
    hitSound:Stop()
    hitSound:Play()
end

-- Hook hit sound onto any player character taking damage
-- Works by watching Humanoid.HealthChanged on all players
local function HookHitSoundOnPlayer(plr)
    if plr == LocalPlayer then return end
    local function hookChar(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        hum.HealthChanged:Connect(function(newHp)
            if newHp < hum.MaxHealth then
                PlayHitSound()
            end
        end)
    end
    if plr.Character then task.spawn(hookChar, plr.Character) end
    plr.CharacterAdded:Connect(hookChar)
end

Players.PlayerAdded:Connect(HookHitSoundOnPlayer)
for _, plr in ipairs(Players:GetPlayers()) do HookHitSoundOnPlayer(plr) end

-- KILL NOTIFICATION SYSTEM — Buter Hub v0.0.4
-- Moved to Misc tab toggle. Off by default.
-- Only fires when S.KillNotifEnabled = true AND we actually
-- dealt the killing damage (tracked via our namecall hook).
KillFeedGui = Instance.new("ScreenGui")
KillFeedGui.Name = "ButerKillFeed"
KillFeedGui.DisplayOrder = 9990
KillFeedGui.IgnoreGuiInset = true
KillFeedGui.ResetOnSpawn = false
pcall(function() KillFeedGui.Parent = CoreGui end)
if not KillFeedGui.Parent then KillFeedGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

killDingSound = Instance.new("Sound")
killDingSound.Parent = game:GetService("SoundService")
killDingSound.SoundId = "rbxassetid://4612368718"
killDingSound.Volume = 0.85
killDingSound.RollOffMaxDistance = 0

killFeedActive = 0

-- Track which players we recently damaged via our fire remote hook.
-- Key = Player, Value = tick() timestamp of last hit we landed.
_killCreditMap = {}
KILL_CREDIT_WINDOW = 4.0  -- seconds: kill must happen within this window of our last hit

-- Called from the namecall hook whenever our Fire remote fires at a target.
-- Pass the Instance hit (part) so we can resolve the player.
function RegisterKillCredit(hitInstance)
    if not hitInstance then return end
    -- Walk up to find the player character root
    local model = hitInstance
    while model and not model:FindFirstChildOfClass("Humanoid") do
        model = model.Parent
    end
    if not model then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character == model then
            _killCreditMap[plr] = tick()
            break
        end
    end
end

function SpawnKillNotification(killedName)
    if not S.KillNotifEnabled then return end
    local TweenService = game:GetService("TweenService")
    pcall(function() killDingSound:Stop(); killDingSound:Play() end)

    killFeedActive = killFeedActive + 1
    local slotIndex = killFeedActive

    local card = Instance.new("Frame")
    card.Name = "KillCard"
    card.Size = UDim2.fromOffset(260, 52)
    card.Position = UDim2.new(1, 20, 1, -(70 * slotIndex))
    card.AnchorPoint = Vector2.new(0, 1)
    card.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
    card.BorderSizePixel = 0
    card.ZIndex = 100
    card.ClipsDescendants = false
    card.Parent = KillFeedGui
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local accent = Instance.new("Frame", card)
    accent.Size = UDim2.new(0, 3, 1, -8)
    accent.Position = UDim2.new(0, 0, 0, 4)
    accent.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    accent.BorderSizePixel = 0
    accent.ZIndex = 101
    Instance.new("UICorner", accent).CornerRadius = UDim.new(0, 3)

    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(255, 60, 60)
    stroke.Thickness = 1.2
    stroke.Transparency = 0.3

    local icon = Instance.new("TextLabel", card)
    icon.Size = UDim2.fromOffset(30, 52)
    icon.Position = UDim2.new(0, 10, 0, 0)
    icon.BackgroundTransparency = 1
    icon.Text = "💀"
    icon.TextSize = 20
    icon.Font = Enum.Font.GothamBold
    icon.TextXAlignment = Enum.TextXAlignment.Center
    icon.ZIndex = 102

    local topLine = Instance.new("TextLabel", card)
    topLine.Size = UDim2.new(1, -52, 0, 20)
    topLine.Position = UDim2.new(0, 44, 0, 7)
    topLine.BackgroundTransparency = 1
    topLine.Text = "YOU KILLED"
    topLine.TextColor3 = Color3.fromRGB(255, 60, 60)
    topLine.Font = Enum.Font.GothamBold
    topLine.TextSize = 11
    topLine.TextXAlignment = Enum.TextXAlignment.Left
    topLine.ZIndex = 102

    local nameLine = Instance.new("TextLabel", card)
    nameLine.Size = UDim2.new(1, -52, 0, 22)
    nameLine.Position = UDim2.new(0, 44, 0, 24)
    nameLine.BackgroundTransparency = 1
    nameLine.Text = killedName
    nameLine.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLine.Font = Enum.Font.GothamBold
    nameLine.TextSize = 15
    nameLine.TextXAlignment = Enum.TextXAlignment.Left
    nameLine.TextTruncate = Enum.TextTruncate.AtEnd
    nameLine.ZIndex = 102

    -- Slide in from right
    TweenService:Create(card,
        TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        { Position = UDim2.new(1, -270, 1, -(70 * slotIndex)) }
    ):Play()

    -- Wait 1.5s then slide out + fade
    task.delay(1.5, function()
        TweenService:Create(topLine,  TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
        TweenService:Create(nameLine, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
        TweenService:Create(icon,     TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
        TweenService:Create(stroke,   TweenInfo.new(0.25), { Transparency = 1 }):Play()
        TweenService:Create(accent,   TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
        local fadeOut = TweenService:Create(card,
            TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            { BackgroundTransparency = 1, Position = UDim2.new(1, 20, 1, -(70 * slotIndex)) }
        )
        fadeOut:Play()
        fadeOut.Completed:Connect(function()
            pcall(function() card:Destroy() end)
            killFeedActive = math.max(0, killFeedActive - 1)
        end)
    end)
end

function HookKillOnPlayer(plr)
    if plr == LocalPlayer then return end
    local function hookChar(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        local lastHp = hum.Health
        hum.HealthChanged:Connect(function(newHp)
            if newHp <= 0 and lastHp > 0 then
                if S.KillNotifEnabled then
                    SpawnKillNotification(plr.DisplayName or plr.Name)
                end
            end
            lastHp = newHp
        end)
    end
    if plr.Character then task.spawn(hookChar, plr.Character) end
    plr.CharacterAdded:Connect(hookChar)
end

Players.PlayerAdded:Connect(HookKillOnPlayer)
for _, plr in ipairs(Players:GetPlayers()) do HookKillOnPlayer(plr) end

-- ITEM ESP REMOVED (disabled per user request)
itemEspCache  = {}
itemScanSet   = {}
function UpdateItemEsp() end  -- stub: item ESP removed


-- REMOTE HOOK (Fire Rate / Triggerbot)
lastFireRemote, lastFireArgs = nil, nil
frShooting, frFiring = false, false
-- Forward declaration so namecall hook can call it before the function is defined below
NoRecoilOnShot = function() end
-- Forward declaration — SpawnBulletTracer is defined after this hook but called inside it
SpawnBulletTracer = nil

-- SILENT AIM — Rost Alpha
-- Debug findings:
--   Remotes.Fire  → buffer(28 bytes): float32 at offset 4=X, 8=Y, 12=Z (hit pos)
--   Remotes.Hit   → buffer(17 bytes) + Arg2=Instance (the part that was hit)
--   Silent aim:   intercept both remotes, replace hit position buffer floats
--                 with target's head position, replace Arg2 Instance with head part


-- Buffer patching is inlined directly in the namecall hook below
frLastFire = 0
fireRateConn = nil
TBCooldown = false

pcall(function()
    local mt = getrawmetatable(game)
    setreadonly(mt, false)
    local oldNC = mt.__namecall

    mt.__namecall = function(self, ...)
        local method = getnamecallmethod()

        -- Only intercept FireServer / InvokeServer
        if method ~= "FireServer" and method ~= "InvokeServer" then
            return oldNC(self, ...)
        end

        -- Capture args into a plain indexed table
        local nArgs = select("#", ...)
        local args = {}
        for i = 1, nArgs do
            args[i] = select(i, ...)
        end

        -- ── FIRE the remote (once, with patched args) ─────────────────
        local ret = table.pack(pcall(oldNC, self, table.unpack(args, 1, nArgs)))

        -- ── TRACKING (post-fire) ──────────────────────────────────────
        if not frFiring then
            local ok2, fn2 = pcall(function() return self:GetFullName() end)
            if ok2 and fn2 then
                if fn2:find("Remotes.Fire") and not fn2:find("UpdateCharacter") then
                    NoRecoilOnShot()
                    -- If Head Expand is on, patch hit position to nearest enemy head
                    if S.HeadExpandEnabled then
                        local cam = workspace.CurrentCamera
                        if cam then
                            local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
                            local bestPlr, bestDist = nil, math.huge
                            for _, plr in ipairs(game:GetService("Players"):GetPlayers()) do
                                if plr == LocalPlayer then continue end
                                local pc = plr.Character
                                local head = pc and pc:FindFirstChild("Head")
                                if not head then continue end
                                local hum = pc:FindFirstChildOfClass("Humanoid")
                                if hum and hum.Health <= 0 then continue end
                                local ok, vp = pcall(function() return cam:WorldToViewportPoint(head.Position) end)
                                if not ok or not vp or vp.Z <= 0 then continue end
                                local d = (Vector2.new(vp.X, vp.Y) - center).Magnitude
                                if d < bestDist then bestDist = d; bestPlr = plr end
                            end
                            if bestPlr then
                                local enemyHead = bestPlr.Character and bestPlr.Character:FindFirstChild("Head")
                                if enemyHead then
                                    local tp = enemyHead.Position
                                    for i = 1, nArgs do
                                        if typeof(args[i]) == "buffer" and buffer.len(args[i]) >= 16 then
                                            buffer.writef32(args[i], 4,  tp.X)
                                            buffer.writef32(args[i], 8,  tp.Y)
                                            buffer.writef32(args[i], 12, tp.Z)
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                    lastFireRemote = self
                    lastFireArgs   = args
                    lastFireTime   = tick()  -- used by bullet tracer to confirm actual shot
                    PlayHitSound()
                    -- DEBUG: print ALL args when fire remote fires
                    if S.HeadExpandDebug then
                        warn("[BUTER DEBUG] Fire remote: " .. tostring(fn2))
                        warn("[BUTER DEBUG] Num args: " .. nArgs)
                        for i = 1, nArgs do
                            local v = args[i]
                            local t = typeof(v)
                            if t == "Instance" then
                                warn("[BUTER DEBUG] Arg " .. i .. ": Instance — Name: " .. v.Name .. " Parent: " .. tostring(v.Parent and v.Parent.Name))
                            elseif t == "buffer" then
                                warn("[BUTER DEBUG] Arg " .. i .. ": buffer len=" .. buffer.len(v))
                                -- dump first 64 bytes as floats
                                local out = ""
                                for off = 0, math.min(buffer.len(v)-4, 60), 4 do
                                    out = out .. string.format("[%d]=%.1f ", off, buffer.readf32(v, off))
                                end
                                warn("[BUTER DEBUG] Buffer contents: " .. out)
                            elseif t == "Vector3" then
                                warn("[BUTER DEBUG] Arg " .. i .. ": Vector3 " .. tostring(v))
                            elseif t == "CFrame" then
                                warn("[BUTER DEBUG] Arg " .. i .. ": CFrame pos=" .. tostring(v.Position))
                            else
                                warn("[BUTER DEBUG] Arg " .. i .. ": " .. t .. " = " .. tostring(v))
                            end
                        end
                    end
                    -- Register kill credit: scan args for an Instance (the hit part)
                    for i = 1, nArgs do
                        if typeof(args[i]) == "Instance" then
                            RegisterKillCredit(args[i])
                            break
                        end
                    end
                    if S.BulletTracerEnabled then
                        local cam = GetCamera()
                        if cam then
                            for i = 1, nArgs do
                                if typeof(args[i]) == "buffer" and buffer.len(args[i]) >= 16 then
                                    local x = buffer.readf32(args[i], 4)
                                    local y = buffer.readf32(args[i], 8)
                                    local z = buffer.readf32(args[i], 12)
                                    if x == x and y == y and z == z then
                                        SpawnBulletTracer(cam.CFrame.Position, Vector3.new(x, y, z))
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end

        if ret[1] then return table.unpack(ret, 2, ret.n) end
    end

    setreadonly(mt, true)
    warn("[BUTER] Namecall hook active")
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch
    or input.KeyCode == Enum.KeyCode.ButtonR2 then frShooting = true end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch
    or input.KeyCode == Enum.KeyCode.ButtonR2 then frShooting = false end
end)

-- Bullet tracers fire directly from the namecall hook (Remotes.Fire)
-- No InputBegan fallback needed — that caused random/unreliable tracers
lastFireTime = 0


function StartFireRate()
    if fireRateConn then return end
    fireRateConn = RunService.Heartbeat:Connect(function()
        if not S.FireRateEnabled or not frShooting then return end
        if not lastFireRemote or not lastFireRemote.Parent then return end
        if not lastFireArgs then return end
        local now = tick()
        if now - frLastFire < S.FireRateSpeed then return end
        frLastFire = now; frFiring = true
        pcall(function()
            if lastFireRemote:IsA("RemoteEvent") then lastFireRemote:FireServer(unpack(lastFireArgs))
            elseif lastFireRemote:IsA("RemoteFunction") then lastFireRemote:InvokeServer(unpack(lastFireArgs)) end
        end)
        frFiring = false
    end)
end
function StopFireRate()
    if fireRateConn then fireRateConn:Disconnect(); fireRateConn = nil end
end

-- BULLET TRACERS — 3D beams from gun muzzle to hit point
bulletTracerParts = {}  -- {Part, expireTime}


SpawnBulletTracer = function(from, to)
    if not S.BulletTracerEnabled then return end
    -- Capture values immediately (settings may change)
    local col   = S.BulletTracerColor
    local matMap = {
        Neon          = Enum.Material.Neon,
        Line          = Enum.Material.SmoothPlastic,
        Laser         = Enum.Material.ForceField,
        Glass         = Enum.Material.Glass,
    }
    local mat = matMap[S.BulletTracerMaterial] or Enum.Material.Neon
    local dur   = S.BulletTracerDuration
    local thick = S.BulletTracerThickness
    -- Defer so we're outside the namecall hook stack — prevents any Roblox restrictions
    task.defer(function()
        local dist = (to - from).Magnitude
        if dist < 0.1 then return end
        local midpoint = (from + to) / 2
        local p = Instance.new("Part")
        p.Name        = "BUTER_BulletTracer"
        p.Anchored    = true
        p.CanCollide  = false
        p.CanQuery    = false
        p.CastShadow  = false
        p.Size        = Vector3.new(thick, thick, dist)
        p.CFrame      = CFrame.lookAt(midpoint, to)
        p.Color       = col
        p.Material    = mat
        p.Transparency = 0
        p.Parent      = workspace
        table.insert(bulletTracerParts, {part = p, expire = tick() + dur})
    end)
end

-- Clean up expired tracers each frame
RunService.Heartbeat:Connect(function()
    local now = tick()
    local i = 1
    while i <= #bulletTracerParts do
        local entry = bulletTracerParts[i]
        if now >= entry.expire or not entry.part.Parent then
            pcall(function() entry.part:Destroy() end)
            table.remove(bulletTracerParts, i)
        else
            -- Fade out as it expires (transparent when old, solid when fresh)
            local remaining = entry.expire - now
            local dur = math.max(S.BulletTracerDuration, 0.01)
            local alpha = math.clamp(remaining / dur, 0, 1)
            pcall(function() entry.part.Transparency = 1 - alpha end)
            i = i + 1
        end
    end
end)




-- CROSSHAIR SYSTEM
do local old=CoreGui:FindFirstChild("BUTER_CROSSHAIR"); if old then old:Destroy() end end
local CrGui = Instance.new("ScreenGui")
CrGui.Name = "BUTER_CROSSHAIR"; CrGui.IgnoreGuiInset = true
CrGui.ResetOnSpawn = false; CrGui.DisplayOrder = 50
pcall(function() CrGui.Parent = CoreGui end)
if not CrGui.Parent then CrGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local CrFrame = Instance.new("Frame", CrGui)
CrFrame.AnchorPoint = Vector2.new(0.5, 0.5)
CrFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
CrFrame.BackgroundTransparency = 1; CrFrame.BorderSizePixel = 0
CrFrame.Size = UDim2.fromOffset(100, 100)

local function _mkCrPart()
    local f = Instance.new("Frame", CrFrame)
    f.AnchorPoint = Vector2.new(0.5, 0.5)
    f.BackgroundColor3 = Color3.new(1,1,1)
    f.BorderSizePixel = 0; f.ZIndex = 5; f.Visible = false
    Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
    return f
end
local CrT  = _mkCrPart(); local CrB  = _mkCrPart()
local CrL  = _mkCrPart(); local CrR  = _mkCrPart()
local CrDot= _mkCrPart()
local CrTL = _mkCrPart(); local CrTR = _mkCrPart()
local CrBL = _mkCrPart(); local CrBR = _mkCrPart()

local _crAngle = 0
RunService.RenderStepped:Connect(function(dt)
    if not S.CrosshairEnabled then CrFrame.Visible = false; return end
    CrFrame.Visible = true
    local t = S.CrosshairTemplate
    local g = S.CrosshairGap; local l = S.CrosshairLength; local tk = S.CrosshairThickness
    local col = S.ThemeColor
    for _,p in ipairs({CrT,CrB,CrL,CrR,CrDot,CrTL,CrTR,CrBL,CrBR}) do p.Visible=false end
    if t == 1 then
        CrDot.Visible=true; CrDot.Size=UDim2.fromOffset(tk+2,tk+2)
        CrDot.Position=UDim2.new(0.5,0,0.5,0); CrDot.BackgroundColor3=col; CrDot.Rotation=0
    elseif t == 2 or t == 3 then
        CrT.Visible=true; CrB.Visible=true; CrL.Visible=true; CrR.Visible=true
        CrT.Size=UDim2.fromOffset(tk,l); CrB.Size=UDim2.fromOffset(tk,l)
        CrL.Size=UDim2.fromOffset(l,tk); CrR.Size=UDim2.fromOffset(l,tk)
        CrT.Position=UDim2.new(0.5,0,0.5,-(g+l/2))
        CrB.Position=UDim2.new(0.5,0,0.5, g+l/2)
        CrL.Position=UDim2.new(0.5,-(g+l/2),0.5,0)
        CrR.Position=UDim2.new(0.5, g+l/2, 0.5,0)
        for _,p in ipairs({CrT,CrB,CrL,CrR}) do p.BackgroundColor3=col end
    elseif t == 4 then
        local h = (g+l/2)*0.7071
        CrTL.Visible=true; CrTR.Visible=true; CrBL.Visible=true; CrBR.Visible=true
        for _,p in ipairs({CrTL,CrTR,CrBL,CrBR}) do p.Size=UDim2.fromOffset(tk,l); p.BackgroundColor3=col end
        CrTL.Rotation=45;  CrTR.Rotation=-45; CrBL.Rotation=-45; CrBR.Rotation=45
        CrTL.Position=UDim2.new(0.5,-h,0.5,-h); CrTR.Position=UDim2.new(0.5,h,0.5,-h)
        CrBL.Position=UDim2.new(0.5,-h,0.5, h); CrBR.Position=UDim2.new(0.5,h,0.5, h)
    end
    if S.CrosshairSpin then
        _crAngle = (_crAngle + S.CrosshairSpinSpeed * dt * 60) % 360
        CrFrame.Rotation = _crAngle
    else
        CrFrame.Rotation = 0
    end
end)

-- VIEWMODEL OFFSET — offsets the camera to shift arms+gun view only
_vmConn = nil
_vmOrigC0 = nil

local function _vmGetRJ()
    local char = LocalPlayer.Character; if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return nil end
    local rj = hrp:FindFirstChild("RootJoint"); if rj then return rj end
    local lt = char:FindFirstChild("LowerTorso")
    return lt and lt:FindFirstChild("Root")
end

function StartViewmodelOffset()
    if _vmConn then return end
    _vmConn = RunService.RenderStepped:Connect(function()
        if not S.ViewmodelEnabled then return end
        local cam = GetCamera(); if not cam then return end
        -- Offset the camera CFrame so only the viewmodel (arms+gun) shifts,
        -- not the character body. We apply a local-space offset + rotation.
        local ox = S.ViewmodelX * 0.05
        local oy = S.ViewmodelY * 0.05
        local oz = S.ViewmodelZ * 0.05
        local pitchR = math.rad(S.ViewmodelPitch)
        local yawR   = math.rad(S.ViewmodelYaw)
        local rollR  = math.rad(S.ViewmodelRoll)
        local offset = CFrame.new(ox, oy, oz) * CFrame.Angles(pitchR, yawR, rollR)
        pcall(function()
            cam.CFrame = cam.CFrame * offset
        end)
    end)
end

function StopViewmodelOffset()
    if _vmConn then _vmConn:Disconnect(); _vmConn = nil end
    -- Restore RootJoint if it was changed previously
    local rj = _vmGetRJ()
    if rj and _vmOrigC0 then pcall(function() rj.C0 = _vmOrigC0 end) end
    _vmOrigC0 = nil
end
-- TOOL PATCH / GUN CHAMS / LOCAL CHAMS / PLAYER CHAMS

local function PatchRecoil(tool)
    if not tool then return end
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("NumberValue") or obj:IsA("IntValue") then
            local nl = obj.Name:lower()
            for _,n in ipairs({"recoil","kick","shake","kickback","verticalrecoil","camrecoil","sway","spread","bloom","recoilamount","recoilkick","recoilmod","kickmod"}) do
                if nl:find(n,1,true) then pcall(function() obj.Value=0 end) end
            end
        end
        -- Also patch StringValue / BoolValue configs
        if obj:IsA("Configuration") then
            for _, cv in ipairs(obj:GetChildren()) do
                if cv:IsA("NumberValue") or cv:IsA("IntValue") then
                    local nl2 = cv.Name:lower()
                    for _,n in ipairs({"recoil","kick","shake","spread","bloom","sway","recoilamount","recoilkick"}) do
                        if nl2:find(n,1,true) then pcall(function() cv.Value=0 end) end
                    end
                end
            end
        end
    end
    pcall(function()
        for k,v in pairs(tool:GetAttributes()) do
            if type(v)=="number" then
                local kl=k:lower()
                for _,n in ipairs({"recoil","kick","shake","spread","bloom","sway","recoilamount","recoilkick"}) do
                    if kl:find(n,1,true) then tool:SetAttribute(k,0) end
                end
            end
        end
    end)
end

-- NO RECOIL — v1.76 Rost Alpha
noRecoilConn = nil
_nrLockedCF  = nil
_nrLockUntil = 0

function StopNoRecoilHook()
    if noRecoilConn then noRecoilConn:Disconnect(); noRecoilConn = nil end
    _nrLockedCF = nil; _nrLockUntil = 0
end

-- Called from namecall hook when Fire remote fires
NoRecoilOnShot = function()
    if not S.NoRecoilEnabled then return end
    local cam = GetCamera()
    if not cam then return end
    _nrLockedCF  = cam.CFrame
    _nrLockUntil = tick() + 0.35
end

function StartNoRecoilHook()
    if noRecoilConn then return end
    noRecoilConn = RunService.RenderStepped:Connect(function()
        if not S.NoRecoilEnabled then return end
        local cam = GetCamera()
        if not cam then return end
        if _nrLockedCF and tick() < _nrLockUntil then
            local curPos = cam.CFrame.Position
            pcall(function()
                cam.CFrame = CFrame.fromMatrix(
                    curPos,
                    _nrLockedCF.RightVector,
                    _nrLockedCF.UpVector,
                    -_nrLockedCF.LookVector
                )
            end)
        else
            _nrLockedCF = nil
        end
        -- Safety net: also zero CameraOffset
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.CameraOffset ~= Vector3.new(0,0,0) then
                pcall(function() hum.CameraOffset = Vector3.new(0,0,0) end)
            end
        end
    end)
end
-- NO BULLET FLASH — disables ALL particle emitters, beams, and lights in equipped tool
-- Broad approach: Rost Alpha muzzle flash objects may have any name, so we disable all
function SetFlashEnabled(tool, enabled)
    if not tool then return end
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("ParticleEmitter") then
            pcall(function()
                obj.Enabled = enabled
                if not enabled then obj:Clear() end
            end)
        elseif obj:IsA("Beam") then
            pcall(function() obj.Enabled = enabled end)
        elseif obj:IsA("SpotLight") or obj:IsA("PointLight") or obj:IsA("SurfaceLight") then
            pcall(function() obj.Enabled = enabled end)
        end
    end
end


function MakeHighlight(adornee, fillColor, outlineColor, fillT, outT)
    if not adornee then return nil end
    local h = Instance.new("Highlight")
    h.Adornee           = adornee
    h.FillColor         = fillColor
    h.OutlineColor      = outlineColor or fillColor
    h.FillTransparency  = fillT or 0
    h.OutlineTransparency = outT or 0
    h.DepthMode         = Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent            = CoreGui
    return h
end


function WatchForGun(char)
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        if S.NoBulletFlash then SetFlashEnabled(tool, false) end
    end
    char.ChildAdded:Connect(function(c)
        if not c:IsA("Tool") then return end
        if S.NoBulletFlash then SetFlashEnabled(c, false) end
        -- Hook DescendantAdded for late-loading parts
        c.DescendantAdded:Connect(function(obj)
            if S.NoBulletFlash then
                if obj:IsA("ParticleEmitter") then
                    pcall(function() obj.Enabled = false; obj:Clear() end)
                elseif obj:IsA("Beam") or obj:IsA("SpotLight") or obj:IsA("PointLight") or obj:IsA("SurfaceLight") then
                    pcall(function() obj.Enabled = false end)
                end
            end
        end)
    end)
    char.ChildRemoved:Connect(function(c)
        if c:IsA("Tool") then
            -- nothing to clean for gun chams (removed)
        end
    end)
end

function hookCharacter(char)
    WatchForGun(char)
    char.ChildAdded:Connect(function(obj)
        if not obj:IsA("Tool") then return end
        task.wait(0.15)
        if S.NoRecoilEnabled then PatchRecoil(obj) end
    end)
    for _,obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") then
            if S.NoRecoilEnabled then PatchRecoil(obj) end
        end
    end
end
if LocalPlayer.Character then hookCharacter(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(function(char) task.wait(0.2); hookCharacter(char) end)

-- When NoRecoil is toggled ON mid-game, patch any already-equipped tool immediately
function PatchCurrentTool()
    local char = LocalPlayer.Character
    if not char then return end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") then PatchRecoil(obj) end
    end
end

-- Start no-recoil hook immediately (checks S.NoRecoilEnabled internally)
StartNoRecoilHook()

chamHL={}
function MakeCham(plr)
    if not plr.Character then return end
    if chamHL[plr] then pcall(function() chamHL[plr]:Destroy() end) end
    local h=Instance.new("Highlight")
    h.Adornee=plr.Character;h.FillTransparency=0.5;h.OutlineTransparency=0
    h.FillColor=S.ChamsColor;h.OutlineColor=S.ChamsColor
    h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;h.Parent=CoreGui
    chamHL[plr]=h
end
function EnableAllChams()
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LocalPlayer and plr.Character then MakeCham(plr) end
    end
end
function DisableAllChams()
    for plr,h in pairs(chamHL) do pcall(function() h:Destroy() end);chamHL[plr]=nil end
    table.clear(chamHL)
end

-- Returns only the viewmodel parts directly inside the Camera (arm/gun models)
-- Avoids scanning world geometry that may also be camera descendants
local function GetViewmodelParts(cam)
    local parts = {}
    for _, child in ipairs(cam:GetChildren()) do
        -- Viewmodel is a Model or folder parented directly to camera
        if child:IsA("Model") or child:IsA("Folder") then
            for _, obj in ipairs(child:GetDescendants()) do
                if obj:IsA("BasePart") or obj:IsA("MeshPart") then
                    table.insert(parts, obj)
                end
            end
        elseif child:IsA("BasePart") or child:IsA("MeshPart") then
            table.insert(parts, child)
        end
    end
    return parts
end

function ApplyLocalChams()
    local cam=GetCamera();if not cam then return end
    local hsvCol = S.LocalChamsRainbow and Color3.fromHSV((tick()%5)/5,1,1) or S.LocalChamsColor
    local ltm = S.LocalChamsTransparency
    -- Only color viewmodel models directly parented to camera
    for _, obj in ipairs(GetViewmodelParts(cam)) do
        pcall(function()
            obj.Color = hsvCol
            obj.Material = Enum.Material.Neon
            obj.LocalTransparencyModifier = ltm
        end)
        pcall(function() sethiddenproperty(obj, "LocalTransparencyModifier", ltm) end)
    end
    -- Equipped tool world-model parts (in character)
    local char = LocalPlayer.Character
    if char then
        for _,tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                for _,obj in ipairs(tool:GetDescendants()) do
                    if obj:IsA("BasePart") or obj:IsA("MeshPart") then
                        pcall(function()
                            obj.Transparency = ltm
                            obj.Color = hsvCol
                            obj.Material = Enum.Material.Neon
                        end)
                    end
                end
            end
        end
    end
end

-- OVERLAY GUI (boxes, tracers, skeletons)
do local old=CoreGui:FindFirstChild("BUTER_OVERLAY");if old then old:Destroy() end end
-- Upvalue declarations so inner do-blocks can share these
OGui, BoxCont, SkelCont, TracCont, SpeedBoostBtn = nil, nil, nil, nil, nil
_sbLocked = false  -- declared here so World tab toggle can access it
do
OGui=Instance.new("ScreenGui")
OGui.Name="BUTER_OVERLAY";OGui.Parent=CoreGui
OGui.IgnoreGuiInset=true;OGui.ResetOnSpawn=false

-- Must be Frame (not Folder) — Folder children don't render in ScreenGui
BoxCont  = Instance.new("Frame");BoxCont.Name="Boxes";   BoxCont.Parent=OGui
BoxCont.Size=UDim2.new(1,0,1,0);BoxCont.BackgroundTransparency=1;BoxCont.BorderSizePixel=0
SkelCont = Instance.new("Frame");SkelCont.Name="Skels";  SkelCont.Parent=OGui
SkelCont.Size=UDim2.new(1,0,1,0);SkelCont.BackgroundTransparency=1;SkelCont.BorderSizePixel=0
TracCont = Instance.new("Frame");TracCont.Name="Tracers"; TracCont.Parent=OGui
TracCont.Size=UDim2.new(1,0,1,0);TracCont.BackgroundTransparency=1;TracCont.BorderSizePixel=0

-- Speed Boost floating button — draggable, shown only when SpeedBoostEnabled
SpeedBoostBtn = Instance.new("TextButton")
SpeedBoostBtn.Name = "SpeedBoostBtn"
SpeedBoostBtn.Size = UDim2.fromOffset(44, 44)
SpeedBoostBtn.Position = UDim2.fromOffset(80, 300)
SpeedBoostBtn.AnchorPoint = Vector2.new(0.5, 0.5)
SpeedBoostBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
SpeedBoostBtn.BorderSizePixel = 0
SpeedBoostBtn.Text = "S"
SpeedBoostBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBoostBtn.Font = Enum.Font.GothamBold
SpeedBoostBtn.TextSize = 20
SpeedBoostBtn.ZIndex = 200
SpeedBoostBtn.Visible = false
SpeedBoostBtn.Parent = OGui
_sbBtnCorner = Instance.new("UICorner", SpeedBoostBtn)
_sbBtnCorner.CornerRadius = UDim.new(1, 0)
_sbBtnStroke = Instance.new("UIStroke", SpeedBoostBtn)
_sbBtnStroke.Color = Color3.fromRGB(80, 80, 140)
_sbBtnStroke.Thickness = 1.5

-- Draggable logic for SpeedBoostBtn
do
    local dragging, dragStart, btnStart = false, nil, nil
    SpeedBoostBtn.InputBegan:Connect(function(inp)
        if _sbLocked then return end  -- locked — don't drag
        if inp.UserInputType == Enum.UserInputType.Touch
        or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = inp.Position
            btnStart  = SpeedBoostBtn.Position
        end
    end)
    SpeedBoostBtn.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch
        or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType ~= Enum.UserInputType.Touch
        and inp.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local delta = inp.Position - dragStart
        SpeedBoostBtn.Position = UDim2.fromOffset(
            btnStart.X.Offset + delta.X,
            btnStart.Y.Offset + delta.Y
        )
    end)
end

-- Click connection wired up after TriggerSpeedBoost is defined (see below)

end -- end OVERLAY GUI do block

-- TRACER
TracerCache={}
function DrawTracer(plr,from,to,color)
    if not TracerCache[plr] then
        local l=Instance.new("Frame")
        l.BorderSizePixel=0;l.AnchorPoint=Vector2.new(0.5,0.5);l.Parent=TracCont
        TracerCache[plr]=l
    end
    local l=TracerCache[plr];local d=to-from
    l.BackgroundColor3=color;l.Size=UDim2.fromOffset(d.Magnitude,2)
    l.Position=UDim2.fromOffset((from.X+to.X)/2,(from.Y+to.Y)/2)
    l.Rotation=math.deg(math.atan2(d.Y,d.X));l.Visible=true
end
function HideTracer(p) if TracerCache[p] then TracerCache[p].Visible=false end end

-- SKELETON ESP
SkelCache={};local BoxCache={}
function MkLine(parent,name)
    local l=Instance.new("Frame");l.Name=name;l.BorderSizePixel=0
    l.AnchorPoint=Vector2.new(0.5,0.5);l.BackgroundColor3=Color3.new(1,1,1)
    l.Parent=parent;return l
end
function DLine(line,p1,on1,p2,on2,col)
    if on1 and on2 and p1 and p2 then
        local mid=Vector2.new((p1.X+p2.X)/2,(p1.Y+p2.Y)/2)
        local dist=(Vector2.new(p1.X,p1.Y)-Vector2.new(p2.X,p2.Y)).Magnitude
        if dist<1 then line.Visible=false;return end
        line.Position=UDim2.fromOffset(mid.X,mid.Y)
        line.Size=UDim2.fromOffset(dist,2)
        line.Rotation=math.deg(math.atan2(p2.Y-p1.Y,p2.X-p1.X))
        line.BackgroundColor3=col;line.Visible=true
    else line.Visible=false end
end

function IsOnTeam(plr)
    if not S.TeamCheck then return false end
    return plr.Team and plr.Team == LocalPlayer.Team
end

function W2VP(part)
    local cam = GetCamera()
    if not cam or not part then return nil, false end
    local ok, vp = pcall(function() return cam:WorldToViewportPoint(part.Position) end)
    if not ok then return nil, false end
    return vp, vp.Z > 0
end

function IsVisible(part)
    local cam = GetCamera()
    if not cam or not part then return false end
    local origin = cam.CFrame.Position
    local dir = (part.Position - origin)
    -- Exclude local player's character so we don't hit ourselves
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local exclude = {}
    local myChar = LocalPlayer.Character
    if myChar then table.insert(exclude, myChar) end
    rp.FilterDescendantsInstances = exclude
    local result = workspace:Raycast(origin, dir, rp)
    if not result then return true end
    -- Hit something — check if it's the target's own character
    return result.Instance and (result.Instance:IsDescendantOf(part.Parent) or result.Instance == part)
end

R6_BONES  = {"Neck","Spine","LShoulder","RShoulder","LHip","RHip"}
R15_BONES = {"Neck","Spine","LShoulder","RShoulder","LElbow","RElbow",
    "LWrist","RWrist","LHip","RHip","LKnee","RKnee","LAnkle","RAnkle"}
function IsR6(char) return char:FindFirstChild("Torso")~=nil end
function VP(part)
    if not part then return nil,false end
    return W2VP(part)
end

function UpdateSkeleton()
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr==LocalPlayer or IsOnTeam(plr) then
            if SkelCache[plr] then for _,l in pairs(SkelCache[plr].Lines) do l.Visible=false end end
            continue
        end
        local char=plr.Character
        if not char then
            if SkelCache[plr] then for _,l in pairs(SkelCache[plr].Lines) do l.Visible=false end end
            continue
        end
        local r6=IsR6(char)
        local boneList=r6 and R6_BONES or R15_BONES
        if not SkelCache[plr] or SkelCache[plr].isR6~=r6 then
            if SkelCache[plr] and SkelCache[plr].F then
                for _,l in pairs(SkelCache[plr].Lines) do pcall(function() l:Destroy() end) end
            end
            local lines={}
            for _,n in ipairs(boneList) do lines[n]=MkLine(SkelCont,n) end
            SkelCache[plr]={Lines=lines,isR6=r6}
        end
        local c=SkelCache[plr]
        if not S.SkeletonEnabled then for _,l in pairs(c.Lines) do l.Visible=false end;continue end
        local rc=Color3.fromHSV((tick()%5)/5,1,1)
        local sc=S.RainbowEffect and rc or S.ThemeColor
        if r6 then
            local head=char:FindFirstChild("Head");local torso=char:FindFirstChild("Torso")
            local lArm=char:FindFirstChild("Left Arm");local rArm=char:FindFirstChild("Right Arm")
            local lLeg=char:FindFirstChild("Left Leg");local rLeg=char:FindFirstChild("Right Leg")
            local hv,hOn=VP(head);local tv,tOn=VP(torso)
            if not hOn or not tOn then for _,l in pairs(c.Lines) do l.Visible=false end;continue end
            local lAv,lAOn=VP(lArm);local rAv,rAOn=VP(rArm)
            local lLv,lLOn=VP(lLeg);local rLv,rLOn=VP(rLeg)
            DLine(c.Lines.Neck,hv,hOn,tv,tOn,sc)
            DLine(c.Lines.Spine,tv,tOn,tv,tOn,sc)
            DLine(c.Lines.LShoulder,tv,tOn,lAv,lAOn,sc)
            DLine(c.Lines.RShoulder,tv,tOn,rAv,rAOn,sc)
            DLine(c.Lines.LHip,tv,tOn,lLv,lLOn,sc)
            DLine(c.Lines.RHip,tv,tOn,rLv,rLOn,sc)
        end
    end
end

-- BRIGHT MODE
BL={Has=false}
function CapL()
    if BL.Has then return end;BL.Has=true
    BL.B=Lighting.Brightness;BL.CT=Lighting.ClockTime;BL.GS=Lighting.GlobalShadows
    BL.A=Lighting.Ambient;BL.OA=Lighting.OutdoorAmbient
    BL.FE=Lighting.FogEnd;BL.FS=Lighting.FogStart;BL.FC=Lighting.FogColor
end
function ApplyBright(on)
    if on then
        CapL()
        Lighting.Brightness=2;Lighting.ClockTime=14;Lighting.GlobalShadows=false
        Lighting.Ambient=Color3.new(1,1,1);Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.FogStart=0;Lighting.FogEnd=1e9;Lighting.FogColor=Color3.new(1,1,1)
    elseif BL.Has then
        Lighting.Brightness=BL.B;Lighting.ClockTime=BL.CT;Lighting.GlobalShadows=BL.GS
        Lighting.Ambient=BL.A;Lighting.OutdoorAmbient=BL.OA
        Lighting.FogEnd=BL.FE;Lighting.FogStart=BL.FS;Lighting.FogColor=BL.FC
    end
end

-- REMOVE GRASS / POTATO GRAPHICS
grassPartsHidden={}
function RemoveGrass(enable)
    if enable then
        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
                local nl = obj.Name:lower()
                local isGrass = false
                -- Name-based detection
                if nl:find("grass") or nl:find("foliage") or nl:find("leaf") or nl:find("leaves")
                or nl:find("bush") or nl:find("shrub") or nl:find("weed") or nl:find("plant")
                or nl:find("fern") or nl:find("reed") or nl:find("flower") or nl:find("wheat")
                or nl:find("tree") or nl:find("branch") or nl:find("bark") or nl:find("trunk")
                or nl:find("vegetation") or nl:find("vine") or nl:find("moss") then
                    isGrass = true
                end
                -- Material-based detection (Grass and SmoothPlastic vegetation)
                if not isGrass and obj:IsA("BasePart") then
                    if obj.Material == Enum.Material.Grass
                    or obj.Material == Enum.Material.LeafyGrass then
                        isGrass = true
                    end
                end
                if isGrass then
                    pcall(function()
                        table.insert(grassPartsHidden,{part=obj,origT=obj.Transparency,origCC=obj.CanCollide})
                        obj.Transparency=1;obj.CanCollide=false
                    end)
                end
            end
            -- Also hide Terrain grass decorations and Decals on ground
            if obj:IsA("Decal") or obj:IsA("Texture") then
                local nl = obj.Name:lower()
                if nl:find("grass") or nl:find("ground") or nl:find("dirt") then
                    pcall(function()
                        table.insert(grassPartsHidden,{part=obj,origT=obj.Transparency,origCC=false})
                        obj.Transparency=1
                    end)
                end
            end
        end
        pcall(function() workspace.Terrain.Decoration=false end)
        -- Also set terrain grass material to flat
        pcall(function()
            local t = workspace.Terrain
            table.insert(grassPartsHidden,{part=t,origT=0,origCC=false,isT=true})
        end)
    else
        for _,entry in ipairs(grassPartsHidden) do
            pcall(function()
                if entry.part and entry.part.Parent then
                    if not entry.isT then
                        entry.part.Transparency=entry.origT
                        if entry.origCC ~= nil then entry.part.CanCollide=entry.origCC end
                    end
                end
            end)
        end
        table.clear(grassPartsHidden)
        pcall(function() workspace.Terrain.Decoration=true end)
    end
end

potatoCache={}
potatoHiddenParts={}
function ApplyPotato(enable)
    if enable then
        -- 1. Kill all lighting effects
        for _,obj in ipairs(Lighting:GetDescendants()) do
            if obj:IsA("PostEffect") or obj:IsA("Sky") or obj:IsA("Atmosphere")
            or obj:IsA("BlurEffect") or obj:IsA("ColorCorrectionEffect")
            or obj:IsA("SunRaysEffect") or obj:IsA("BloomEffect") or obj:IsA("DepthOfFieldEffect") then
                pcall(function()
                    table.insert(potatoCache,{obj=obj,prop="Enabled",val=obj.Enabled})
                    obj.Enabled=false
                end)
            end
        end
        -- 2. Nuke all Textures, Decals, SpecialMeshes from workspace
        -- Build a set of all player character descendants to protect them
        local _playerCharParts = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Character then
                for _, d in ipairs(plr.Character:GetDescendants()) do
                    _playerCharParts[d] = true
                end
                _playerCharParts[plr.Character] = true
            end
        end
        for _,obj in ipairs(workspace:GetDescendants()) do
            -- Never strip meshes/textures from player characters — causes blocky heads
            if _playerCharParts[obj] then continue end
            if obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("SpecialMesh")
            or obj:IsA("Sky") or obj:IsA("Atmosphere") then
                pcall(function()
                    table.insert(potatoHiddenParts,{obj=obj,parent=obj.Parent})
                    obj.Parent = nil
                end)
            elseif (not _playerCharParts[obj]) and (obj:IsA("BasePart") or obj:IsA("MeshPart") or obj:IsA("UnionOperation")) then
                -- Force SmoothPlastic on everything (skip player chars)
                if obj.Material ~= Enum.Material.SmoothPlastic then
                    pcall(function()
                        table.insert(potatoCache,{obj=obj,prop="Material",val=obj.Material})
                        obj.Material = Enum.Material.SmoothPlastic
                    end)
                end
                -- Kill all part-level textures
                if obj:IsA("MeshPart") then
                    pcall(function()
                        table.insert(potatoCache,{obj=obj,prop="TextureID",val=obj.TextureID})
                        obj.TextureID = ""
                    end)
                end
                -- Remove cast shadow
                if obj.CastShadow then
                    pcall(function()
                        table.insert(potatoCache,{obj=obj,prop="CastShadow",val=true})
                        obj.CastShadow = false
                    end)
                end
            end
        end
        -- 3. Nuke sky + atmosphere from Lighting
        for _,obj in ipairs(Lighting:GetChildren()) do
            if obj:IsA("Sky") or obj:IsA("Atmosphere") then
                pcall(function()
                    table.insert(potatoHiddenParts,{obj=obj,parent=obj.Parent})
                    obj.Parent = nil
                end)
            end
        end
        -- 4. Force lowest render settings
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        pcall(function() Lighting.GlobalShadows = false end)
        pcall(function() Lighting.Brightness = 2 end)
        pcall(function() Lighting.FogEnd = 1e9 end)
        pcall(function() workspace.StreamingEnabled = false end)
    else
        for _,entry in ipairs(potatoCache) do
            pcall(function()
                if entry.obj and entry.obj.Parent then
                    entry.obj[entry.prop] = entry.val
                end
            end)
        end
        for _,entry in ipairs(potatoHiddenParts) do
            pcall(function()
                if entry.obj and entry.parent then
                    entry.obj.Parent = entry.parent
                end
            end)
        end
        table.clear(potatoCache)
        table.clear(potatoHiddenParts)
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
    end
end

-- VELOCITY HOP
velHopConn = nil
function StartVelHop()
    if velHopConn then return end
    velHopConn = UserInputService.JumpRequest:Connect(function()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        task.wait(0.05) -- wait one frame so jump velocity is applied first
        pcall(function()
            -- Roblox new API (AssemblyLinearVelocity) is required in newer games
            local vel = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(
                vel.X * S.VelHopMultiplier,
                vel.Y,
                vel.Z * S.VelHopMultiplier
            )
        end)
    end)
end
function StopVelHop()
    if velHopConn then velHopConn:Disconnect(); velHopConn = nil end
end

-- SPEED BOOST — CFrame micro-step method
-- No WalkSpeed change, no BodyVelocity, no physics objects added to character.
-- Each Heartbeat we nudge CFrame in the move direction by a small delta.
-- Completely invisible to physics-object scanners and WalkSpeed monitors.
_sbActive = false
_sbConn   = nil

function _sbCleanup()
    if _sbConn then _sbConn:Disconnect(); _sbConn = nil end
    _sbActive = false
    if SpeedBoostBtn and SpeedBoostBtn.Parent then
        SpeedBoostBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
        SpeedBoostBtn.TextColor3       = Color3.fromRGB(255, 255, 255)
    end
end

function TriggerSpeedBoost()
    if not S.SpeedBoostEnabled then return end
    if _sbActive then return end
    local char = LocalPlayer.Character
    local hum  = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return end
    _sbActive = true
    if SpeedBoostBtn and SpeedBoostBtn.Parent then
        SpeedBoostBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
        SpeedBoostBtn.TextColor3       = Color3.fromRGB(10, 10, 10)
    end
    _sbConn = RunService.Heartbeat:Connect(function(dt)
        if not _sbActive then _sbCleanup(); return end
        local c2 = LocalPlayer.Character
        local h2 = c2 and c2:FindFirstChildOfClass("Humanoid")
        local r2 = c2 and c2:FindFirstChild("HumanoidRootPart")
        if not h2 or not r2 or h2.Health <= 0 then _sbCleanup(); return end
        local md = h2.MoveDirection
        if md.Magnitude > 0.1 then
            r2.CFrame = r2.CFrame + Vector3.new(md.Unit.X, 0, md.Unit.Z) * (S.SpeedBoostAmount * dt)
        end
    end)
end
-- Hold to boost, release to stop — works on both mobile and PC
SpeedBoostBtn.MouseButton1Down:Connect(TriggerSpeedBoost)
SpeedBoostBtn.MouseButton1Up:Connect(function() _sbCleanup() end)
-- Mobile touch support via InputBegan/InputEnded
SpeedBoostBtn.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch then
        TriggerSpeedBoost()
    end
end)
SpeedBoostBtn.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch then
        _sbCleanup()
    end
end)

-- WATER SPEED — BodyVelocity boost when swimming in water
waterSpeedConn = nil
wasInWater = false
waterExitTime = 0

function StartWaterSpeed()
    if waterSpeedConn then return end
    waterSpeedConn = RunService.Heartbeat:Connect(function(dt)
        if not S.WaterSpeedEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local state = hum:GetState()
        local inWater = (state == Enum.HumanoidStateType.Swimming)
            or (root.FloorMaterial == Enum.Material.Water)
        if not inWater then return end
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude < 0.1 then return end
        -- CFrame nudge — no BodyVelocity, no physics objects
        local offset = moveDir.Unit * (S.WaterSpeedAmount * dt)
        root.CFrame = root.CFrame + Vector3.new(offset.X, 0, offset.Z)
    end)
end

function StopWaterSpeed()
    if waterSpeedConn then waterSpeedConn:Disconnect(); waterSpeedConn = nil end
    wasInWater = false
    waterExitTime = tick()
end

-- NO STOP — Rost Alpha v2
-- Goal: allow the gun's Fire remote to go through while swimming
--       or in the air, WITHOUT touching humanoid states (which
--       breaks movement on ground and in water).
--
-- How it works:
--   Rost's gun script checks tool.Enabled and the humanoid state
--   before it fires. We patch the equipped tool every frame:
--     • RequiresHandle = false  → tool.Activated fires even when
--       Roblox would normally suppress it (e.g. in water)
--     • tool.Enabled  = true    → re-force in case the game clears it
--   We NEVER call ChangeState or SetStateEnabled, so ground
--   movement, swimming and jumping all feel completely normal.
_nsToolPatchConn = nil
_nsPatchedTool   = nil
_nsOrigRequires  = nil
_nsOrigEnabled   = nil

function _nsPatchTool(tool)
    if not tool or tool == _nsPatchedTool then return end
    -- Save originals
    _nsPatchedTool  = tool
    _nsOrigRequires = tool.RequiresHandle
    _nsOrigEnabled  = tool.Enabled
    pcall(function() tool.RequiresHandle = false end)
    pcall(function() tool.Enabled        = true  end)
end

function _nsUnpatchTool()
    if _nsPatchedTool and _nsPatchedTool.Parent then
        pcall(function() _nsPatchedTool.RequiresHandle = _nsOrigRequires end)
        pcall(function() _nsPatchedTool.Enabled        = _nsOrigEnabled  end)
    end
    _nsPatchedTool  = nil
    _nsOrigRequires = nil
    _nsOrigEnabled  = nil
end

function StartNoStop()
    if _nsToolPatchConn then return end
    _nsToolPatchConn = RunService.Heartbeat:Connect(function()
        if not S.NoStopEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            -- Patch on first equip or tool swap
            if tool ~= _nsPatchedTool then
                _nsUnpatchTool()
                _nsPatchTool(tool)
            end
            -- Re-enforce every frame in case Rost resets them
            pcall(function() tool.RequiresHandle = false end)
            pcall(function() tool.Enabled        = true  end)
        elseif _nsPatchedTool then
            -- Tool was unequipped — unpatch cleanly
            _nsUnpatchTool()
        end
    end)
end

function StopNoStop()
    if _nsToolPatchConn then _nsToolPatchConn:Disconnect(); _nsToolPatchConn = nil end
    _nsUnpatchTool()
end

-- Re-apply on respawn
LocalPlayer.CharacterAdded:Connect(function()
    if S.NoStopEnabled then
        task.wait(0.3)
        StopNoStop()
        StartNoStop()
    end
end)

-- HEAD EXPAND (AGGRESSIVE — Rost Alpha compatible)
-- Scans Head + all hitbox-named parts on every enemy character.
-- HEAD EXPAND — creates a separate welded hitbox part on enemy heads
-- Bypass: we never resize the real Head part (avoids Roblox physics freeze)
-- Instead we spawn a new invisible Part welded to Head at the desired size
headExpandConn = nil
headExpandHL   = {}
headTracked    = {}  -- [part] = origSize
headOrigSizes  = {}
headOrigCollide = {}

function GetHitboxParts(char)
    local parts = {}
    -- Only get the real Head part
    local head = char:FindFirstChild("Head")
    if head then table.insert(parts, head) end
    -- Also grab any explicit hitbox parts
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part ~= head then
            local nl = part.Name:lower()
            if nl:find("hitbox") then
                table.insert(parts, part)
            end
        end
    end
    if #parts == 0 then
        local ut = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
        if ut then table.insert(parts, ut) end
    end
    return parts
end

function MakeFakeHitbox(char)
    -- unused, kept for compat
end

function RemoveFakeHitbox(char)
    -- unused, kept for compat
end

function ExpandChar(char)
    if not char then return end
    local sz = math.min(S.HeadExpandSize, 6)
    for _, part in ipairs(GetHitboxParts(char)) do
        if not headOrigSizes[part] then
            headOrigSizes[part] = part.Size
        end
        headTracked[part] = true
        -- Use sethiddenproperty to bypass locked property
        -- CanCollide false so it doesnt block movement
        pcall(function() part.CanCollide = false end)
        pcall(function() part.Massless = true end)
        pcall(function() sethiddenproperty(part, "Size", Vector3.new(sz,sz,sz)) end)
        pcall(function() part.Size = Vector3.new(sz,sz,sz) end)
    end
end

function RestoreChar(char)
    if not char then return end
    for _, part in ipairs(GetHitboxParts(char)) do
        local orig = headOrigSizes[part]
        if orig then
            pcall(function() sethiddenproperty(part, "Size", orig) end)
            pcall(function() part.Size = orig end)
            headOrigSizes[part] = nil
        end
        headTracked[part] = nil
    end
end

function ClearHeadExpand()
    if headExpandConn then headExpandConn:Disconnect(); headExpandConn = nil end
    for part, orig in pairs(headOrigSizes) do
        pcall(function()
            if part and part.Parent then
                pcall(function() sethiddenproperty(part, "Size", orig) end)
                pcall(function() part.Size = orig end)
            end
        end)
    end
    headTracked    = {}
    headOrigSizes  = {}
    headOrigCollide = {}
    headExpandHL   = {}
end

function ApplyHeadExpand(enable)
    ClearHeadExpand()
    if not enable then return end

    -- Expand all current players
    local myChar = LocalPlayer.Character
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if plr.Character and plr.Character ~= myChar then
            ExpandChar(plr.Character)
        end
    end

    local scanTimer = 0
    headExpandConn = RunService.Heartbeat:Connect(function(dt)
        if not S.HeadExpandEnabled then ClearHeadExpand(); return end
        local sz = math.min(S.HeadExpandSize, 6)
        local newSize = Vector3.new(sz, sz, sz)

        -- Re-enforce size on already-tracked parts (cheap — no descendant scan)
        for part in pairs(headTracked) do
            if not part or not part.Parent then
                headTracked[part] = nil
                headOrigSizes[part] = nil
                continue
            end
            if part.Size ~= newSize then
                pcall(function() sethiddenproperty(part, "Size", newSize) end)
                pcall(function() part.Size = newSize end)
            end
            pcall(function() part.CanCollide = false end)
            pcall(function() part.Massless = true end)
        end

        -- Scan for newly spawned / untracked players — throttled to every 0.5s
        scanTimer += dt
        if scanTimer < 0.5 then return end
        scanTimer = 0
        local myC = LocalPlayer.Character
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == LocalPlayer then continue end
            local pc = plr.Character
            if not pc or pc == myC then continue end
            -- Only call ExpandChar if the head isn't already tracked
            local head = pc:FindFirstChild("Head")
            if head and not headTracked[head] then
                ExpandChar(pc)
            end
        end
    end)
end

-- ScanHeads: registers all hitbox parts for currently loaded enemy characters
function ScanHeads()
    local myChar = LocalPlayer.Character
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        local pc = plr.Character
        if not pc or pc == myChar then continue end
        ExpandChar(pc)
    end
end

function ForceResizeHeads()
    local sz = math.min(S.HeadExpandSize, 6)
    local newSize = Vector3.new(sz, sz, sz)
    for part in pairs(headTracked) do
        if part and part.Parent then
            pcall(function() sethiddenproperty(part, "Size", newSize) end)
            pcall(function() part.Size = newSize end)
        end
    end
    ScanHeads()
end

function clearEsp(plr)
    local c = BoxCache[plr]
    if c and c.Frame then c.Frame:Destroy() end
    BoxCache[plr] = nil
    if SkelCache[plr] then
        for _,l in pairs(SkelCache[plr].Lines) do pcall(function() l:Destroy() end) end
    end
    SkelCache[plr] = nil
    HideTracer(plr)
    if chamHL[plr] then pcall(function() chamHL[plr]:Destroy() end); chamHL[plr] = nil end
    if headExpandHL[plr] then pcall(function() headExpandHL[plr]:Destroy() end); headExpandHL[plr] = nil end
    -- Restore head size for leaving player
    if plr.Character then
        pcall(function() RestoreChar(plr.Character) end)
    end
end
Players.PlayerRemoving:Connect(clearEsp)

-- FOV CIRCLE + MAIN GUI (wrapped in do block to limit local registers)
-- Upvalues needed outside the GUI do-block
FovCircle, FovStroke, FovSnapLine, MinimapOuter = nil, nil, nil, nil
PerfFrame, WMFrame = nil, nil
Window, ButterBtn = nil, nil
MainGui = nil

-- COLOUR PALETTE + THEME/FONT SYSTEM + HELPER FUNCTIONS
-- Declared here (outside all do-blocks) so every section can use them
local C = {
    -- Linoria-style dark palette
    bg          = Color3.fromRGB(25, 25, 35),       -- main window bg
    bgPanel     = Color3.fromRGB(20, 20, 30),       -- sidebar / tab bar
    bgCard      = Color3.fromRGB(33, 33, 47),       -- element row bg
    bgCardHov   = Color3.fromRGB(40, 40, 56),       -- element row hover
    bgDark      = Color3.fromRGB(15, 15, 22),       -- inner inputs / track
    gold        = Color3.fromRGB(100, 150, 255),    -- accent (Linoria blue-purple default)
    goldDim     = Color3.fromRGB(70, 110, 200),
    white       = Color3.fromRGB(220, 220, 230),
    grey        = Color3.fromRGB(130, 130, 155),
    greyDark    = Color3.fromRGB(45, 45, 62),
    red         = Color3.fromRGB(255, 75, 75),
    green       = Color3.fromRGB(75, 220, 110),
    blue        = Color3.fromRGB(100, 150, 255),
    accent      = Color3.fromRGB(100, 150, 255),
    accent2     = Color3.fromRGB(150, 100, 255),
    toggleOn    = Color3.fromRGB(100, 150, 255),
    toggleOff   = Color3.fromRGB(45, 45, 62),
    tabActive   = Color3.fromRGB(33, 33, 50),
    outline     = Color3.fromRGB(55, 55, 75),
}

local THEME_PRESETS = {
    { name = "Blue",   color = Color3.fromRGB(100, 150, 255) },
    { name = "Purple", color = Color3.fromRGB(150, 100, 255) },
    { name = "Cyan",   color = Color3.fromRGB(60,  210, 230) },
    { name = "Green",  color = Color3.fromRGB(80,  210,  90) },
    { name = "Red",    color = Color3.fromRGB(255,  75,  75) },
    { name = "Pink",   color = Color3.fromRGB(255, 100, 190) },
    { name = "White",  color = Color3.fromRGB(220, 220, 230) },
}
local _themeStrokes  = {}
local _themeTextLbls = {}
local _themeFrames   = {}

local function RegisterThemeStroke(s)  table.insert(_themeStrokes,  s) end
local function RegisterThemeText(l)    table.insert(_themeTextLbls, l) end
local function RegisterThemeFrame(f)   table.insert(_themeFrames,   f) end

local _fontRegistry = {}
local FONT_PRESETS = {
    { name = "Default",   font = Enum.Font.GothamBold     },
    { name = "Minecraft", font = Enum.Font.RobotoMono     },
    { name = "Fortnite",  font = Enum.Font.GothamBlack    },
    { name = "Arial",     font = Enum.Font.Arial           },
    { name = "Grotesk",   font = Enum.Font.BuilderSansBold },
    { name = "Mono",      font = Enum.Font.Code            },
    { name = "Thin",      font = Enum.Font.Gotham          },
    { name = "Impact",    font = Enum.Font.Highway          },
}
local S_Font = Enum.Font.GothamBold

local function RegisterFont(obj)
    table.insert(_fontRegistry, obj)
end
local function ApplyFont(font)
    S_Font = font
    for _, obj in ipairs(_fontRegistry) do
        pcall(function() if obj and obj.Parent then obj.Font = font end end)
    end
    pcall(function()
        for _, c in pairs(BoxCache) do
            if c.NT and c.NT.Parent then c.NT.Font = font end
            if c.DT and c.DT.Parent then c.DT.Font = font end
        end
    end)
end

local function ApplyTheme(col)
    S.ThemeColor = col
    C.gold     = col
    C.goldDim  = Color3.new(col.R*0.7, col.G*0.7, col.B*0.7)
    C.toggleOn = col
    for _, s in ipairs(_themeStrokes)  do pcall(function() s.Color = col end) end
    for _, l in ipairs(_themeTextLbls) do pcall(function() l.TextColor3 = col end) end
    for _, f in ipairs(_themeFrames)   do pcall(function() f.BackgroundColor3 = col end) end
end

local function Corner(parent, r)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, r or 8)
    return c
end
local function Stroke(parent, color, thick, noTheme)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or C.gold; s.Thickness = thick or 1.5
    if not noTheme and (color == C.gold or color == nil) then
        RegisterThemeStroke(s)
    end
    return s
end
local function Shadow(parent)
    local s = Instance.new("ImageLabel", parent)
    s.Name = "Shadow"
    s.AnchorPoint = Vector2.new(0.5, 0.5)
    s.BackgroundTransparency = 1
    s.Position = UDim2.new(0.5, 0, 0.5, 6)
    s.Size = UDim2.new(1, 24, 1, 24)
    s.ZIndex = -1
    s.Image = "rbxassetid://6015897843"
    s.ImageColor3 = Color3.new(0,0,0)
    s.ImageTransparency = 0.55
    s.ScaleType = Enum.ScaleType.Slice
    s.SliceCenter = Rect.new(49,49,450,450)
    return s
end

function MakeDraggable(handle, target, lockFn)
    local dragging, dragStart, frameStart = false, nil, nil
    handle.InputBegan:Connect(function(input)
        if lockFn and lockFn() then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; frameStart = target.Position
        end
    end)
    handle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and frameStart and dragStart then
            if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
                local d = input.Position - dragStart
                target.Position = UDim2.new(
                    frameStart.X.Scale, frameStart.X.Offset + d.X,
                    frameStart.Y.Scale, frameStart.Y.Offset + d.Y
                )
            end
        end
    end)
end

do
-- FOV CIRCLE
do local old=CoreGui:FindFirstChild("BUTER_FOV"); if old then old:Destroy() end end
FovGui=Instance.new("ScreenGui")
FovGui.Name="BUTER_FOV";FovGui.Parent=CoreGui
FovGui.IgnoreGuiInset=true;FovGui.ResetOnSpawn=false;FovGui.DisplayOrder=10
FovCircle=Instance.new("Frame")
FovCircle.Parent=FovGui;FovCircle.BackgroundTransparency=1;FovCircle.BorderSizePixel=0
FovCircle.AnchorPoint=Vector2.new(0.5,0.5);FovCircle.Position=UDim2.new(0.5,0,0.5,0)
FovStroke=Instance.new("UIStroke")
FovStroke.Parent=FovCircle;FovStroke.Thickness=1.5
Instance.new("UICorner",FovCircle).CornerRadius=UDim.new(1,0)

-- Snap line: a single Frame line drawn from crosshair to nearest enemy head inside FOV
FovSnapLine = Instance.new("Frame")
FovSnapLine.Name = "SnapLine"
FovSnapLine.Parent = FovGui
FovSnapLine.BackgroundColor3 = Color3.fromRGB(255,255,255)
FovSnapLine.BorderSizePixel = 0
FovSnapLine.AnchorPoint = Vector2.new(0.5, 0.5)
FovSnapLine.Visible = false
Instance.new("UICorner", FovSnapLine).CornerRadius = UDim.new(0, 1)

-- MINIMAP — top-right corner, circular, enemy red dots, self blue dot + arrow
do local old=CoreGui:FindFirstChild("BUTER_MINIMAP"); if old then old:Destroy() end end

MinimapGui = Instance.new("ScreenGui")
MinimapGui.Name = "BUTER_MINIMAP"
MinimapGui.Parent = CoreGui
MinimapGui.IgnoreGuiInset = true
MinimapGui.ResetOnSpawn = false
MinimapGui.DisplayOrder = 90

-- Outer circular frame anchored top-right
MinimapOuter = Instance.new("Frame", MinimapGui)
MinimapOuter.Name = "MinimapOuter"
MinimapOuter.Size = UDim2.fromOffset(160, 160)
MinimapOuter.AnchorPoint = Vector2.new(1, 0)
MinimapOuter.Position = UDim2.new(1, -8, 0, 8)
MinimapOuter.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
MinimapOuter.BorderSizePixel = 0
MinimapOuter.ClipsDescendants = true
MinimapOuter.Visible = false
-- Make it circular
Instance.new("UICorner", MinimapOuter).CornerRadius = UDim.new(1, 0)
_mmStroke = Instance.new("UIStroke", MinimapOuter)
_mmStroke.Color = Color3.fromRGB(100, 150, 255); _mmStroke.Thickness = 2

-- Label at top
mmLabel = Instance.new("TextLabel", MinimapOuter)
mmLabel.Size = UDim2.new(1, 0, 0, 14)
mmLabel.Position = UDim2.new(0, 0, 0, 4)
mmLabel.BackgroundTransparency = 1
mmLabel.Text = "MINIMAP"
mmLabel.TextColor3 = Color3.fromRGB(100, 150, 255)
mmLabel.Font = Enum.Font.GothamBold
mmLabel.TextSize = 8
mmLabel.TextXAlignment = Enum.TextXAlignment.Center
mmLabel.ZIndex = 3

-- Map area
mmMap = Instance.new("Frame", MinimapOuter)
mmMap.Size = UDim2.new(1, 0, 1, 0)
mmMap.Position = UDim2.new(0, 0, 0, 0)
mmMap.BackgroundTransparency = 1
mmMap.BorderSizePixel = 0
mmMap.ClipsDescendants = false
mmMap.ZIndex = 2

-- Self dot (blue circle in center)
mmSelfDot = Instance.new("Frame", mmMap)
mmSelfDot.Name = "SelfDot"
mmSelfDot.Size = UDim2.fromOffset(10, 10)
mmSelfDot.AnchorPoint = Vector2.new(0.5, 0.5)
mmSelfDot.Position = UDim2.new(0.5, 0, 0.5, 0)
mmSelfDot.BackgroundColor3 = Color3.fromRGB(60, 180, 255)
mmSelfDot.BorderSizePixel = 0
mmSelfDot.ZIndex = 6
Instance.new("UICorner", mmSelfDot).CornerRadius = UDim.new(1, 0)

-- Player direction arrow (triangle shape via rotated frame)
mmArrow = Instance.new("Frame", mmMap)
mmArrow.Name = "PlayerArrow"
mmArrow.Size = UDim2.fromOffset(6, 12)
mmArrow.AnchorPoint = Vector2.new(0.5, 1)
mmArrow.Position = UDim2.new(0.5, 0, 0.5, -4)
mmArrow.BackgroundColor3 = Color3.fromRGB(60, 180, 255)
mmArrow.BorderSizePixel = 0
mmArrow.ZIndex = 7
Instance.new("UICorner", mmArrow).CornerRadius = UDim.new(0, 2)

-- Pool of dot frames for enemies (max 24)
MM_MAX_DOTS = 24
mmDotPool = {}
for i = 1, MM_MAX_DOTS do
    local d = Instance.new("Frame", mmMap)
    d.Name = "EnemyDot"..i
    d.Size = UDim2.fromOffset(8, 8)
    d.AnchorPoint = Vector2.new(0.5, 0.5)
    d.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    d.BorderSizePixel = 0
    d.Visible = false
    d.ZIndex = 4
    Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
    -- Stroke so dots are visible on dark bg
    local ds = Instance.new("UIStroke", d)
    ds.Color = Color3.fromRGB(255,150,150); ds.Thickness = 1
    mmDotPool[i] = d
end

-- Update minimap every 0.05s
mmTick = 0
RunService.Heartbeat:Connect(function(dt)
    if not S.MinimapEnabled then return end
    mmTick = mmTick + dt
    if mmTick < 0.05 then return end
    mmTick = 0

    local cam = GetCamera()
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not cam or not myRoot then return end

    -- Rotate arrow to match camera yaw
    local lookDir = cam.CFrame.LookVector
    local yaw = math.deg(math.atan2(-lookDir.X, -lookDir.Z))
    -- Rotate whole map content so north is always up relative to camera
    mmArrow.Rotation = 0  -- arrow always points "forward" (up on map)

    -- Plot enemies
    local dotIndex = 0
    local myPos = myRoot.Position
    local range = S.MinimapSize

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if IsOnTeam(plr) then continue end
        local char2 = plr.Character
        local root2 = char2 and char2:FindFirstChild("HumanoidRootPart")
        if not root2 then continue end
        local hum2 = char2:FindFirstChildOfClass("Humanoid")
        if hum2 and hum2.Health <= 0 then continue end
        dotIndex = dotIndex + 1
        if dotIndex > MM_MAX_DOTS then break end

        local diff = root2.Position - myPos
        -- Rotate diff relative to camera yaw
        local rad = math.rad(-yaw)
        local rx = diff.X * math.cos(rad) - diff.Z * math.sin(rad)
        local rz = diff.X * math.sin(rad) + diff.Z * math.cos(rad)

        -- Clamp to circle edge if outside range
        local nx = 0.5 + rx / range
        local ny = 0.5 - rz / range
        -- Clamp inside circle
        local cx, cy = nx - 0.5, ny - 0.5
        local dist2 = math.sqrt(cx*cx + cy*cy)
        if dist2 > 0.45 then
            local scale = 0.45 / dist2
            nx = 0.5 + cx * scale
            ny = 0.5 + cy * scale
        end

        local dot = mmDotPool[dotIndex]
        dot.Position = UDim2.new(nx, 0, ny, 0)
        dot.Visible = true
    end
    -- Hide unused dots
    for i = dotIndex + 1, MM_MAX_DOTS do
        mmDotPool[i].Visible = false
    end
end)


--         BEAUTIFUL CUSTOM GUI — MAIN WINDOW
do local old=CoreGui:FindFirstChild("BUTERHUB_MAIN_GUI"); if old then old:Destroy() end end

-- Pre-declared as upvalues before this do-block (PerfFrame, WMFrame, Window, ButterBtn)
-- C palette, helpers, theme/font systems are declared OUTSIDE this do-block (see above)

-- GUI construction

MainGui = Instance.new("ScreenGui")
MainGui.Name = "BUTERHUB_MAIN_GUI"
MainGui.Parent = CoreGui
MainGui.IgnoreGuiInset = true
MainGui.ResetOnSpawn = false
MainGui.DisplayOrder = 100

--  SIDE BUTTON PANEL — Open toggle + Lock button
--  Positioned on the left side, slightly above center
_guiLocked = false  -- when true, Window cannot be dragged

-- Container that holds both buttons, draggable as one unit
BtnPanel = Instance.new("Frame", MainGui)
BtnPanel.Name = "BtnPanel"
BtnPanel.Size = UDim2.new(0, 80, 0, 82)
-- Left edge, a bit above vertical center
BtnPanel.Position = UDim2.new(0, 6, 0.5, -60)
BtnPanel.AnchorPoint = Vector2.new(0, 0)
BtnPanel.BackgroundTransparency = 1
BtnPanel.BorderSizePixel = 0
BtnPanel.ZIndex = 200

-- OPEN button (top) — "Toggle UI" text label
ButterBtn = Instance.new("TextButton", BtnPanel)
ButterBtn.Name = "ButterBtn"
ButterBtn.Size = UDim2.new(0, 80, 0, 36)
ButterBtn.Position = UDim2.new(0, 0, 0, 0)
ButterBtn.AnchorPoint = Vector2.new(0, 0)
ButterBtn.BackgroundColor3 = C.bgPanel
ButterBtn.BorderSizePixel = 0
ButterBtn.Text = "Toggle UI"
ButterBtn.TextSize = 12
ButterBtn.Font = Enum.Font.GothamBold
ButterBtn.TextColor3 = C.gold
ButterBtn.ZIndex = 201
ButterBtn.AutoButtonColor = false
Corner(ButterBtn, 8)
_bbStroke = Instance.new("UIStroke", ButterBtn)
_bbStroke.Color = C.outline; _bbStroke.Thickness = 1
RegisterThemeStroke(_bbStroke)
ButterBtn.MouseEnter:Connect(function()
    ButterBtn.BackgroundColor3 = C.bgCard
    _bbStroke.Color = C.gold
end)
ButterBtn.MouseLeave:Connect(function()
    ButterBtn.BackgroundColor3 = C.bgPanel
    _bbStroke.Color = C.outline
end)

-- LOCK button (bottom) — "Lock UI" text label
LockBtn = Instance.new("TextButton", BtnPanel)
LockBtn.Name = "LockBtn"
LockBtn.Size = UDim2.new(0, 80, 0, 36)
LockBtn.Position = UDim2.new(0, 0, 0, 44)
LockBtn.AnchorPoint = Vector2.new(0, 0)
LockBtn.BackgroundColor3 = C.bgPanel
LockBtn.BorderSizePixel = 0
LockBtn.Text = "Lock UI"
LockBtn.TextSize = 12
LockBtn.Font = Enum.Font.GothamBold
LockBtn.TextColor3 = C.grey
LockBtn.ZIndex = 201
LockBtn.AutoButtonColor = false
Corner(LockBtn, 8)
_lkStroke = Instance.new("UIStroke", LockBtn)
_lkStroke.Color = C.outline; _lkStroke.Thickness = 1
LockBtn.MouseEnter:Connect(function()
    LockBtn.BackgroundColor3 = C.bgCard
end)
LockBtn.MouseLeave:Connect(function()
    LockBtn.BackgroundColor3 = C.bgPanel
end)
LockBtn.MouseButton1Click:Connect(function()
    _guiLocked = not _guiLocked
    if _guiLocked then
        LockBtn.Text = "Locked ✓"
        LockBtn.TextColor3 = C.gold
        _lkStroke.Color = C.gold
    else
        LockBtn.Text = "Lock UI"
        LockBtn.TextColor3 = C.grey
        _lkStroke.Color = C.outline
    end
end)

-- Make the whole panel draggable
MakeDraggable(BtnPanel, BtnPanel)

-- 🪟  MAIN WINDOW — Linoria style
WIN_W, WIN_H = 460, 420
Window = Instance.new("Frame", MainGui)
Window.Name = "MainWindow"
Window.Size = UDim2.new(0, WIN_W, 0, WIN_H)
Window.Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2)
Window.BackgroundColor3 = C.bg
Window.BorderSizePixel = 0
Window.Visible = false
Window.ZIndex = 150
Corner(Window, 8)
_winOuterStroke = Instance.new("UIStroke", Window)
_winOuterStroke.Color = C.outline; _winOuterStroke.Thickness = 1
Shadow(Window)

-- ── TITLE BAR (Linoria: thin, dark, left-aligned text + close btn) ──
TitleBar = Instance.new("Frame", Window)
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundColor3 = C.bgPanel
TitleBar.BorderSizePixel = 0
TitleBar.ZIndex = 155
Corner(TitleBar, 8)
-- Extend bottom corners to merge with content area
_tbFix = Instance.new("Frame", TitleBar)
_tbFix.Size = UDim2.new(1, 0, 0, 8)
_tbFix.Position = UDim2.new(0, 0, 1, -8)
_tbFix.BackgroundColor3 = C.bgPanel
_tbFix.BorderSizePixel = 0
_tbFix.ZIndex = 154

-- 1px separator line under title
TitleAccent = Instance.new("Frame", TitleBar)
TitleAccent.Size = UDim2.new(1, 0, 0, 1)
TitleAccent.Position = UDim2.new(0, 0, 1, -1)
TitleAccent.BackgroundColor3 = C.gold
TitleAccent.BorderSizePixel = 0
TitleAccent.ZIndex = 156
RegisterThemeFrame(TitleAccent)

-- Hub name dot •
TitleDot = Instance.new("Frame", TitleBar)
TitleDot.Size = UDim2.new(0, 8, 0, 8)
TitleDot.Position = UDim2.new(0, 12, 0.5, -4)
TitleDot.BackgroundColor3 = C.gold
TitleDot.BorderSizePixel = 0
TitleDot.ZIndex = 157
Corner(TitleDot, 4)
RegisterThemeFrame(TitleDot)

TitleIcon = Instance.new("TextLabel", TitleBar)
TitleIcon.Size = UDim2.new(0, 36, 1, 0)
TitleIcon.Position = UDim2.new(0, 12, 0, 0)
TitleIcon.BackgroundTransparency = 1
TitleIcon.Text = ""   -- dot handled by TitleDot frame above
TitleIcon.TextSize = 22
TitleIcon.Font = Enum.Font.GothamBold
TitleIcon.TextXAlignment = Enum.TextXAlignment.Left
TitleIcon.ZIndex = 157

TitleLabel = Instance.new("TextLabel", TitleBar)
TitleLabel.Size = UDim2.new(1, -160, 1, 0)
TitleLabel.Position = UDim2.new(0, 26, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Buter Hub"
TitleLabel.TextColor3 = C.white
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 157
RegisterFont(TitleLabel)

SubLabel = Instance.new("TextLabel", TitleBar)
SubLabel.Size = UDim2.new(0, 130, 1, 0)
SubLabel.AnchorPoint = Vector2.new(1, 0)
SubLabel.Position = UDim2.new(1, -8, 0, 0)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "v0.0.8  •  Rost Alpha"
SubLabel.TextColor3 = C.grey
SubLabel.Font = Enum.Font.Gotham
SubLabel.TextSize = 10
SubLabel.TextXAlignment = Enum.TextXAlignment.Right
SubLabel.ZIndex = 157

MakeDraggable(TitleBar, Window, function() return _guiLocked end)

-- ── TAB BAR (vertical left sidebar) ──
TAB_NAMES = { "Combat", "Visuals", "World", "Misc" }
activeTab = "Visuals"
tabButtons = {}
tabPages = {}

local TAB_W = 80  -- sidebar width

TabBar = Instance.new("Frame", Window)
TabBar.Name = "TabBar"
TabBar.Size = UDim2.new(0, TAB_W, 1, -36)
TabBar.Position = UDim2.new(0, 0, 0, 36)
TabBar.BackgroundColor3 = C.bgPanel
TabBar.BorderSizePixel = 0
TabBar.ZIndex = 153
TabBar.ClipsDescendants = false
Corner(TabBar, 8)

-- Fix top-right corner to be square (merges with title bar visually)
local _tbTopFix = Instance.new("Frame", Window)
_tbTopFix.Size = UDim2.new(0, TAB_W, 0, 8)
_tbTopFix.Position = UDim2.new(0, 0, 0, 36)
_tbTopFix.BackgroundColor3 = C.bgPanel
_tbTopFix.BorderSizePixel = 0
_tbTopFix.ZIndex = 152

-- Right separator line (parented to Window, not TabBar, so it doesn't affect layout)
_tbSep2 = Instance.new("Frame", Window)
_tbSep2.Size = UDim2.new(0, 1, 1, -36)
_tbSep2.Position = UDim2.new(0, TAB_W, 0, 36)
_tbSep2.BackgroundColor3 = C.outline
_tbSep2.BorderSizePixel = 0
_tbSep2.ZIndex = 154

-- UIListLayout vertical — only tab buttons go inside TabBar now
TabList = Instance.new("UIListLayout", TabBar)
TabList.FillDirection = Enum.FillDirection.Vertical
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.VerticalAlignment = Enum.VerticalAlignment.Top
TabList.Padding = UDim.new(0, 2)

TabPad = Instance.new("UIPadding", TabBar)
TabPad.PaddingLeft = UDim.new(0, 6)
TabPad.PaddingRight = UDim.new(0, 6)
TabPad.PaddingTop = UDim.new(0, 8)
TabPad.PaddingBottom = UDim.new(0, 8)

-- Content area — right of sidebar, below title
ContentArea = Instance.new("Frame", Window)
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.new(1, -TAB_W, 1, -36)
ContentArea.Position = UDim2.new(0, TAB_W, 0, 36)
ContentArea.BackgroundTransparency = 1
ContentArea.BorderSizePixel = 0
ContentArea.ZIndex = 153
ContentArea.ClipsDescendants = true

-- ── BUILD TABS ───────────────────────────────────────────────
function SwitchTab(name)
    activeTab = name
    for tName, page in pairs(tabPages) do
        page.Visible = (tName == name)
    end
    for tName, btn in pairs(tabButtons) do
        local isActive = (tName == name)
        if isActive then
            btn.BackgroundColor3 = C.tabActive
            btn.BackgroundTransparency = 0
            local lbl = btn:FindFirstChildOfClass("TextLabel")
            if lbl then lbl.TextColor3 = C.gold end
            local bar = btn:FindFirstChild("ActiveBar")
            if bar then bar.Visible = true end
        else
            btn.BackgroundColor3 = C.bgPanel
            btn.BackgroundTransparency = 1
            local lbl = btn:FindFirstChildOfClass("TextLabel")
            if lbl then lbl.TextColor3 = C.grey end
            local bar = btn:FindFirstChild("ActiveBar")
            if bar then bar.Visible = false end
        end
    end
end

for i, tName in ipairs(TAB_NAMES) do
    local tBtn = Instance.new("TextButton", TabBar)
    tBtn.Name = tName .. "Tab"
    tBtn.Size = UDim2.new(1, 0, 0, 34)
    tBtn.BackgroundColor3 = C.bgPanel
    tBtn.BackgroundTransparency = 1
    tBtn.BorderSizePixel = 0
    tBtn.Text = ""
    tBtn.ZIndex = 155
    tBtn.LayoutOrder = i
    tBtn.AutoButtonColor = false
    Corner(tBtn, 6)

    -- Left active accent bar (vertical sidebar style)
    local activeBar = Instance.new("Frame", tBtn)
    activeBar.Name = "ActiveBar"
    activeBar.Size = UDim2.new(0, 3, 0.6, 0)
    activeBar.AnchorPoint = Vector2.new(0, 0.5)
    activeBar.Position = UDim2.new(0, 0, 0.5, 0)
    activeBar.BackgroundColor3 = C.gold
    activeBar.BorderSizePixel = 0
    activeBar.Visible = false
    activeBar.ZIndex = 156
    Corner(activeBar, 2)
    RegisterThemeFrame(activeBar)

    local tLabel = Instance.new("TextLabel", tBtn)
    tLabel.Size = UDim2.new(1, -6, 1, 0)
    tLabel.Position = UDim2.new(0, 6, 0, 0)
    tLabel.BackgroundTransparency = 1
    tLabel.Text = tName
    tLabel.TextColor3 = C.grey
    tLabel.Font = Enum.Font.GothamBold
    tLabel.TextSize = 11
    tLabel.TextScaled = false
    tLabel.TextXAlignment = Enum.TextXAlignment.Center
    tLabel.ZIndex = 157
    RegisterFont(tLabel)

    tBtn.MouseEnter:Connect(function()
        if activeTab ~= tName then
            tBtn.BackgroundTransparency = 0.6
            tBtn.BackgroundColor3 = C.bgCard
        end
    end)
    tBtn.MouseLeave:Connect(function()
        if activeTab ~= tName then
            tBtn.BackgroundTransparency = 1
        end
    end)

    -- Scrolling content page
    local page = Instance.new("ScrollingFrame", ContentArea)
    page.Name = tName .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = C.gold
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.ZIndex = 154

    local pageList = Instance.new("UIListLayout", page)
    pageList.SortOrder = Enum.SortOrder.LayoutOrder
    pageList.Padding = UDim.new(0, 4)
    local pagePad = Instance.new("UIPadding", page)
    pagePad.PaddingTop = UDim.new(0, 10)
    pagePad.PaddingLeft = UDim.new(0, 10)
    pagePad.PaddingRight = UDim.new(0, 10)
    pagePad.PaddingBottom = UDim.new(0, 10)

    tabButtons[tName] = tBtn
    tabPages[tName] = page

    tBtn.MouseButton1Click:Connect(function() SwitchTab(tName) end)
end

-- ── COMPONENT BUILDERS — Linoria Style ──────────────────────

-- Per-page layout order counter — ensures every element stacks in insertion order
_pageOrder = {}
function NextOrder(page)
    _pageOrder[page] = (_pageOrder[page] or 0) + 1
    return _pageOrder[page]
end

-- Section header: full-width label row with left accent bar
function MakeSection(page, title)
    local sec = Instance.new("Frame", page)
    sec.Size = UDim2.new(1, 0, 0, 28)
    sec.BackgroundColor3 = C.bgDark
    sec.BorderSizePixel = 0
    sec.ZIndex = 155
    sec.LayoutOrder = NextOrder(page)
    Corner(sec, 6)

    -- Left colour accent
    local accentBar = Instance.new("Frame", sec)
    accentBar.Size = UDim2.new(0, 3, 0.65, 0)
    accentBar.AnchorPoint = Vector2.new(0, 0.5)
    accentBar.Position = UDim2.new(0, 0, 0.5, 0)
    accentBar.BackgroundColor3 = C.gold
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 156
    Corner(accentBar, 2)
    RegisterThemeFrame(accentBar)

    local lbl = Instance.new("TextLabel", sec)
    lbl.Size = UDim2.new(1, -18, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = title
    lbl.TextColor3 = C.gold
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 157
    RegisterThemeText(lbl)
    RegisterFont(lbl)
    return sec
end

-- MakeGroup: Linoria-style collapsible group with checkbox header
groupOrder = 0
function MakeGroup(page, title, onEnable, onDisable)
    groupOrder = groupOrder + 1
    local enabled = false

    -- Header button
    local header = Instance.new("TextButton", page)
    header.Name = "Group_"..title
    header.Size = UDim2.new(1, 0, 0, 34)
    header.BackgroundColor3 = C.bgCard
    header.BorderSizePixel = 0
    header.ClipsDescendants = false
    header.AutoButtonColor = false
    header.Text = ""
    header.LayoutOrder = NextOrder(page)
    Corner(header, 6)
    local _hStroke = Instance.new("UIStroke", header)
    _hStroke.Color = C.outline; _hStroke.Thickness = 1

    -- Checkbox (Linoria square check)
    local chk = Instance.new("Frame", header)
    chk.Size = UDim2.new(0, 16, 0, 16)
    chk.AnchorPoint = Vector2.new(0, 0.5)
    chk.Position = UDim2.new(0, 10, 0.5, 0)
    chk.BackgroundColor3 = C.toggleOff
    chk.BorderSizePixel = 0
    chk.ZIndex = 154
    Corner(chk, 3)
    local _chkStroke = Instance.new("UIStroke", chk)
    _chkStroke.Color = C.outline; _chkStroke.Thickness = 1

    local chkMark = Instance.new("TextLabel", chk)
    chkMark.Size = UDim2.new(1, 0, 1, 0)
    chkMark.BackgroundTransparency = 1
    chkMark.Text = "✓"
    chkMark.TextColor3 = Color3.new(1,1,1)
    chkMark.Font = Enum.Font.GothamBold
    chkMark.TextSize = 11
    chkMark.ZIndex = 155
    chkMark.Visible = false

    local hLbl = Instance.new("TextLabel", header)
    hLbl.Size = UDim2.new(1, -70, 1, 0)
    hLbl.Position = UDim2.new(0, 34, 0, 0)
    hLbl.BackgroundTransparency = 1
    hLbl.Text = title
    hLbl.TextColor3 = C.white
    hLbl.Font = Enum.Font.GothamBold
    hLbl.TextSize = 12
    hLbl.TextXAlignment = Enum.TextXAlignment.Left
    hLbl.ZIndex = 153
    RegisterFont(hLbl)

    local arrow = Instance.new("TextLabel", header)
    arrow.Size = UDim2.new(0, 20, 1, 0)
    arrow.AnchorPoint = Vector2.new(1, 0.5)
    arrow.Position = UDim2.new(1, -10, 0.5, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = "›"
    arrow.TextColor3 = C.grey
    arrow.Font = Enum.Font.GothamBold
    arrow.TextSize = 16
    arrow.ZIndex = 153

    -- Body container
    local body = Instance.new("Frame", page)
    body.Name = "GroupBody_"..title
    body.Size = UDim2.new(1, 0, 0, 0)
    body.AutomaticSize = Enum.AutomaticSize.None
    body.BackgroundTransparency = 1
    body.BorderSizePixel = 0
    body.ClipsDescendants = true
    body.Visible = true
    body.LayoutOrder = NextOrder(page)

    local bodyLayout = Instance.new("UIListLayout", body)
    bodyLayout.FillDirection = Enum.FillDirection.Vertical
    bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
    bodyLayout.Padding = UDim.new(0, 3)

    local function SetExpanded(open)
        arrow.Text = open and "⌄" or "›"
        arrow.TextColor3 = open and C.gold or C.grey
        if open then
            body.ClipsDescendants = false
            local childCount = 0
            for _, c in ipairs(body:GetChildren()) do
                if c:IsA("GuiObject") and c.Name ~= "UIListLayout" and c.Name ~= "UIPadding" then
                    childCount = childCount + 1
                end
            end
            local estHeight = math.max(childCount * 36, 36)
            body.Size = UDim2.new(1, 0, 0, estHeight)
            task.delay(0.05, function()
                local h = bodyLayout.AbsoluteContentSize.Y
                if h > 10 then body.Size = UDim2.new(1, 0, 0, h) end
            end)
        else
            body.ClipsDescendants = true
            body.Size = UDim2.new(1, 0, 0, 0)
        end
    end

    local function SetEnabled(on)
        enabled = on
        chk.BackgroundColor3 = on and C.gold or C.toggleOff
        _chkStroke.Color = on and C.gold or C.outline
        chkMark.Visible = on
        RegisterThemeFrame(chk)
        if on then
            SetExpanded(true)
            if onEnable then pcall(onEnable) end
        else
            SetExpanded(false)
            if onDisable then pcall(onDisable) end
        end
    end

    header.MouseEnter:Connect(function() header.BackgroundColor3 = C.bgCardHov end)
    header.MouseLeave:Connect(function() header.BackgroundColor3 = C.bgCard end)
    header.MouseButton1Click:Connect(function() SetEnabled(not enabled) end)

    return body
end

-- Toggle row — Linoria style
-- Registry of onChange callbacks keyed by setting name — used by config load
_settingCallbacks = {}

function MakeToggle(page, label, setting, onChange)
    if onChange then _settingCallbacks[setting] = onChange end

    local row = Instance.new("Frame", page)
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundColor3 = C.bgCard
    row.BorderSizePixel = 0
    row.ZIndex = 155
    row.LayoutOrder = NextOrder(page)
    Corner(row, 6)
    local _rowStroke = Instance.new("UIStroke", row)
    _rowStroke.Color = C.outline; _rowStroke.Thickness = 1

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.white
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 157
    RegisterFont(lbl)

    -- Linoria square checkbox (right side)
    local chkBg = Instance.new("Frame", row)
    chkBg.Size = UDim2.new(0, 18, 0, 18)
    chkBg.AnchorPoint = Vector2.new(1, 0.5)
    chkBg.Position = UDim2.new(1, -10, 0.5, 0)
    chkBg.BackgroundColor3 = S[setting] and C.gold or C.toggleOff
    chkBg.BorderSizePixel = 0
    chkBg.ZIndex = 157
    Corner(chkBg, 4)
    local _chkStroke = Instance.new("UIStroke", chkBg)
    _chkStroke.Color = S[setting] and C.gold or C.outline
    _chkStroke.Thickness = 1

    local chkMark = Instance.new("TextLabel", chkBg)
    chkMark.Size = UDim2.new(1,0,1,0)
    chkMark.BackgroundTransparency = 1
    chkMark.Text = "✓"
    chkMark.TextColor3 = Color3.new(1,1,1)
    chkMark.Font = Enum.Font.GothamBold
    chkMark.TextSize = 12
    chkMark.ZIndex = 158
    chkMark.Visible = S[setting] == true

    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1,0,1,0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 160

    btn.MouseEnter:Connect(function() row.BackgroundColor3 = C.bgCardHov end)
    btn.MouseLeave:Connect(function() row.BackgroundColor3 = C.bgCard end)

    btn.MouseButton1Click:Connect(function()
        S[setting] = not S[setting]
        local on = S[setting]
        chkBg.BackgroundColor3 = on and C.gold or C.toggleOff
        _chkStroke.Color = on and C.gold or C.outline
        chkMark.Visible = on
        if onChange then onChange(on) end
    end)
    return row
end

-- Global slider drag state (shared across all sliders — fixes connection leak)
_sliderActive = nil  -- holds { updateFn } when dragging

UserInputService.InputChanged:Connect(function(inp)
    if not _sliderActive then return end
    if inp.UserInputType == Enum.UserInputType.MouseMovement
    or inp.UserInputType == Enum.UserInputType.Touch then
        _sliderActive.update(inp.Position.X)
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1
    or inp.UserInputType == Enum.UserInputType.Touch then
        _sliderActive = nil
    end
end)

-- Slider row — Linoria style
function MakeSlider(page, label, setting, min, max, step, onChange)
    step = step or 1
    local row = Instance.new("Frame", page)
    row.Size = UDim2.new(1, 0, 0, 58)
    row.BackgroundColor3 = C.bgCard
    row.BorderSizePixel = 0
    row.ZIndex = 155
    row.LayoutOrder = NextOrder(page)
    Corner(row, 6)
    local _rowStroke = Instance.new("UIStroke", row)
    _rowStroke.Color = C.outline; _rowStroke.Thickness = 1

    -- Top row: label + value badge
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -70, 0, 20)
    lbl.Position = UDim2.new(0, 10, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.white
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 157
    RegisterFont(lbl)

    -- Value badge (Linoria uses a small dark pill on the right)
    local valBadge = Instance.new("Frame", row)
    valBadge.Size = UDim2.new(0, 52, 0, 20)
    valBadge.AnchorPoint = Vector2.new(1, 0)
    valBadge.Position = UDim2.new(1, -8, 0, 5)
    valBadge.BackgroundColor3 = C.bgDark
    valBadge.BorderSizePixel = 0
    valBadge.ZIndex = 157
    Corner(valBadge, 4)
    local _vbStroke = Instance.new("UIStroke", valBadge)
    _vbStroke.Color = C.outline; _vbStroke.Thickness = 1

    local valLbl = Instance.new("TextLabel", valBadge)
    valLbl.Size = UDim2.new(1, 0, 1, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(S[setting])
    valLbl.TextColor3 = C.gold
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.ZIndex = 158
    RegisterThemeText(valLbl)

    -- Track — taller for easier dragging
    local trackBg = Instance.new("Frame", row)
    trackBg.Size = UDim2.new(1, -20, 0, 10)
    trackBg.Position = UDim2.new(0, 10, 0, 36)
    trackBg.BackgroundColor3 = C.bgDark
    trackBg.BorderSizePixel = 0
    trackBg.ZIndex = 157
    Corner(trackBg, 5)
    local _tkStroke = Instance.new("UIStroke", trackBg)
    _tkStroke.Color = C.outline; _tkStroke.Thickness = 1

    local initRatio = math.clamp((S[setting] - min) / (max - min), 0, 1)

    local fill = Instance.new("Frame", trackBg)
    fill.Size = UDim2.new(initRatio, 0, 1, 0)
    fill.BackgroundColor3 = C.gold
    fill.BorderSizePixel = 0
    fill.ZIndex = 158
    Corner(fill, 5)
    RegisterThemeFrame(fill)

    -- Bigger handle for easier grabbing
    local handle = Instance.new("Frame", trackBg)
    handle.Size = UDim2.new(0, 20, 0, 20)
    handle.AnchorPoint = Vector2.new(0.5, 0.5)
    handle.Position = UDim2.new(initRatio, 0, 0.5, 0)
    handle.BackgroundColor3 = Color3.new(1, 1, 1)
    handle.BorderSizePixel = 0
    handle.ZIndex = 160
    Corner(handle, 10)
    local _hStroke = Instance.new("UIStroke", handle)
    _hStroke.Color = C.gold; _hStroke.Thickness = 1.5
    RegisterThemeStroke(_hStroke)

    -- Large touch hit area
    local hitArea = Instance.new("TextButton", row)
    hitArea.Size = UDim2.new(1, -10, 0, 32)
    hitArea.Position = UDim2.new(0, 5, 0, 26)
    hitArea.BackgroundTransparency = 1
    hitArea.Text = ""
    hitArea.ZIndex = 162
    hitArea.BorderSizePixel = 0

    local function UpdateSlider(absX)
        local tw = trackBg.AbsoluteSize.X
        if tw <= 0 then return end
        local tr = trackBg.AbsolutePosition.X
        local r = math.clamp((absX - tr) / tw, 0, 1)
        local rawVal = min + r * (max - min)
        local steppedVal = math.floor(rawVal / step + 0.5) * step
        steppedVal = math.clamp(steppedVal, min, max)
        S[setting] = steppedVal
        local trueR = (steppedVal - min) / (max - min)
        fill.Size = UDim2.new(trueR, 0, 1, 0)
        handle.Position = UDim2.new(trueR, 0, 0.5, 0)
        valLbl.Text = tostring(steppedVal)
        if onChange then onChange(steppedVal) end
    end

    hitArea.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            _sliderActive = { update = UpdateSlider }
            UpdateSlider(inp.Position.X)
        end
    end)
    trackBg.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            _sliderActive = { update = UpdateSlider }
            UpdateSlider(inp.Position.X)
        end
    end)

    row.MouseEnter:Connect(function() row.BackgroundColor3 = C.bgCardHov end)
    row.MouseLeave:Connect(function() row.BackgroundColor3 = C.bgCard end)

    return row
end

-- Dropdown — Linoria style
function MakeDropdown(page, label, options, currentIndex, onChange)
    local row = Instance.new("Frame", page)
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = C.bgCard
    row.BorderSizePixel = 0
    row.ZIndex = 155
    row.ClipsDescendants = false
    row.LayoutOrder = NextOrder(page)
    Corner(row, 6)
    local _rowStroke = Instance.new("UIStroke", row)
    _rowStroke.Color = C.outline; _rowStroke.Thickness = 1

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1,-12,0,20)
    lbl.Position = UDim2.new(0,10,0,4)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C.grey
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 157

    local selBtn = Instance.new("TextButton", row)
    selBtn.Size = UDim2.new(1,-20,0,24)
    selBtn.Position = UDim2.new(0,10,0,24)
    selBtn.BackgroundColor3 = C.bgDark
    selBtn.BorderSizePixel = 0
    selBtn.Text = options[currentIndex] or "Select..."
    selBtn.TextColor3 = C.white
    selBtn.Font = Enum.Font.Gotham
    selBtn.TextSize = 12
    selBtn.TextXAlignment = Enum.TextXAlignment.Left
    selBtn.AutoButtonColor = false
    selBtn.ZIndex = 158
    Corner(selBtn, 5)
    local _selStroke = Instance.new("UIStroke", selBtn)
    _selStroke.Color = C.outline; _selStroke.Thickness = 1
    local selPad = Instance.new("UIPadding", selBtn)
    selPad.PaddingLeft = UDim.new(0,8)

    local arrow = Instance.new("TextLabel", selBtn)
    arrow.Size = UDim2.new(0,20,1,0)
    arrow.AnchorPoint = Vector2.new(1,0)
    arrow.Position = UDim2.new(1,0,0,0)
    arrow.BackgroundTransparency = 1
    arrow.Text = "⌄"
    arrow.TextColor3 = C.gold
    arrow.Font = Enum.Font.GothamBold
    arrow.TextSize = 14
    arrow.ZIndex = 159
    RegisterThemeText(arrow)

    local ddOpen = false
    local ddFrame = nil

    selBtn.MouseEnter:Connect(function() _selStroke.Color = C.gold end)
    selBtn.MouseLeave:Connect(function() _selStroke.Color = C.outline end)

    selBtn.MouseButton1Click:Connect(function()
        if ddFrame then ddFrame:Destroy(); ddFrame=nil; ddOpen=false; return end
        ddOpen = true
        ddFrame = Instance.new("Frame", row)
        ddFrame.Size = UDim2.new(1,-20,0,#options*28+8)
        ddFrame.Position = UDim2.new(0,10,1,4)
        ddFrame.BackgroundColor3 = C.bgCard
        ddFrame.BorderSizePixel = 0
        ddFrame.ZIndex = 220
        Corner(ddFrame, 6)
        local _ddStroke = Instance.new("UIStroke", ddFrame)
        _ddStroke.Color = C.outline; _ddStroke.Thickness = 1
        Shadow(ddFrame)

        local ddList = Instance.new("UIListLayout", ddFrame)
        ddList.SortOrder = Enum.SortOrder.LayoutOrder
        local ddPad = Instance.new("UIPadding", ddFrame)
        ddPad.PaddingTop = UDim.new(0,4); ddPad.PaddingBottom = UDim.new(0,4)

        for idx, opt in ipairs(options) do
            local optBtn = Instance.new("TextButton", ddFrame)
            optBtn.Size = UDim2.new(1,0,0,28)
            optBtn.BackgroundTransparency = 1
            optBtn.BorderSizePixel = 0
            optBtn.Text = opt
            optBtn.TextColor3 = idx == currentIndex and C.gold or C.white
            optBtn.Font = Enum.Font.Gotham
            optBtn.TextSize = 12
            optBtn.TextXAlignment = Enum.TextXAlignment.Left
            optBtn.AutoButtonColor = false
            optBtn.ZIndex = 221
            Corner(optBtn, 5)
            local pad = Instance.new("UIPadding", optBtn)
            pad.PaddingLeft = UDim.new(0,10)
            optBtn.MouseEnter:Connect(function()
                optBtn.BackgroundTransparency = 0
                optBtn.BackgroundColor3 = C.bgCardHov
            end)
            optBtn.MouseLeave:Connect(function()
                optBtn.BackgroundTransparency = 1
            end)
            local capturedIdx = idx
            optBtn.MouseButton1Click:Connect(function()
                currentIndex = capturedIdx
                selBtn.Text = opt
                if onChange then onChange(capturedIdx) end
                if ddFrame then ddFrame:Destroy(); ddFrame=nil; ddOpen=false end
            end)
        end
    end)
    return row
end

-- ── PAGE: COMBAT ─────────────────────────────────────────────
;(function()
local combatPage = tabPages["Combat"]
MakeSection(combatPage, "Fire Rate")
MakeToggle(combatPage, "Fire Rate Boost", "FireRateEnabled", function(v)
    if v then StartFireRate() else StopFireRate() end
end)
MakeSlider(combatPage, "Fire Rate Speed (x0.01s)", "FireRateSpeed", 1, 50, 1, function(v)
    S.FireRateSpeed = v / 100
end)
MakeSection(combatPage, "Head Hitbox")
MakeToggle(combatPage, "Head Expand", "HeadExpandEnabled", function(v)
    ApplyHeadExpand(v)
end)
MakeSlider(combatPage, "Head Size", "HeadExpandSize", 1, 6, 1, function(v)
    if S.HeadExpandEnabled then ForceResizeHeads() end
end)
MakeToggle(combatPage, "Head Expand Debug (F9 console)", "HeadExpandDebug")
MakeSection(combatPage, "Recoil")
MakeToggle(combatPage, "No Recoil", "NoRecoilEnabled", function(v)
    if v then PatchCurrentTool(); StartNoRecoilHook()
    else StopNoRecoilHook() end
end)

MakeSection(combatPage, "Team")
MakeToggle(combatPage, "Team Check (skip teammates)", "TeamCheck")
end)() -- end Combat page

-- ── PAGE: VISUALS ─────────────────────────────────────────────
;(function()
local visPage = tabPages["Visuals"]

-- ESP Distance slider at the very top so it's visible immediately
MakeSection(visPage, "ESP Distance")
MakeSlider(visPage, "Max Distance (studs)", "PlayerEspDistance", 50, 1000, 50)

-- Player ESP toggles
MakeSection(visPage, "Player ESP")
MakeToggle(visPage, "Box ESP", "PlayerBoxEsp")
MakeToggle(visPage, "Box Fill", "BoxFillEnabled")
MakeToggle(visPage, "Name Tags", "NameTagsEnabled")
MakeToggle(visPage, "Distance", "ShowDistances")
MakeToggle(visPage, "Skeleton ESP", "SkeletonEnabled")
MakeToggle(visPage, "Health Bar", "HealthBarEnabled")
MakeToggle(visPage, "Health %", "HealthNumberEnabled")
MakeToggle(visPage, "Tracers", "TracerEnabled")
MakeToggle(visPage, "Tracers Visible Only", "TracerVisibleOnly")

MakeSection(visPage, "Chams")
MakeToggle(visPage, "Player Chams", "ChamsEnabled", function(v)
    if v then EnableAllChams() else DisableAllChams() end
end)
MakeToggle(visPage, "Rainbow Chams", "ChamsRainbow")
MakeToggle(visPage, "Local Chams (view model)", "LocalChamsEnabled")
MakeToggle(visPage, "Rainbow Local Chams", "LocalChamsRainbow")
MakeSlider(visPage, "Local Chams Transparency", "LocalChamsTransparency", 0, 9, 1, function(v)
    S.LocalChamsTransparency = v / 10
end)

MakeSection(visPage, "FOV Circle")
MakeToggle(visPage, "Show FOV Circle", "FovCircleVisible")
MakeSlider(visPage, "FOV Radius", "FovCircleRadius", 50, 400, 5, function(v)
    FovCircle.Size = UDim2.fromOffset(v*2, v*2)
end)
MakeToggle(visPage, "FOV Snap Line", "FovSnapEnabled")

MakeSection(visPage, "Minimap")
MakeToggle(visPage, "Minimap (top-right)", "MinimapEnabled", function(v)
    MinimapOuter.Visible = v
end)
MakeSlider(visPage, "Minimap Range (studs)", "MinimapSize", 50, 500, 25, function(v)
    -- MinimapSize reused as range: MM_RANGE reads S.MinimapSize in the loop
end)

MakeSection(visPage, "HUD")
MakeToggle(visPage, "Performance HUD (FPS/Ping)", "PerfHudEnabled", function(v)
    PerfFrame.Visible = v
end)
MakeToggle(visPage, "Watermark", "WatermarkEnabled", function(v)
    WMFrame.Visible = v
end)


MakeSection(visPage, "Bullet Tracers")
MakeToggle(visPage, "Bullet Tracers", "BulletTracerEnabled")
MakeToggle(visPage, "No Bullet Flash", "NoBulletFlash", function(v)
    -- Apply immediately to currently equipped tool
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then SetFlashEnabled(tool, not v) end
    end
end)

-- Material picker row — Linoria style (pill buttons)
do
    local matRow = Instance.new("Frame", visPage)
    matRow.Size = UDim2.new(1, 0, 0, 38)
    matRow.BackgroundColor3 = C.bgCard
    matRow.BorderSizePixel = 0
    matRow.ZIndex = 155
    matRow.LayoutOrder = NextOrder(visPage)
    Corner(matRow, 6)
    local _mrS = Instance.new("UIStroke", matRow)
    _mrS.Color = C.outline; _mrS.Thickness = 1

    local matLbl = Instance.new("TextLabel", matRow)
    matLbl.Size = UDim2.new(0, 68, 1, 0)
    matLbl.Position = UDim2.new(0, 10, 0, 0)
    matLbl.BackgroundTransparency = 1
    matLbl.Text = "Material"
    matLbl.TextColor3 = C.grey
    matLbl.Font = Enum.Font.Gotham
    matLbl.TextSize = 11
    matLbl.TextXAlignment = Enum.TextXAlignment.Left
    matLbl.ZIndex = 156

    local btnHolder = Instance.new("Frame", matRow)
    btnHolder.Size = UDim2.new(1, -80, 1, 0)
    btnHolder.Position = UDim2.new(0, 78, 0, 0)
    btnHolder.BackgroundTransparency = 1
    btnHolder.ZIndex = 156
    local btnList = Instance.new("UIListLayout", btnHolder)
    btnList.FillDirection = Enum.FillDirection.Horizontal
    btnList.Padding = UDim.new(0, 4)
    btnList.VerticalAlignment = Enum.VerticalAlignment.Center

    local TRACER_MATS = {"Neon","Line","Laser","Glass"}
    local selMatBtn = nil
    local selMatStroke = nil
    for _, mname in ipairs(TRACER_MATS) do
        local mb = Instance.new("TextButton", btnHolder)
        mb.Size = UDim2.new(0, 0, 0, 24)
        mb.AutomaticSize = Enum.AutomaticSize.X
        mb.BackgroundColor3 = C.bgDark
        mb.BorderSizePixel = 0
        mb.Text = mname
        mb.TextColor3 = mname == "Neon" and C.gold or C.grey
        mb.Font = Enum.Font.GothamBold
        mb.TextSize = 10
        mb.AutoButtonColor = false
        mb.ZIndex = 157
        Corner(mb, 5)
        local p = Instance.new("UIPadding", mb)
        p.PaddingLeft = UDim.new(0,7); p.PaddingRight = UDim.new(0,7)
        local mbS = Instance.new("UIStroke", mb)
        mbS.Color = mname == "Neon" and C.gold or C.outline
        mbS.Thickness = 1
        if mname == "Neon" then selMatBtn = mb; selMatStroke = mbS end
        local capName = mname
        mb.MouseButton1Click:Connect(function()
            S.BulletTracerMaterial = capName
            if selMatBtn then
                selMatBtn.TextColor3 = C.grey
                selMatStroke.Color = C.outline
            end
            mb.TextColor3 = C.gold; mbS.Color = C.gold
            selMatBtn = mb; selMatStroke = mbS
        end)
    end
end

-- Tracer colour picker row — Linoria style (colour circles with white ring on select)
do
    local colorRow = Instance.new("Frame", visPage)
    colorRow.Size = UDim2.new(1, 0, 0, 38)
    colorRow.BackgroundColor3 = C.bgCard
    colorRow.BorderSizePixel = 0
    colorRow.ZIndex = 155
    colorRow.LayoutOrder = NextOrder(visPage)
    Corner(colorRow, 6)
    local _crS = Instance.new("UIStroke", colorRow)
    _crS.Color = C.outline; _crS.Thickness = 1

    local colorLbl = Instance.new("TextLabel", colorRow)
    colorLbl.Size = UDim2.new(0, 50, 1, 0)
    colorLbl.Position = UDim2.new(0, 10, 0, 0)
    colorLbl.BackgroundTransparency = 1
    colorLbl.Text = "Color"
    colorLbl.TextColor3 = C.grey
    colorLbl.Font = Enum.Font.Gotham
    colorLbl.TextSize = 11
    colorLbl.TextXAlignment = Enum.TextXAlignment.Left
    colorLbl.ZIndex = 156

    local swHolder = Instance.new("Frame", colorRow)
    swHolder.Size = UDim2.new(1, -65, 1, 0)
    swHolder.Position = UDim2.new(0, 62, 0, 0)
    swHolder.BackgroundTransparency = 1
    swHolder.ZIndex = 156
    local swList = Instance.new("UIListLayout", swHolder)
    swList.FillDirection = Enum.FillDirection.Horizontal
    swList.Padding = UDim.new(0, 5)
    swList.VerticalAlignment = Enum.VerticalAlignment.Center

    local TRACER_COLORS = {
        {name="Yellow", c=Color3.fromRGB(255,220,40)},
        {name="Red",    c=Color3.fromRGB(255,75,75)},
        {name="Blue",   c=Color3.fromRGB(100,160,255)},
        {name="Green",  c=Color3.fromRGB(75,220,90)},
        {name="White",  c=Color3.fromRGB(220,220,230)},
        {name="Purple", c=Color3.fromRGB(150,90,255)},
        {name="Orange", c=Color3.fromRGB(255,140,40)},
        {name="Cyan",   c=Color3.fromRGB(40,210,220)},
    }
    local selSw = nil
    for _, col in ipairs(TRACER_COLORS) do
        local sw = Instance.new("TextButton", swHolder)
        sw.Size = UDim2.new(0, 20, 0, 20)
        sw.BackgroundColor3 = col.c
        sw.BorderSizePixel = 0; sw.Text = ""
        sw.AutoButtonColor = false; sw.ZIndex = 157
        Corner(sw, 10)
        local swS = Instance.new("UIStroke", sw)
        swS.Color = Color3.new(1,1,1); swS.Thickness = 0
        if col.name == "Yellow" then swS.Thickness = 2; selSw = swS end
        local cc = col.c
        sw.MouseButton1Click:Connect(function()
            S.BulletTracerColor = cc
            if selSw then selSw.Thickness = 0 end
            swS.Thickness = 2; selSw = swS
        end)
    end
end

MakeSlider(visPage, "Tracer Duration (x0.1s)", "BulletTracerDuration", 1, 30, 1, function(v)
    S.BulletTracerDuration = v / 10
end)
MakeSlider(visPage, "Tracer Thickness (x0.01)", "BulletTracerThickness", 2, 50, 1, function(v)
    S.BulletTracerThickness = v / 100
end)

-- CROSSHAIR ──────────────────────────────────────────────────
MakeSection(visPage, "Crosshair")
MakeToggle(visPage, "Crosshair Enabled", "CrosshairEnabled")
do
    local tmplRow = Instance.new("Frame", visPage)
    tmplRow.Size = UDim2.new(1, 0, 0, 38)
    tmplRow.BackgroundColor3 = C.bgCard; tmplRow.BorderSizePixel = 0
    tmplRow.ZIndex = 155; tmplRow.LayoutOrder = NextOrder(visPage)
    Corner(tmplRow, 6)
    local _trS = Instance.new("UIStroke", tmplRow); _trS.Color = C.outline; _trS.Thickness = 1
    local tmplLbl = Instance.new("TextLabel", tmplRow)
    tmplLbl.Size = UDim2.new(0,72,1,0); tmplLbl.Position = UDim2.new(0,10,0,0)
    tmplLbl.BackgroundTransparency = 1; tmplLbl.Text = "Template"
    tmplLbl.TextColor3 = C.grey; tmplLbl.Font = Enum.Font.Gotham
    tmplLbl.TextSize = 11; tmplLbl.TextXAlignment = Enum.TextXAlignment.Left; tmplLbl.ZIndex = 156
    local tmplHolder = Instance.new("Frame", tmplRow)
    tmplHolder.Size = UDim2.new(1,-80,1,0); tmplHolder.Position = UDim2.new(0,78,0,0)
    tmplHolder.BackgroundTransparency = 1; tmplHolder.ZIndex = 156
    local tmplList = Instance.new("UIListLayout", tmplHolder)
    tmplList.FillDirection = Enum.FillDirection.Horizontal
    tmplList.Padding = UDim.new(0,5); tmplList.VerticalAlignment = Enum.VerticalAlignment.Center
    local TMPL = {"·","+","╋","✕"}
    local selTB, selTS = nil, nil
    for idx, sym in ipairs(TMPL) do
        local tb = Instance.new("TextButton", tmplHolder)
        tb.Size = UDim2.fromOffset(32,28); tb.BackgroundColor3 = C.bgDark
        tb.BorderSizePixel = 0; tb.Text = sym
        tb.TextColor3 = (idx==S.CrosshairTemplate) and C.gold or C.grey
        tb.Font = Enum.Font.GothamBold; tb.TextSize = 14
        tb.AutoButtonColor = false; tb.ZIndex = 157; Corner(tb,5)
        local tbS = Instance.new("UIStroke", tb)
        tbS.Color = (idx==S.CrosshairTemplate) and C.gold or C.outline; tbS.Thickness = 1
        if idx == S.CrosshairTemplate then selTB = tb; selTS = tbS end
        local ci = idx
        tb.MouseButton1Click:Connect(function()
            S.CrosshairTemplate = ci
            if selTB then selTB.TextColor3=C.grey; selTS.Color=C.outline end
            tb.TextColor3=C.gold; tbS.Color=C.gold; selTB=tb; selTS=tbS
        end)
    end
end
MakeSlider(visPage, "Gap",       "CrosshairGap",       0, 30, 1)
MakeSlider(visPage, "Length",    "CrosshairLength",     2, 40, 1)
MakeSlider(visPage, "Thickness", "CrosshairThickness",  1,  8, 1)
MakeToggle(visPage, "Spin",      "CrosshairSpin")
MakeSlider(visPage, "Spin Speed","CrosshairSpinSpeed",  1, 20, 1)

-- VIEWMODEL ───────────────────────────────────────────────────
MakeSection(visPage, "Viewmodel (Gun Position)")
MakeToggle(visPage, "Viewmodel Offset", "ViewmodelEnabled", function(v)
    if v then StartViewmodelOffset() else StopViewmodelOffset() end
end)
MakeSlider(visPage, "X (left/right)",   "ViewmodelX",     -50, 50, 1)
MakeSlider(visPage, "Y (up/down)",      "ViewmodelY",     -50, 50, 1)
MakeSlider(visPage, "Z (forward/back)", "ViewmodelZ",     -50, 50, 1)
MakeSlider(visPage, "Pitch",            "ViewmodelPitch", -180,180, 1)
MakeSlider(visPage, "Yaw",              "ViewmodelYaw",   -180,180, 1)
MakeSlider(visPage, "Roll",             "ViewmodelRoll",  -180,180, 1)
end)() -- end Visuals page

-- ── PAGE: WORLD ───────────────────────────────────────────────
;(function()
local worldPage = tabPages["World"]
MakeSection(worldPage, "Lighting")
MakeToggle(worldPage, "Bright Mode (fullbright)", "BrightMode", function(v)
    ApplyBright(v)
end)
MakeSlider(worldPage, "World FOV", "WorldFOV", 40, 120, 1, function(v)
    local cam = GetCamera()
    if cam then cam.FieldOfView = v end
end)
-- FOV lock: throttled heartbeat at ~6Hz restores our FOV after scope release
-- or any game reset. Running at 6Hz means it doesn't fight the scope animation
-- frame-by-frame but still catches the restore within ~160ms of releasing scope.
local _fovTick = 0
RunService.Heartbeat:Connect(function(dt)
    if S.WorldFOV == 70 then return end
    _fovTick = _fovTick + dt
    if _fovTick < 0.16 then return end
    _fovTick = 0
    local cam = GetCamera()
    if cam and math.abs(cam.FieldOfView - S.WorldFOV) > 0.5 then
        pcall(function() cam.FieldOfView = S.WorldFOV end)
    end
end)
MakeSection(worldPage, "Movement")
MakeToggle(worldPage, "Velocity Hop", "VelHopEnabled", function(v)
    if v then StartVelHop() else StopVelHop() end
end)
MakeSlider(worldPage, "Vel Hop Multiplier (×0.1)", "VelHopMultiplier", 10, 50, 1, function(v)
    S.VelHopMultiplier = v / 10
end)
MakeSection(worldPage, "Speed Boost")
MakeToggle(worldPage, "Speed Boost Button", "SpeedBoostEnabled", function(v)
    SpeedBoostBtn.Visible = v
    if not v then _sbCleanup() end
end)
MakeSlider(worldPage, "Boost Speed", "SpeedBoostAmount", 20, 100, 5)
MakeToggle(worldPage, "Lock Button Position", "SpeedBoostLocked", function(v)
    _sbLocked = v
end)
MakeSection(worldPage, "Water")
MakeToggle(worldPage, "Water Speed (swim fast)", "WaterSpeedEnabled", function(v)
    if v then StartWaterSpeed() else StopWaterSpeed() end
end)
MakeSlider(worldPage, "Water Speed Amount", "WaterSpeedAmount", 20, 200, 5)
MakeToggle(worldPage, "No Stop — Shoot in Water & Air", "NoStopEnabled", function(v)
    if v then StartNoStop() else StopNoStop() end
end)
MakeSection(worldPage, "Graphics")
MakeToggle(worldPage, "Remove Grass / Foliage", "RemoveGrassEnabled", function(v)
    RemoveGrass(v)
end)
MakeToggle(worldPage, "Potato Graphics", "PotatoGraphicsEnabled", function(v)
    ApplyPotato(v)
end)
end)() -- end World page

-- ── PAGE: MISC ────────────────────────────────────────────────

;(function()
local miscPage = tabPages["Misc"]
MakeSection(miscPage, "Theme")
-- Theme color swatches — Linoria style: labelled pill buttons
do
    local swatchRow = Instance.new("ScrollingFrame", miscPage)
    swatchRow.Size = UDim2.new(1, 0, 0, 48)
    swatchRow.CanvasSize = UDim2.new(0,0,0,0)
    swatchRow.AutomaticCanvasSize = Enum.AutomaticSize.X
    swatchRow.ScrollBarThickness = 2
    swatchRow.ScrollBarImageColor3 = C.gold
    swatchRow.ScrollingDirection = Enum.ScrollingDirection.X
    swatchRow.BackgroundColor3 = C.bgCard
    swatchRow.BorderSizePixel = 0
    swatchRow.ZIndex = 155
    swatchRow.LayoutOrder = NextOrder(miscPage)
    Corner(swatchRow, 6)
    local _swStroke = Instance.new("UIStroke", swatchRow)
    _swStroke.Color = C.outline; _swStroke.Thickness = 1

    local swatchList = Instance.new("UIListLayout", swatchRow)
    swatchList.FillDirection = Enum.FillDirection.Horizontal
    swatchList.SortOrder = Enum.SortOrder.LayoutOrder
    swatchList.Padding = UDim.new(0, 6)
    swatchList.VerticalAlignment = Enum.VerticalAlignment.Center
    local swPad = Instance.new("UIPadding", swatchRow)
    swPad.PaddingLeft = UDim.new(0,8); swPad.PaddingRight = UDim.new(0,8)
    swPad.PaddingTop = UDim.new(0,8); swPad.PaddingBottom = UDim.new(0,8)

    local selectedSwatch = nil

    for i, preset in ipairs(THEME_PRESETS) do
        local sw = Instance.new("TextButton", swatchRow)
        sw.Size = UDim2.new(0, 0, 0, 28)
        sw.AutomaticSize = Enum.AutomaticSize.X
        sw.BackgroundColor3 = C.bgDark
        sw.BorderSizePixel = 0
        sw.Text = preset.name
        sw.TextColor3 = preset.color
        sw.Font = Enum.Font.GothamBold
        sw.TextSize = 11
        sw.AutoButtonColor = false
        sw.ZIndex = 157
        sw.LayoutOrder = i
        Corner(sw, 5)
        local swPad2 = Instance.new("UIPadding", sw)
        swPad2.PaddingLeft = UDim.new(0,10); swPad2.PaddingRight = UDim.new(0,10)

        local swStroke = Instance.new("UIStroke", sw)
        swStroke.Color = preset.color
        swStroke.Thickness = 1
        swStroke.Transparency = 0.5

        -- Mark Blue as default selected
        if i == 1 then
            swStroke.Transparency = 0
            swStroke.Thickness = 1.5
            selectedSwatch = swStroke
        end

        local capturedPreset = preset
        local capturedStroke = swStroke
        sw.MouseButton1Click:Connect(function()
            if selectedSwatch then
                selectedSwatch.Thickness = 1
                selectedSwatch.Transparency = 0.5
            end
            capturedStroke.Thickness = 1.5
            capturedStroke.Transparency = 0
            selectedSwatch = capturedStroke
            ApplyTheme(capturedPreset.color)
        end)
    end
end
MakeToggle(miscPage, "Rainbow Theme", "RainbowEffect")

MakeSection(miscPage, "Font Style")
do
    local fontRow = Instance.new("ScrollingFrame", miscPage)
    fontRow.Size = UDim2.new(1, 0, 0, 44)
    fontRow.CanvasSize = UDim2.new(0, 0, 0, 0)
    fontRow.AutomaticCanvasSize = Enum.AutomaticSize.X
    fontRow.ScrollBarThickness = 2
    fontRow.ScrollBarImageColor3 = C.gold
    fontRow.ScrollingDirection = Enum.ScrollingDirection.X
    fontRow.BackgroundColor3 = C.bgCard
    fontRow.BorderSizePixel = 0
    fontRow.ZIndex = 155
    fontRow.LayoutOrder = NextOrder(miscPage)
    Corner(fontRow, 6)
    local _fStroke = Instance.new("UIStroke", fontRow)
    _fStroke.Color = C.outline; _fStroke.Thickness = 1

    local fontList = Instance.new("UIListLayout", fontRow)
    fontList.FillDirection = Enum.FillDirection.Horizontal
    fontList.SortOrder = Enum.SortOrder.LayoutOrder
    fontList.Padding = UDim.new(0, 5)
    fontList.VerticalAlignment = Enum.VerticalAlignment.Center
    local fontPad = Instance.new("UIPadding", fontRow)
    fontPad.PaddingLeft = UDim.new(0, 7)
    fontPad.PaddingRight = UDim.new(0, 7)
    fontPad.PaddingTop = UDim.new(0, 6)
    fontPad.PaddingBottom = UDim.new(0, 6)

    local selectedFontBtn = nil

    for i, preset in ipairs(FONT_PRESETS) do
        local fb = Instance.new("TextButton", fontRow)
        fb.Size = UDim2.new(0, 64, 0, 28)
        fb.BackgroundColor3 = C.bgDark
        fb.BorderSizePixel = 0
        fb.Text = preset.name
        fb.TextColor3 = C.grey
        fb.Font = preset.font
        fb.TextSize = 11
        fb.AutoButtonColor = false
        fb.ZIndex = 157
        fb.LayoutOrder = i
        Corner(fb, 5)
        local fbStroke = Instance.new("UIStroke", fb)
        fbStroke.Color = C.outline
        fbStroke.Thickness = 1

        if preset.font == Enum.Font.GothamBold then
            fbStroke.Color = C.gold
            fb.TextColor3 = C.gold
            selectedFontBtn = {btn=fb, stroke=fbStroke}
        end

        local capturedPreset = preset
        local capturedStroke = fbStroke
        local capturedBtn = fb
        fb.MouseButton1Click:Connect(function()
            if selectedFontBtn then
                selectedFontBtn.stroke.Color = C.outline
                selectedFontBtn.btn.TextColor3 = C.grey
            end
            capturedStroke.Color = C.gold
            capturedBtn.TextColor3 = C.gold
            selectedFontBtn = {btn=capturedBtn, stroke=capturedStroke}
            ApplyFont(capturedPreset.font)
        end)
    end
end

MakeSection(miscPage, "Kill Notification")
MakeToggle(miscPage, "Kill Notification Popup", "KillNotifEnabled")

MakeSection(miscPage, "Player Info Card")
MakeToggle(miscPage, "Player Info Card (aim at player)", "InvPanelEnabled")

MakeSection(miscPage, "Keybinds")
do
    local kbInfo = Instance.new("Frame", miscPage)
    kbInfo.Size = UDim2.new(1, 0, 0, 68)
    kbInfo.BackgroundColor3 = C.bgCard
    kbInfo.BorderSizePixel = 0
    kbInfo.ZIndex = 155
    kbInfo.LayoutOrder = NextOrder(miscPage)
    Corner(kbInfo, 6)
    local _kbStroke = Instance.new("UIStroke", kbInfo)
    _kbStroke.Color = C.outline; _kbStroke.Thickness = 1

    local kbLines = {
        {"[INSERT]", "Toggle GUI"},
        {"[TAB]",    "Toggle HUD + Watermark"},
        {"[DELETE]", "Destroy GUI"},
    }
    for i, pair in ipairs(kbLines) do
        local kbRow = Instance.new("Frame", kbInfo)
        kbRow.Size = UDim2.new(1,-16,0,20)
        kbRow.Position = UDim2.new(0,8,0, 4 + (i-1)*21)
        kbRow.BackgroundTransparency = 1
        kbRow.ZIndex = 156

        local kbKey = Instance.new("TextLabel", kbRow)
        kbKey.Size = UDim2.new(0,70,1,0)
        kbKey.BackgroundColor3 = C.bgDark
        kbKey.BorderSizePixel = 0
        kbKey.Text = pair[1]
        kbKey.TextColor3 = C.gold
        kbKey.Font = Enum.Font.GothamBold
        kbKey.TextSize = 10
        kbKey.ZIndex = 157
        Corner(kbKey, 4)
        RegisterThemeText(kbKey)

        local kbDesc = Instance.new("TextLabel", kbRow)
        kbDesc.Size = UDim2.new(1,-78,1,0)
        kbDesc.Position = UDim2.new(0,78,0,0)
        kbDesc.BackgroundTransparency = 1
        kbDesc.Text = pair[2]
        kbDesc.TextColor3 = C.grey
        kbDesc.Font = Enum.Font.Gotham
        kbDesc.TextSize = 11
        kbDesc.TextXAlignment = Enum.TextXAlignment.Left
        kbDesc.ZIndex = 157
    end
end

MakeSection(miscPage, "Credits")
do
    local credRow = Instance.new("Frame", miscPage)
    credRow.Size = UDim2.new(1, 0, 0, 44)
    credRow.BackgroundColor3 = C.bgCard
    credRow.BorderSizePixel = 0
    credRow.ZIndex = 155
    Corner(credRow, 6)
    local _crStroke = Instance.new("UIStroke", credRow)
    _crStroke.Color = C.outline; _crStroke.Thickness = 1

    -- Accent dot
    local crDot = Instance.new("Frame", credRow)
    crDot.Size = UDim2.new(0,6,0,6)
    crDot.Position = UDim2.new(0,10,0.5,-3)
    crDot.BackgroundColor3 = C.gold
    crDot.BorderSizePixel = 0
    crDot.ZIndex = 156
    Corner(crDot,3)
    RegisterThemeFrame(crDot)

    local credLbl = Instance.new("TextLabel", credRow)
    credLbl.Size = UDim2.new(1,-24,1,0)
    credLbl.Position = UDim2.new(0,22,0,0)
    credLbl.BackgroundTransparency = 1
    credLbl.Text = "Buter Hub  v0.0.8  |  Rost Alpha\nMade with love and butter 🧈"
    credLbl.TextColor3 = C.grey
    credLbl.Font = Enum.Font.Gotham
    credLbl.TextSize = 11
    credLbl.TextWrapped = true
    credLbl.TextXAlignment = Enum.TextXAlignment.Left
    credLbl.ZIndex = 156
end

-- CONFIG SYSTEM — Save / Load / Overwrite / Delete / List
MakeSection(miscPage, "Config")

-- Config name input row
local cfgInputRow = Instance.new("Frame", miscPage)
cfgInputRow.Size = UDim2.new(1, 0, 0, 38)
cfgInputRow.BackgroundColor3 = C.bgCard
cfgInputRow.BorderSizePixel = 0
cfgInputRow.ZIndex = 155
cfgInputRow.LayoutOrder = NextOrder(miscPage)
Corner(cfgInputRow, 6)
local _cfgRowStroke = Instance.new("UIStroke", cfgInputRow)
_cfgRowStroke.Color = C.outline; _cfgRowStroke.Thickness = 1

local cfgInputLbl = Instance.new("TextLabel", cfgInputRow)
cfgInputLbl.Size = UDim2.new(0, 52, 1, 0)
cfgInputLbl.Position = UDim2.new(0, 10, 0, 0)
cfgInputLbl.BackgroundTransparency = 1
cfgInputLbl.Text = "Name"
cfgInputLbl.TextColor3 = C.grey
cfgInputLbl.Font = Enum.Font.Gotham
cfgInputLbl.TextSize = 11
cfgInputLbl.TextXAlignment = Enum.TextXAlignment.Left
cfgInputLbl.ZIndex = 156

local cfgInput = Instance.new("TextBox", cfgInputRow)
cfgInput.Size = UDim2.new(1, -70, 0, 24)
cfgInput.Position = UDim2.new(0, 62, 0.5, -12)
cfgInput.BackgroundColor3 = C.bgDark
cfgInput.BorderSizePixel = 0
cfgInput.Text = (S.LastConfigName ~= "" and S.LastConfigName or "")
cfgInput.PlaceholderText = "config name..."
cfgInput.PlaceholderColor3 = C.grey
cfgInput.TextColor3 = C.white
cfgInput.Font = Enum.Font.Gotham
cfgInput.TextSize = 12
cfgInput.TextXAlignment = Enum.TextXAlignment.Left
cfgInput.ClearTextOnFocus = false
cfgInput.ZIndex = 156
Corner(cfgInput, 5)
local cfgInputPad = Instance.new("UIPadding", cfgInput)
cfgInputPad.PaddingLeft = UDim.new(0, 7)
local cfgInputStroke = Instance.new("UIStroke", cfgInput)
cfgInputStroke.Color = C.outline; cfgInputStroke.Thickness = 1
cfgInput.Focused:Connect(function() cfgInputStroke.Color = C.gold end)
cfgInput.FocusLost:Connect(function()
    cfgInputStroke.Color = C.outline
    local n = cfgInput.Text:match("^%s*(.-)%s*$")
    if n and n ~= "" then S.LastConfigName = n end
end)

-- Status label
local cfgStatus = Instance.new("TextLabel", miscPage)
cfgStatus.Size = UDim2.new(1, 0, 0, 18)
cfgStatus.BackgroundTransparency = 1
cfgStatus.Text = ""
cfgStatus.TextColor3 = C.grey
cfgStatus.Font = Enum.Font.Gotham
cfgStatus.TextSize = 11
cfgStatus.TextXAlignment = Enum.TextXAlignment.Center
cfgStatus.ZIndex = 155
cfgStatus.LayoutOrder = NextOrder(miscPage)

local function _cfgSetStatus(msg, col)
    cfgStatus.Text = msg
    cfgStatus.TextColor3 = col or C.grey
    task.delay(3, function() if cfgStatus.Text == msg then cfgStatus.Text = "" end end)
end

-- Button row: Save | Load | Overwrite | Delete
local cfgBtnRow = Instance.new("Frame", miscPage)
cfgBtnRow.Size = UDim2.new(1, 0, 0, 34)
cfgBtnRow.BackgroundTransparency = 1
cfgBtnRow.BorderSizePixel = 0
cfgBtnRow.ZIndex = 155
cfgBtnRow.LayoutOrder = NextOrder(miscPage)
local cfgBtnLayout = Instance.new("UIListLayout", cfgBtnRow)
cfgBtnLayout.FillDirection = Enum.FillDirection.Horizontal
cfgBtnLayout.SortOrder = Enum.SortOrder.LayoutOrder
cfgBtnLayout.Padding = UDim.new(0, 4)

local function MakeCfgBtn(label, order, accentCol, fn)
    local btn = Instance.new("TextButton", cfgBtnRow)
    btn.Size = UDim2.new(0.25, -4, 1, 0)
    btn.BackgroundColor3 = C.bgCard
    btn.BorderSizePixel = 0
    btn.Text = label
    btn.TextColor3 = accentCol or C.white
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.AutoButtonColor = false
    btn.LayoutOrder = order
    btn.ZIndex = 156
    Corner(btn, 6)
    local bs = Instance.new("UIStroke", btn)
    bs.Color = accentCol or C.outline; bs.Thickness = 1; bs.Transparency = 0.3
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = C.bgCardHov; bs.Transparency = 0 end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = C.bgCard; bs.Transparency = 0.3 end)
    btn.MouseButton1Click:Connect(fn)
    return btn
end

-- ── Config file helpers ────────────────────────────────────────
local CFG_FOLDER = "ButerHub_Configs"

local function _cfgEnsureFolder()
    pcall(function()
        if not isfolder(CFG_FOLDER) then makefolder(CFG_FOLDER) end
    end)
end

local function _cfgSerialize()
    local data = {}
    -- Save ALL boolean and number settings
    for k, v in pairs(S) do
        if type(v) == "boolean" or type(v) == "number" then
            data[k] = v
        end
    end
    -- Save config name
    if S.LastConfigName then data["LastConfigName"] = S.LastConfigName end
    -- Save Color3 values as RGB
    if type(S.ThemeColor) == "userdata" then
        data["ThemeColor_R"] = S.ThemeColor.R
        data["ThemeColor_G"] = S.ThemeColor.G
        data["ThemeColor_B"] = S.ThemeColor.B
    end
    if type(S.ChamsColor) == "userdata" then
        data["ChamsColor_R"] = S.ChamsColor.R
        data["ChamsColor_G"] = S.ChamsColor.G
        data["ChamsColor_B"] = S.ChamsColor.B
    end
    return game:GetService("HttpService"):JSONEncode(data)
end

local function _cfgDeserialize(json)
    local ok, data = pcall(function()
        return game:GetService("HttpService"):JSONDecode(json)
    end)
    if not ok or type(data) ~= "table" then return false end
    for k, v in pairs(data) do
        if k:find("_R$") or k:find("_G$") or k:find("_B$") then
            -- handled below
        elseif k == "LastConfigName" and type(v) == "string" then
            S.LastConfigName = v
        elseif S[k] ~= nil and (type(v) == "boolean" or type(v) == "number") then
            S[k] = v
        end
    end
    -- Restore colors
    if data["ThemeColor_R"] then
        pcall(function() ApplyTheme(Color3.new(data["ThemeColor_R"], data["ThemeColor_G"], data["ThemeColor_B"])) end)
    end
    if data["ChamsColor_R"] then
        S.ChamsColor = Color3.new(data["ChamsColor_R"], data["ChamsColor_G"], data["ChamsColor_B"])
    end
    -- Fire all onChange callbacks so UI toggles update
    task.defer(function()
        for setting, cb in pairs(_settingCallbacks) do
            pcall(function() cb(S[setting]) end)
        end
        -- Re-apply features that need explicit start/stop calls
        -- (these aren't covered by _settingCallbacks alone)
        pcall(function()
            if S.HeadExpandEnabled then ApplyHeadExpand(true)
            else ClearHeadExpand() end
        end)
        pcall(function()
            if S.ChamsEnabled then EnableAllChams()
            else DisableAllChams() end
        end)
        pcall(function()
            if S.BrightMode then ApplyBright(true)
            else ApplyBright(false) end
        end)
        pcall(function()
            if S.RemoveGrassEnabled then RemoveGrass(true)
            else RemoveGrass(false) end
        end)
        pcall(function()
            if S.PotatoGraphicsEnabled then ApplyPotato(true)
            else ApplyPotato(false) end
        end)
        pcall(function()
            if S.NoRecoilEnabled then StartNoRecoilHook()
            else StopNoRecoilHook() end
        end)
        pcall(function()
            if S.FireRateEnabled then StartFireRate()
            else StopFireRate() end
        end)
        pcall(function()
            if S.WaterSpeedEnabled then StartWaterSpeed()
            else StopWaterSpeed() end
        end)
        pcall(function()
            if S.NoStopEnabled then StartNoStop()
            else StopNoStop() end
        end)
        pcall(function()
            if S.VelHopEnabled then StartVelHop()
            else StopVelHop() end
        end)
        pcall(function()
            ApplyTheme(S.ThemeColor)
        end)
    end)
    return true
end

local function _cfgGetName()
    local name = cfgInput.Text:match("^%s*(.-)%s*$")
    if name == "" then return nil end
    name = name:gsub("[^%w%-%_]", "_")
    return name
end

-- SAVE button
MakeCfgBtn("Save", 1, C.green, function()
    local name = _cfgGetName()
    if not name then _cfgSetStatus("Enter a config name first!", C.red); return end
    local path = CFG_FOLDER .. "/" .. name .. ".json"
    pcall(function()
        _cfgEnsureFolder()
        if isfile(path) then
            _cfgSetStatus("Already exists — use Overwrite", C.red); return
        end
        writefile(path, _cfgSerialize())
        _cfgSetStatus("✅  Saved: " .. name, C.green)
    end)
end)

-- LOAD button
MakeCfgBtn("Load", 2, C.gold, function()
    local name = _cfgGetName()
    if not name then _cfgSetStatus("Enter a config name first!", C.red); return end
    local path = CFG_FOLDER .. "/" .. name .. ".json"
    pcall(function()
        _cfgEnsureFolder()
        if not isfile(path) then _cfgSetStatus("Not found: " .. name, C.red); return end
        local json = readfile(path)
        if _cfgDeserialize(json) then
            _cfgSetStatus("✅  Loaded: " .. name, C.green)
        else
            _cfgSetStatus("❌  Failed to parse config", C.red)
        end
    end)
end)

-- OVERWRITE button
MakeCfgBtn("Overwrite", 3, Color3.fromRGB(255, 180, 60), function()
    local name = _cfgGetName()
    if not name then _cfgSetStatus("Enter a config name first!", C.red); return end
    local path = CFG_FOLDER .. "/" .. name .. ".json"
    pcall(function()
        _cfgEnsureFolder()
        writefile(path, _cfgSerialize())
        _cfgSetStatus("✅  Overwritten: " .. name, C.green)
    end)
end)

-- DELETE button
MakeCfgBtn("Delete", 4, C.red, function()
    local name = _cfgGetName()
    if not name then _cfgSetStatus("Enter a config name first!", C.red); return end
    local path = CFG_FOLDER .. "/" .. name .. ".json"
    pcall(function()
        _cfgEnsureFolder()
        if not isfile(path) then _cfgSetStatus("Not found: " .. name, C.red); return end
        delfile(path)
        _cfgSetStatus("🗑  Deleted: " .. name, C.grey)
    end)
end)

-- Config list box
local cfgListOuter = Instance.new("Frame", miscPage)
cfgListOuter.Size = UDim2.new(1, 0, 0, 140)
cfgListOuter.BackgroundColor3 = C.bgDark
cfgListOuter.BorderSizePixel = 0
cfgListOuter.ZIndex = 155
cfgListOuter.LayoutOrder = NextOrder(miscPage)
Corner(cfgListOuter, 6)
local cfgListStroke = Instance.new("UIStroke", cfgListOuter)
cfgListStroke.Color = C.outline; cfgListStroke.Thickness = 1

local cfgListHeader = Instance.new("Frame", cfgListOuter)
cfgListHeader.Size = UDim2.new(1, 0, 0, 26)
cfgListHeader.BackgroundColor3 = C.bgCard
cfgListHeader.BorderSizePixel = 0
cfgListHeader.ZIndex = 156
Corner(cfgListHeader, 6)
local cfgListHeaderFix = Instance.new("Frame", cfgListHeader)
cfgListHeaderFix.Size = UDim2.new(1, 0, 0, 8)
cfgListHeaderFix.Position = UDim2.new(0, 0, 1, -8)
cfgListHeaderFix.BackgroundColor3 = C.bgCard
cfgListHeaderFix.BorderSizePixel = 0
cfgListHeaderFix.ZIndex = 156

local cfgListHeaderLbl = Instance.new("TextLabel", cfgListHeader)
cfgListHeaderLbl.Size = UDim2.new(1, -80, 1, 0)
cfgListHeaderLbl.Position = UDim2.new(0, 10, 0, 0)
cfgListHeaderLbl.BackgroundTransparency = 1
cfgListHeaderLbl.Text = "Saved Configs"
cfgListHeaderLbl.TextColor3 = C.grey
cfgListHeaderLbl.Font = Enum.Font.GothamBold
cfgListHeaderLbl.TextSize = 10
cfgListHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
cfgListHeaderLbl.ZIndex = 157

local cfgRefreshBtn = Instance.new("TextButton", cfgListHeader)
cfgRefreshBtn.Size = UDim2.new(0, 60, 0, 18)
cfgRefreshBtn.AnchorPoint = Vector2.new(1, 0.5)
cfgRefreshBtn.Position = UDim2.new(1, -6, 0.5, 0)
cfgRefreshBtn.BackgroundColor3 = C.bgDark
cfgRefreshBtn.BorderSizePixel = 0
cfgRefreshBtn.Text = "↻ Refresh"
cfgRefreshBtn.TextColor3 = C.gold
cfgRefreshBtn.Font = Enum.Font.GothamBold
cfgRefreshBtn.TextSize = 9
cfgRefreshBtn.AutoButtonColor = false
cfgRefreshBtn.ZIndex = 157
Corner(cfgRefreshBtn, 4)
local _crBtnStroke = Instance.new("UIStroke", cfgRefreshBtn)
_crBtnStroke.Color = C.outline; _crBtnStroke.Thickness = 1
RegisterThemeText(cfgRefreshBtn)
cfgRefreshBtn.MouseEnter:Connect(function() _crBtnStroke.Color = C.gold end)
cfgRefreshBtn.MouseLeave:Connect(function() _crBtnStroke.Color = C.outline end)

local cfgScroll = Instance.new("ScrollingFrame", cfgListOuter)
cfgScroll.Size = UDim2.new(1, -4, 1, -30)
cfgScroll.Position = UDim2.new(0, 2, 0, 28)
cfgScroll.BackgroundTransparency = 1
cfgScroll.BorderSizePixel = 0
cfgScroll.ScrollBarThickness = 3
cfgScroll.ScrollBarImageColor3 = C.gold
cfgScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
cfgScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
cfgScroll.ZIndex = 156

local cfgScrollLayout = Instance.new("UIListLayout", cfgScroll)
cfgScrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
cfgScrollLayout.Padding = UDim.new(0, 3)
local cfgScrollPad = Instance.new("UIPadding", cfgScroll)
cfgScrollPad.PaddingLeft = UDim.new(0, 6)
cfgScrollPad.PaddingRight = UDim.new(0, 6)
cfgScrollPad.PaddingTop = UDim.new(0, 4)

local function _cfgRefreshList()
    for _, child in ipairs(cfgScroll:GetChildren()) do
        if child:IsA("Frame") or child:IsA("TextLabel") then child:Destroy() end
    end
    local ok2, files = pcall(function()
        _cfgEnsureFolder()
        return listfiles(CFG_FOLDER)
    end)
    if not ok2 or not files or #files == 0 then
        local emptyLbl = Instance.new("TextLabel", cfgScroll)
        emptyLbl.Size = UDim2.new(1, 0, 0, 22)
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Text = "No configs saved yet"
        emptyLbl.TextColor3 = C.grey
        emptyLbl.Font = Enum.Font.Gotham
        emptyLbl.TextSize = 11
        emptyLbl.TextXAlignment = Enum.TextXAlignment.Center
        emptyLbl.ZIndex = 157
        return
    end
    for i, filepath in ipairs(files) do
        local fname = filepath:match("[^/\\]+$") or filepath
        fname = fname:gsub("%.json$", "")
        if fname == "" then continue end -- skip blank entries
        local row = Instance.new("Frame", cfgScroll)
        row.Size = UDim2.new(1, 0, 0, 28)
        row.BackgroundColor3 = C.bgCard
        row.BorderSizePixel = 0
        row.LayoutOrder = i
        row.ZIndex = 157
        Corner(row, 5)
        local _rowS = Instance.new("UIStroke", row)
        _rowS.Color = C.outline; _rowS.Thickness = 1

        local nameLbl = Instance.new("TextLabel", row)
        nameLbl.Size = UDim2.new(1, -110, 1, 0)
        nameLbl.Position = UDim2.new(0, 8, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = fname
        nameLbl.TextColor3 = C.white
        nameLbl.Font = Enum.Font.Gotham
        nameLbl.TextSize = 11
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.ZIndex = 158

        -- Load button
        local qLoad = Instance.new("TextButton", row)
        qLoad.Size = UDim2.new(0, 46, 0, 20)
        qLoad.AnchorPoint = Vector2.new(1, 0.5)
        qLoad.Position = UDim2.new(1, -5, 0.5, 0)
        qLoad.BackgroundColor3 = C.bgDark
        qLoad.BorderSizePixel = 0
        qLoad.Text = "Load"
        qLoad.TextColor3 = C.gold
        qLoad.Font = Enum.Font.GothamBold
        qLoad.TextSize = 9
        qLoad.AutoButtonColor = false
        qLoad.ZIndex = 158
        Corner(qLoad, 4)
        local _qlS = Instance.new("UIStroke", qLoad)
        _qlS.Color = C.outline; _qlS.Thickness = 1
        qLoad.MouseEnter:Connect(function() _qlS.Color = C.gold end)
        qLoad.MouseLeave:Connect(function() _qlS.Color = C.outline end)

        -- Delete button
        local qDel = Instance.new("TextButton", row)
        qDel.Size = UDim2.new(0, 46, 0, 20)
        qDel.AnchorPoint = Vector2.new(1, 0.5)
        qDel.Position = UDim2.new(1, -55, 0.5, 0)
        qDel.BackgroundColor3 = C.bgDark
        qDel.BorderSizePixel = 0
        qDel.Text = "Del"
        qDel.TextColor3 = C.red
        qDel.Font = Enum.Font.GothamBold
        qDel.TextSize = 9
        qDel.AutoButtonColor = false
        qDel.ZIndex = 158
        Corner(qDel, 4)
        local _qdS = Instance.new("UIStroke", qDel)
        _qdS.Color = C.outline; _qdS.Thickness = 1
        qDel.MouseEnter:Connect(function() _qdS.Color = C.red end)
        qDel.MouseLeave:Connect(function() _qdS.Color = C.outline end)

        local capFname = fname
        qLoad.MouseButton1Click:Connect(function()
            cfgInput.Text = capFname
            local path2 = CFG_FOLDER .. "/" .. capFname .. ".json"
            pcall(function()
                local json = readfile(path2)
                if _cfgDeserialize(json) then
                    _cfgSetStatus("✅  Loaded: " .. capFname, C.green)
                end
            end)
        end)
        qDel.MouseButton1Click:Connect(function()
            local path2 = CFG_FOLDER .. "/" .. capFname .. ".json"
            pcall(function()
                if isfile(path2) then
                    delfile(path2)
                    _cfgSetStatus("🗑  Deleted: " .. capFname, C.grey)
                    row:Destroy()
                end
            end)
        end)
    end
end

cfgRefreshBtn.MouseButton1Click:Connect(_cfgRefreshList)
task.delay(1, _cfgRefreshList)

end)() -- end Misc page

-- ── INITIALIZE FIRST TAB ─────────────────────────────────────
SwitchTab("Visuals")

end -- end FOV CIRCLE + MAIN GUI do block

-- PLAYER INFO CARD — Linoria Style (simple, clean)
do local old = CoreGui:FindFirstChild("BUTER_INVPANEL"); if old then old:Destroy() end end
InvPanel, InvHpFill, InvHpLbl, InvNameLbl, InvDistLbl, invWeaponRows, invNoWeaponLbl = nil, nil, nil, nil, nil, nil, nil
do
local InvGui = Instance.new("ScreenGui")
InvGui.Name        = "BUTER_INVPANEL"
InvGui.Parent      = CoreGui
InvGui.IgnoreGuiInset = true
InvGui.ResetOnSpawn   = false
InvGui.DisplayOrder   = 25

local CARD_W = 210
InvPanel = Instance.new("Frame", InvGui)
InvPanel.Name                  = "InvPanel"
InvPanel.Size                  = UDim2.new(0, CARD_W, 0, 10)
InvPanel.AutomaticSize         = Enum.AutomaticSize.Y
InvPanel.Position              = UDim2.new(0, 12, 0, 120)
InvPanel.BackgroundColor3      = Color3.fromRGB(25, 25, 35)
InvPanel.BackgroundTransparency = 0
InvPanel.BorderSizePixel       = 0
InvPanel.Visible               = false
InvPanel.ClipsDescendants      = false
Corner(InvPanel, 8)
local _invStroke = Instance.new("UIStroke", InvPanel)
_invStroke.Color       = Color3.fromRGB(55, 55, 75)
_invStroke.Thickness   = 1

local InvLayout = Instance.new("UIListLayout", InvPanel)
InvLayout.FillDirection  = Enum.FillDirection.Vertical
InvLayout.SortOrder      = Enum.SortOrder.LayoutOrder
InvLayout.Padding        = UDim.new(0, 0)

-- ── HEADER ──────────────────────────────────────────────────
local InvHeader = Instance.new("Frame", InvPanel)
InvHeader.Name            = "Header"
InvHeader.Size            = UDim2.new(1, 0, 0, 38)
InvHeader.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
InvHeader.BorderSizePixel = 0
InvHeader.LayoutOrder     = 1
Corner(InvHeader, 8)
-- Fix bottom corners
local _ihFix = Instance.new("Frame", InvHeader)
_ihFix.Size = UDim2.new(1,0,0,8)
_ihFix.Position = UDim2.new(0,0,1,-8)
_ihFix.BackgroundColor3 = Color3.fromRGB(20,20,30)
_ihFix.BorderSizePixel = 0

-- Accent dot
local _ihDot = Instance.new("Frame", InvHeader)
_ihDot.Size = UDim2.new(0,6,0,6)
_ihDot.Position = UDim2.new(0,10,0.5,-3)
_ihDot.BackgroundColor3 = C.gold
_ihDot.BorderSizePixel = 0
Corner(_ihDot, 3)
RegisterThemeFrame(_ihDot)

-- Player icon
local InvAvatarLbl = Instance.new("TextLabel", InvHeader)
InvAvatarLbl.Size = UDim2.new(0,20,0,20)
InvAvatarLbl.Position = UDim2.new(0,22,0.5,-10)
InvAvatarLbl.BackgroundTransparency = 1
InvAvatarLbl.Text = "👤"
InvAvatarLbl.TextSize = 14
InvAvatarLbl.Font = Enum.Font.GothamBold
InvAvatarLbl.ZIndex = 2
-- Dummy for compat
local InvAvatarBg = Instance.new("Frame", InvHeader)
InvAvatarBg.Size = UDim2.new(0,0,0,0); InvAvatarBg.BackgroundTransparency = 1
local InvAvatarImg = Instance.new("ImageLabel", InvAvatarBg)
InvAvatarImg.Size = UDim2.new(0,0,0,0); InvAvatarImg.BackgroundTransparency = 1; InvAvatarImg.Image = ""

-- Name label
InvNameLbl = Instance.new("TextLabel", InvHeader)
InvNameLbl.Size               = UDim2.new(1, -48, 0, 16)
InvNameLbl.Position           = UDim2.new(0, 46, 0, 6)
InvNameLbl.BackgroundTransparency = 1
InvNameLbl.Text               = "Player"
InvNameLbl.TextColor3         = Color3.fromRGB(220, 220, 230)
InvNameLbl.Font               = Enum.Font.GothamBold
InvNameLbl.TextSize           = 12
InvNameLbl.TextXAlignment     = Enum.TextXAlignment.Left
InvNameLbl.TextTruncate       = Enum.TextTruncate.AtEnd

-- Distance label
InvDistLbl = Instance.new("TextLabel", InvHeader)
InvDistLbl.Size               = UDim2.new(1, -48, 0, 12)
InvDistLbl.Position           = UDim2.new(0, 46, 0, 23)
InvDistLbl.BackgroundTransparency = 1
InvDistLbl.Text               = "0 m"
InvDistLbl.TextColor3         = Color3.fromRGB(100, 150, 255)
InvDistLbl.Font               = Enum.Font.Gotham
InvDistLbl.TextSize           = 10
InvDistLbl.TextXAlignment     = Enum.TextXAlignment.Left

-- ── HP BAR ─────────────────────────────────────────────────
local InvHpRow = Instance.new("Frame", InvPanel)
InvHpRow.Name = "HpRow"
InvHpRow.Size = UDim2.new(1, 0, 0, 20)
InvHpRow.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
InvHpRow.BorderSizePixel = 0
InvHpRow.LayoutOrder = 2

local InvHpLabel = Instance.new("TextLabel", InvHpRow)
InvHpLabel.Size = UDim2.new(0,18,1,0)
InvHpLabel.Position = UDim2.new(0,8,0,0)
InvHpLabel.BackgroundTransparency = 1
InvHpLabel.Text = "HP"
InvHpLabel.TextColor3 = Color3.fromRGB(75,220,110)
InvHpLabel.Font = Enum.Font.GothamBold
InvHpLabel.TextSize = 8
InvHpLabel.TextYAlignment = Enum.TextYAlignment.Center

local InvHpBg = Instance.new("Frame", InvHpRow)
InvHpBg.Size             = UDim2.new(1, -36, 0, 5)
InvHpBg.Position         = UDim2.new(0, 28, 0.5, -2)
InvHpBg.BackgroundColor3 = Color3.fromRGB(33, 33, 47)
InvHpBg.BorderSizePixel  = 0
Corner(InvHpBg, 3)

InvHpFill = Instance.new("Frame", InvHpBg)
InvHpFill.Size             = UDim2.new(1, 0, 1, 0)
InvHpFill.BackgroundColor3 = Color3.fromRGB(75, 220, 100)
InvHpFill.BorderSizePixel  = 0
Corner(InvHpFill, 3)

-- InvHpLbl stub for compat (not shown)
InvHpLbl = Instance.new("TextLabel", InvHpRow)
InvHpLbl.Size = UDim2.new(0,0,0,0)
InvHpLbl.BackgroundTransparency = 1
InvHpLbl.Text = ""
InvHpLbl.TextSize = 1
InvHpLbl.Visible = false

-- ── DIVIDER ──────────────────────────────────────────────────
local _invDiv = Instance.new("Frame", InvPanel)
_invDiv.Size = UDim2.new(1,0,0,1)
_invDiv.BackgroundColor3 = Color3.fromRGB(55,55,75)
_invDiv.BorderSizePixel = 0
_invDiv.LayoutOrder = 3

-- ── WEAPONS SECTION ──────────────────────────────────────────
local _wHdrRow = Instance.new("Frame", InvPanel)
_wHdrRow.Size = UDim2.new(1,0,0,18)
_wHdrRow.BackgroundColor3 = Color3.fromRGB(20,20,30)
_wHdrRow.BorderSizePixel = 0
_wHdrRow.LayoutOrder = 4
local _wHdrLbl = Instance.new("TextLabel", _wHdrRow)
_wHdrLbl.Size = UDim2.new(1,-12,1,0)
_wHdrLbl.Position = UDim2.new(0,10,0,0)
_wHdrLbl.BackgroundTransparency = 1
_wHdrLbl.Text = "WEAPONS"
_wHdrLbl.TextColor3 = C.gold
_wHdrLbl.Font = Enum.Font.GothamBold
_wHdrLbl.TextSize = 9
_wHdrLbl.TextXAlignment = Enum.TextXAlignment.Left
_wHdrLbl.TextYAlignment = Enum.TextYAlignment.Center
RegisterThemeText(_wHdrLbl)

-- Weapon item rows
invWeaponRows = {}
for i = 1, 3 do
    local f = Instance.new("Frame", InvPanel)
    f.Size = UDim2.new(1,0,0,22)
    f.BackgroundTransparency = 1
    f.BorderSizePixel = 0
    f.LayoutOrder = 4 + i
    f.Visible = false

    local dot = Instance.new("Frame", f)
    dot.Size = UDim2.new(0,4,0,4)
    dot.Position = UDim2.new(0,10,0.5,-2)
    dot.BackgroundColor3 = C.gold
    dot.BorderSizePixel = 0
    Corner(dot, 2)
    RegisterThemeFrame(dot)

    local lbl = Instance.new("TextLabel", f)
    lbl.Size = UDim2.new(1,-22,1,0)
    lbl.Position = UDim2.new(0,20,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = ""
    lbl.TextColor3 = Color3.fromRGB(200, 210, 230)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Center
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    invWeaponRows[i] = {frame = f, lbl = lbl}
end

-- No weapon label
invNoWeaponLbl = Instance.new("TextLabel", InvPanel)
invNoWeaponLbl.Size = UDim2.new(1,0,0,22)
invNoWeaponLbl.BackgroundTransparency = 1
invNoWeaponLbl.Text = "  No weapon"
invNoWeaponLbl.TextColor3 = Color3.fromRGB(90,100,120)
invNoWeaponLbl.Font = Enum.Font.Gotham
invNoWeaponLbl.TextSize = 10
invNoWeaponLbl.TextXAlignment = Enum.TextXAlignment.Left
invNoWeaponLbl.TextYAlignment = Enum.TextYAlignment.Center
invNoWeaponLbl.LayoutOrder = 8
invNoWeaponLbl.Visible = true

-- Bottom padding
local InvBottomPad = Instance.new("Frame", InvPanel)
InvBottomPad.Size             = UDim2.new(1,0,0,5)
InvBottomPad.BackgroundTransparency = 1
InvBottomPad.LayoutOrder      = 17

-- Compat stub
local InvWeaponLbl = {Text = ""}

-- Drag via header
do
    local dragging, dragStart, startPos = false, nil, nil
    InvHeader.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = inp.Position; startPos = InvPanel.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement
        or inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - dragStart
            InvPanel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+delta.X, startPos.Y.Scale, startPos.Y.Offset+delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end
end -- end InvPanel GUI do block

-- ── Item keyword tables + inventory heartbeat driver ─────────
do
-- Item keyword tables ───────────────────────────────────────
local INV_WEAPON_KW = {"ak","m4","mp","rifle","shotgun","pistol","gun","sniper","smg",
    "knife","sword","bat","bow","revolver","deagle","glock","fal","scar","spas","870",
    "crossbow","l96","awp","mosin","kar98","vss","sr25","grenade","molotov","c4"}
local INV_ARMOR_KW  = {"helmet","vest","armor","chest","plate","protection","shield",
    "facemask","mask","gloves","kilt","hoodie","jacket","coat","suit","pants","boots","wetsuit","balaclava","cap"}

local function ClassifyInvItem(name)
    local nl = name:lower():gsub("[%s_%-]","")
    for _, kw in ipairs(INV_WEAPON_KW) do if nl:find(kw,1,true) then return "weapon" end end
    for _, kw in ipairs(INV_ARMOR_KW)  do if nl:find(kw,1,true) then return "armor"  end end
    return "other"
end

local function CollectWeaponArmor(plr)
    local weapons = {}
    local armors  = {}
    local char = plr.Character
    if not char then return weapons, armors end

    -- WEAPON: only what is currently equipped/held in the character
    -- In Roblox a held tool lives directly under the Character model
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") then
            local cat = ClassifyInvItem(obj.Name)
            if cat == "weapon" and #weapons < 3 then
                table.insert(weapons, obj.Name)
            elseif cat == "armor" and #armors < 6 then
                -- some games put worn gear as a Tool on the char too
                local already = false
                for _, a in ipairs(armors) do if a == obj.Name then already = true end end
                if not already then table.insert(armors, obj.Name) end
            end
        end
    end

    -- ARMOR: accessories and clothing currently ON the character
    -- Rost Alpha stores worn gear as Accessories, Shirts, Pants, or StringValues
    -- on the character model itself (not in Backpack)
    local SKIP = {
        humanoidrootpart=true, head=true, torso=true, ["left arm"]=true,
        ["right arm"]=true, ["left leg"]=true, ["right leg"]=true,
        uppretorso=true, lowertorso=true, leftupper=true, leftlower=true,
        lefthand=true, rightupper=true, rightlower=true, righthand=true,
        animate=true, ["body colors"]=true, humanoid=true,
    }
    for _, obj in ipairs(char:GetDescendants()) do
        -- Accessories are the primary way Rost stores worn clothing/armor
        if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then
            local name = obj.Name
            local nl = name:lower():gsub("[%s_%-]","")
            if SKIP[nl] then continue end
            -- Only add if it looks like armor/clothing
            local cat = ClassifyInvItem(name)
            if cat == "armor" and #armors < 6 then
                local already = false
                for _, a in ipairs(armors) do if a == name then already = true end end
                if not already then table.insert(armors, name) end
            end
        end
        -- Some Rost versions store worn item names as StringValues on the character
        if obj:IsA("StringValue") and obj.Parent == char then
            local v = obj.Value
            if v and v ~= "" and v ~= "nil" and #v > 2 then
                local cat = ClassifyInvItem(v)
                if cat == "armor" and #armors < 6 then
                    local already = false
                    for _, a in ipairs(armors) do if a == v then already = true end end
                    if not already then table.insert(armors, v) end
                end
            end
        end
    end

    return weapons, armors
end

-- Avatar thumbnail loading disabled (no player pictures per design)

-- Crosshair proximity — tight 80px radius only
local INV_AIM_RADIUS = 80
local function GetAimedPlayer()
    local cam = GetCamera()
    if not cam then return nil end
    local center   = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local closest, closestDist = nil, INV_AIM_RADIUS
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        local char = plr.Character
        if not char then continue end
        local part = char:FindFirstChild("HumanoidRootPart")
            or char:FindFirstChild("UpperTorso")
            or char:FindFirstChild("Head")
            or char:FindFirstChildOfClass("BasePart")
        if not part then continue end
        local ok, vp = pcall(function() return cam:WorldToViewportPoint(part.Position) end)
        if not ok or vp.Z <= 0 then continue end
        local dist = (Vector2.new(vp.X, vp.Y) - center).Magnitude
        if dist < closestDist then closestDist = dist; closest = plr end
    end
    return closest
end

-- Panel update state
local invCurrentPlr   = nil
local invUpdateTimer  = 0
local invPanelVisible = false
local invHideTimer    = 0
local INV_HIDE_GRACE  = 0.12

local function RefreshCard(plr)
    local char = plr.Character
    local hum  = char and char:FindFirstChildOfClass("Humanoid")
    local hp   = hum and math.floor(hum.Health)    or 0
    local maxHp= hum and math.floor(hum.MaxHealth) or 100
    if maxHp <= 0 then maxHp = 100 end
    local ratio = math.clamp(hp / maxHp, 0, 1)
    local hr = ratio > 0.5 and (1-ratio)*2 or 1
    local hg = ratio > 0.5 and 1 or ratio*2
    InvHpFill.Size             = UDim2.new(ratio, 0, 1, 0)
    InvHpFill.BackgroundColor3 = Color3.new(hr, hg, 0)
    InvHpLbl.Text              = hp.."/"..maxHp
    InvNameLbl.Text            = plr.Name

    local myChar  = LocalPlayer.Character
    local myRoot  = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local theirRoot = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildOfClass("BasePart"))
    if myRoot and theirRoot then
        InvDistLbl.Text = math.floor((myRoot.Position - theirRoot.Position).Magnitude).." m"
    end

    -- Weapons: populate up to 3 rows
    local weapons, armors = CollectWeaponArmor(plr)
    for i = 1, 3 do
        local row = invWeaponRows[i]
        if weapons[i] then
            row.lbl.Text = weapons[i]
            row.frame.Visible = true
        else
            row.frame.Visible = false
        end
    end
    invNoWeaponLbl.Visible = (#weapons == 0)

end

-- Heartbeat driver
RunService.Heartbeat:Connect(function(dt)
    if not S.InvPanelEnabled then
        if invPanelVisible then
            InvPanel.Visible  = false
            invPanelVisible   = false
            invCurrentPlr     = nil
        end
        return
    end

    invUpdateTimer = invUpdateTimer + dt
    if invUpdateTimer < 0.06 then return end
    invUpdateTimer = 0

    local aimed = GetAimedPlayer()
    if aimed then
        invHideTimer    = INV_HIDE_GRACE
        invCurrentPlr   = aimed
        if not invPanelVisible then
            InvPanel.Visible = true
            invPanelVisible  = true
        end
        RefreshCard(aimed)
    else
        invHideTimer = invHideTimer - 0.06
        if invHideTimer <= 0 and invPanelVisible then
            InvPanel.Visible  = false
            invPanelVisible   = false
            invCurrentPlr     = nil
        end
    end
end)

end -- end inventory keyword/heartbeat do block

-- 🔘 BUTTON LOGIC — Close / Minimize / Toggle
guiVisible = false

function ShowWindow(show)
    guiVisible = show
    Window.Visible = show
end

ButterBtn.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    Window.Visible = guiVisible
    ButterBtn.Text = "Toggle UI"
end)


-- KEYBINDS
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    -- INSERT: toggle GUI
    if input.KeyCode == Enum.KeyCode.Insert then
        guiVisible = not guiVisible
        Window.Visible = guiVisible
        ButterBtn.Text = "Toggle UI"
    end
    -- TAB: toggle HUD + watermark
    if input.KeyCode == Enum.KeyCode.Tab then
        S.PerfHudEnabled = not S.PerfHudEnabled
        S.WatermarkEnabled = not S.WatermarkEnabled
        PerfFrame.Visible = S.PerfHudEnabled
        WMFrame.Visible = S.WatermarkEnabled
    end
    -- DELETE: destroy GUI
    if input.KeyCode == Enum.KeyCode.Delete then
        pcall(function() MainGui:Destroy() end)
    end
end)



-- PERFORMANCE HUD — minimal clean pill (draggable)

do
do local old=CoreGui:FindFirstChild("BUTER_PERFHUD"); if old then old:Destroy() end end
local PerfGui = Instance.new("ScreenGui")
PerfGui.Name="BUTER_PERFHUD"; PerfGui.Parent=CoreGui
PerfGui.IgnoreGuiInset=true; PerfGui.ResetOnSpawn=false; PerfGui.DisplayOrder=25

PerfFrame = Instance.new("Frame", PerfGui)
PerfFrame.Name = "PerfHUD"
PerfFrame.Size = UDim2.new(0, 0, 0, 22)
PerfFrame.AutomaticSize = Enum.AutomaticSize.X
PerfFrame.Position = UDim2.new(0, 8, 0, 8)
PerfFrame.BackgroundColor3 = C.bgPanel
PerfFrame.BackgroundTransparency = 0.1
PerfFrame.BorderSizePixel = 0
PerfFrame.Visible = S.PerfHudEnabled
Corner(PerfFrame, 6)
local PHStroke = Instance.new("UIStroke", PerfFrame)
PHStroke.Color = C.outline; PHStroke.Thickness = 1
RegisterThemeStroke(PHStroke)

local PerfLbl = Instance.new("TextLabel", PerfFrame)
RegisterFont(PerfLbl)
PerfLbl.Size = UDim2.new(0, 0, 1, 0)
PerfLbl.AutomaticSize = Enum.AutomaticSize.X   -- label also auto-sizes
PerfLbl.Position = UDim2.new(0, 8, 0, 0)
PerfLbl.BackgroundTransparency = 1
PerfLbl.Font = Enum.Font.Code
PerfLbl.TextSize = 12
PerfLbl.TextColor3 = C.white
PerfLbl.TextXAlignment = Enum.TextXAlignment.Left
PerfLbl.RichText = true
PerfLbl.TextStrokeTransparency = 0.5
PerfLbl.TextStrokeColor3 = Color3.new(0,0,0)
PerfLbl.Text = "-- fps  -- ms"
-- right-side padding so text doesn't touch the border
local _perfPad = Instance.new("UIPadding", PerfFrame)
_perfPad.PaddingRight = UDim.new(0, 8)

MakeDraggable(PerfFrame, PerfFrame)

local _perfTimer, _perfSamples = 0, 0
RunService.RenderStepped:Connect(function(dt)
    if not S.PerfHudEnabled then return end
    _perfTimer = _perfTimer + dt
    _perfSamples = _perfSamples + 1
    if _perfTimer >= 0.5 then
        local fps = math.floor(_perfSamples / _perfTimer)
        _perfSamples = 0; _perfTimer = 0
        local fpsHex = fps >= 60 and "80FF90" or fps >= 30 and "FFD040" or "FF5050"
        local ok, ping = pcall(function()
            return LocalPlayer.GetNetworkPing and math.floor(LocalPlayer:GetNetworkPing()*1000) or 0
        end)
        local ms = ok and ping or 0
        local msHex = ms <= 80 and "80FF90" or ms <= 150 and "FFD040" or "FF5050"
        PerfLbl.Text = string.format(
            '<font color="#%s">%d fps</font>  <font color="#%s">%d ms</font>',
            fpsHex, fps, msHex, ms
        )
    end
end)
end -- end PerfHUD do block

-- WATERMARK (draggable, Tab toggle)
do
do local old=CoreGui:FindFirstChild("BUTER_WATERMARK"); if old then old:Destroy() end end
local WMGui = Instance.new("ScreenGui")
WMGui.Name="BUTER_WATERMARK"; WMGui.Parent=CoreGui
WMGui.IgnoreGuiInset=true; WMGui.ResetOnSpawn=false; WMGui.DisplayOrder=24

WMFrame = Instance.new("Frame", WMGui)
WMFrame.Name = "Watermark"
WMFrame.Size = UDim2.new(0, 200, 0, 22)
WMFrame.Position = UDim2.new(0.5, -100, 0, 5)
WMFrame.BackgroundColor3 = C.bgPanel
WMFrame.BackgroundTransparency = 0.1
WMFrame.BorderSizePixel = 0
WMFrame.Visible = S.WatermarkEnabled
Corner(WMFrame, 6)
local _wmStroke = Instance.new("UIStroke", WMFrame)
_wmStroke.Color = C.outline; _wmStroke.Thickness = 1
RegisterThemeStroke(_wmStroke)

local WMLbl = Instance.new("TextLabel", WMFrame)
WMLbl.Size = UDim2.new(1,0,1,0)
WMLbl.BackgroundTransparency = 1
WMLbl.Text = "Buter Hub  •  Rost Alpha  •  v0.0.7"
WMLbl.TextColor3 = C.white
WMLbl.Font = Enum.Font.Gotham; WMLbl.TextSize = 10
WMLbl.TextXAlignment = Enum.TextXAlignment.Center
WMLbl.TextStrokeTransparency = 0.7; WMLbl.TextStrokeColor3 = Color3.new(0,0,0)
RegisterFont(WMLbl)

MakeDraggable(WMFrame, WMFrame)
end -- end Watermark do block

-- FOV CIRCLE RENDERING — only update when enabled, cache last values
local _lastFovR, _lastFovRainbow = 0, false
RunService.RenderStepped:Connect(function()
    if not S.FovCircleVisible then
        if FovCircle.Visible then FovCircle.Visible = false end
        return
    end
    if not FovCircle.Visible then FovCircle.Visible = true end
    -- Only write Size/Color when they actually changed
    if S.FovCircleRadius ~= _lastFovR then
        _lastFovR = S.FovCircleRadius
        local d = S.FovCircleRadius * 2
        FovCircle.Size = UDim2.fromOffset(d, d)
    end
    if S.RainbowEffect then
        FovStroke.Color = Color3.fromHSV((tick()%3)/3,1,1)
    elseif FovStroke.Color ~= S.ThemeColor then
        FovStroke.Color = S.ThemeColor
    end
end)

-- RAINBOW THEME + LOCAL CHAMS + CHAMS COLOR UPDATER
local _hbTimer = 0
RunService.Heartbeat:Connect(function(dt)
    _hbTimer = _hbTimer + dt

    -- Rainbow theme: update at ~20Hz, not every heartbeat
    if S.RainbowEffect and _hbTimer >= 0.05 then
        local hue = (tick() % 5) / 5
        ApplyTheme(Color3.fromHSV(hue, 0.8, 1))
    end

    -- Local chams: update at ~20Hz
    if S.LocalChamsEnabled and _hbTimer >= 0.05 then
        ApplyLocalChams()
    end

    if _hbTimer >= 0.05 then
        -- Chams color sync at ~20Hz
        if S.ChamsEnabled then
            for plr, h in pairs(chamHL) do
                if h and h.Parent then
                    if S.ChamsRainbow then
                        local rc2 = Color3.fromHSV((tick()%5)/5,1,1)
                        h.FillColor = rc2; h.OutlineColor = rc2
                    else
                        h.FillColor = S.ChamsColor; h.OutlineColor = S.ChamsColor
                    end
                    if plr.Character and h.Adornee ~= plr.Character then h.Adornee = plr.Character end
                end
            end
        end
        _hbTimer = 0
    end
end)

-- MAIN RENDER LOOP (ESP / Skeleton / Minimap / Tracers)
do
local espCol = Color3.fromRGB(255, 255, 255)

-- Rost Alpha characters may not have a part literally named "Head"
-- This finds the best representative part for screen-space targeting
local function FindAimTarget(char)
    if not char then return nil end
    return char:FindFirstChild("Head")
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChildOfClass("BasePart")
end

local function FindClosest()
    local cam = GetCamera(); if not cam then return nil end
    local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
    local closest, closestDist = nil, S.FovCircleRadius
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or IsOnTeam(plr) then continue end
        local target = FindAimTarget(plr.Character)
        if not target then continue end
        local vp, on = W2VP(target)
        if not vp or not on or vp.Z <= 0 then continue end
        local screenPos = Vector2.new(vp.X, vp.Y)
        local dist = (screenPos - center).Magnitude
        if dist < closestDist then closestDist = dist; closest = plr end
    end
    return closest
end

-- Box ESP in its own function scope to avoid local register overflow
-- Rost Alpha stores characters deep in workspace — use FindFirstChild with recursive search
local function FindPartInChar(char, name)
    if not char then return nil end
    local direct = char:FindFirstChild(name)
    if direct then return direct end
    -- recursive search one level deeper (Rost nests rigs)
    return char:FindFirstChild(name, true)
end

local function RunBoxEsp(cam, myChar, myRoot)
    local seen = {}
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        local char = plr.Character
        local root = char and FindPartInChar(char, "HumanoidRootPart")
        if not root and char then root = char:FindFirstChildOfClass("BasePart", true) end
        local head = char and (FindPartInChar(char, "Head") or FindPartInChar(char, "UpperTorso") or root)
        if not root or not head or IsOnTeam(plr) then
            local c = BoxCache[plr]; if c then c.Frame.Visible=false end; continue
        end
        local rvp, on = W2VP(root)
        if not rvp or not on or rvp.Z<=0 then
            local c = BoxCache[plr]; if c then c.Frame.Visible=false end; continue
        end
        -- Distance check: hide ESP beyond player's chosen distance
        if myRoot and (myRoot.Position - root.Position).Magnitude > S.PlayerEspDistance then
            local c = BoxCache[plr]; if c then c.Frame.Visible=false end; continue
        end
        seen[plr] = true
        if not BoxCache[plr] then
            local f=Instance.new("Frame");f.Name="Box_"..plr.Name;f.Parent=BoxCont
            f.BorderSizePixel=0;f.BackgroundTransparency=1;f.ZIndex=5
            local st=Instance.new("UIStroke");st.Thickness=1.5;st.Parent=f
            local nt=Instance.new("TextLabel");nt.Name="NT"
            nt.Size=UDim2.new(1,0,0,15);nt.Position=UDim2.new(0,0,0,-18)
            nt.BackgroundTransparency=1;nt.Font=S_Font;nt.TextSize=12;nt.ZIndex=6
            nt.TextXAlignment=Enum.TextXAlignment.Center
            nt.TextStrokeTransparency=0;nt.TextStrokeColor3=Color3.new(0,0,0);nt.Parent=f
            RegisterFont(nt)
            local dt=Instance.new("TextLabel");dt.Name="DT"
            dt.Size=UDim2.new(1,0,0,13);dt.Position=UDim2.new(0,0,1,3)
            dt.BackgroundTransparency=1;dt.Font=S_Font;dt.TextSize=11;dt.ZIndex=6
            dt.TextXAlignment=Enum.TextXAlignment.Center
            dt.TextStrokeTransparency=0;dt.TextStrokeColor3=Color3.new(0,0,0);dt.Parent=f
            RegisterFont(dt)
            local hbBg=Instance.new("Frame");hbBg.Name="HBBg"
            hbBg.BackgroundColor3=Color3.fromRGB(20,20,20)
            hbBg.BackgroundTransparency=0.3;hbBg.BorderSizePixel=0;hbBg.ZIndex=6
            Instance.new("UICorner",hbBg).CornerRadius=UDim.new(0,2);hbBg.Parent=f
            local hbFill=Instance.new("Frame");hbFill.Name="HBFill"
            hbFill.BackgroundColor3=Color3.fromRGB(0,230,0);hbFill.BorderSizePixel=0
            hbFill.AnchorPoint=Vector2.new(0,1);hbFill.ZIndex=7
            Instance.new("UICorner",hbFill).CornerRadius=UDim.new(0,2)
            local grad=Instance.new("UIGradient");grad.Rotation=270
            grad.Color=ColorSequence.new({
                ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
                ColorSequenceKeypoint.new(1,Color3.fromRGB(180,180,180))
            })
            grad.Parent=hbFill;hbFill.Parent=hbBg
            local hpNum=Instance.new("TextLabel");hpNum.Name="HPNum"
            hpNum.Size=UDim2.new(0,44,0,11);hpNum.AnchorPoint=Vector2.new(0.5,0.5)
            hpNum.BackgroundTransparency=1;hpNum.Font=Enum.Font.GothamBold;hpNum.TextSize=9;hpNum.ZIndex=7
            hpNum.TextColor3=Color3.fromRGB(255,255,255)
            hpNum.TextStrokeTransparency=0;hpNum.TextStrokeColor3=Color3.new(0,0,0)
            hpNum.TextXAlignment=Enum.TextXAlignment.Center;hpNum.Parent=f
            BoxCache[plr]={Frame=f,Stroke=st,NT=nt,DT=dt,HBBg=hbBg,HBFill=hbFill,HBGrad=grad,HPNum=hpNum}
        end
        local c = BoxCache[plr]
        local anyVis = S.PlayerBoxEsp or S.NameTagsEnabled or S.ShowDistances or S.HealthBarEnabled
        if anyVis then
            local z = math.max(rvp.Z,1)
            local bs = (cam.ViewportSize.Y/z)*1.0
            local bh = bs*3.5
            c.Frame.Visible=true
            c.Frame.Size=UDim2.new(0,bs,0,bh)
            c.Frame.Position=UDim2.new(0,rvp.X-bs/2,0,rvp.Y-bh*0.55)
            c.Stroke.Enabled=S.PlayerBoxEsp;c.Stroke.Color=espCol
            if S.PlayerBoxEsp and S.BoxFillEnabled then
                c.Frame.BackgroundTransparency=0.8;c.Frame.BackgroundColor3=espCol
            else c.Frame.BackgroundTransparency=1 end
            c.NT.Visible=S.NameTagsEnabled;c.NT.Text=plr.Name;c.NT.TextColor3=espCol
            c.DT.Visible=S.ShowDistances;c.DT.TextColor3=espCol
            if S.ShowDistances and myRoot then
                c.DT.Text=string.format("%.0f studs",(myRoot.Position-root.Position).Magnitude)
            else c.DT.Text="" end
            if S.HealthBarEnabled then
                local hum=char:FindFirstChildOfClass("Humanoid") or char:FindFirstChildOfClass("Humanoid", true)
                local hp=hum and math.floor(hum.Health) or 100
                local maxHp=hum and math.floor(hum.MaxHealth) or 100
                if maxHp<=0 then maxHp=100 end
                local hpRatio=math.clamp(hp/maxHp,0,1)
                c.HBBg.Visible=true
                c.HBBg.Size=UDim2.new(0,5,1,0);c.HBBg.Position=UDim2.new(1,4,0,0)
                c.HBFill.Size=UDim2.new(1,0,hpRatio,0);c.HBFill.Position=UDim2.new(0,0,1,0)
                local hr,hg
                if hpRatio>0.5 then hr=(1-hpRatio)*2;hg=1 else hr=1;hg=hpRatio*2 end
                local hpColor=Color3.new(hr,hg,0)
                c.HBFill.BackgroundColor3=hpColor
                c.HBGrad.Color=ColorSequence.new({
                    ColorSequenceKeypoint.new(0,Color3.new(math.min(hr*1.4,1),math.min(hg*1.4,1),0)),
                    ColorSequenceKeypoint.new(1,Color3.new(hr*0.6,hg*0.6,0))
                })
                if S.HealthNumberEnabled then
                    c.HPNum.Visible=true
                    c.HPNum.Text=string.format("%d/%d",hp,maxHp)
                    c.HPNum.Position=UDim2.new(1,33,0.5,0)
                else c.HPNum.Visible=false end
            else
                c.HBBg.Visible=false;c.HPNum.Visible=false
            end
        else
            c.Frame.Visible=false
        end
    end
    for plr,c in pairs(BoxCache) do
        if not seen[plr] and c and c.Frame then c.Frame.Visible=false end
    end
end

RunService.RenderStepped:Connect(function()
    local cam = GetCamera(); if not cam then return end

    -- Early exit: if nothing is on, skip all ESP work entirely
    local anyEsp = S.PlayerBoxEsp or S.NameTagsEnabled or S.ShowDistances
        or S.HealthBarEnabled or S.SkeletonEnabled or S.TracerEnabled
        or S.TriggerbotActive or S.FovSnapEnabled or S.FovAutoFire
    if not anyEsp then
        -- still need espCol for chams rainbow, compute cheaply
        espCol = S.RainbowEffect and Color3.fromHSV((tick()%5)/5,1,1) or S.ThemeColor
        return
    end

    espCol = S.RainbowEffect and Color3.fromHSV((tick()%5)/5,1,1) or S.ThemeColor

    if S.SkeletonEnabled then UpdateSkeleton() end
    UpdateItemEsp()

    -- Triggerbot
    if S.TriggerbotActive and not TBCooldown then
        local closest = FindClosest()
        if closest then
            local char = LocalPlayer.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool and lastFireRemote and lastFireRemote.Parent then
                pcall(function()
                    if lastFireRemote:IsA("RemoteEvent") then
                        lastFireRemote:FireServer(unpack(lastFireArgs))
                    end
                end)
            end
            TBCooldown = true
            task.delay(S.TriggerbotDelay, function() TBCooldown = false end)
        end
    end

    -- FOV Auto Fire — patches buffer offsets 4,8,12 with enemy head position
    if S.FovAutoFire and not TBCooldown then
        local closest = FindClosest()
        if closest and lastFireRemote and lastFireRemote.Parent and lastFireArgs then
            local char = LocalPlayer.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool then
                local enemyChar = closest.Character
                local enemyHead = enemyChar and (
                    enemyChar:FindFirstChild("Head") or
                    enemyChar:FindFirstChild("UpperTorso") or
                    enemyChar:FindFirstChild("HumanoidRootPart")
                )
                if enemyHead then
                    local tp = enemyHead.Position
                    local nArgs = #lastFireArgs
                    -- Clone args
                    local patchedArgs = {}
                    for i = 1, nArgs do patchedArgs[i] = lastFireArgs[i] end
                    -- Patch buffer at offsets 4,8,12 with enemy head XYZ
                    for i = 1, nArgs do
                        if typeof(patchedArgs[i]) == "buffer" and buffer.len(patchedArgs[i]) >= 16 then
                            local b = buffer.create(buffer.len(patchedArgs[i]))
                            buffer.copy(b, 0, patchedArgs[i], 0, buffer.len(patchedArgs[i]))
                            buffer.writef32(b, 4,  tp.X)
                            buffer.writef32(b, 8,  tp.Y)
                            buffer.writef32(b, 12, tp.Z)
                            patchedArgs[i] = b
                            break
                        end
                    end
                    pcall(function()
                        if lastFireRemote:IsA("RemoteEvent") then
                            lastFireRemote:FireServer(table.unpack(patchedArgs, 1, nArgs))
                        end
                    end)
                    TBCooldown = true
                    task.delay(S.FovAutoFireDelay, function() TBCooldown = false end)
                end
            end
        end
    end

    -- ── TRACERS + FOV SNAP LINE ──────────────────────────────────────────────────
    do
        local needScan = S.TracerEnabled or S.FovSnapEnabled
        local vsize = cam.ViewportSize
        local screenCenter = Vector2.new(vsize.X / 2, vsize.Y / 2)
        local tracerOrigin  = Vector2.new(vsize.X / 2, vsize.Y)
        local fovR = S.FovCircleRadius

        local snapTarget    = nil
        local snapScreenPos = nil
        local snapBestDist  = fovR + 1
        local seenT = {}

        if needScan then
            for _,plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer or IsOnTeam(plr) then continue end
                local char2 = plr.Character
                if not char2 then HideTracer(plr); continue end

                -- Head is the aim target
                local head = char2:FindFirstChild("Head")
                          or char2:FindFirstChild("UpperTorso")
                          or char2:FindFirstChild("HumanoidRootPart")
                          or char2:FindFirstChildOfClass("BasePart")
                if not head then HideTracer(plr); continue end

                -- Must be alive
                local hum = char2:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health <= 0 then HideTracer(plr); continue end

                -- Screen position — must be in front of camera
                local ok3, vp3 = pcall(function() return cam:WorldToViewportPoint(head.Position) end)
                if not ok3 or not vp3 or vp3.Z <= 0 then HideTracer(plr); continue end
                local screenPos = Vector2.new(vp3.X, vp3.Y)
                local distFromCenter = (screenPos - screenCenter).Magnitude

                -- Tracers: show for ALL visible-on-screen players, no FOV gate
                if S.TracerEnabled then
                    -- Only skip if literally behind camera (vp3.Z <= 0, already checked)
                    if not IsVisible(head) then
                        HideTracer(plr)
                    else
                        seenT[plr] = true
                        DrawTracer(plr, tracerOrigin, screenPos, espCol)
                    end
                end

                -- Snap line: only consider players inside FOV circle
                if S.FovSnapEnabled and distFromCenter <= fovR and IsVisible(head) then
                    if distFromCenter < snapBestDist then
                        snapBestDist  = distFromCenter
                        snapTarget    = plr
                        snapScreenPos = screenPos
                    end
                end
            end
        end

        -- Clean up tracers
        if S.TracerEnabled then
            for plr,l in pairs(TracerCache) do if not seenT[plr] and l then l.Visible=false end end
        else
            for _,l in pairs(TracerCache) do if l then l.Visible=false end end
        end

        -- ── FOV SNAP LINE ─────────────────────────────────────────────
        -- Works independently of FOV Circle visibility
        -- Draws from exact screen center to nearest enemy head in FOV
        if S.FovSnapEnabled and snapTarget and snapScreenPos then
            FovSnapLine.Visible = true
            local d = snapScreenPos - screenCenter
            local len = d.Magnitude
            if len < 1 then len = 1 end
            FovSnapLine.Size     = UDim2.fromOffset(len, 2)
            FovSnapLine.Position = UDim2.fromOffset(
                (screenCenter.X + snapScreenPos.X) * 0.5,
                (screenCenter.Y + snapScreenPos.Y) * 0.5
            )
            FovSnapLine.Rotation        = math.deg(math.atan2(d.Y, d.X))
            FovSnapLine.BackgroundColor3 = espCol
        else
            FovSnapLine.Visible = false
        end
    end

    -- Box ESP
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    RunBoxEsp(cam, myChar, myRoot)
end)

end -- end MAIN RENDER LOOP do block

-- Player hooks: chams on spawn + head expand rescan on new character
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if S.ChamsEnabled then MakeCham(plr) end
        if S.HeadExpandEnabled then task.defer(ScanHeads); task.defer(ForceResizeHeads) end
    end)
end)
for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer then
        plr.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            if S.ChamsEnabled then MakeCham(plr) end
            if S.HeadExpandEnabled then task.defer(ScanHeads); task.defer(ForceResizeHeads) end
        end)
    end
end

-- Startup
BtnPanel.Visible = true
ButterBtn.Text = "Toggle UI"
if SpeedBoostBtn.Visible then SpeedBoostBtn.Visible = true end
if S.WatermarkEnabled then
    WMFrame.BackgroundTransparency = 0.1
end

-- Big F9 console banner (mimics the BigHook style splash)
print(" ")
print(" ")
warn("██████╗ ██╗   ██╗████████╗███████╗██████╗ ")
warn("██╔══██╗██║   ██║╚══██╔══╝██╔════╝██╔══██╗")
warn("██████╔╝██║   ██║   ██║   █████╗  ██████╔╝")
warn("██╔══██╗██║   ██║   ██║   ██╔══╝  ██╔══██╗")
warn("██████╔╝╚██████╔╝   ██║   ███████╗██║  ██║")
warn("╚═════╝  ╚═════╝    ╚═╝   ╚══════╝╚═╝  ╚═╝")
print(" ")
warn("    ██████╗  ██████╗ ███████╗████████╗     ")
warn("    ██╔══██╗██╔═══██╗██╔════╝╚══██╔══╝     ")
warn("    ██████╔╝██║   ██║███████╗   ██║        ")
warn("    ██╔══██╗██║   ██║╚════██║   ██║        ")
warn("    ██║  ██║╚██████╔╝███████║   ██║        ")
warn("    ╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝        ")
print(" ")
warn("         A L P H A   E D I T I O N         ")
print(" ")
warn("=========================================================")
warn("  v0.0.8  |  Rost Alpha  |  Made with love and butter   ")
warn("  [INSERT] open/close  |  [TAB] HUD  |  [DEL] destroy  ")
warn("=========================================================")
print(" ")

