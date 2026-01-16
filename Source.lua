-- SCRIPT EDUCATIVO / DEMO
-- SOLO PARA PRACTICA EN JUEGOS PROPIOS

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
local frame = Instance.new("Frame", gui)

frame.Size = UDim2.new(0, 250, 0, 300)
frame.Position = UDim2.new(0.05, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0

-- Función botón
local function createButton(text, yPos, callback)
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(1, -20, 0, 35)
	btn.Position = UDim2.new(0, 10, 0, yPos)
	btn.Text = text
	btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.MouseButton1Click:Connect(callback)
end

-- 🔥 VELOCIDAD
createButton("Velocidad x5", 10, function()
	humanoid.WalkSpeed = 80
end)

-- 🕊️ FLY
local flying = false
createButton("Fly ON/OFF", 55, function()
	flying = not flying

	if flying then
		local bodyVelocity = Instance.new("BodyVelocity", root)
		bodyVelocity.Velocity = Vector3.new(0, 50, 0)
		bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
	else
		for _, v in pairs(root:GetChildren()) do
			if v:IsA("BodyVelocity") then
				v:Destroy()
			end
		end
	end
end)

-- 👻 NOCLIP
local noclip = false
createButton("NoClip ON/OFF", 100, function()
	noclip = not noclip
end)

game:GetService("RunService").Stepped:Connect(function()
	if noclip then
		for _, part in pairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

-- 👁️ ESP SIMULADO (NPCs en verde)
createButton("ESP NPCs", 145, function()
	for _, npc in pairs(workspace:GetChildren()) do
		if npc:FindFirstChild("Humanoid") and npc ~= character then
			local box = Instance.new("Highlight", npc)
			box.FillColor = Color3.fromRGB(0,255,0)
		end
	end
end)

-- 🚀 VELOCIDAD DE VUELO
createButton("Fly Speed x2", 190, function()
	root.Velocity = root.Velocity * 2
end)
