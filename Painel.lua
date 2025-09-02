-- Painel Trem Bala (com ações: Kill, Freeze, Unfreeze, TeleportTo, Bring, Heal)
local player = game.Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PainelTremBala"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")
local Titulo = Instance.new("TextLabel")
local Fechar = Instance.new("TextButton")
local Minimizar = Instance.new("TextButton")
local Pesquisa = Instance.new("TextBox")
local JogadoresScroll = Instance.new("ScrollingFrame")
local JogadoresLayout = Instance.new("UIListLayout")
local MsgLabel = Instance.new("TextLabel")

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(12,12,12)
Frame.Size = UDim2.new(0, 320, 0, 460)
Frame.Position = UDim2.new(0.05, 0, 0.25, 0)
Frame.Active = true
Frame.Draggable = true
Frame.BorderSizePixel = 0

Titulo.Parent = Frame
Titulo.Size = UDim2.new(1, -80, 0, 40)
Titulo.Position = UDim2.new(0, 10, 0, 5)
Titulo.BackgroundTransparency = 1
Titulo.Text = "Painel Trem Bala"
Titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
Titulo.TextScaled = true
Titulo.Font = Enum.Font.SourceSansBold
Titulo.TextXAlignment = Enum.TextXAlignment.Left

Fechar.Parent = Frame
Fechar.Size = UDim2.new(0, 30, 0, 30)
Fechar.Position = UDim2.new(1, -35, 0, 5)
Fechar.Text = "X"
Fechar.TextColor3 = Color3.fromRGB(255, 50, 50)
Fechar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Fechar.Font = Enum.Font.SourceSansBold
Fechar.TextScaled = true
Fechar.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

Minimizar.Parent = Frame
Minimizar.Size = UDim2.new(0, 30, 0, 30)
Minimizar.Position = UDim2.new(1, -70, 0, 5)
Minimizar.Text = "🔽"
Minimizar.TextColor3 = Color3.fromRGB(255, 255, 0)
Minimizar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Minimizar.Font = Enum.Font.SourceSansBold
Minimizar.TextScaled = true
local minimizado = false
Minimizar.MouseButton1Click:Connect(function()
    minimizado = not minimizado
    if minimizado then
        Frame.Size = UDim2.new(0, 320, 0, 60)
        JogadoresScroll.Visible = false
        Pesquisa.Visible = false
        MsgLabel.Visible = false
        Minimizar.Text = "🔼"
    else
        Frame.Size = UDim2.new(0, 320, 0, 460)
        JogadoresScroll.Visible = true
        Pesquisa.Visible = true
        MsgLabel.Visible = true
        Minimizar.Text = "🔽"
    end
end)

Pesquisa.Parent = Frame
Pesquisa.Size = UDim2.new(1, -10, 0, 30)
Pesquisa.Position = UDim2.new(0, 5, 0, 50)
Pesquisa.PlaceholderText = "Pesquisar jogador..."
Pesquisa.Text = ""
Pesquisa.TextScaled = true
Pesquisa.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
Pesquisa.TextColor3 = Color3.fromRGB(255, 255, 255)
Pesquisa.Font = Enum.Font.SourceSans
Pesquisa.ClearTextOnFocus = false

MsgLabel.Parent = Frame
MsgLabel.Size = UDim2.new(1, -10, 0, 20)
MsgLabel.Position = UDim2.new(0, 5, 0, 82)
MsgLabel.BackgroundTransparency = 1
MsgLabel.Text = ""
MsgLabel.TextColor3 = Color3.fromRGB(200,200,200)
MsgLabel.TextScaled = true
MsgLabel.Font = Enum.Font.SourceSans
MsgLabel.TextXAlignment = Enum.TextXAlignment.Left

JogadoresScroll.Parent = Frame
JogadoresScroll.Size = UDim2.new(1, -10, 1, -115)
JogadoresScroll.Position = UDim2.new(0, 5, 0, 105)
JogadoresScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
JogadoresScroll.ScrollBarThickness = 8
JogadoresScroll.BackgroundTransparency = 1

JogadoresLayout.Parent = JogadoresScroll
JogadoresLayout.SortOrder = Enum.SortOrder.LayoutOrder
JogadoresLayout.Padding = UDim.new(0, 6)

local function showMsg(text, timeSec)
    timeSec = timeSec or 2
    MsgLabel.Text = text
    delay(timeSec, function()
        if MsgLabel then
            MsgLabel.Text = ""
        end
    end)
end

local function tryAction(func)
    local ok, err = pcall(func)
    if not ok then
        showMsg("Erro: ".. tostring(err), 2.5)
    end
    return ok
end

local function adicionarJogador(j)
    if not j then return end
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 36)
    container.BackgroundTransparency = 1
    container.LayoutOrder = #JogadoresScroll:GetChildren()
    container.Parent = JogadoresScroll

    local nome = Instance.new("TextLabel")
    nome.Parent = container
    nome.Size = UDim2.new(0.42, 0, 1, 0)
    nome.Position = UDim2.new(0, 0, 0, 0)
    nome.BackgroundTransparency = 1
    nome.Text = j.Name
    nome.TextColor3 = Color3.fromRGB(230,230,230)
    nome.TextScaled = true
    nome.Font = Enum.Font.SourceSansBold
    nome.TextXAlignment = Enum.TextXAlignment.Left

    local buttonSize = UDim2.new(0.12, -4, 0.7, 0)
    local x = 0.43

    local function makeBtn(label, posX)
        local b = Instance.new("TextButton")
        b.Parent = container
        b.Size = buttonSize
        b.Position = UDim2.new(posX, 0, 0.15, 0)
        b.Text = label
        b.TextScaled = true
        b.Font = Enum.Font.SourceSans
        b.BackgroundColor3 = Color3.fromRGB(45,45,45)
        b.TextColor3 = Color3.fromRGB(255,255,255)
        return b
    end

    local btnKill = makeBtn("Kill", x); x = x + 0.13
    btnKill.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if j.Character and j.Character:FindFirstChild("Humanoid") then
                j.Character.Humanoid.Health = 0
            end
        end)
        if ok then showMsg("Kill em "..j.Name,2) end
    end)

    local btnFreeze = makeBtn("Freeze", x); x = x + 0.13
    btnFreeze.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if j.Character then
                local hrp = j.Character:FindFirstChild("HumanoidRootPart")
                local hum = j.Character:FindFirstChild("Humanoid")
                if hrp then hrp.Anchored = true end
                if hum then
                    hum.WalkSpeed = 0
                    hum.JumpPower = 0
                end
            end
        end)
        if ok then showMsg("Freeze em "..j.Name,2) end
    end)

    local btnUnfreeze = makeBtn("Unfreeze", x); x = x + 0.13
    btnUnfreeze.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if j.Character then
                local hrp = j.Character:FindFirstChild("HumanoidRootPart")
                local hum = j.Character:FindFirstChild("Humanoid")
                if hrp then hrp.Anchored = false end
                if hum then
                    hum.WalkSpeed = 16
                    hum.JumpPower = 50
                end
            end
        end)
        if ok then showMsg("Unfreeze em "..j.Name,2) end
    end)

    local btnTP = makeBtn("Ir", x); x = x + 0.13
    btnTP.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and j.Character and j.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = j.Character.HumanoidRootPart.CFrame + Vector3.new(3,0,0)
            end
        end)
        if ok then showMsg("Indo para "..j.Name,1.5) end
    end)

    local btnBring = makeBtn("Trazer", x); x = x + 0.13
    btnBring.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and j.Character and j.Character:FindFirstChild("HumanoidRootPart") then
                j.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + Vector3.new(3,0,0)
            end
        end)
        if ok then showMsg("Trazendo "..j.Name,1.5) end
    end)

    local btnHeal = makeBtn("Cura", x); x = x + 0.13
    btnHeal.MouseButton1Click:Connect(function()
        local ok = tryAction(function()
            if j.Character and j.Character:FindFirstChild("Humanoid") then
                local hum = j.Character.Humanoid
                hum.Health = hum.MaxHealth
            end
        end)
        if ok then showMsg("Curado "..j.Name,1.5) end
    end)
end

local function atualizarLista()
    for _, c in ipairs(JogadoresScroll:GetChildren()) do
        if not c:IsA("UIListLayout") then
            c:Destroy()
        end
    end
    JogadoresLayout.Parent = JogadoresScroll

    local count = 0
    for _, j in ipairs(game.Players:GetPlayers()) do
        if j ~= player and (Pesquisa.Text == "" or j.Name:lower():find(Pesquisa.Text:lower())) then
            adicionarJogador(j)
            count = count + 1
        end
    end
    JogadoresScroll.CanvasSize = UDim2.new(0, 0, 0, count * 44)
end

Pesquisa:GetPropertyChangedSignal("Text"):Connect(atualizarLista)
game.Players.PlayerAdded:Connect(atualizarLista)
game.Players.PlayerRemoving:Connect(atualizarLista)
atualizarLista()
