local Sides = {
	{
		name = "Ukraine",
		spawn = CPos.New(23, 0), entry = CPos.New(23, 3),
		approach = CPos.New(23, 21), target = CPos.New(39, 23),
		waves = {
			{ "btr4", "bulat", "e1", "e3.ukraine", "uavop" },
			{ "oplot", "gepard", "btr4", "e1", "uavop" },
			{ "bulat", "bohdana", "e1", "e3.ukraine", "uavop" }
		}
	},
	{
		name = "England",
		spawn = CPos.New(24, 55), entry = CPos.New(24, 52),
		approach = CPos.New(24, 35), target = CPos.New(40, 33),
		waves = {
			{ "2tnk", "jeep", "1tnk", "e1", "e3" },
			{ "2tnk", "arty", "jeep", "e1", "e3" },
			{ "2tnk", "2tnk", "apc", "e1", "e3" }
		}
	},
	{
		name = "USSR",
		spawn = CPos.New(43, 0), entry = CPos.New(43, 3),
		approach = CPos.New(43, 22), target = CPos.New(26, 23),
		waves = {
			{ "3tnk", "3tnk", "apc", "e1", "e3" },
			{ "4tnk", "ftrk", "e1", "e3", "shok" },
			{ "3tnk", "v2rl", "apc", "e1", "e3" }
		}
	},
	{
		name = "Russia",
		spawn = CPos.New(43, 55), entry = CPos.New(43, 52),
		approach = CPos.New(43, 36), target = CPos.New(26, 33),
		waves = {
			{ "3tnk", "ttnk", "apc", "e1", "e3" },
			{ "4tnk", "ftrk", "3tnk", "e1", "shok" },
			{ "3tnk", "ttnk", "v2rl", "e1", "e3" }
		}
	}
}

local CameraCenter = CPos.New(33, 28)
local CameraPeriod = DateTime.Seconds(55)
local WaveInterval = DateTime.Seconds(12)
local MaxUnits = 20

local function SendWave(side)
	side.units = Utils.Where(side.units, function(unit) return not unit.IsDead end)
	if #side.units + #side.waves[side.wave] <= MaxUnits then
		-- The map bounds clip the staging rows at every camera zoom.
		local units = Reinforcements.Reinforce(side.player, side.waves[side.wave], { side.spawn }, 8, function(unit)
			unit.MoveIntoWorld(side.entry)
			unit.Move(side.approach, 2)
			unit.AttackMove(side.target, 2)
			Trigger.OnIdle(unit, function(actor) actor.Hunt() end)
		end)
		Utils.Do(units, function(unit) table.insert(side.units, unit) end)
		side.wave = side.wave % #side.waves + 1
	end

	Trigger.AfterDelay(WaveInterval, function() SendWave(side) end)
end

WorldLoaded = function()
	Camera.Position = Map.CenterOfCell(CameraCenter)
	Utils.Do(Sides, function(side)
		side.player = Player.GetPlayer(side.name)
		side.units = {}
		side.wave = 1
		SendWave(side)
	end)
end

Tick = function()
	local phase = 2 * math.pi * (DateTime.GameTime % CameraPeriod) / CameraPeriod
	local offset = WVec.New(math.floor(1450 * math.sin(phase)), math.floor(900 * math.sin(2 * phase)), 0)
	Camera.Position = Map.CenterOfCell(CameraCenter) + offset
end
