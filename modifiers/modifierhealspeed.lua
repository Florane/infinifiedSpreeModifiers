Hooks:PostHook(ModifierHealSpeed,"get_cooldown_multiplier","get_cooldown_multiplier_override",function(self)
	return 100/(self:value()+100)
end)
