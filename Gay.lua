local Env = {}
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Constantes de cores
local COLORS = {
    WHITE = Color3.fromRGB(255, 255, 255),
    BLACK = Color3.fromRGB(0, 0, 0),
    PURPLE_LIGHT = Color3.fromRGB(147, 51, 234),  -- Roxo principal
    PURPLE_MEDIUM = Color3.fromRGB(168, 85, 247), -- Roxo médio
    PURPLE_DARK = Color3.fromRGB(126, 34, 206),   -- Roxo escuro
}

-- Função melhorada com tratamento de tipos
local function GetIcon(iconId)
    if type(iconId) == 'string' and not iconId:find('rbxassetid://') then
        return "rbxassetid://" .. iconId
    elseif type(iconId) == 'number' then
        return "rbxassetid://" .. iconId
    else
        return iconId
    end
end

-- Função melhorada com validação
local function CreateTween(info)
    if not info.v or not info.t or not info.s or not info.d or not info.g then
        warn("[CreateTween] Parâmetros inválidos")
        return nil
    end
    return TweenService:Create(
        info.v, 
        TweenInfo.new(info.t, Enum.EasingStyle[info.s], Enum.EasingDirection[info.d]), 
        info.g
    )
end

-- Função de arraste refatorada e melhorada
local function MakeDraggable(guiElement)
    local dragging = false
    local dragStart = nil
    local startPosition = nil
    local dragConnection = nil

    guiElement.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = guiElement.Position
        end
    end)

    guiElement.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            if dragConnection then
                dragConnection:Disconnect()
            end
        end
    end)

    guiElement.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragging and dragStart and startPosition then
                if not dragConnection then
                    dragConnection = UserInputService.InputChanged:Connect(function(moveInput)
                        if dragging and moveInput == input then
                            local delta = moveInput.Position - dragStart
                            local newPos = UDim2.new(
                                startPosition.X.Scale, 
                                startPosition.X.Offset + delta.X,
                                startPosition.Y.Scale, 
                                startPosition.Y.Offset + delta.Y
                            )
                            
                            local tween = CreateTween({
                                v = guiElement,
                                t = 0.3,
                                s = "Quad",
                                d = "Out",
                                g = {Position = newPos}
                            })
                            if tween then tween:Play() end
                        end
                    end)
                end
            end
        end
    end)
end

-- Função para criar botão de clique com constantes
local function CreateClickButton(parent)
    local button = Instance.new("TextButton")
    button.Name = "ClickButton"
    button.Parent = parent
    button.BackgroundColor3 = COLORS.WHITE
    button.BackgroundTransparency = 1.0
    button.BorderColor3 = COLORS.BLACK
    button.BorderSizePixel = 0
    button.Size = UDim2.new(1, 0, 1, 0)
    button.Font = Enum.Font.SourceSans
    button.Text = ""
    button.TextColor3 = COLORS.BLACK
    button.TextSize = 14
    return button
end

-- Efeito de clique refatorado com cores roxas
local function PlayClickEffect(clickedElement, parent)
    local mouse = game.Players.LocalPlayer:GetMouse()
    
    local relativeX = mouse.X - clickedElement.AbsolutePosition.X
    local relativeY = mouse.Y - clickedElement.AbsolutePosition.Y
    
    -- Validação de bounds
    if relativeX < 0 or relativeY < 0 or 
       relativeX > clickedElement.AbsoluteSize.X or 
       relativeY > clickedElement.AbsoluteSize.Y then
        return
    end
    
    local circle = Instance.new("Frame")
    circle.Parent = parent
    circle.BackgroundColor3 = COLORS.PURPLE_LIGHT
    circle.BackgroundTransparency = 0.5
    circle.BorderSizePixel = 0
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.Position = UDim2.new(0, relativeX, 0, relativeY)
    circle.Size = UDim2.new(0, 0, 0, 0)
    circle.ZIndex = 10
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = circle
    
    local tween = CreateTween({
        v = circle,
        t = 1,
        s = "Quad",
        d = "Out",
        g = {
            Size = UDim2.new(0, clickedElement.AbsoluteSize.X * 1.5, 0, clickedElement.AbsoluteSize.X * 1.5),
            BackgroundTransparency = 1
        }
    })
    
    if tween then
        tween.Completed:Connect(function()
            circle:Destroy()
        end)
        tween:Play()
    end
end

-- Efeito de clique com gradiente roxo (verde e azul foram mudados para roxo)
local function PlayClickEffectGradient(clickedElement, parent)
    local mouse = game.Players.LocalPlayer:GetMouse()
    
    local relativeX = mouse.X - clickedElement.AbsolutePosition.X
    local relativeY = mouse.Y - clickedElement.AbsolutePosition.Y
    
    if relativeX < 0 or relativeY < 0 or 
       relativeX > clickedElement.AbsoluteSize.X or 
       relativeY > clickedElement.AbsoluteSize.Y then
        return
    end
    
    local circle = Instance.new("Frame")
    circle.Parent = parent
    circle.BackgroundColor3 = COLORS.PURPLE_LIGHT
    circle.BackgroundTransparency = 0.5
    circle.BorderSizePixel = 0
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.Position = UDim2.new(0, relativeX, 0, relativeY)
    circle.Size = UDim2.new(0, 0, 0, 0)
    circle.ZIndex = 10
    
    -- Gradiente com tons de roxo (substituindo verde e azul)
    local gradient = Instance.new("UIGradient")
    gradient.Parent = circle
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, COLORS.PURPLE_LIGHT),
        ColorSequenceKeypoint.new(0.5, COLORS.PURPLE_MEDIUM),
        ColorSequenceKeypoint.new(1, COLORS.PURPLE_DARK)
    }
    gradient.Rotation = 48
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = circle
    
    local tween = CreateTween({
        v = circle,
        t = 1,
        s = "Quad",
        d = "Out",
        g = {
            Size = UDim2.new(0, clickedElement.AbsoluteSize.X * 1.5, 0, clickedElement.AbsoluteSize.X * 1.5),
            BackgroundTransparency = 1
        }
    })
    
    if tween then
        tween.Completed:Connect(function()
            circle:Destroy()
        end)
        tween:Play()
    end
end

-- Resto do código continua aqui...
local Khaw = Instance.new("ScreenGui")
Khaw.Name = "Khaw"
Khaw.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
