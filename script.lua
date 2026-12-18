local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new())
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EchoSpecGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 1000
ScreenGui.Parent = game:GetService("CoreGui")

local FULL_SIZE = UDim2.new(0, 270, 0, 280)
local MIN_SIZE = UDim2.new(0, 270, 0, 40)

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 270, 0, 0)
Frame.Position = UDim2.new(0.5, -135, 0.5, -140)
Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Frame.BorderSizePixel = 0
Frame.ClipsDescendants = true
Frame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = Frame

local FrameStroke = Instance.new("UIStroke")
FrameStroke.Color = Color3.fromRGB(150, 0, 255)
FrameStroke.Thickness = 2
FrameStroke.Transparency = 0.4
FrameStroke.Parent = Frame

local FrameScale = Instance.new("UIScale")
FrameScale.Scale = 0.92
FrameScale.Parent = Frame

-- Заголовок
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 110, 0, 25)
TitleLabel.Position = UDim2.new(0, 12, 0, 8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Echo Spec"
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = Frame

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 0, 160)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 60, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 150))
})
TitleGradient.Parent = TitleLabel

TweenService:Create(
	TitleGradient,
	TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
	{ Rotation = 360 }
):Play()

-- Расстояние от камеры до выбранного игрока (справа от Echo Spec)
local DistanceLabel = Instance.new("TextLabel")
DistanceLabel.Size = UDim2.new(0, 72, 0, 25)
DistanceLabel.Position = UDim2.new(1, -142, 0, 8)
DistanceLabel.BackgroundTransparency = 1
DistanceLabel.Text = "-- m"
DistanceLabel.TextXAlignment = Enum.TextXAlignment.Right
DistanceLabel.TextColor3 = Color3.fromRGB(190, 150, 255)
DistanceLabel.TextSize = 13
DistanceLabel.Font = Enum.Font.GothamMedium
DistanceLabel.Parent = Frame

-- Кнопки управления окном
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 25, 0, 25)
CloseButton.Position = UDim2.new(1, -35, 0, 8)
CloseButton.BackgroundColor3 = Color3.fromRGB(100, 0, 150)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 14
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = Frame
Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(0, 5)

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 25, 0, 25)
MinimizeButton.Position = UDim2.new(1, -65, 0, 8)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(50, 0, 75)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 14
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Parent = Frame
Instance.new("UICorner", MinimizeButton).CornerRadius = UDim.new(0, 5)

-- Поле выбранного игрока
local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Size = UDim2.new(1, -24, 0, 24)
SelectedLabel.Position = UDim2.new(0, 12, 0, 40)
SelectedLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
SelectedLabel.Text = "Target: none"
SelectedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
SelectedLabel.TextSize = 13
SelectedLabel.Font = Enum.Font.Gotham
SelectedLabel.Parent = Frame
Instance.new("UICorner", SelectedLabel).CornerRadius = UDim.new(0, 6)

-- Список игроков на сервере
local PlayerList = Instance.new("ScrollingFrame")
PlayerList.Size = UDim2.new(1, -24, 0, 145)
PlayerList.Position = UDim2.new(0, 12, 0, 72)
PlayerList.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
PlayerList.BorderSizePixel = 0
PlayerList.ScrollBarThickness = 4
PlayerList.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerList.Parent = Frame
Instance.new("UICorner", PlayerList).CornerRadius = UDim.new(0, 8)

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 4)
ListLayout.Parent = PlayerList

local ListPadding = Instance.new("UIPadding")
ListPadding.PaddingTop = UDim.new(0, 6)
ListPadding.PaddingLeft = UDim.new(0, 6)
ListPadding.PaddingRight = UDim.new(0, 6)
ListPadding.PaddingBottom = UDim.new(0, 6)
ListPadding.Parent = PlayerList

-- Кнопка Spec
local SpecButton = Instance.new("TextButton")
SpecButton.Size = UDim2.new(1, -24, 0, 40)
SpecButton.Position = UDim2.new(0, 12, 0, 228)
SpecButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SpecButton.Text = "Spec: OFF"
SpecButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpecButton.TextSize = 15
SpecButton.Font = Enum.Font.GothamBold
SpecButton.Parent = Frame
Instance.new("UICorner", SpecButton).CornerRadius = UDim.new(0, 8)

local SpecStroke = Instance.new("UIStroke")
SpecStroke.Color = Color3.fromRGB(150, 0, 255)
SpecStroke.Thickness = 1.5
SpecStroke.Transparency = 0.4
SpecStroke.Parent = SpecButton

-- Состояние поворота камеры (от твоего лица)
local SelectedPlayer = nil
local SpecActive = false
local SpecConnection = nil
local AIM_SMOOTHNESS = 0.22

local function UpdateDistance()
	if not SelectedPlayer or not SelectedPlayer.Parent then
		DistanceLabel.Text = "-- m"
		return
	end

	local targetChar = SelectedPlayer.Character
	local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	local currentCam = workspace.CurrentCamera
	if not targetRoot or not currentCam then
		DistanceLabel.Text = "-- m"
		return
	end

	local dist = (currentCam.CFrame.Position - targetRoot.Position).Magnitude
	DistanceLabel.Text = string.format("%.0f m", dist)
end

local function StopSpec()
	SpecActive = false
	SpecButton.Text = "Spec: OFF"
	SpecButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

	if SpecConnection then
		SpecConnection:Disconnect()
		SpecConnection = nil
	end
end

local function StartSpec(targetPlayer)
	if not targetPlayer or targetPlayer == LocalPlayer then
		return
	end

	StopSpec()
	SpecActive = true
	SpecButton.Text = "Spec: ON (" .. targetPlayer.Name .. ")"
	SpecButton.BackgroundColor3 = Color3.fromRGB(150, 0, 255)

	SpecConnection = RunService.RenderStepped:Connect(function()
		if not SpecActive or not SelectedPlayer or not SelectedPlayer.Parent then
			StopSpec()
			return
		end

		local targetChar = SelectedPlayer.Character
		local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
		if not targetRoot then
			return
		end

		local currentCam = workspace.CurrentCamera
		local camPos = currentCam.CFrame.Position
		local aimPoint = targetRoot.Position + Vector3.new(0, 1.5, 0)
		local desiredCFrame = CFrame.lookAt(camPos, aimPoint)

		currentCam.CFrame = currentCam.CFrame:Lerp(desiredCFrame, AIM_SMOOTHNESS)
	end)
end

-- Постоянное обновление дистанции до выбранного игрока
local DistanceConnection = RunService.RenderStepped:Connect(UpdateDistance)

-- Пересчёт списка игроков
local function RefreshPlayerList()
	for _, child in ipairs(PlayerList:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, 0, 0, 28)
			btn.BackgroundColor3 = (plr == SelectedPlayer) and Color3.fromRGB(110, 0, 190) or Color3.fromRGB(30, 30, 30)
			btn.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"
			btn.TextColor3 = Color3.fromRGB(255, 255, 255)
			btn.TextSize = 12
			btn.Font = Enum.Font.Gotham
			btn.Parent = PlayerList
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

			btn.MouseButton1Click:Connect(function()
				SelectedPlayer = plr
				SelectedLabel.Text = "Target: " .. plr.Name
				UpdateDistance()
				RefreshPlayerList()
				if SpecActive then
					StartSpec(SelectedPlayer)
				end
			end)
		end
	end

	task.wait()
	PlayerList.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 12)
end

Players.PlayerAdded:Connect(RefreshPlayerList)
Players.PlayerRemoving:Connect(function(plr)
	if plr == SelectedPlayer then
		SelectedPlayer = nil
		SelectedLabel.Text = "Target: none"
		DistanceLabel.Text = "-- m"
		StopSpec()
	end
	RefreshPlayerList()
end)

RefreshPlayerList()

SpecButton.MouseButton1Click:Connect(function()
	if SpecActive then
		StopSpec()
	elseif SelectedPlayer then
		StartSpec(SelectedPlayer)
	else
		SelectedLabel.Text = "Select a player first!"
	end
end)

-- Перетаскивание окна
local dragging = false
local dragStart, startPos

Frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Анимация открытия
TweenService:Create(Frame, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = FULL_SIZE }):Play()
TweenService:Create(FrameScale, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = 1 }):Play()

-- Плавное закрытие
local Closing = false
CloseButton.MouseButton1Click:Connect(function()
	if Closing then
		return
	end
	Closing = true
	StopSpec()
	if DistanceConnection then
		DistanceConnection:Disconnect()
		DistanceConnection = nil
	end

	local closeSizeTween = TweenService:Create(
		Frame,
		TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
		{ Size = UDim2.new(0, 270, 0, 0) }
	)
	local closeScaleTween = TweenService:Create(
		FrameScale,
		TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
		{ Scale = 0.92 }
	)
	local closeStrokeTween = TweenService:Create(
		FrameStroke,
		TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Transparency = 1 }
	)

	closeSizeTween:Play()
	closeScaleTween:Play()
	closeStrokeTween:Play()

	closeSizeTween.Completed:Connect(function()
		ScreenGui:Destroy()
	end)
end)

-- Плавное сворачивание/разворачивание
local Minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
	if Closing then
		return
	end
	Minimized = not Minimized
	MinimizeButton.Text = Minimized and "+" or "-"

	if not Minimized then
		DistanceLabel.Visible = true
		SelectedLabel.Visible = true
		PlayerList.Visible = true
		SpecButton.Visible = true
	end

	local tween = TweenService:Create(
		Frame,
		TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = Minimized and MIN_SIZE or FULL_SIZE }
	)
	tween:Play()

	if Minimized then
		tween.Completed:Connect(function()
			if Minimized and not Closing then
				DistanceLabel.Visible = false
				SelectedLabel.Visible = false
				PlayerList.Visible = false
				SpecButton.Visible = false
			end
		end)
	end
end)
