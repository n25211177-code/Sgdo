local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Создаём модели
local function CreateCustomModels()
    local ModelsFolder = Instance.new("Folder")
    ModelsFolder.Name = "CustomModels"
    ModelsFolder.Parent = Workspace
    
    -- MINECRAFT
    local minecraftModel = Instance.new("Model")
    minecraftModel.Name = "MinecraftSkin"
    minecraftModel.Parent = ModelsFolder
    
    local mc_head = Instance.new("Part")
    mc_head.Shape = Enum.PartType.Block
    mc_head.Size = Vector3.new(1, 1, 1)
    mc_head.Color = Color3.fromRGB(220, 135, 101)
    mc_head.Material = Enum.Material.Plastic
    mc_head.CanCollide = false
    mc_head.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 2, 0)
    mc_head.Parent = minecraftModel
    
    local mc_body = Instance.new("Part")
    mc_body.Shape = Enum.PartType.Block
    mc_body.Size = Vector3.new(1, 1.5, 0.5)
    mc_body.Color = Color3.fromRGB(74, 144, 226)
    mc_body.Material = Enum.Material.Plastic
    mc_body.CanCollide = false
    mc_body.CFrame = mc_head.CFrame - Vector3.new(0, 1.5, 0)
    mc_body.Parent = minecraftModel
    
    local mc_leftArm = Instance.new("Part")
    mc_leftArm.Shape = Enum.PartType.Block
    mc_leftArm.Size = Vector3.new(0.4, 1.5, 0.4)
    mc_leftArm.Color = Color3.fromRGB(220, 135, 101)
    mc_leftArm.Material = Enum.Material.Plastic
    mc_leftArm.CanCollide = false
    mc_leftArm.CFrame = mc_body.CFrame + Vector3.new(-0.8, -0.3, 0)
    mc_leftArm.Parent = minecraftModel
    
    local mc_rightArm = Instance.new("Part")
    mc_rightArm.Shape = Enum.PartType.Block
    mc_rightArm.Size = Vector3.new(0.4, 1.5, 0.4)
    mc_rightArm.Color = Color3.fromRGB(220, 135, 101)
    mc_rightArm.Material = Enum.Material.Plastic
    mc_rightArm.CanCollide = false
    mc_rightArm.CFrame = mc_body.CFrame + Vector3.new(0.8, -0.3, 0)
    mc_rightArm.Parent = minecraftModel
    
    local mc_leftLeg = Instance.new("Part")
    mc_leftLeg.Shape = Enum.PartType.Block
    mc_leftLeg.Size = Vector3.new(0.4, 1.5, 0.4)
    mc_leftLeg.Color = Color3.fromRGB(87, 68, 53)
    mc_leftLeg.Material = Enum.Material.Plastic
    mc_leftLeg.CanCollide = false
    mc_leftLeg.CFrame = mc_body.CFrame + Vector3.new(-0.3, -1.5, 0)
    mc_leftLeg.Parent = minecraftModel
    
    local mc_rightLeg = Instance.new("Part")
    mc_rightLeg.Shape = Enum.PartType.Block
    mc_rightLeg.Size = Vector3.new(0.4, 1.5, 0.4)
    mc_rightLeg.Color = Color3.fromRGB(87, 68, 53)
    mc_rightLeg.Material = Enum.Material.Plastic
    mc_rightLeg.CanCollide = false
    mc_rightLeg.CFrame = mc_body.CFrame + Vector3.new(0.3, -1.5, 0)
    mc_rightLeg.Parent = minecraftModel
    
    -- ZELENSKY
    local zelenskyModel = Instance.new("Model")
    zelenskyModel.Name = "ZelenskySkin"
    zelenskyModel.Parent = ModelsFolder
    
    local z_head = Instance.new("Part")
    z_head.Shape = Enum.PartType.Ball
    z_head.Size = Vector3.new(1, 1, 1)
    z_head.Color = Color3.fromRGB(255, 200, 150)
    z_head.Material = Enum.Material.Plastic
    z_head.CanCollide = false
    z_head.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 2, 0)
    z_head.Parent = zelenskyModel
    
    local z_hair = Instance.new("Part")
    z_hair.Shape = Enum.PartType.Ball
    z_hair.Size = Vector3.new(1.1, 0.6, 1.1)
    z_hair.Color = Color3.fromRGB(255, 220, 0)
    z_hair.Material = Enum.Material.Plastic
    z_hair.CanCollide = false
    z_hair.CFrame = z_head.CFrame + Vector3.new(0, 0.5, 0)
    z_hair.Parent = zelenskyModel
    
    local z_body = Instance.new("Part")
    z_body.Shape = Enum.PartType.Block
    z_body.Size = Vector3.new(1, 1.5, 0.5)
    z_body.Color = Color3.fromRGB(0, 150, 50)
    z_body.Material = Enum.Material.Plastic
    z_body.CanCollide = false
    z_body.CFrame = z_head.CFrame - Vector3.new(0, 1.5, 0)
    z_body.Parent = zelenskyModel
    
    -- PUTIN
    local putinModel = Instance.new("Model")
    putinModel.Name = "PutinSkin"
    putinModel.Parent = ModelsFolder
    
    local p_head = Instance.new("Part")
    p_head.Shape = Enum.PartType.Ball
    p_head.Size = Vector3.new(1, 1, 1)
    p_head.Color = Color3.fromRGB(220, 190, 160)
    p_head.Material = Enum.Material.Plastic
    p_head.CanCollide = false
    p_head.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 2, 0)
    p_head.Parent = putinModel
    
    local p_hair = Instance.new("Part")
    p_hair.Shape = Enum.PartType.Ball
    p_hair.Size = Vector3.new(1.1, 0.6, 1.1)
    p_hair.Color = Color3.fromRGB(40, 40, 40)
    p_hair.Material = Enum.Material.Plastic
    p_hair.CanCollide = false
    p_hair.CFrame = p_head.CFrame + Vector3.new(0, 0.5, 0)
    p_hair.Parent = putinModel
    
    local p_body = Instance.new("Part")
    p_body.Shape = Enum.PartType.Block
    p_body.Size = Vector3.new(1.2, 1.5, 0.5)
    p_body.Color = Color3.fromRGB(100, 100, 120)
    p_body.Material = Enum.Material.Plastic
    p_body.CanCollide = false
    p_body.CFrame = p_head.CFrame - Vector3.new(0, 1.5, 0)
    p_body.Parent = putinModel
    
    -- HITLER
    local hitlerModel = Instance.new("Model")
    hitlerModel.Name = "HitlerSkin"
    hitlerModel.Parent = ModelsFolder
    
    local h_head = Instance.new("Part")
    h_head.Shape = Enum.PartType.Ball
    h_head.Size = Vector3.new(1, 1, 1)
    h_head.Color = Color3.fromRGB(210, 180, 150)
    h_head.Material = Enum.Material.Plastic
    h_head.CanCollide = false
    h_head.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 2, 0)
    h_head.Parent = hitlerModel
    
    local h_hair = Instance.new("Part")
    h_hair.Shape = Enum.PartType.Ball
    h_hair.Size = Vector3.new(1.1, 0.6, 1.1)
    h_hair.Color = Color3.fromRGB(20, 20, 20)
    h_hair.Material = Enum.Material.Plastic
    h_hair.CanCollide = false
    h_hair.CFrame = h_head.CFrame + Vector3.new(0, 0.5, 0)
    h_hair.Parent = hitlerModel
    
    local h_body = Instance.new("Part")
    h_body.Shape = Enum.PartType.Block
    h_body.Size = Vector3.new(1.1, 1.5, 0.5)
    h_body.Color = Color3.fromRGB(30, 30, 30)
    h_body.Material = Enum.Material.Plastic
    h_body.CanCollide = false
    h_body.CFrame = h_head.CFrame - Vector3.new(0, 1.5, 0)
    h_body.Parent = hitlerModel
    
    return {
        Minecraft = minecraftModel,
        Zelensky = zelenskyModel,
        Putin = putinModel,
        Hitler = hitlerModel
    }
end

local CustomModels = CreateCustomModels()

print("✓ Все модели созданы успешно!")
for name, model in pairs(CustomModels) do
    print("  - " .. name .. " загружена")
end
