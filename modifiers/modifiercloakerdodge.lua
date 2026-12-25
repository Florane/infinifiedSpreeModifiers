if not BaseModifier then return end
ModifierCloakerDodge = ModifierCloakerDodge or class(BaseModifier)
ModifierCloakerDodge._type = "ModifierCloakerDodge"
ModifierCloakerDodge.default_value = "chance"
ModifierCloakerDodge.name_id = "none"
ModifierCloakerDodge.desc_id = "menu_cs_modifier_cloaker_dodge"
ModifierCloakerDodge.total_localization = "menu_cs_modifier_cloaker_dodge_total"

function ModifierCloakerDodge:get_dodge_chance()
	return 1-1/(1+(self:value()/(100-self:value("base"))))
end

function ModifierCloakerDodge:check(id, base, attack_data)
	if id ~= "CopDamage:damage_bullet_invincibility" and id ~= "CopDamage:damage_fire_invincibility" then return false end
	if not base then return false end
	if not base.has_tag then return false end
	if not base:has_tag("spooc") then return false end
	if math.random() > self:get_dodge_chance() then return false end
	return true
end
