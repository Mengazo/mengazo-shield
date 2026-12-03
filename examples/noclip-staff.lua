-- Noclip da staff: estado que liga e desliga.
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts#ações-notifyaction-e-clearaction

local emNoclip = {}

RegisterCommand("nc", function(source)
	if not ehStaff(source) then return end

	emNoclip[source] = not emNoclip[source]
	if emNoclip[source] then
		exports['mengazo-shield']:notifyAction(source, "noclip")
	else
		exports['mengazo-shield']:clearAction(source, "noclip")
	end
	TriggerClientEvent("staff:noclip", source, emNoclip[source])
end)

AddEventHandler("playerDropped", function() emNoclip[source] = nil end)

-- Sem um momento claro de desligar? Passe um tempo e renove enquanto o estado durar:
-- exports['mengazo-shield']:notifyAction(src, "invisible", 25000)
