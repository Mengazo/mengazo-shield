-- Banir por script, gravar a tela e saber quando alguém é banido.
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts#ban-vídeo-e-evento-de-ban

-- Banir pelo Shield: mesmo caminho do ban automático (site, vídeo, conta e PC).
-- O motivo só aparece para a staff; o jogador vê apenas o ID do ban.
local ok, resultado = exports['mengazo-shield']:banPlayer(source, "Dinheiro duplicado no caixa")
if ok then
	print("banido, ID " .. resultado)
else
	print("ban recusado: " .. resultado)   -- inactive, player_offline, already_banned, rate_limited...
end

-- Gravar a tela: 10 s antes do pedido e 5 s depois.
-- Só existe "antes" se a gravação já estava ligada (startReplay).
exports['mengazo-shield']:captureVideo(source, 10, 5, function(result)
	if result.ok then
		print(("clipe %s: %s"):format(result.id, result.url))
	else
		print("sem clipe: " .. result.error)
	end
end, { title = "Report #42" })

-- Evento de ban. Use AddEventHandler, nunca RegisterNetEvent nesse nome.
AddEventHandler("mengazo_shield:playerBanned", function(source, reason, data)
	if GetInvokingResource() ~= "mengazo-shield" then return end

	-- data.banId, data.origin, data.name, data.frameworkId, data.identifiers
	if source then
		registrarNoMeuLog(data.frameworkId, reason, data.banId)
	end
end)
