if not BaseModifier then return end
ModifierCloakerImmunity = ModifierCloakerImmunity or class(BaseModifier)
ModifierCloakerImmunity._type = "ModifierCloakerImmunity"
ModifierCloakerImmunity.name_id = "none"
ModifierCloakerImmunity.desc_id = "menu_cs_modifier_cloaker_immunity"

function ModifierCloakerImmunity:check(id, base, attack_data)
	if id ~= "CopDamage:damage_dot_invincibility" then return false end
	if not base then return false end
	if not base.has_tag then return false end
	if not base:has_tag("spooc") then return false end
	if not attack_data then return false end
	if not attack_data.variant then return false end
	if not attack_data.variant == "poison" then return false end
	return true
end
