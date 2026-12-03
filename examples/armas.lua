-- Inventário que entrega arma pelo client.
-- Arma dada pelo servidor (GiveWeaponToPed no servidor) já tem origem e dispensa isto.
-- Documentação: https://shield.mengazo.com/docs/integracao-scripts#armas

-- você entrega do seu jeito; o Shield só fica sabendo
exports['mengazo-shield']:allowWeapon(src, "WEAPON_PISTOL")

-- ou deixe o Shield entregar pelo servidor (arma, munição, já na mão?)
exports['mengazo-shield']:giveWeapon(src, "WEAPON_PISTOL", 250, true)

-- tirou a arma do jogador
exports['mengazo-shield']:disallowWeapon(src, "WEAPON_PISTOL")

-- recarga pelo servidor; devolve false se a arma não é dele
local ok = exports['mengazo-shield']:reloadWeapon(src, "WEAPON_PISTOL", 60)
if not ok then devolverMunicao(src) end

-- arma da lista negra liberada para um evento
exports['mengazo-shield']:allowWeapon(src, "WEAPON_MINIGUN")
-- fim do evento
exports['mengazo-shield']:disallowWeapon(src, "WEAPON_MINIGUN")
