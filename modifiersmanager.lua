function ModifiersManager:check(id, ...)
	for _, category in pairs(self._modifiers) do
		for _, modifier in ipairs(category) do
			if modifier.check then
				return modifier:check(id, ...)
			end
		end
	end
end
