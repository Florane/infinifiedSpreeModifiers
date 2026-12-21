--[[
	not the prettiest way, but this does seem to be the best way to do per-modifier localization
	and i get to prettify existing code!
	and i get to easily add total description to repeats of existing modifiers!
]]
Hooks:OverrideFunction(CrimeSpreeManager,"make_modifier_description",function(self,modifier_id,with_total)
	local modifier = self:get_modifier(modifier_id) or {}
	local modifier_class = _G[modifier.class]

	local params = {}
	for key, dat in pairs(modifier.data) do params[key] = dat[1] end
	local desc = managers.localization:text(modifier.desc or modifier_class.desc_id, params)

	if with_total and (modifier_class.total_localization or modifier.total_desc) then
		local data = managers.crime_spree:get_modifier_stack_data(modifier_class._type)
		local params = {}

		for key, value in pairs(data) do
			if type(value) == "number" then
				params[key] = managers.experience:cash_string(value or 0, "")
			end
		end

		params.value = params.value or params[modifier_class.default_value]
		if modifier.stacking then
			if modifier.stacking == "hyper" then params.value = math.ceil((1-1/(1+(data[modifier_class.default_value]/(100-data["base"]))))*10000)/100 end
		end
		desc = desc .. " " .. managers.localization:text(modifier.total_desc or modifier_class.total_localization, params)
	end

	return desc
end)

Hooks:Add("LocalizationManagerPostInit","parametrise_modifiers", function(loc)
	LocalizationManager:add_localized_strings({
		["menu_cs_modifier_medics_one"] = "One additional medic is allowed into the level",
		["menu_cs_modifier_dozers_one"] = "One additional Bulldozer is allowed into the level",
		["menu_cs_modifier_medics_total"] = "(Total: +$inc; medics)",
		["menu_cs_modifier_dozers_total"] = "(Total: +$inc; Bulldozers)",
		["menu_cs_modifier_medic_rage_total"] = "(Total: +$damage;%)",
		["menu_cs_modifier_taser_overcharge_total"] = "(Total: +$speed;%)",
		["menu_cs_modifier_medic_heal_total"] = "(Total: +$speed;%)",
		["menu_cs_modifier_medic_adrenaline_total"] = "(Total: +$damage;%)",
		["menu_cs_modifier_civilian_pager"] = "Killing civilians activates their pagers",
		["menu_cs_modifier_more_tazers"] = "One additional taser is allowed into the level",
		["menu_cs_modifier_cloaker_immunity"] = "Cloakers are immune to poison damage",
		["menu_cs_modifier_cloaker_tear_gas_double"] = "Tear gas grenades dropped by cloakers deal $damage_track;% more damage and last $duration_track;% longer",
		["menu_cs_modifier_cloaker_tear_gas_double_total"] = "(Total: +$damage_track;% damage, +$duration_track;% duration)",
		["menu_cs_modifier_cloaker_dodge"] = "Cloakers have a $chance;% chance to dodge bullets",
		["menu_cs_modifier_cloaker_dodge_total"] = "(Total: $value;%)",
		["menu_cs_modifier_medic_fire_immunity"] = "Medics are immune to fire"
	})
end)

Hooks:OverrideFunction(CrimeSpreeManager, "get_loud_modifiers", function(self)
	return self:_get_modifiers("loud", tweak_data.crime_spree.max_modifiers_displayed, true)
end)
