local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 1. Create the ScreenGui and TextButton automatically
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoThrowGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local button = Instance.new("TextButton")
button.Name = "ToggleButton"
button.Size = UDim2.new(0, 140, 0, 50)
button.Position = UDim2.new(0.5, -70, 0.1, 0) -- Top-center of screen
button.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 20
button.Text = "OFF"
button.Parent = screenGui

-- Round the button corners
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = button

-- 2. Loop & Toggle Logic
local isOn = false

local function runLoop()
	while isOn do
		local character = player.Character or player.CharacterAdded:Wait()

		if character then
			character:MoveTo(Vector3.new(25, 5, -38))
		end
		task.wait(0.5)
		if not isOn then
			break
		end

		local remotes = ReplicatedStorage:WaitForChild("Remotes")
		remotes:WaitForChild("Throw_Start"):InvokeServer()
		task.wait(0.5)
		if not isOn then
			break
		end

		remotes:WaitForChild("Throw_Resolve"):InvokeServer(1)
		task.wait(0.5)
		if not isOn then
			break
		end

		remotes:WaitForChild("Throw_Complete"):InvokeServer()
		task.wait(1)
	end
end

button.MouseButton1Click:Connect(function()
	isOn = not isOn

	if isOn then
		button.Text = "ON"
		button.BackgroundColor3 = Color3.fromRGB(60, 200, 90)
		task.spawn(runLoop)
	else
		button.Text = "OFF"
		button.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
	end
end)
