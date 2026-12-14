# GYAT HUB — instruções permanentes e continuidade

## 1. Leia antes de trabalhar
Leia este AGENTS.md e main.lua atuais na branch main antes de editar. O código atual é a fonte de verdade. Projeto HUD Luau para Roblox, usado pelo usuário no Delta. Responder em português brasileiro, curto e direto, sem pedir confirmação desnecessária. O usuário prefere alterações diretamente no GitHub e atualizar pelo botão do HUD.

Regra obrigatória: a cada mudança importante de comportamento, requisito, versão, decisão, diagnóstico, teste ou bug, atualizar este arquivo no mesmo trabalho. Registrar alterações, testes reais e pendências. Preservar regras não revogadas; explicar mudanças. Nunca afirmar correção confirmada sem teste ou confirmação do usuário. Não depender da memória entre chats, nem incluir credenciais.

## 2. Mudança de objetivo — 14/12/2026
O usuário pediu guardar a versão de Islands e começar do zero com aimbot para mobs. Isso substitui as antigas regras de funcionalidade de árvores na main. A v0.40 inteira (main.lua, AGENTS.md e histórico) está preservada em `archive/islands-v0.40`, commit `096c367a199aca3de9446e1ba6957fde7907b988`; blob do código `8ef6c9d1555d9c1de0739bb0e64e242db4a5989f`, blob do AGENTS `6e5ace696a491b383f6a1f265086bbb003c49890`. Ambos verificados após criar a branch. Não alterar a branch arquivada sem pedido. As regras e bugs históricos de Islands permanecem no AGENTS arquivado, não se aplicam à nova main.

## 3. Estado atual
- Repositório: kurofunways-cpu/Gyat, branch main, main.lua.
- Versão 0.42, GYAT MOBS com ESP, 14/12/2026.
- Commit de código: `755546ef25083ea28985e59458e9e13069d1c562`; blob `f3f282665a3230cd6ae83576054432189f548e42`.
- Substituição integral da lógica de Islands. Mantidos identificador ScreenGui GyatHub, esquema de versão e atualizador para migração direta a partir de v0.40.
- HUD arrastável por toque/mouse, minimizar, fechar, Update Script.
- Aimbot começa desligado. Botão Aimbot ON/OFF. Range alterna 75, 150, 300, 500 studs; padrão 150. Nova configuração não reutiliza nem apaga arquivos de Islands, não persiste entre execuções.
- Seleciona NPC vivo com Humanoid no workspace, excluindo personagens de jogadores e descendentes. Mira prioriza UpperTorso, Torso, HumanoidRootPart, Head ou PrimaryPart. Escolhe visível mais perto do centro da tela dentro do raio de aquisição (35% do menor lado da viewport), com distância do personagem como desempate. Mantém alvo enquanto válido, visível e no alcance; raycast rejeita obstáculos.
- A câmera gira suavemente mantendo posição, sem forçar Scriptable; Highlight verde com DepthMode Occluded indica o alvo. Status mostra nome e distância. Sem ataque automático, TP, caminhada ou automação de ferramentas. Morte/remoção do personagem desativa a mira; desligar/fechar interrompe a rotação.
- ESP ON/OFF independente do aimbot, desligado inicialmente. Contorno vermelho e etiqueta com nome, distância e HP dos NPCs, inclusive atrás de obstáculos. Alvo da mira mantém destaque verde. Usa o mesmo alcance do aimbot; limita a 30 NPCs mais próximos por orçamento de Highlights, decisão técnica inicial. Atualiza a cada 0,2 s. Remove efeitos ao desligar, morrer, sair do alcance, remover NPC, fechar ou atualizar. ESP volta após respawn se continuar ligado. Exclui jogadores com o mesmo filtro da mira.
- Decisões iniciais de implementação (alcance, FOV, suavização, mira no tronco, critérios genéricos) tomadas sem especificação de jogo. Não há classificação de hostilidade: NPCs amigáveis também podem ser candidatos; mobs sem Humanoid não são detectados.

## 4. Mapa do código
- `candidate`, `isPlayerModel`, `aimPart`: elegibilidade, projeção, alcance e linha de visão.
- `mobInfo` compartilha filtro de NPC vivo e alcance entre ESP e mira; `candidate` mantém filtros de visão e FOV exclusivos da mira.
- `register`, `syncIndex`, eventos DescendantAdded/Removing: índice compartilhado de Humanoids enquanto qualquer função estiver ligada; varredura ao ativar a primeira função, limpeza ao desligar a última.
- `updateEsp`, `removeEsp`, `clearEsp`: Highlights AlwaysOnTop e BillboardGui, priorização por distância, atualização em Heartbeat a cada 0,2 s e limpeza de objetos. Não duplicar destaque no alvo verde.
- `setTarget`, `setEnabled`: estado de alvo e destaque, ativação, reset e feedback.
- `BindToRenderStep` em Camera+1: valida alvo por frame, procura novos a cada 0,15 s se necessário, CFrame:Lerp com suavização dependente de dt. `gui.Destroying` desregistra callback e desconecta eventos. Não deixar render callbacks ativos depois do fechamento ou update.
- Atualizador preservado: freshGet com GUID, consulta HEAD da main e raw por SHA, fallback raw/main, validateSource e versionOrder. A cada mudança executável aumentar tanto cabeçalho GYAT HUB vX quanto local VERSION = "X"; nunca diminuir versão na main se o usuário precisar atualizar pelo HUD. Não mudar URL nem nome do ScreenGui sem considerar migração da versão anterior.

## 5. Testes e pendências
- Verificados estaticamente a presença dos marcadores v0.41, caminho do updater, cleanup do RenderStep e ausência de chamadas antigas de distância/posição e toque virtual; leitura de retorno confirmou blob publicado. Branch de arquivo conferida.
- v0.42: revisão estática das substituições, filtro compartilhado, ativação independente, limpeza e texto da etiqueta; blob publicado conferido. Testar ESP sozinho e junto com mira, NPCs atrás de paredes, HP/nome/distância, mudança de alcance, NPC removido/morto, respawn, fechar e atualizar. Limite de 30 é do próprio script, outros Highlights do jogo podem reduzir a disponibilidade visual.
- Não houve compilação Luau nem execução em Roblox Studio/Delta. A atualização a partir de v0.40 ainda precisa ser confirmada pelo usuário. Não prometer compatibilidade universal.
- Testar: Update Script na v0.40 troca HUD e remove efeitos antigos; Aimbot ON/OFF; seleção de NPC sem mirar jogadores; troca de alvo após morte/oclusão; alteração de alcance; arrastar/minimizar; fechar, respawn e atualizar sem callback remanescente. Validar destaque visual e comportamento com câmera customizada.
- Caso não encontre mobs, identificar estrutura de modelos/HP do jogo real antes de ajustar o detector. Ainda não sabemos jogo alvo nem formato de NPCs.

## 6. Publicação
1. Ler AGENTS.md e main.lua da main, verificar SHA e versão.
2. Alterar apenas o necessário, revisar fluxo e sintaxe. Testar no ambiente adequado se disponível; informar limitações.
3. Aumentar versão se houver código executável, publicar main.lua e registrar SHA/versão/testes neste arquivo. Não inventar resultados.
4. Responder em português, curto, com versão, mudanças, limitações e "Aperte Update Script" quando houver nova versão.
Loader: `loadstring(game:HttpGet("https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"))()`
