function ModifiersManager:check(id, ...)
	for _, category in pairs(self._modifiers) do
		for _, modifier in ipairs(category) do
			if modifier.check then
				if modifier:check(id, ...) then return true end
			end
		end
	end
	return false
end
