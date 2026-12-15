-- Obby Adventure
-- Kill Brick System

local Workspace = game:GetService("Workspace")

local mapFolder = Workspace:WaitForChild("GeneratedMap")

local connectedBricks = {}

local function onKillBrickTouched(hit)
  local character = hit:FindFirstAncestorOfClass("Model")

  if not character then
    return
  end

  local humanoid = character:FindFirstChildOfClass("Humanoid")

  if humanoid then
    humanoid.Health = 0
  end
end

local function connectKillBricks(object)
  if not object:IsA("BasePart") then
    return
  end

  if not object.Name:match("^KillBrick_") then
    return
  end

  if connectedBricks[object] then
    return
  end

  connectedBricks[object] = true

  object.Touched:Connect(onKillBrickTouched)
end

-- Connect new kill bricks
mapFolder.ChildAdded:Connect(connectKillBricks)
-- Connect existing kill bricks
for _, object in ipairs(mapFolder:GetChildren()) do
  connectKillBricks(object)
end



print("Kill Brick System: Connected")
