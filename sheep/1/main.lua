local lurker = require "../lurker"

local speed = 500
X, Y = 0, 0

function love.load()
end

function love.update(dt)
	lurker.update()
	if love.keyboard.isDown("right") then
		X = X + speed * dt
	end
	if love.keyboard.isDown("left") then
		X = X - speed * dt
	end
	if love.keyboard.isDown("up") then
		Y = Y - speed * dt
	end
	if love.keyboard.isDown("down") then
		Y = Y + speed * dt
	end
end

function love.draw()
	if X > 200 then
		love.graphics.setColor(100, 0, 0, 1)
	end
	love.graphics.rectangle("fill", X, Y, 200, 150)
end
