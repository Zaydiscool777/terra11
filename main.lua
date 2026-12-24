local lurker = require "lurker"

local pos = {0, 0}
local TILELEN = 50

local OnKey = {}
function OnKey.left() pos[1] = pos[1] - 1 end
function OnKey.right() pos[1] = pos[1] + 1 end
function OnKey.up() pos[2] = pos[2] + 1 end
function OnKey.down() pos[2] = pos[2] - 1 end
setmetatable(OnKey, {
	__index = function(_, _k)
		return function()
			-- warn("key doesn't exist: ", k)
		end
	end
})

local objs = {
	['.'] = false;
	['#'] = love.graphics.newImage("assets/wall.png");
	['p'] = love.graphics.newImage("assets/player.png");
	['o'] = love.graphics.newImage("assets/crate.png")
}

local function fromload(l)
	local i_ = {}
	for i in l:gmatch("(.-)\r?\n") do
		local j_ = {}
		for j = 1, #i do
			table.insert(j_, loadmap[i:sub(j, j)])
		end
		table.insert(i_, j_)
	end
	return i_
end

local load = fromload [[
#####
#p..#
#...#
#####
]]

function love.update()
	lurker.update()
	-- local width, height = love.graphics.getDimensions()
end

function love.draw()
--[[ 
	for ky, row in ipairs(load) do
		for kx, v in ipairs(row) do
			if v then
				love.graphics.draw(
					v,
					(kx - 1) * TILELEN,
					(ky - 1) * TILELEN
				)
			end
		end
	end
	love.graphics.draw(
		playerImage,
		pos[1] * TILELEN,
		- pos[2] * TILELEN
	)
 ]]
end

function love.keypressed(key, _, _)
	OnKey[key]()
end
