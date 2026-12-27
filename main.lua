-- local lurker = require "lurker"

local TILELEN = 50

local STEP = {
	up = {0, -1};
	down = {0, 1};
	left = {-1, 0};
	right = {1, 0};
}

local moves = {}
-- index by y first! then x.
local grid = {}

local Object = {}
Object.__index = Object

function Object.new(ch, image)
	return setmetatable({
		char = ch;
		image = image;
		dir = nil -- "up", "down", "left", "right", or nil
	}, Object)
end

local images = {
	['#'] = love.graphics.newImage("assets/wall.png");
	['p'] = love.graphics.newImage("assets/player.png");
	['*'] = love.graphics.newImage("assets/crate.png");
	['o'] = love.graphics.newImage("assets/target.png")
}

local aliases = setmetatable({
	['#'] = {'#'};
	['p'] = {'p'};
	['*'] = {'*'};
	['o'] = {'o'};
	['@'] = {'o', '*'};
}, {
	__index = function() return {} end
})

local layers = {
	['#'] = 1;
	['p'] = 1;
	['*'] = 1;
	['o'] = 2;
}

local function cell(x, y)
	grid[y] = grid[y] or {}
	grid[y][x] = grid[y][x] or {}
	return grid[y][x]
end

function Object:put(x, y)
	table.insert(cell(x, y), self)
end

function Object:remove(x, y)
	local objs = cell(x, y)
	for i, o in ipairs(objs) do
		if o == self then
			table.remove(objs, i)
			return
		end
	end
end

local function to(x, y, d)
	return x + STEP[d][1], y + STEP[d][2]
end

-- loops over object, x, y; only those matching ch, if it is given.
-- The list is made up front, so the grid can be changed inside the loop.
function Object.iter(ch)
	local found = {}
	for y, row in pairs(grid) do
		for x, os in pairs(row) do
			for _, o in ipairs(os) do
				if not ch or o.char == ch or ch:match(o.char) then
					table.insert(found, {o, x, y})
				end
			end
		end
	end
	local i = 0
	return function()
		i = i + 1
		local f = found[i]
		if f then
			return f[1], f[2], f[3]
		end
	end
end

local function fromload(l)
	grid = {}
	local y = 0
	for line in l:gmatch("(.-)\r?\n") do
		y = y + 1
		for x = 1, #line do
			local ch = line:sub(x, x)
			for _, i in ipairs(aliases[ch]) do
				Object.new(i, images[i]):put(x, y)
			end
		end
	end
end

local function rule()
	-- [ > p | * ] -> [ > p | > * ]
	for p, x, y in Object.iter("p") do
		if p.dir then
			for _, o in ipairs(cell(to(x, y, p.dir))) do
				if o.char == '*' then
					o.dir = p.dir
				end
			end
		end
	end
end

-- todo: layers
local function move()
	local none -- as in none moved
	repeat
		none = true
		for o, x, y in Object.iter() do
			if o.dir then
				local blocked = false
				local xo, yo = to(x, y, o.dir)
				for _, i in ipairs(cell(xo, yo)) do
					if layers[o.char] == layers[i.char] then
						blocked = true
						break
					end
				end
				if not blocked then
					o:remove(x, y)
					o:put(xo, yo)
					o.dir = nil
					none = false
				end
			end
		end
	until none
	-- blocks
	for o in Object.iter() do
		o.dir = nil
	end
end

local function turn(dir)
	local old = {}
	for o, x, y in Object.iter() do
		old[y] = old[y] or {}
		old[y][x] = old[y][x] or {}
		local copy = setmetatable({}, Object)
		for k, v in pairs(o) do
			copy[k] = v
		end
		table.insert(old[y][x], copy)
	end
	table.insert(moves, old)
	for p in Object.iter('p') do
		p.dir = dir
	end
end

local on_key = {}
for dir in pairs(STEP) do
	on_key[dir] = function()
		turn(dir)
		rule()
		move()
	end
end
function on_key.z()
	local old = table.remove(moves)
	if old then grid = old end
end

fromload [[
####..
#.o#..
#..###
#@p..#
#..*.#
#..###
####..
]]

local mx, my = 0, 0
function love.update()
	-- lurker.update()
	mx, my = 0, #grid
	for _, i in ipairs(grid) do
		if mx < #i then mx = #i end
	end
	local done = true
	for _, x, y in Object.iter('*') do
		local off = true
		for _, o in ipairs(grid[y][x]) do
			if o.char == 'o' then
				off = false
				break
			end
		end
		if off then
			done = false
			break
		end
	end
	if done then
		print("you did it!")
		os.exit()
	end
end

function love.draw()
	love.graphics.clear(255, 238, 204)
	local width, height = love.graphics.getDimensions()
	for o, x, y in Object.iter() do
		love.graphics.draw(o.image,
			(x - 1) * TILELEN + (width - mx * TILELEN) / 2,
			(y - 1) * TILELEN + (height - my * TILELEN) / 2)
	end
end

function love.keypressed(key)
	if on_key[key] then on_key[key]() end
end
