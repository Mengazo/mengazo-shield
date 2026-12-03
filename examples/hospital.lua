-- Cura feita pelo hospital, no server.lua do seu script.
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts

RegisterNetEvent("hospital:tratar", function()
	local src = source
	if not estaNoHospital(src) then return end              -- 1. confira se o jogador pode

	exports['mengazo-shield']:notifyAction(src, "heal")     -- 2. avise o Shield
	TriggerClientEvent("hospital:aplicarCura", src)         -- 3. mande o client executar
end)

-- A conferência do passo 1 é sua: um evento que avisa o Shield sem conferir nada
-- libera a ação para qualquer um que disparar o evento.
