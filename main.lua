
local rect = {}

function love.load()
	rect.x = 100
	rect.y = 100
	rect.width = 70
	rect.height = 90
	rect.speed = 100
end

function love.update(dt)
	rect.x = rect.x + rect.speed * dt
end

function love.draw()
	love.graphics.rectangle("line",  rect.x, rect.y, rect.width, rect.height)
end
