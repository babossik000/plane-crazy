local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local GridController = {}
GridController.Deadzone = 5 -- studs: порог, чтобы не дёргало около центра

-- Укажи сюда деталь (BasePart) камеры из твоей постройки
local function GetBuildCameraPart()
	local char = LocalPlayer.Character
	if not char then
		return nil
	end
	-- Пример поиска: замени имя на свою деталь/камеру в постройке
	return char:FindFirstChild("BuildCameraPart", true)
end

-- Возвращает относительные координаты (X, Y, Z) и дискретные оси (-1 / 0 / 1)
function GridController.ComputeGrid(targetPlayer)
	local camPart = GetBuildCameraPart()
	if not camPart or not targetPlayer or not targetPlayer.Character then
		return nil
	end

	local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not targetRoot then
		return nil
	end

	local aimPoint = targetRoot.Position + Vector3.new(0, 1.5, 0)
	local rel = camPart.CFrame:PointToObjectSpace(aimPoint)
	local dz = GridController.Deadzone

	local axisX = math.abs(rel.X) > dz and (rel.X > 0 and 1 or -1) or 0
	local axisY = math.abs(rel.Y) > dz and (rel.Y > 0 and 1 or -1) or 0
	-- В Roblox вперёд это -Z, поэтому инвертируем знак для удобства «вперёд/назад»
	local forwardDelta = -rel.Z
	local axisZ = math.abs(forwardDelta) > dz and (forwardDelta > 0 and 1 or -1) or 0

	return {
		offset = rel,
		axis = Vector3.new(axisX, axisY, axisZ),
	}
end

-- Пример текстовой подсказки под твои бинды
function GridController.GetKeyHint(axis)
	if not axis then
		return "Grid: --"
	end

	local keys = {}
	if axis.X > 0 then table.insert(keys, "Right") elseif axis.X < 0 then table.insert(keys, "Left") end
	if axis.Y > 0 then table.insert(keys, "Up") elseif axis.Y < 0 then table.insert(keys, "Down") end
	if axis.Z > 0 then table.insert(keys, "Forward") elseif axis.Z < 0 then table.insert(keys, "Back") end

	if #keys == 0 then
		return "Grid: Center"
	end
	return "Grid: " .. table.concat(keys, " + ")
end

return GridController
