# Mengazo Shield: anticheat para FiveM

**[shield.mengazo.com](https://shield.mengazo.com)** · [Documentação](https://shield.mengazo.com/docs) · [Guias](https://shield.mengazo.com/guias) · [Discord](https://discord.gg/HYuVu67ptD)

O Mengazo Shield é um anticheat para servidores FiveM de GTA RP, feito pela [Mengazo](https://mengazo.com). Ele confere pelo servidor o que o cheat não consegue esconder (dano, posição, entidade criada, evento chamado), grava em vídeo a tela do jogador em todo ban automático e reconhece o que os scripts da sua cidade fazem para não banir quem joga limpo.

Este repositório tem exemplos de integração em Lua e links para a documentação. O código do anticheat não fica aqui: a licença e o download são pelo [site](https://shield.mengazo.com/#precos).

## O que ele faz

- **Pega pelo servidor.** Noclip, teleporte, speed hack, godmode, aimbot, magic bullet, menu de cheat, executor de Lua, trigger de evento e spawn de veículo, prop e ped são conferidos do lado do servidor.
- **Prova em vídeo.** Todo ban automático vem com o flagrante, no painel do jogo (`/shield`), no site e no Discord.
- **Não bane quem joga limpo.** O `/god` do admin, o noclip da staff, a garagem e a cura do hospital são reconhecidos pela origem. Sinal fraco vai para revisão com a prova.
- **Leve com a cidade cheia.** O custo não sobe quando o servidor enche.
- **Ban por conta e por PC (HWID)**, com importação da lista de banidos do anticheat antigo.
- **Bases:** vRP, vRPex, Creative, ESX, QBCore, Qbox e base própria, reconhecidas sozinhas.
- **Preço em real:** planos por cidade com Pix ou cartão, login pelo Discord, primeira instalação gratuita e suporte em português.

## Documentação

| Página | Assunto |
|---|---|
| [Instalação](https://shield.mengazo.com/docs/instalacao) | OneSync, licença, ordem de start depois do framework, atualização |
| [Configuração](https://shield.mengazo.com/docs/configuracao) | framework, staff, armas e veículos da cidade, avisos no Discord |
| [Integração com scripts](https://shield.mengazo.com/docs/integracao-scripts) | exports para curar, teleportar, criar veículo e entregar arma sem falso positivo |
| [Staff e bypass](https://shield.mengazo.com/docs/staff-e-bypass) | papéis da staff e as formas de isentar um jogador |
| [Comandos](https://shield.mengazo.com/docs/comandos) | comandos do console (txAdmin ou terminal) |
| [Problemas comuns](https://shield.mengazo.com/docs/problemas-comuns) | licença, OneSync, ban por engano e como resolver |

## Exemplos de integração

Todo export é chamado no **lado servidor** do seu script: o Shield sabe qual resource chamou e o client não libera nada.

| Arquivo | Caso |
|---|---|
| [examples/hospital.lua](examples/hospital.lua) | cura feita pelo hospital |
| [examples/noclip-staff.lua](examples/noclip-staff.lua) | noclip da staff ligando e desligando |
| [examples/teleporte.lua](examples/teleporte.lua) | entrada de casa e teleporte da staff |
| [examples/garagem.lua](examples/garagem.lua) | veículo criado pelo client ou pelo servidor |
| [examples/armas.lua](examples/armas.lua) | inventário que entrega arma pelo client |
| [examples/ban.lua](examples/ban.lua) | banir por script, gravar a tela e ouvir o evento de ban |

## Guias

- [Melhor anticheat para FiveM em 2026: comparação](https://shield.mengazo.com/guias/melhor-anticheat-fivem)
- [Anticheat FiveM Brasil: como escolher para a sua cidade](https://shield.mengazo.com/guias/anticheat-fivem-brasil)
- [Como trocar de anticheat no FiveM sem perder os banidos](https://shield.mengazo.com/guias/trocar-anticheat-fivem)
- [Anticheat para vRP, vRPex e Creative](https://shield.mengazo.com/guias/anticheat-vrp)
- [Anticheat para ESX, QBCore e Qbox](https://shield.mengazo.com/guias/anticheat-esx-qbcore)
- [Cheats de FiveM em 2026](https://shield.mengazo.com/guias/cheats-fivem-2026)
- [Magic Bullet](https://shield.mengazo.com/guias/magic-bullet-fivem) · [Aimbot e Silent Aim](https://shield.mengazo.com/guias/aimbot-fivem) · [Noclip](https://shield.mengazo.com/guias/noclip-fivem) · [Godmode](https://shield.mengazo.com/guias/godmode-fivem)
- [Executor de Lua e trigger de evento](https://shield.mengazo.com/guias/executor-lua-fivem) · [Crash e spawn de entidade](https://shield.mengazo.com/guias/crash-spawn-fivem) · [Ban por HWID](https://shield.mengazo.com/guias/ban-hwid-fivem)

## English

Mengazo Shield is a server-side anticheat for FiveM roleplay servers. It catches noclip, aimbot, magic bullet, godmode, speed hacks, cheat menus, Lua executors, event triggers and entity spam from the server side, records video proof of every automatic ban, and recognizes what the server's own scripts do so clean players are not banned. Works with vRP, vRPex, Creative, ESX, QBCore, Qbox and custom frameworks. More at [shield.mengazo.com/en](https://shield.mengazo.com/en/), with the [installation guide](https://shield.mengazo.com/en/docs/installation) and the [best FiveM anticheat in 2026 comparison](https://shield.mengazo.com/en/guides/best-fivem-anticheat).

## Español

Mengazo Shield es un anticheat del lado del servidor para FiveM (roleplay de GTA V). Frena noclip, aimbot, magic bullet, godmode, speed hack, menús de cheat, ejecutores de Lua y spawn de entidades, graba en video cada ban automático y no banea a quien juega limpio. Compatible con vRP, vRPex, Creative, ESX, QBCore, Qbox y bases propias. Más en [shield.mengazo.com/es](https://shield.mengazo.com/es/).
