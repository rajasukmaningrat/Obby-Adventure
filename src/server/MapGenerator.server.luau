-- Obby Adventure
-- Procedural Map Generator
-- Studio: Rajo interactive

local Workspace = game:GetService("Workspace")

local STAGE_COUNT = 20
local PLATFORM_PER_STAGE = 3

local PLATFORM_SIZE = Vector3.new(12, 2, 12)
local PLATFORM_GAP_DISTANCE = 14
local STAGE_DISTANCE = 42

-- create or reset only the folder owned by this generator.
local oldMap = Workspace:FindFirstChild("GeneratedMap")

if oldMap then
  oldMap:Destroy()
end

local mapFolder = Instance.new("Folder")
mapFolder.Name = "GeneratedMap"
mapFolder.Parent = Workspace

local function createPart(name, size, position, color, material)
  local part = Instance.new("Part")

  part.Name = name
  part.Size = size
  part.Position = position
  part.Anchored = true
  part.Color = color
  part.Material = material or Enum.Material.SmoothPlastic

  part.TopSurface = Enum.SurfaceType.Smooth
  part.BottomSurface = Enum.SurfaceType.Smooth
  part.Parent = mapFolder

  return part
end

-- Starting area
createPart(
  "StartingPlatform",
  Vector3.new(30, 2, 30),
  Vector3.new(0, 0, 0),
  Color3.fromRGB(60, 190, 120)
)

-- player spawn
local spawn = Instance.new("SpawnLocation")
spawn.Name = "PlayerSpawn"
spawn.Size = Vector3.new(8, 1, 8)
spawn.Position = Vector3.new(0, 2, 0)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Parent = mapFolder

-- Generate 20 stages
for stage = 1, STAGE_COUNT do 
  local hue = (stage - 1) / STAGE_COUNT
  local stageColor = Color3.fromHSV(hue, 0.8, 1)

  for step = 1, PLATFORM_PER_STAGE do
    local distance = 
      21
      + ((stage - 1) * STAGE_DISTANCE)
      + ((step - 1) * PLATFORM_GAP_DISTANCE)
    
    local xOffset = ({-5, 0, 5})[step]
    local height = ({3, 5, 3})[step]

    createPart(
      string.format("Stage_%02d_Platform_%02d", stage, step),
      PLATFORM_SIZE,
      Vector3.new(xOffset, height, -distance),
      stageColor
    )

    if step == 3 then
      local checkpoint = Instance.new("SpawnLocation")

      checkpoint.Name = string.format("Checkpoint_Stage_%02d", stage)
      checkpoint.Size = Vector3.new(6, 1, 6)
      checkpoint.Position = Vector3.new(xOffset, height + 1.5, -distance)
      checkpoint.Anchored = true
      checkpoint.Neutral = true
      checkpoint.Duration = 0
      checkpoint.Color = Color3.fromRGB(50, 255, 100)
      checkpoint.Material = Enum.Material.Neon
      checkpoint.Parent = mapFolder
    end

    -- create kill brick on the second platform
    if step == 2 then
      local killxOffset = (stage % 2 == 0) and 3 or -3

      createPart(
        string.format("KillBrick_Stage_%02d", stage),
        Vector3.new(5, 1, 5),
        Vector3.new(killxOffset, height + 1.5, -distance),
        Color3.fromRGB(255, 40, 40),
        Enum.Material.Neon
      )
    end
  end
end

-- finish area
local finishDistance = 
  21
  + ((STAGE_COUNT - 1) * STAGE_DISTANCE)
  + (PLATFORM_PER_STAGE * PLATFORM_GAP_DISTANCE)
  + 10

createPart(
  "FinishPlatform",
  Vector3.new(30, 2, 30),
  Vector3.new(0, 3, -finishDistance),
  Color3.fromRGB(255, 210, 50),
  Enum.Material.Neon
)

print("============")
print("OBBY ADVENTURE MAP GENERATED")
print('Stage ' .. STAGE_COUNT)
print("Platforms:", STAGE_COUNT * PLATFORM_PER_STAGE)
print("Kill Bricks:", STAGE_COUNT)
print("=============")
