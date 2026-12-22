Hooks:PostHook(CrimeSpreeTweakData,"init_modifiers","init_more_modifiers",function(self, tweak_data)
	for _,v in ipairs(self.modifiers.loud) do
		if v.id == "medic_heal_2" then v.prerequisite = "medic_heal_1"
		elseif v.id == "dozer_2" then v.prerequisite = "dozer_1"
		elseif v.id == "medic_2" then v.prerequisite = "medic_1"
		elseif v.id == "shield_phalanx" then v.prerequisite = "shield_reflect"
		elseif v.id == "dozer_immunity" then v.prerequisite = "shield_reflect"
		elseif v.id == "cloaker_tear_gas" then
			v.prerequisite = "cloaker_smoke"
			v.data.damage[2] = "add"
			v.data.duration[2] = "add"
		end
	end
	for _,v in ipairs(self.modifiers.stealth) do
		if v.id == "pagers_2" then v.prerequisite = "pagers_1"
		elseif v.id == "pagers_3" then v.prerequisite = "pagers_2"
		elseif v.id == "pagers_4" then v.prerequisite = "pagers_3"
		elseif v.id == "civs_2" then v.prerequisite = "civs_1"
		elseif v.id == "civs_3" then v.prerequisite = "civs_2"
		elseif v.id == "conceal_2" then v.prerequisite = "conceal_1"
		end
	end

	table.insert(self.modifiers.stealth,{
		id = "civilian_pager",
		icon = "crime_spree_civs_killed",
		class = "ModifierCivilianPager",
		prerequisite = "civs_3",
		data = {}
	})

	table.insert(self.modifiers.loud,{
		id = "spook_immunity",
		icon = "crime_spree_spook_immunity",
		class = "ModifierCloakerImmunity",
		data = {}
	})

	table.insert(self.modifiers.loud,{
		id = "medic_fire_immunity",
		icon = "crime_spree_medic_fire_immunity",
		class = "ModifierMedicFireImmunity",
		data = {}
	})

	self.repeating_modifiers.loud = {
		{
			id = "medic_heal_rpt_",
			icon = "crime_spree_medic_speed",
			class = "ModifierHealSpeed",
			total_desc = "menu_cs_modifier_medic_heal_total",
			prerequisite = "medic_heal_2",
			data = {speed = {5,"add"}}},
		{
			id = "taser_overcharge_rpt_",
			icon = "crime_spree_taser_overcharge",
			class = "ModifierTaserOvercharge",
			total_desc = "menu_cs_modifier_taser_overcharge_total",
			prerequisite = "taser_overcharge",
			data = {speed = {10,"add"}}},
		{
			id = "medic_rpt_",
			icon = "crime_spree_more_medics",
			class = "ModifierMoreMedics",
			desc = "menu_cs_modifier_medics_one",
			total_desc = "menu_cs_modifier_medics_total",
			prerequisite = "medic_2",
			data = {inc = {1,"add"}}},
		{
			id = "dozer_rage_rpt_",
			icon = "crime_spree_dozer_rage",
			class = "ModifierDozerRage",
			prerequisite = "dozer_rage",
			data = {damage = {10,"add"}}},
		{
			id = "dozer_rpt_",
			icon = "crime_spree_more_dozers",
			class = "ModifierMoreDozers",
			desc = "menu_cs_modifier_dozers_one",
			total_desc = "menu_cs_modifier_dozers_total",
			prerequisite = "dozer_2",
			data = {inc = {1,"add"}}},
		{
			id = "medic_adrenaline_rpt_",
			icon = "crime_spree_medic_adrenaline",
			class = "ModifierMedicAdrenaline",
			prerequisite = "medic_adrenaline",
			data = {damage = {5,"add"}}},
		{
			id = "medic_rage_rpt_",
			icon = "crime_spree_medic_rage",
			class = "ModifierMedicRage",
			total_desc = "menu_cs_modifier_medic_rage_total",
			prerequisite = "medic_rage",
			data = {damage = {10,"add"}}},
		{
			id = "tazer_rpt_",
			icon = "crime_spree_more_tazers",
			class = "ModifierMoreTazers",
			data = {inc = {1,"add"}}},
		{
			id = "cloaker_tear_gas_rpt_",
			icon = "crime_spree_cloaker_tear_gas_double",
			class = "ModifierCloakerTearGas",
			desc = "menu_cs_modifier_cloaker_tear_gas_double",
			total_desc = "menu_cs_modifier_cloaker_tear_gas_double_total",
			prerequisite = "cloaker_tear_gas",
			data = {
				damage = {30,"add"},
				duration = {2,"add"},
				damage_track = {100,"add"},
				duration_track = {20,"add"}
			}},
		{
			id = "cloaker_dodge_",
			icon = "crime_spree_cloaker_dodge",
			class = "ModifierCloakerDodge",
			stacking = "hyper",
			data = {
				chance = {20,"add"},
				base = {20,"none"}
			}},
	}
	self.repeating_modifiers.stealth = {
		{
			id = "conceal_rpt_",
			icon = "crime_spree_concealment",
			class = "ModifierLessConcealment",
			prerequisite = "conceal_2",
			data = {conceal = {1,"add"}}},
	}
end)

