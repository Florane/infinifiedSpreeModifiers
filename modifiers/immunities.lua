local old_damage_dot = CopDamage.damage_dot

function CopDamage:damage_dot(attack_data)
	if managers.modifiers:check("CopDamage:CloakerImmunity",self._unit:base(),attack_data) then return end
	old_damage_dot(self, attack_data)
end
