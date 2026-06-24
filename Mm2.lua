local p = game:GetService("Players").LocalPlayer
local PG = p:WaitForChild("PlayerGui")
if PG:FindFirstChild("BrumMM2Mega") then PG.BrumMM2Mega:Destroy() end

local s = Instance.new("ScreenGui", PG)
s.Name = "BrumMM2Mega"
s.ResetOnSpawn = false

local f = Instance.new("Frame", s)
f.Size = UDim2.new(0, 360, 0, 420)
f.Position = UDim2.new(0.3, 0, 0.15, 0)
f.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
f.Active, f.Draggable = true, true
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", f)
stroke.Color, stroke.Thickness = Color3.fromRGB(255, 30, 60), 2.5

local title = Instance.new("TextLabel", f)
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
title.Text = "🏎️ BRUM MEGA HUB v5.5 | MM2 EDITION"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

local btnToggle = Instance.new("TextButton", s)
btnToggle.Size, btnToggle.Position = UDim2.new(0, 55, 0, 55), UDim2.new(0, 20, 0, 20)
btnToggle.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
btnToggle.Text, btnToggle.TextColor3 = "[c00l]", Color3.fromRGB(255, 30, 60)
btnToggle.Active, btnToggle.Draggable = true, true
Instance.new("UICorner", btnToggle).CornerRadius = UDim.new(0, 50)
local tSt = Instance.new("UIStroke", btnToggle)
tSt.Color = Color3.fromRGB(255, 30, 60)
btnToggle.MouseButton1Click:Connect(function() f.Visible = not f.Visible end)

local sc = Instance.new("ScrollingFrame", f)
sc.Size, sc.Position = UDim2.new(1, 0, 1, -55), UDim2.new(0, 0, 0, 50)
sc.BackgroundTransparency, sc.CanvasSize, sc.ScrollBarThickness = 1, UDim2.new(0, 0, 0, 550), 4
local l = Instance.new("UIListLayout", sc)
l.Padding, l.HorizontalAlignment = UDim.new(0, 8), Enum.HorizontalAlignment.Center

local sp, fl, sa, fa, ea, ha, ca, ka = 50, 65, false, false, false, false, false, false

local function createB(txt, col, cb)
    local b = Instance.new("TextButton", sc)
    b.Size, b.BackgroundColor3, b.Text, b.TextColor3 = UDim2.new(0, 320, 0, 36), col, txt, Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end

local function createI(txt, cb)
    local bx = Instance.new("TextBox", sc)
    bx.Size, bx.BackgroundColor3, bx.PlaceholderText, bx.Text, bx.TextColor3 = UDim2.new(0, 320, 0, 36), Color3.fromRGB(30, 30, 40), txt, "", Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", bx).CornerRadius = UDim.new(0, 6)
    bx.FocusLost:Connect(function(ep) if ep and tonumber(bx.Text) then cb(tonumber(bx.Text)) end end)
end

-- ФУНКЦИИ ХАБА
createI("Введи Скорость Бега (Например: 70)", function(v) sp = v end)
createB("⚡ Активировать Скорость Бега", Color3.fromRGB(30, 40, 60), function(b)
    sa = not sa b.Text = sa and "⚡ Скорость: АКТИВНА" or "⚡ Активировать Скорость Бега"
    task.spawn(function() while sa and task.wait(0.02) do pcall(function() p.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame + (p.Character.Humanoid.MoveDirection * (sp / 35)) end) end end)
end)

createI("Введи Скорость Полета (Например: 100)", function(v) fl = v end)
createB("✈️ Активировать Полет (Fly)", Color3.fromRGB(70, 30, 90), function(b)
    fa = not fa b.Text = fa and "✈️ Полет: АКТИВЕН" or "✈️ Активировать Полет (Fly)"
    task.spawn(function()
        local c = p.Character local h = c:WaitForChild("HumanoidRootPart")
        local bg = Instance.new("BodyGyro", h) bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        local bv = Instance.new("BodyVelocity", h) bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        while fa and c and h do
            pcall(function() bg.cframe = workspace.CurrentCamera.CFrame bv.velocity = c.Humanoid.MoveDirection.Magnitude > 0 and workspace.CurrentCamera.CFrame.LookVector * fl or Vector3.new(0, 0.1, 0) end)
            task.wait()
        end bg:Destroy() bv:Destroy()
    end)
end)

createB("👁️ Исправный ВХ на Роли (ESP)", Color3.fromRGB(40, 60, 40), function(b)
    ea = not ea b.Text = ea and "👁️ ВХ: ВКЛЮЧЕН" or "👁️ Исправный ВХ на Роли (ESP)"
    task.spawn(function()
        while ea and task.wait(1) do
            pcall(function()
                for _, pl in pairs(game:GetService("Players"):GetPlayers()) do
                    if pl ~= p and pl.Character and pl.Character:FindFirstChild("Head") then
                        local h = pl.Character:FindFirstChild("BrumESP") or Instance.new("Highlight", pl.Character) h.Name = "BrumESP"
                        if pl.Backpack:FindFirstChild("Knife") or pl.Character:FindFirstChild("Knife") or pl.Character:FindFirstChild("KnifeDisplay") then h.FillColor = Color3.fromRGB(255, 0, 0)
                        elseif pl.Backpack:FindFirstChild("Gun") or pl.Character:FindFirstChild("Gun") or pl.Character:FindFirstChild("GunDisplay") then h.FillColor = Color3.fromRGB(0, 0, 255)
                        else h.FillColor = Color3.fromRGB(0, 255, 0) end
                    end
                end
            end)
        end
    end)
end)

createB("🔪 Авто-сбор оружия Шерифа (Hero)", Color3.fromRGB(80, 50, 30), function(b)
    ha = not ha b.Text = ha and "🎯 Сбор Оружия: АКТИВЕН" or "🔪 Авто-сбор оружия Шерифа (Hero)"
    task.spawn(function()
        while ha and task.wait(0.3) do
            pcall(function()
                for _, v in pairs(workspace:GetChildren()) do
                    if v:IsA("Tool") and (v.Name:find("Gun") or v:FindFirstChild("Handle")) then p.Character.HumanoidRootPart.CFrame = v.Handle.CFrame break end
                end
            end)
        end
    end)
end)

createB("🪙 Плавный Телепорт-Сбор Монет", Color3.fromRGB(60, 60, 30), function(b)
    ca = not ca b.Text = ca and "🪙 Сбор Монет: АКТИВЕН" or "🪙 Плавный Телепорт-Сбор Монет"
    task.spawn(function()
        while ca and task.wait(0.5) do
            pcall(function()
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("TouchTransmitter") and v.Parent and (v.Parent.Name == "Coin" or v.Parent.Name:find("Coin")) then
                        local ts = game:GetService("TweenService")
                        local tween = ts:Create(p.Character.HumanoidRootPart, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {CFrame = v.Parent.CFrame})
                        tween:Play() task.wait(0.4) break
                    end
                end
            end)
        end
    end)
end)

createB("⚔️ Авто-Убийство всех (Если ты Мардер)", Color3.fromRGB(100, 30, 30), function(b)
    ka = not ka b.Text = ka and "⚔️ Kill Aura: АКТИВНА" or "⚔️ Авто-Убийство всех (Если ты Мардер)"
    task.spawn(function()
        while ka and task.wait(0.2) do
            pcall(function()
                local knife = p.Character:FindFirstChild("Knife") or p.Backpack:FindFirstChild("Knife")
                if knife then
                    p.Character.Humanoid:EquipTool(knife)
                    for _, pl in pairs(game:GetService("Players"):GetPlayers()) do
                        if pl ~= p and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") and pl.Character.Humanoid.Health > 0 then
                            p.Character.HumanoidRootPart.CFrame = pl.Character.HumanoidRootPart.CFrame + pl.Character.HumanoidRootPart.CFrame.LookVector * -1
                            knife:Activate() task.wait(0.1)
                        end
                    end
                end
            end)
        end
    end)
end)

createB("🔄 Сбросить ВСЕ функции", Color3.fromRGB(255, 30, 60), function()
    sa, fa, ea, ha, ca, ka = false, false, false, false, false, false
    pcall(function() p.Character.Humanoid.WalkSpeed = 16
        for _, pl in pairs(game:GetService("Players"):GetPlayers()) do
            if pl.Character and pl.Character:FindFirstChild("BrumESP") then pl.Character.BrumESP:Destroy() end
        end
    end)
end)
