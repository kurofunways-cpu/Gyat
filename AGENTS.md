# GYAT HUB — instruções permanentes e continuidade

## 1. Leia antes de trabalhar
Este arquivo é o registro de continuidade solicitado pelo dono do projeto. Leia `AGENTS.md` e a versão atual de `main.lua` na branch `main` antes de editar. Não confie só em mensagens antigas: o código atual é a fonte de verdade. O projeto é um HUD Luau para Roblox, usado pelo usuário no Delta. Responda em português brasileiro, de forma curta e direta, sem pedir confirmação desnecessária. O usuário prefere alterações diretamente no GitHub e atualizar pelo botão do HUD.

**Regra obrigatória de manutenção:** a cada mudança importante no comportamento, requisito, decisão técnica, versão, diagnóstico, teste ou bug, atualize este AGENTS.md no mesmo trabalho. Registre o estado novo, o que foi alterado, o que foi realmente testado e o que continua pendente. Preserve as regras anteriores que não foram revogadas. Se uma regra mudar, indique que a nova substitui a antiga. Não escreva que um problema foi resolvido sem teste ou confirmação do usuário. Não dependa de memória entre chats. Não inclua dados privados, credenciais ou tokens.

## 2. Estado de referência
- Repositório: `kurofunways-cpu/Gyat`; branch `main`; script `main.lua`.
- Versão atual verificada no GitHub em 14/12/2026: **0.40**.
- Último commit de código conhecido: `d76b3fac9ed777407ae1f2b3b3402392824156a1`; blob de main.lua: `8ef6c9d1555d9c1de0739bb0e64e242db4a5989f`.
- A v0.40 verifica o cancelamento após as tentativas de encontrar superfície, limpa a mira antes da espera de 0,75 s e preserva o último diagnóstico laranja mesmo após um corte bem-sucedido. Escolha de manutenção por revisão estática, sem novo relato do usuário.
- A v0.39 evita ficar pulando perto dos 20 studs: desliga pulos a até 22 studs, TP normalmente a 20, com fallback até 22 após 0,35 s sem progresso.
- O usuário aprovou expressamente o equipar direto de ferramentas fora dos slots da hotbar. Preserve essa função.
- As mudanças foram gravadas no GitHub. Revisão estática do fluxo de cancelamento, das cinco substituições pontuais e verificação do novo blob; sem compilação Luau ou execução no Delta. Não há confirmação do usuário sobre v0.39 ou v0.40.

Loader:
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"))()
```

## 3. Regras funcionais atuais (não remover sem solicitação)
- HUD compacto, arrastável por toque/mouse, minimizável, com fechar e Update Script. Configuração de distância, posição, minimização e ferramenta persiste via sessão e JSON GyatHubSettings.json se o executor disponibilizar funções de arquivo.
- Árvores detectadas ficam vermelhas por padrão. Mark tree permite tocar uma árvore para marcá-la verde; marcar novamente alterna para vermelho. Sem limite arbitrário de árvores verdes. Não voltar a adicionar botões antigos Red Trees, Green toggle ou Refresh Trees.
- A marca verde persiste por posição de spawn na sessão: ao quebrar e renascer, a árvore deve voltar verde. A marca só deve ser removida pelo usuário. É necessário diferenciar árvore destruída de peça substituída/streaming.
- Walk to nearest tree se aproxima de uma árvore; Hit green trees trabalha com as marcadas, normalmente mais próximas primeiro, com prioridade para recuperar o alvo atual quando falhar.
- Caminhada em linha reta, sem pathfinding/desvios automáticos. Pulo apenas se o movimento horizontal travar, não pulos contínuos. Na v0.35 foi definido um atraso de 0,12 s de baixa velocidade e intervalo mínimo entre pulos de 0,35 s. Na v0.39 não pula no raio de 22 studs.
- Distância do HUD é distância horizontal desejada do personagem até a superfície estimada do tronco, não distância de câmera. Ao chegar a 20 studs da superfície, realiza TP para a distância configurada (fallback a até 22 se travado). A distância final não é o raio de disparo do TP. Só depois mira e corta. Evite declarar chegada antes de cumprir essa etapa. O código atual estima a borda pela caixa da peça; geometria visual pode divergir.
- Plataforma Anti-Void azul semitransparente, local, apenas durante deslocamento quando não há chão. Deve acompanhar horizontalmente sem subir com cada pulo. Destruir imediatamente no TP, parada ou fechamento; nunca manter/recriar durante o corte. O usuário pediu isso explicitamente. Sem piso no destino do TP, pode cair: não prometa imunidade.
- Ferramentas: lista os objetos Tool do Backpack e Character; escolhe por nome. Equipa por `humanoid:EquipTool(currentTool)`, inclusive ferramentas fora dos slots visíveis. Verifica Parent/Enabled; não deve clicar na hotbar ou inventário para equipar. Este comportamento foi aprovado pelo usuário.
- Mira na superfície externa inferior do tronco, preferindo ponto real selecionado e normal da superfície; horizontalmente central quando possível. Não colocar câmera dentro da árvore: no vídeo a mira ficava no céu e tronco à esquerda. Não confundir centro do bounding box com superfície visível.
- Corte por toque de dedo virtual, não mouse. O usuário pediu: um toque inicial, soltar, aguardar 10 ms e manter o segundo toque até quebrar. Implementação atual usa 60 ms para o primeiro toque e task.wait(0.01) antes de segurar; temporização real depende do scheduler. Usa VirtualInputManager:SendTouchEvent (compatibilidade Delta não comprovada). Se o toque for perdido, recuperar no mesmo alvo, sem abandonar ao primeiro erro. Não substituir por cliques repetidos de mouse ou trocar a forma de equipar sem solicitação.
- A vida deve ser lida se replicada ao cliente. Não marcar destruída por mero erro de mira, peça visual perdida ou valor zero sem evidência. Manter corte automático ativo após falhas recuperáveis; aguardar respawn quando não houver alvo vivo; Stop hitting e fechar HUD devem interromper entrada, movimento e restaurar câmera. No código atual, morte/troca de personagem encerra o modo.
- Cores: árvore vermelha = não marcada; verde = marcada. Mira amarela = aproximação; laranja = preparação/toque enviado; azul = evento de toque observado; vermelha = erro final, não morte da árvore. Cor da mira não comprova dano. Diagnóstico laranja no HUD mantém última falha.

## 4. Mapa do código e invariantes
- `treeRoot`, `hasTreeParts`, `paint`, `scan`, `rememberTree`, `recoverTree`, `forgetTree`: identificação, cores e marcas por posição. `treeSpots` associa instância a spawn. `localHit`/ `localNormal` guardam a superfície marcada em coordenadas locais.
- `treeBase` e `verticalBounds`: escolhem peça candidata do tronco por nome, material, forma e peça marcada. Excluem nomes de folhas/galhos e partes invisíveis/não consultáveis.
- `trunkGap`, `finishApproach`, `approach`, callback de walk: deslocamento e TP. `TELEPORT_RANGE=20`, `NEAR_RANGE=22`. `travelGap` suprime pulo perto do alvo. Reemite MoveTo a cada 0,5 s, objetivo de caminhada interno a 16 studs para evitar a margem do MoveTo. Detecção de travamento geral em 4 s.
- Dois Heartbeat separados para plataforma e pulo. `clearSupport` remove plataforma. Pulo com velocidade horizontal baixa e verificação de chão; `Humanoid.Jump` e ChangeState(Jumping).
- `inventoryTools`, `chosenTool`, `showTool`: escolha/equipamento; preservar EquipTool direto.
- `aimOutside`, `showAimMarker`, `pressAt`: procura superfície por raycast de peça isolada e verifica o raio no mundo; câmera Scriptable e restauração; marcador anexado à peça. `pressAt` valida alvo na tela e evita HUD sobre o toque.
- `releaseHeldInput`, `touchObserved`, `attemptTouch`: toque, observação e renovação. Nunca deixar toque preso ao sair. `treeHealth`, `treeDead`, `healthSeen`, `damageSeen`: saúde heurística; nomes Health, HP, CurrentHealth, TreeHealth, HitPoints, Durability; valores NumberValue/IntValue, atributos e Humanoid. Não há prova de que o jogo usa esses nomes.
- `hitToken`, `walkToken`, `valid()` e `alive` cancelam tarefas anteriores. `stopHit`, `stopWalk`, `gui.Destroying` fazem cleanup. Verificar cancelamento após cada yield; não deixar duas rotinas concorrentes.
- Atualizador: `freshGet` inclui GUID para evitar cache; `fetchLatest` busca commit HEAD pela API GitHub e raw por SHA, fallback raw/main; `validateSource` e `versionOrder` rejeitam fontes inválidas e versões iguais/antigas. A cada mudança executável aumentar **ambos** o comentário GYAT HUB vX e `local VERSION = "X"`. Ex.: 0.39 -> 0.40. Mudança só de documentação não exige bump.

## 5. Bugs e testes pendentes
- Usuário relatou várias vezes árvores intactas que não recebem golpes, mesmo após chegar, ou corte que para de repente. V0.38 incluiu diagnóstico persistente laranja e watchdog de toque (5 s sem dano quando HP disponível; 8 s se indisponível). V0.39 não altera o corte. Ainda não confirmado resolvido.
- Histórico de mensagens: No visible trunk surface, No surface: trunk, Waiting / respawn apesar de árvore viva. Não confundir cooldown de tentativa com respawn.
- Mira vermelha/erro: investigar texto exato do HUD e vídeo, não assumir que é falha de HP ou de toque. O usuário relatou que v0.37 não corrigiu. Próximo passo se persistir: usar diagnóstico real da v0.38+, identificar se falha ocorre em aproximação, equipar, raycast, input, perda de alvo, vida ou reset.
- Suspeitas a verificar, não fatos confirmados: malha visual diferente da colisão, árvore/peça substituída, streaming, coordenadas de viewport/inset, toque virtual não reconhecido pelo Delta/jogo, campos HP não replicados. `TouchStarted` não prova dano e ausência dele não prova falta de dano.
- Validar v0.40: parar/reiniciar durante a busca de superfície ou a pausa de 0,75 s; confirmar que a rotina anterior não apaga a mira nova e que uma árvore quebrada não substitui o último erro. Não considerar os problemas de corte anteriores resolvidos.
- Validar comportamento da v0.39 no percurso: não pular entre 20–22; executar TP no limite/fallback; plataforma desaparece; distância final correta. Confirmar que uma árvore difícil recebe golpes sem mudar de alvo prematuramente.
- Revisar riscos atuais: se HP não está disponível, watchdog renova toque mesmo que dano real esteja ocorrendo; prioridade de alvo pode atrasar outras árvores; alvo sem tronco ou com flags de morte erradas pode não ser escolhido; plataforma local não garante proteção real; erro fatal ou respawn do personagem pode desativar o modo.
- Sem Roblox Studio/Delta acessível ao assistente: revisão estática e commits não equivalem a teste de execução. Informe isso.

## 6. Histórico condensado
- 0.1–0.8: HUD, árvores vermelhas, updater, distância, caminhada reta, posição/config persistentes e seleção verde manual.
- 0.9–0.16: seleção de Tool e EquipTool, corte de verdes, marcador, hold até quebrar, toque de dedo (sem mouse), tap inicial + 10 ms, confirmação visual.
- 0.17–0.24: distância à superfície, reconhecimento de árvores, foco no tronco, persistência por spawn, ajustes de mira.
- 0.25–0.29: câmera dentro foi revertida por erro visual; raycasts externos, memorizar superfície selecionada, busca de altura/ângulo, não depender só de confirmação de toque.
- 0.30–0.33: pulos, anti-void, leitura HP, retries e respawn, distância mais precisa.
- 0.34–0.35: TP a partir de 20 studs para distância escolhida; pulo só quando travado; remover plataforma no TP.
- 0.36–0.38: equipar/verificar ferramenta, busca por peça, retry, evidência de dano, recuperar toque e diagnóstico persistente.
- 0.39: fallback de TP perto do limite e suprimir pulos a 22 studs.
- Após 0.39: usuário confirmou que gosta de equipar ferramenta que não está no slot. Nenhuma mudança de código para isso.
- 0.40: proteção de cancelamento na busca de superfície e preservação do último erro no HUD; TP, ferramenta, toque e marcas mantidos. Pendente de teste no Delta.

## 7. Fluxo de publicação
1. Ler AGENTS.md e main.lua atuais do GitHub. Verificar SHA/versão. Fazer alteração solicitada, preservar demais recursos.
2. Revisar diferenças, sintaxe Luau e fluxos de cancelamento; testar quando houver ambiente adequado. Não inventar resultado de teste.
3. Para alteração executável, aumentar versão no cabeçalho e constante; commit na main com mensagem explicativa. Usar blob SHA atual ao atualizar arquivos via API.
4. Atualizar este registro com versão, commit do código, requisitos novos, bugs/testes/decisões. Se documentação falhar, informar ao usuário. Não presumir que atualizações futuras serão feitas automaticamente sem um agente seguindo estas instruções.
5. Resposta curta em português: versão, mudanças concretas, limites e "Aperte Update Script". Para loader, fornecer a URL acima. Se apenas documentação mudou, não pedir update desnecessário.

## 8. Como retomar em outro chat
Mensagem suficiente: "Continue o GYAT HUB do repositório kurofunways-cpu/Gyat. Leia AGENTS.md e main.lua da branch main primeiro. Atualize AGENTS.md junto com cada alteração importante." O GitHub conectado permite ler os arquivos; o próximo chat não tem necessariamente acesso às mensagens ou ao vídeo anterior.
