if _G.ModifierMoreMedics and not _G.ModifierMoreMedics.total_localization then
	_G.ModifierMoreMedics.total_localization = "menu_cs_modifier_medics_total"
end
if _G.ModifierMoreDozers and not _G.ModifierMoreMedics.total_localization then
	_G.ModifierMoreDozers.total_localization = "menu_cs_modifier_dozers_total"
end
if _G.ModifierMedicRage and not _G.ModifierMedicRage.total_localization then
	_G.ModifierMedicRage.total_localization = "menu_cs_modifier_medic_rage_total"
end
if _G.ModifierTaserOvercharge and not _G.ModifierTaserOvercharge.total_localization then
	_G.ModifierTaserOvercharge.total_localization = "menu_cs_modifier_taser_overcharge_total"
end
if _G.ModifierHealSpeed and not _G.ModifierHealSpeed.total_localization then
	_G.ModifierHealSpeed .total_localization = "menu_cs_modifier_medic_heal_total"
end

Hooks:Add("LocalizationManagerPostInit","parametrise_modifiers", function(loc)
	LocalizationManager:add_localized_strings({
		["menu_cs_modifier_medics"] = "$inc; additional medics are allowed into the level",
		["menu_cs_modifier_dozers"] = "$inc; additional Bulldozers are allowed into the level",
		["menu_cs_modifier_medics_total"] = "(Total: +$inc; medics)",
		["menu_cs_modifier_dozers_total"] = "(Total: +$inc; Bulldozers)",
		["menu_cs_modifier_medic_rage_total"] = "(Total: +$damage;%)",
		["menu_cs_modifier_taser_overcharge_total"] = "(Total: +$speed;%)",
		["menu_cs_modifier_medic_heal_total"] = "(Total: +$inc;%)",
		["menu_cs_modifier_civilian_pager"] = "Killing civilians activates their pagers",
		["menu_cs_modifier_more_tazers"] = "$inc; additional tasers are allowed into the level",
		["menu_cs_modifier_cloaker_immunity"] = "Cloakers are immune to poison damage",
	})
end)

Hooks:OverrideFunction(CrimeSpreeManager, "get_loud_modifiers", function(self)
	return self:_get_modifiers("loud", tweak_data.crime_spree.max_modifiers_displayed, true)
end)
