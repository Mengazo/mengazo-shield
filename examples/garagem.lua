-- Veículo criado pelo client (garagem, mobília, props de trabalho).
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts#spawn-de-veículos-objetos-e-peds

-- authorizeSpawn(src, modelo, quantidade, tempoMs)
-- quantidade padrão 10 (teto 100), tempoMs padrão 10 s (teto 30 s)
RegisterNetEvent("garagem:retirar", function(placa)
	local src = source
	local veiculo = buscarVeiculo(src, placa)
	if not veiculo then return end

	exports['mengazo-shield']:authorizeSpawn(src, veiculo.modelo, 1, 10000)
	TriggerClientEvent("garagem:criar", src, veiculo)
end)

-- Garagem em que o SERVIDOR cria com CreateVehicle: quem cria de fato é um client perto
-- do ponto, nem sempre quem pediu. Use -1 e o modelo.
local function criarNoServidor(veiculo, x, y, z, heading)
	exports['mengazo-shield']:authorizeSpawn(-1, veiculo.modelo, 1, 10000)
	return CreateVehicle(GetHashKey(veiculo.modelo), x, y, z, heading, true, true)
end

-- Mobília: vários modelos de uma vez.
local function liberarMobilia(src)
	exports['mengazo-shield']:authorizeSpawnBatch(src, {
		{ model = "prop_chair_01a", count = 4 },
		{ model = "prop_table_03",  count = 1 },
		{ model = 0, count = 2 },   -- 2 de qualquer modelo
	}, 15000)
end
