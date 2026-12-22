local old_damage_dot = CopDamage.damage_dot
function CopDamage:damage_dot(attack_data)
	if debug then log("damage_dot " .. (attack_data.variant or "")) end
	if managers.modifiers:check("CopDamage:damage_dot_invincibility",self._unit:base(),attack_data) then return end
	return old_damage_dot(self, attack_data)
end

local old_damage_bullet = CopDamage.damage_bullet
function CopDamage:damage_bullet(attack_data)
	if debug then log("damage_bullet " .. (attack_data.variant or "")) end
	if managers.modifiers:check("CopDamage:damage_bullet_invincibility",self._unit:base(),attack_data) then return end
	return old_damage_bullet(self, attack_data)
end

local old_damage_fire = CopDamage.damage_fire
function CopDamage:damage_fire(attack_data)
	if debug then log("damage_fire " .. (attack_data.variant or "")) end
	--[[for k,v in pairs(attack_data) do
		log("  " .. k .. " " .. tostring(v))
	end]]
	if managers.modifiers:check("CopDamage:damage_fire_invincibility",self._unit:base(),attack_data) then return end
	if managers.modifiers:check("CopDamage:damage_fire_convert_to_bullet",self._unit:base(),attack_data) then return old_damage_bullet(self, attack_data) end
	return old_damage_fire(self, attack_data)
end

local old_damage_simple = CopDamage.damage_simple
function CopDamage:damage_simple(attack_data)
	if debug then log("damage_simple " .. (attack_data.variant or "")) end
	return old_damage_simple(self, attack_data)
end
