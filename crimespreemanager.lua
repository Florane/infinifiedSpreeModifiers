--always assume repeating modifiers
local __modifiers_to_select = CrimeSpreeManager.modifiers_to_select
function CrimeSpreeManager:modifiers_to_select(table_name,_,...)
	return __modifiers_to_select(self,table_name,true,...)
end

