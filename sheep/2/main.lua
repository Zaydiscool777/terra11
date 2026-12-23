
local fruits

function love.load()
	fruits = {"apple", "banana"}
	table.insert(fruits, "pear")
	table.insert(fruits, "ananas")
	table.remove(fruits, 2)
	fruits[1] = "tomato"
end

function love.update()

end

function love.draw()
	for i = 1, #fruits do
		love.graphics.print(fruits[i], 10, i * 15 + 10)
	end
	for k, v in ipairs(fruits) do
		love.graphics.print(k .. v, 100, k * 15 + 10)
	end
end
