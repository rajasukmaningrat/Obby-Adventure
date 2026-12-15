-- Obby Adventure
-- Checkpoint System

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local mapFolder = Workspace:WaitForChild("GeneratedMap")

local connectedCheckpoints = {}

local function onCheckpointTouched(hit, checkpoint)
  local character = hit:FindFirstAncestorOfClass("Model")

  if not character then 
    return
  end

  local humanoid = character:FindFirstChildOfClass("Humanoid")

  if not humanoid or humanoid.Health <= 0 then
    return
  end

  local player = Players:GetPlayerFromCharacter(character)

  if not player then
    return
  end

  if player.RespawnLocation == checkpoint then
    return
  end

  player.RespawnLocation = checkpoint

  print(player.Name .. " reached " .. checkpoint.Name)
end

local function connectCheckpoint (object)
  if not object:IsA("SpawnLocation") then
    return
  end

  if not object.Name:match("^Checkpoint_") then
    return
  end

  if connectedCheckpoints[object] then
    return
  end

  connectedCheckpoints[object] = true

  object.Touched:Connect(function(hit)
    onCheckpointTouched(hit, object)
  end)
end

-- connect new checkpoint
mapFolder.ChildAdded:Connect(connectCheckpoint)

-- connect existing checkpoint
for _, object in ipairs(mapFolder:GetChildren()) do
  connectCheckpoint(object)
end

print("Checkpoint System: Connected")