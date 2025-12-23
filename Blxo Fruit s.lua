local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- SERVICES
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- WINDOW
local Window = Rayfield:CreateWindow({
	Name = "Tutorial Script Hub",
	LoadingTitle = "Tutorial Script Hub",
	LoadingSubtitle = "by Rolo",
	ConfigurationSaving = {
		Enabled = true,
		FileName = "Big Hub"
	}
})

-- VARIABLES
local selectedIsland = nil
local tweenSpeed = 50
local teleportEnabled = false

-- FARM STATE
local AutoFarm = false
local FarmWeapon = "Level"

local Islands = {
	["Icream Island"] = Vector3.new(-1269.93, 8.5, 98.11),
	["Taki"] = Vector3.new(-16217.75, 8.5, 480.28)
}

-- TWEEN TELEPORT
local function TweenTeleport(destination)
	local character = player.Character or player.CharacterAdded:Wait()
	local hrp = character:WaitForChild("HumanoidRootPart")

	local distance = (hrp.Position - destination).Magnitude
	local tweenInfo = TweenInfo.new(distance / tweenSpeed, Enum.EasingStyle.Linear)

	local tween = TweenService:Create(hrp, tweenInfo, {
		CFrame = CFrame.new(destination)
	})
	tween:Play()
end

--------------------------------------------------
-- FARM TAB
--------------------------------------------------
local FarmingTab = Window:CreateTab("Farming", 4483362458)

FarmingTab:CreateDropdown({
	Name = "Select Farm",
	Options = {"Level", "Bone", "BloxFruit"},
	CurrentOption = {"Level"},
	MultipleOptions = false,
	Flag = "FarmDropdown",
	Callback = function(options)
		FarmWeapon = options[1]
	end
})

FarmingTab:CreateToggle({
	Name = "Start Farm",
	CurrentValue = false,
	Flag = "StartFarm",
	Callback = function(value)
		AutoFarm = value
		Rayfield:Notify({
			Title = "Farm",
			Content = value and "Auto Farm Enabled" or "Auto Farm Disabled",
			Duration = 2
		})
	end
})

--------------------------------------------------
-- LOCAL PLAYER TAB
--------------------------------------------------
local LocalPlayerTab = Window:CreateTab("LocalPlayer", 4483362458)

LocalPlayerTab:CreateSlider({
	Name = "Tween Speed",
	Range = {10, 350},
	Increment = 10,
	Suffix = "Speed",
	CurrentValue = 50,
	Flag = "TweenSpeed",
	Callback = function(value)
		tweenSpeed = value
	end
})

LocalPlayerTab:CreateDropdown({
	Name = "Select Island",
	Options = {"Icream Island", "Taki"},
	CurrentOption = {"Icream Island"},
	MultipleOptions = false,
	Flag = "IslandDropdown",
	Callback = function(options)
		selectedIsland = options[1]
	end
})

LocalPlayerTab:CreateToggle({
	Name = "Teleport To Island",
	CurrentValue = false,
	Flag = "TeleportToggle",
	Callback = function(value)
		teleportEnabled = value
		if value and selectedIsland then
			TweenTeleport(Islands[selectedIsland])
		end
	end
})
