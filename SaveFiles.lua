local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear Folder de saves si no existe
local savesFolder = ReplicatedStorage:FindFirstChild("Saves")
if not savesFolder then
    savesFolder = Instance.new("Folder")
    savesFolder.Name = "Saves"
    savesFolder.Parent = ReplicatedStorage
end

-- Crear ScreenGui independiente
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FileGui"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 95)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -47)
mainFrame.BackgroundTransparency = 0
mainFrame.BackgroundColor3 = Color3.fromRGB(42,42,42)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- TopBar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 20)
topBar.BackgroundColor3 = Color3.fromRGB(52,52,52)
topBar.Position = UDim2.new(0,0,0,0)
topBar.Parent = mainFrame

-- Título
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundTransparency = 1
title.Text = "Save File"
title.TextSize = 8
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = false
title.Parent = topBar

-- Botones de TopBar
local closeBtn = Instance.new("ImageButton")
closeBtn.Size = UDim2.new(0, 12, 0, 12)
closeBtn.Position = UDim2.new(1, -20, 0, 2)
closeBtn.Image = "rbxassetid://5054663650"
closeBtn.BackgroundTransparency = 1
closeBtn.Parent = topBar

local minimizeBtn = Instance.new("ImageButton")
minimizeBtn.Size = UDim2.new(0, 12, 0, 12)
minimizeBtn.Position = UDim2.new(1, -40, 0, 2)
minimizeBtn.Image = "rbxassetid://5034768003"
minimizeBtn.BackgroundTransparency = 1
minimizeBtn.Parent = topBar

-- Content
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1,0,1,-20)
content.Position = UDim2.new(0,0,0,20)
content.BackgroundColor3 = Color3.fromRGB(42,42,42)
content.BackgroundTransparency = 0.2
content.Parent = mainFrame

-- TextLabel
local nameLabel = Instance.new("TextLabel")
nameLabel.Text = "Name"
nameLabel.Size = UDim2.new(0,60,0,20)
nameLabel.Position = UDim2.new(0,10,0,10)
nameLabel.BackgroundTransparency = 1
nameLabel.TextColor3 = Color3.new(1,1,1)
nameLabel.Parent = content

-- TextBox
local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(0,220,0,20)
nameBox.Position = UDim2.new(0,70,0,10)
nameBox.ClipsDescendants = true
nameBox.BackgroundColor3 = Color3.fromRGB(60,60,60)
nameBox.TextColor3 = Color3.new(1,1,1)
nameBox.Text = ""
nameBox.Parent = content

-- Botones Save/Open
local saveBtn = Instance.new("TextButton")
saveBtn.Text = "Save"
saveBtn.Size = UDim2.new(0,80,0,25)
saveBtn.Position = UDim2.new(0,10,0,40)
saveBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
saveBtn.TextColor3 = Color3.new(1,1,1)
saveBtn.Parent = content

local openBtn = Instance.new("TextButton")
openBtn.Text = "Open"
openBtn.Size = UDim2.new(0,80,0,25)
openBtn.Position = UDim2.new(0,100,0,40)
openBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
openBtn.TextColor3 = Color3.fromRGB(100,100,100) -- inicial gris porque no hay save
openBtn.Parent = content

-- Función minimizar
local minimized = false
local originalSize = mainFrame.Size

minimizeBtn.MouseButton1Click:Connect(function()
	if not minimized then
		for _, child in ipairs(mainFrame:GetChildren()) do
			if child ~= topBar then
				child.Visible = false
			end
		end
		mainFrame:TweenSize(UDim2.new(0,300,0,20), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
		minimized = true
	else
		for _, child in ipairs(mainFrame:GetChildren()) do
			child.Visible = true
		end
		mainFrame:TweenSize(originalSize, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
		minimized = false
	end
end)

-- Función cerrar con animación de minimizar + fade
closeBtn.MouseButton1Click:Connect(function()
	for _, child in ipairs(mainFrame:GetChildren()) do
		if child ~= topBar and child ~= closeBtn and child ~= minimizeBtn and child ~= title then
			child.Visible = false
		end
	end
	mainFrame:TweenSize(UDim2.new(0,300,0,20), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
	task.wait(0.3)
	local fadeTween = TweenService:Create(mainFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1})
	fadeTween:Play()
	fadeTween.Completed:Wait()
	screenGui:Destroy()
end)

-- Función Save
saveBtn.MouseButton1Click:Connect(function()
	local existing = savesFolder:FindFirstChild("MySave")
	if existing then existing:Destroy() end

	local saveValue = Instance.new("StringValue")
	saveValue.Name = "MySave"
	saveValue.Value = nameBox.Text
	saveValue.Parent = savesFolder

	if nameBox.Text ~= "" then
		openBtn.TextColor3 = Color3.new(1,1,1)
	else
		openBtn.TextColor3 = Color3.fromRGB(100,100,100)
	end
end)

-- Función Open
openBtn.MouseButton1Click:Connect(function()
	local saved = savesFolder:FindFirstChild("MySave")
	if saved and saved.Value ~= "" then
		nameBox.Text = saved.Value
		openBtn.TextColor3 = Color3.new(1,1,1)
	else
		nameBox.Text = ""
		openBtn.TextColor3 = Color3.fromRGB(100,100,100)
	end
end)

-- Inicializar botón Open
local initialSave = savesFolder:FindFirstChild("MySave")
if initialSave and initialSave.Value ~= "" then
	openBtn.TextColor3 = Color3.new(1,1,1)
else
	openBtn.TextColor3 = Color3.fromRGB(100,100,100)
end
