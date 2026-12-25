if not BaseModifier then return end
ModifierMedicFireImmunity = ModifierMedicFireImmunity or class(BaseModifier)
ModifierMedicFireImmunity._type = "ModifierMedicFireImmunity"
ModifierMedicFireImmunity.name_id = "none"
ModifierMedicFireImmunity.desc_id = "menu_cs_modifier_medic_fire_immunity"

function ModifierMedicFireImmunity:check(id, base, attack_data)
	if id == "CopDamage:damage_fire_invincibility" or id == "CopDamage:damage_fire_convert_to_bullet" then
		if not base or not base.has_tag or not base:has_tag("medic") then return false end
		if not attack_data or not attack_data.variant or attack_data.variant ~= "fire" then return false end
		if attack_data.is_molotov then return false end
		if attack_data.damage and attack_data.damage == 1 then return false end
		if not attack_data.weapon_unit then return false end
		local base = attack_data.weapon_unit:base()
		if not base._name_id then return false end
		if id == "CopDamage:damage_fire_invincibility" and base._name_id ~= "flamethrower_mk2" and base._name_id ~= "system" then return false end
		if id == "CopDamage:damage_fire_convert_to_bullet" and (base._name_id == "flamethrower_mk2" or base._name_id == "system") then return false end
	elseif id == "CopDamage:damage_dot_invincibility" then
		if not base or not base.has_tag or not base:has_tag("medic") then return false end
		if not attack_data or not attack_data.variant or attack_data.variant ~= "fire" then return false end
	else
		return false
	end
	return true
end
