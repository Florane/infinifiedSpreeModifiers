Hooks:PreHook(HudIconsTweakData,"init","init_more_icons",function(self)
	local side = 128
	local texture = "guis/dlcs/drm/textures/pd2/crime_spree/modifiers_atlas_3"
	self.crime_spree_more_tazers = {texture = texture, texture_rect = {0*side, 0*side, side, side}}
	self.crime_spree_medic_fire_immunity = {texture = texture, texture_rect = {1*side, 0*side, side, side}}
	self.crime_spree_spook_immunity = {texture = texture, texture_rect = {2*side, 0*side, side, side}}
	self.crime_spree_cloaker_dodge = {texture = texture, texture_rect = {3*side, 0*side, side, side}}
	self.crime_spree_cloaker_tear_gas_double = {texture = texture, texture_rect = {0*side, 1*side, side, side}}
end)

