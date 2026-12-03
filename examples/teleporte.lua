-- Teleporte com destino conhecido: o Shield só aceita se o jogador chegar naquele ponto.
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts#teleporte

-- notifyTeleportTo(src, x, y, z, raio, tempoMs): raio padrão 50 m, prazo padrão 15 s
RegisterNetEvent("casas:entrar", function(casaId)
	local src = source
	local casa = Casas[casaId]
	if not casa or not temChave(src, casaId) then return end

	exports['mengazo-shield']:notifyTeleportTo(src, casa.x, casa.y, casa.z, 30.0, 10000)
	TriggerClientEvent("casas:irPara", src, casaId)
end)

-- Se o servidor já manda as coordenadas no evento, o Shield lê o destino sozinho:
-- TriggerClientEvent("casas:irPara", src, vector3(casa.x, casa.y, casa.z))

-- Sem destino conhecido (um /tpway no marcador do mapa), use a janela simples.
-- Ela é mais fraca, porque aceita qualquer destino enquanto está aberta.
RegisterCommand("tpway", function(source)
	if not ehStaff(source) then return end
	exports['mengazo-shield']:notifyTeleport(source, 8000)
	TriggerClientEvent("staff:tpway", source)
end)
