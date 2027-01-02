-- CÍRCULO HUD v8.3
local VERSAO = "8.3" -- aumentar a cada mudança publicada: o botão de atualizar compara este número

-- VALORES INICIAIS (tudo isto também pode ser mudado pelo menu)
local PADRAO = {
	visivel = true,
	tamanho = 150,              -- diâmetro em pixels
	posX = 0, posY = 0,         -- deslocamento do centro, em % da tela
	seguirMira = 1,             -- círculo na mira do jogo: 1 = automático, 2 = sempre com controle, 3 = nunca

	espessura = 2,
	opacidadeLinha = 100,       -- %
	linhaR = 255, linhaG = 255, linhaB = 255,
	arcoIris = false,
	velocidade = 5,             -- velocidade do arco-íris

	preencher = false,
	opacidadeFundo = 20,        -- %
	fundoR = 255, fundoG = 255, fundoB = 255,

	pularNoCirculo = false,     -- aba Início
	pularPerto = false,         -- aba Início: pula quando o alvo chega perto
	puloDistancia = 10,         -- em studs
	atirarCirculo = false,      -- aba Início: atira quando o alvo entra no círculo
	atirar = false,             -- aba Início: atira quando o alvo está no meio da tela
	atirarNpc = true,
	atirarDuplo = false,        -- 2 tiros juntos, só em quem está com 100% da vida
	ladosModo = 1,              -- quem é inimigo: 1 = automático, 2 = todos, 3 = só outro time
	ladosNotas = {},            -- [jogo] = { [pista] = nota }: pistas de time que você confirmou (+) ou corrigiu (-)
	ladosRegra = {},            -- [jogo] = { chave, aliado, inimigo }: o que você ensinou que separa os times
	meuTime = {},               -- [jogo] = "vermelho" ou "azul": você disse de que time é
	ladosPorNome = {},          -- [jogo] = true: nele só o aliado tem o nome em cima
	atirarParede = false,       -- atira mesmo com algo na frente
	tiroIntervalo = 150,        -- em milésimos de segundo
	antiFling = false,          -- aba Início
	setaAtras = false,          -- aba Início: seta para inimigo atrás de você
	setaNpc = true,
	setaDistancia = 20,         -- em studs
	fullBright = false,         -- aba Início: clareia o jogo todo
	fullBrightForca = 70,       -- em %
	musicas = {},               -- aba Extra: { { id ou arquivo, nome } }: as que você guardou
	musicaVolume = 60,          -- em %
	musicaFim = 1,              -- quando acaba: 1 = próxima, 2 = repete, 3 = aleatória
	musicaVer = 1,              -- lista aberta: 1 = todas, 2 = pesquisa, 3 = minhas músicas, 4 = pasta do Delta
	musicaAgora = {},           -- o que estava tocando, para continuar depois de trocar de servidor ou atualizar
	girosTela = {},             -- aba Extra: [jogo] = true (360) ou 180: botão de girar, só nele
	telasViradas = {},          -- aba Extra: [jogo] = "LandscapeLeft" ou "LandscapeRight": tela inteira virada, só nele
	giroTelaTecla = "",         -- aba Extra: botão do controle que gira ("" = nenhum)
	giroTelaTempo = 0.5,        -- quanto dura a volta, em segundos
	giroTelaX = 84, giroTelaY = 34, -- lugar do botão, em % da tela
	pularSentado = false,       -- aba Extra
	vidaMinimizado = true,      -- aba Extra
	esconderDelta = false,      -- aba Extra
	deltaSumir = true,          -- aba Extra: o ícone some com o toque junto; false = fica invisível e o toque abre
	trocaArmas = {},            -- aba Extra: [jogo] = { ligada, botoes, jeito, vagas, lugares }
	abrirSozinho = true,        -- aba Extra: abre de novo ao mudar de servidor ou de lugar
	secoes = {},                -- [categoria] = true minimizada, false aberta: só as que você mexeu
	fechado = false,            -- você fechou no X: não abre sozinho até você executar de novo
	servidorOrdem = 1,          -- aba Extra: 1 = mais cheios, 2 = mais vazios, 3 = menor ping
	servidores = {},            -- [servidor] = { em, mortes, lugar, perto }: o que você viu em cada um, por 3 dias
	servidoresVistos = {},      -- [servidor] = hora em que você esteve nele, por 3 horas
	modoLeve = false,           -- aba Extra
	velocidades = {},           -- aba Extra: [jogo] = velocidade de andar escolhida nele
	visoes = {},                -- aba Extra: [jogo] = "terceira"; sem nada = visão do jogo
	primeiras = {},             -- aba Extra: [jogo] = true: volta para a 1ª pessoa se o jogo sair dela na morte
	visaoDistancia = 12,        -- aba Extra: distância da câmera em 3ª pessoa, em studs
	ombro = true,               -- aba Extra: câmera no ombro em 3ª pessoa
	ombroLado = 2.5,            -- positivo = ombro direito, negativo = esquerdo
	ombroAltura = 1,
	ombroSuave = true,          -- a câmera segue o corpo com um pequeno atraso
	ombroMira = true,           -- ao mirar, aproxima a câmera e vira o corpo
	cameraSegue = false,        -- aba Início: trava no NPC
	olharPlayer = false,        -- aba Início: trava no player
	soltarZero = false,         -- aba Início: solta assim que a vida do alvo zera ou ele mostra que morreu
	sinaisMorte = {},           -- [jogo] = { [chave] = valor }: sinais de morte que você ensinou
	cameraVelocidade = 8,       -- aba Mira
	miraAltura = 0,             -- aba Mira: 0 = meio da cabeça, 100 = topo, -100 = queixo, em %
	miraParte = 1,              -- aba Mira: 1 = cabeça, 2 = peito, 3 = barriga, 4 = braços, 5 = pernas
	miraTroca = false,          -- aba Mira: passa por todas as partes, uma de cada vez
	miraTrocaTempo = 200,       -- em milésimos de segundo
	giros = {},                 -- [jogo] = { modo, ganhoX, ganhoY, semControle, em, versao }: como a arma acompanha a trava nele
	cameraParede = true,        -- aba Mira
	cameraSemLimite = true,     -- aba Mira
	negraPorNome = true,        -- aba Mira
	listaNegra = {},            -- aba Mira: [jogo] = { nomes que a trava ignora }
	listaBranca = {},           -- aba Mira: [jogo] = { nomes que você marcou como NPC }
	corpos = {},                -- aba ESP: [jogo] = { caminhos, formas }: corpos de player que você ensinou
}

-- Valores iniciais da aba ESP
local PADRAO_ESP = {
	espAtivo = false,
	espCorpo = true,            -- contorno no corpo
	espSkin = true,             -- atrás de algo, mostra a skin em vez do contorno
	espMaxSkins = 4,            -- a skin é o que mais pesa, então só os mais próximos
	espNome = true,
	espVida = true,
	espDistancia = true,
	espEsconderNome = true,     -- tira o nome padrão do Roblox para não ficar em dobro
	espMaxNomes = 10,           -- só os mais próximos ganham texto
	espLinha = true,            -- fio do nome que subiu até o dono dele
	espFioEspessura = 1,
	espBalanco = 100,           -- quanto o nome e o fio balançam, em %
	espCorLado = true,          -- aliado verde, inimigo vermelho
	espIgnorarTime = false,     -- não marca quem é do seu time
	espCorDoTime = false,       -- usa a cor do time em vez da cor abaixo
	espAlcance = 2000,          -- distância máxima, em studs
	espFundo = 30,              -- opacidade do preenchimento do corpo, em %
	espR = 255, espG = 60, espB = 60,

	espNpc = true,              -- marca NPCs também
	espNpcExtra = true,         -- reconhece NPCs que não usam Humanoid
	espMaxNpcs = 15,            -- só os NPCs mais próximos, para não travar
	espNpcR = 255, espNpcG = 180, espNpcB = 40,
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local jogador = Players.LocalPlayer
local playerGui = jogador:WaitForChild("PlayerGui")

-- Remove a versão anterior se o script for executado de novo
local antigo = playerGui:FindFirstChild("CirculoHUD")
if antigo then
	antigo:Destroy()
end

local cfg = {}
for chave, valor in pairs(PADRAO) do
	cfg[chave] = valor
end
for chave, valor in pairs(PADRAO_ESP) do
	cfg[chave] = valor
end

---------------------------------------------------------------- SALVAR CONFIGURAÇÕES

local HttpService = game:GetService("HttpService")
local ARQUIVO = "CirculoHUD.json"
local podeSalvar = type(writefile) == "function" and type(readfile) == "function"
local salvarEm = nil -- hora do próximo salvamento

local function salvarAgora()
	salvarEm = nil
	if podeSalvar then
		pcall(function()
			writefile(ARQUIVO, HttpService:JSONEncode(cfg))
		end)
	end
end

-- Carrega o que foi salvo na última vez (na primeira vez o arquivo ainda não existe)
if podeSalvar then
	local certo, salvo = pcall(function()
		return HttpService:JSONDecode(readfile(ARQUIVO))
	end)
	if certo and type(salvo) == "table" then
		for chave, valor in pairs(salvo) do
			if type(valor) == type(cfg[chave]) then -- ignora opções que não existem mais
				cfg[chave] = valor
			end
		end
	end
	if cfg.fechado then
		cfg.fechado, salvarEm = false, os.clock() + 1 -- foi você que executou agora
	end
end

local COR_FUNDO = Color3.fromRGB(25, 25, 25)
local COR_ITEM = Color3.fromRGB(45, 45, 45)
local COR_SECAO = Color3.fromRGB(36, 40, 50)
local COR_ATIVO = Color3.fromRGB(70, 130, 240)
local COR_TEXTO = Color3.fromRGB(255, 255, 255)
local COR_TEXTO_FRACO = Color3.fromRGB(165, 165, 165)

local function criar(classe, props, pai)
	local objeto = Instance.new(classe)
	for nome, valor in pairs(props) do
		objeto[nome] = valor
	end
	objeto.Parent = pai
	return objeto
end

local function arredondar(objeto, raio)
	criar("UICorner", { CornerRadius = raio }, objeto)
end

local gui = Instance.new("ScreenGui")
gui.Name = "CirculoHUD"
gui.ResetOnSpawn = false
gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets -- mesma área usada pela câmera
gui.DisplayOrder = 100

---------------------------------------------------------------- CÍRCULO

local circulo = criar("Frame", {
	Name = "Circulo",
	AnchorPoint = Vector2.new(0.5, 0.5),
	BorderSizePixel = 0,
	Active = false, -- não bloqueia cliques
}, gui)
arredondar(circulo, UDim.new(1, 0))
local linha = criar("UIStroke", {}, circulo)

-- Onde o jogo mira. Quase sempre é o meio da tela, mas com controle o Roblox põe o cursor a 1/3 da
-- altura em 3ª pessoa, e em alguns jogos a mira e os tiros vão para lá. O círculo, a trava e o tiro
-- automático usam este ponto.
local miraDoJogo = {
	x = nil, y = nil, -- em pixels da câmera; nil = meio da tela
	simulado = nil, simulouEm = 0, -- tipo de entrada que o script mandou no seu lugar, e quando
}
do
	local Entrada, Interface = game:GetService("UserInputService"), game:GetService("GuiService")
	local NOMES = { "crosshair", "reticle", "aimdot" }
	local comControle = false
	local achada, procurarEm = nil, 0 -- imagem da mira do jogo
	local escolha, escolhaEm = "meio", 0 -- "meio" ou "cursor", quando não há imagem com nome de mira

	local function desenhado(item)
		if item:IsA("ImageLabel") or item:IsA("ImageButton") then
			if item.ImageTransparency < 0.95 then
				return true
			end
		elseif item:IsA("TextLabel") and item.Text ~= "" and item.TextTransparency < 0.95 then
			return true
		end
		return item.BackgroundTransparency < 0.95
	end

	-- Aparece de verdade: ele e tudo em volta dele estão visíveis
	local function visivel(item)
		local acima = item
		while acima and acima ~= playerGui do
			if acima:IsA("GuiObject") and not acima.Visible or acima:IsA("ScreenGui") and not acima.Enabled then
				return false
			end
			acima = acima.Parent
		end
		if desenhado(item) then
			return true
		end
		for _, dentro in ipairs(item:GetDescendants()) do
			if dentro:IsA("GuiObject") and dentro.Visible and desenhado(dentro) then
				return true
			end
		end
		return false
	end

	local function centroDe(item)
		local margem = Interface:GetGuiInset()
		local canto, tamanho = item.AbsolutePosition, item.AbsoluteSize
		return canto.X + tamanho.X / 2 + margem.X, canto.Y + tamanho.Y / 2 + margem.Y
	end

	miraDoJogo.centroDe, miraDoJogo.visivel = centroDe, visivel

	local function serveDeMira(item, tela)
		if not item.Parent or item:IsDescendantOf(gui) or item.AbsoluteSize.Y > tela.Y * 0.3 or not visivel(item) then
			return false
		end
		local x, y = centroDe(item)
		return math.abs(x / tela.X - 0.5) < 0.15 and y > tela.Y * 0.15 and y < tela.Y * 0.75
	end

	local function procurarImagem(tela)
		for _, item in ipairs(playerGui:GetDescendants()) do
			if item:IsA("GuiObject") then
				local nome = item.Name:lower()
				for _, palavra in ipairs(NOMES) do
					if nome:find(palavra, 1, true) and serveDeMira(item, tela) then
						return item
					end
				end
			end
		end
		return nil
	end

	-- Tem algum desenho pequeno do jogo centralizado neste ponto?
	local function temDesenhoEm(x, y, tela)
		local margem = Interface:GetGuiInset()
		local certo, itens = pcall(function()
			return playerGui:GetGuiObjectsAtPosition(x - margem.X, y - margem.Y)
		end)
		for _, item in ipairs(certo and itens or {}) do
			if serveDeMira(item, tela) then
				local cx, cy = centroDe(item)
				if math.abs(cx - x) < tela.Y * 0.015 and math.abs(cy - y) < tela.Y * 0.015 then
					return true
				end
			end
		end
		return false
	end

	-- Ponto do cursor com controle. No celular o Roblox pode devolver o último toque; aí usa a regra dele.
	local function cursorDoControle(camera, tela)
		local lugar = Entrada:GetMouseLocation()
		if math.abs(lugar.X / tela.X - 0.5) < 0.04 and lugar.Y > tela.Y * 0.2 and lugar.Y < tela.Y * 0.65 then
			return lugar.X, lugar.Y
		end
		local corpo = jogador.Character
		local cabeca = corpo and corpo:FindFirstChild("Head")
		local primeira = cabeca and (camera.CFrame.Position - cabeca.Position).Magnitude < 2
		return tela.X / 2, primeira and tela.Y / 2 or tela.Y / 3
	end

	local function cursorDesenhado()
		local certo, icone = pcall(function()
			return Entrada.MouseIconEnabled and (jogador:GetMouse().Icon ~= "" or Entrada.MouseIcon ~= "")
		end)
		return certo and icone
	end

	-- A última entrada foi o próprio script que mandou? O clique também pode chegar como mouse se mexendo.
	function miraDoJogo.foiOScript(tipo)
		local meu = miraDoJogo.simulado
		return meu ~= nil and (tipo == meu or (meu:find("Mouse", 1, true) ~= nil and tipo:find("Mouse", 1, true) ~= nil))
	end

	-- A cada quadro. "clicouEm" é quando o próprio script clicou: isso não é você trocando de controle.
	function miraDoJogo.atualizar(camera, clicouEm)
		local agora, tela = os.clock(), camera.ViewportSize
		local tipo = Entrada:GetLastInputType().Name
		if miraDoJogo.simulado and not miraDoJogo.foiOScript(tipo) and agora - miraDoJogo.simulouEm > 0.3 then
			miraDoJogo.simulado = nil -- você já usou outra coisa depois
		end
		if tipo:find("Gamepad", 1, true) then
			comControle = true
		elseif miraDoJogo.foiOScript(tipo) then
			comControle = comControle -- tecla ou toque que o próprio script mandou
		elseif tipo == "Touch" or tipo == "Keyboard" or (tipo:find("Mouse", 1, true) and agora - (clicouEm or 0) > 0.5) then
			comControle = false
		end

		local x, y = nil, nil
		if cfg.seguirMira == 2 and comControle then
			x, y = cursorDoControle(camera, tela)
		elseif cfg.seguirMira == 1 then
			if agora >= procurarEm then
				procurarEm = agora + 2
				achada = achada and serveDeMira(achada, tela) and achada or procurarImagem(tela)
			end
			if achada and achada.Parent and achada.Visible then
				x, y = centroDe(achada)
			elseif comControle then
				local cx, cy = cursorDoControle(camera, tela)
				if agora >= escolhaEm then
					-- só sai do meio se o jogo desenha alguma coisa no lugar do cursor
					escolhaEm = agora + 0.5
					local noCursor = temDesenhoEm(cx, cy, tela)
					local noMeio = temDesenhoEm(tela.X / 2, tela.Y / 2, tela)
					escolha = (noCursor or (not noMeio and cursorDesenhado())) and "cursor" or "meio"
				end
				if escolha == "cursor" then
					x, y = cx, cy
				end
			end
		end
		if x and math.abs(x - tela.X / 2) < 2 and math.abs(y - tela.Y / 2) < 2 then
			x, y = nil, nil
		end
		miraDoJogo.x, miraDoJogo.y = x, y
		miraDoJogo.posicionar(camera)
	end

	-- A última coisa que você usou (e não o script) foi um controle?
	function miraDoJogo.usandoControle()
		return comControle
	end

	-- Ponto da mira, em pixels da câmera
	function miraDoJogo.ponto(camera)
		local tela = camera.ViewportSize
		return miraDoJogo.x or tela.X / 2, miraDoJogo.y or tela.Y / 2
	end

	-- Centro do círculo: a mira mais o deslocamento que você escolheu
	function miraDoJogo.centro(camera)
		local x, y = miraDoJogo.ponto(camera)
		return x + camera.ViewportSize.X * cfg.posX / 100, y + camera.ViewportSize.Y * cfg.posY / 100
	end

	-- Direção da mira (ou do ponto x, y da tela) vista da câmera: direita, cima e -1 para a frente
	function miraDoJogo.direcao(camera, x, y)
		local tela = camera.ViewportSize
		if not x then
			x, y = miraDoJogo.ponto(camera)
		end
		local abertura = math.tan(math.rad(camera.FieldOfView) / 2)
		return Vector3.new((2 * x / tela.X - 1) * abertura * tela.X / tela.Y, (1 - 2 * y / tela.Y) * abertura, -1)
	end

	-- Onde o jogo está desenhando uma mira agora, com ou sem controle. nil = não achou.
	function miraDoJogo.desenho(camera)
		local tela = camera.ViewportSize
		local imagem = procurarImagem(tela)
		if imagem then
			return centroDe(imagem)
		end
		for _, altura in ipairs({ tela.Y / 3, tela.Y / 2 }) do
			if temDesenhoEm(tela.X / 2, altura, tela) then
				return tela.X / 2, altura
			end
		end
		for _, item in ipairs(playerGui:GetDescendants()) do -- um pontinho em outra altura
			if item:IsA("GuiObject") and item.AbsoluteSize.X > 1 and math.max(item.AbsoluteSize.X, item.AbsoluteSize.Y) < tela.Y * 0.04 then
				local x, y = centroDe(item)
				if math.abs(x - tela.X / 2) < tela.Y * 0.008 and y > tela.Y * 0.25 and y < tela.Y * 0.6 and serveDeMira(item, tela) then
					return x, y
				end
			end
		end
		return nil
	end

	function miraDoJogo.posicionar(camera)
		local x, y = miraDoJogo.centro(camera)
		circulo.Position = UDim2.fromScale(x / camera.ViewportSize.X, y / camera.ViewportSize.Y)
	end
end

local function aplicar()
	circulo.Visible = cfg.visivel
	circulo.Size = UDim2.fromOffset(cfg.tamanho, cfg.tamanho)
	miraDoJogo.posicionar(workspace.CurrentCamera)
	circulo.BackgroundColor3 = Color3.fromRGB(cfg.fundoR, cfg.fundoG, cfg.fundoB)
	circulo.BackgroundTransparency = cfg.preencher and (1 - cfg.opacidadeFundo / 100) or 1
	linha.Thickness = cfg.espessura
	linha.Transparency = 1 - cfg.opacidadeLinha / 100
	if not cfg.arcoIris then
		linha.Color = Color3.fromRGB(cfg.linhaR, cfg.linhaG, cfg.linhaB)
	end
	salvarEm = os.clock() + 1 -- salva 1 segundo depois da última mudança
end

---------------------------------------------------------------- PAINEL

local LARGURA, ALTURA_TOPO = 260, 36
local alturaTela = workspace.CurrentCamera.ViewportSize.Y
local ALTURA = math.max(180, math.min(340, alturaTela - 80)) -- cabe em celular

local painel = criar("Frame", {
	Name = "Painel",
	Position = UDim2.fromOffset(16, 64),
	Size = UDim2.fromOffset(LARGURA, ALTURA),
	BackgroundColor3 = COR_FUNDO,
	BorderSizePixel = 0,
	Active = true,
}, gui)
arredondar(painel, UDim.new(0, 8))

local topo = criar("Frame", {
	Name = "Topo",
	Size = UDim2.new(1, 0, 0, ALTURA_TOPO),
	BackgroundTransparency = 1,
	Active = true,
}, painel)

local titulo = criar("TextLabel", {
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(1, -84, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Círculo HUD",
	TextColor3 = COR_TEXTO,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
}, topo)

local function botaoTopo(nome, texto, cor, distancia)
	local botao = criar("TextButton", {
		Name = nome,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -distancia, 0.5, 0),
		Size = UDim2.fromOffset(28, 26),
		BackgroundColor3 = cor,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = texto,
		TextColor3 = COR_TEXTO,
		TextSize = 14,
	}, topo)
	arredondar(botao, UDim.new(0, 6))
	return botao
end

local fechar = botaoTopo("Fechar", "X", Color3.fromRGB(200, 55, 55), 6)
local minimizar = botaoTopo("Minimizar", "-", COR_ITEM, 40)

local corpo = criar("Frame", {
	Name = "Corpo",
	Position = UDim2.fromOffset(0, ALTURA_TOPO),
	Size = UDim2.new(1, 0, 1, -ALTURA_TOPO),
	BackgroundTransparency = 1,
}, painel)

---------------------------------------------------------------- ARRASTAR (mouse e toque)

local arraste = nil -- { input, mover, soltar }

local function aoArrastar(objeto, iniciar)
	objeto.InputBegan:Connect(function(input)
		local tipo = input.UserInputType
		if not arraste and (tipo == Enum.UserInputType.MouseButton1 or tipo == Enum.UserInputType.Touch) then
			local mover, soltar = iniciar(input.Position, tipo)
			arraste = { input = input, mover = mover, soltar = soltar }
		end
	end)
end

local conexoes = {}

table.insert(conexoes, UserInputService.InputChanged:Connect(function(input)
	if not arraste then
		return
	end
	local comMouse = arraste.input.UserInputType == Enum.UserInputType.MouseButton1
	if input == arraste.input or (comMouse and input.UserInputType == Enum.UserInputType.MouseMovement) then
		arraste.mover(input.Position)
	end
end))

table.insert(conexoes, UserInputService.InputEnded:Connect(function(input)
	if not arraste then
		return
	end
	if input == arraste.input or input.UserInputType == arraste.input.UserInputType
		and input.UserInputType == Enum.UserInputType.MouseButton1 then
		if arraste.soltar then
			arraste.soltar()
		end
		arraste = nil
	end
end))

aoArrastar(topo, function(inicio)
	local origem = painel.Position
	return function(posicao)
		painel.Position = UDim2.fromOffset(
			origem.X.Offset + posicao.X - inicio.X,
			origem.Y.Offset + posicao.Y - inicio.Y
		)
	end
end)

---------------------------------------------------------------- CATEGORIAS (ABAS)

local abas = {}
local TOTAL_ABAS = 4
local MARGEM_ABAS, ESPACO_ABAS = 10, 8

local function mostrarAba(nome)
	for nomeAba, aba in pairs(abas) do
		local ativa = nomeAba == nome
		aba.lista.Visible = ativa
		aba.botao.BackgroundColor3 = ativa and COR_ATIVO or COR_ITEM
	end
end

local function criarAba(nome, indice)
	-- quanto cada botão perde de largura para caber margem e espaços
	local desconto = (2 * MARGEM_ABAS + ESPACO_ABAS * (TOTAL_ABAS - 1)) / TOTAL_ABAS
	local botao = criar("TextButton", {
		Name = "Aba" .. indice,
		Position = UDim2.new((indice - 1) / TOTAL_ABAS, MARGEM_ABAS + (indice - 1) * (ESPACO_ABAS - desconto), 0, 2),
		Size = UDim2.new(1 / TOTAL_ABAS, -desconto, 0, 28),
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		Text = nome,
		TextColor3 = COR_TEXTO,
		TextSize = 13,
	}, corpo)
	arredondar(botao, UDim.new(0, 6))

	local lista = criar("ScrollingFrame", {
		Name = "Lista" .. indice,
		Position = UDim2.fromOffset(10, 38),
		Size = UDim2.new(1, -16, 1, -46),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
	}, corpo)
	criar("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, lista)

	local aba = { botao = botao, lista = lista, ordem = 0, itens = 0, linhas = {}, secoes = 0 }
	abas[nome] = aba
	botao.Activated:Connect(function()
		mostrarAba(nome)
	end)
	return aba
end

---------------------------------------------------------------- COMPONENTES

local atualizadores = {} -- redesenham cada controle com o valor atual

-- "aba" pode ser uma aba (usa a última seção criada nela) ou uma seção
local function novaLinha(aba, altura)
	local secao = aba.secao or aba
	secao.itens = secao.itens + 1
	local item = criar("Frame", {
		LayoutOrder = secao.ordem + secao.itens,
		Size = UDim2.new(1, -10, 0, altura),
		BackgroundTransparency = 1,
		Visible = not secao.fechada,
	}, aba.lista)
	table.insert(secao.linhas, item)
	return item
end

local function texto(pai, conteudo, props)
	local rotulo = criar("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = conteudo,
		TextColor3 = COR_TEXTO,
		TextSize = 13,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, pai)
	for nome, valor in pairs(props or {}) do
		rotulo[nome] = valor
	end
	return rotulo
end

local function redesenhar()
	for _, atualizar in ipairs(atualizadores) do
		atualizar()
	end
end

-- Título que abre e fecha o que está dentro dele. O que for criado depois na aba entra nesta seção.
local function adicionarSecao(aba, nome, fechada)
	aba.secoes = aba.secoes + 1
	local chave = nome:gsub("%s*%(.*$", "") -- "ATUALIZAÇÃO (VERSÃO 7.0)" muda a cada versão
	local salva = cfg.secoes[chave]
	if type(salva) == "boolean" then
		fechada = salva
	end
	local secao = {
		lista = aba.lista, ordem = aba.secoes * 100000, itens = 0, linhas = {}, fechada = fechada or false,
	}
	aba.secao = secao

	local botao = criar("TextButton", {
		Name = "Secao",
		LayoutOrder = secao.ordem,
		Size = UDim2.new(1, -10, 0, 28),
		BackgroundColor3 = COR_SECAO,
		BorderSizePixel = 0,
		Text = "",
	}, aba.lista)
	arredondar(botao, UDim.new(0, 6))
	texto(botao, nome, {
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
	})
	local sinal = texto(botao, "", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -8, 0, 0),
		Size = UDim2.fromOffset(16, 28),
		Font = Enum.Font.GothamBold,
		TextColor3 = COR_TEXTO_FRACO,
		TextXAlignment = Enum.TextXAlignment.Center,
	})

	local function desenhar()
		sinal.Text = secao.fechada and "+" or "-"
		for i = #secao.linhas, 1, -1 do
			local item = secao.linhas[i]
			if item.Parent then
				item.Visible = not secao.fechada
			else
				table.remove(secao.linhas, i) -- linha de lista que já foi apagada
			end
		end
	end
	desenhar()
	botao.Activated:Connect(function()
		secao.fechada = not secao.fechada
		cfg.secoes[chave] = secao.fechada
		salvarEm = os.clock() + 1
		desenhar()
		redesenhar() -- volta a esconder os ajustes de opções desligadas
	end)
	return secao
end

-- Ajuste que só aparece quando a opção "chave" está ligada. "chave" também pode ser uma função.
local function soCom(chave, aba, item)
	local secao = aba.secao or aba
	table.insert(atualizadores, function()
		local ligada = type(chave) == "function" and chave() or cfg[chave]
		item.Visible = ligada and not secao.fechada or false
	end)
end

local function adicionarOpcao(aba, nome, chave, altura)
	local item = novaLinha(aba, altura or (utf8.len(nome) > 24 and 40 or 28)) -- nome comprido usa duas linhas
	texto(item, nome, { Size = UDim2.new(1, -50, 1, 0) })

	local chaveVisual = criar("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(38, 20),
		BorderSizePixel = 0,
	}, item)
	arredondar(chaveVisual, UDim.new(1, 0))
	local bolinha = criar("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = COR_TEXTO,
		BorderSizePixel = 0,
	}, chaveVisual)
	arredondar(bolinha, UDim.new(1, 0))

	local botao = criar("TextButton", { -- a linha inteira é clicável
		Name = "Opcao_" .. chave,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
	}, item)

	local function atualizar()
		chaveVisual.BackgroundColor3 = cfg[chave] and COR_ATIVO or COR_ITEM
		bolinha.Position = UDim2.new(0, cfg[chave] and 20 or 2, 0.5, 0)
	end
	table.insert(atualizadores, atualizar)

	botao.Activated:Connect(function()
		cfg[chave] = not cfg[chave]
		redesenhar() -- a mesma opção pode aparecer em duas abas
		aplicar()
	end)
	return item
end

-- extras (opcional): mostrar = função que devolve o texto do valor; aoMudar = função chamada ao mexer
local function adicionarSlider(aba, nome, chave, minimo, maximo, passo, unidade, extras)
	local item = novaLinha(aba, 40)
	texto(item, nome, { Size = UDim2.new(1, -60, 0, 18) })
	local valorTexto = texto(item, "", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(60, 18),
		TextColor3 = COR_TEXTO_FRACO,
		TextXAlignment = Enum.TextXAlignment.Right,
	})

	local area = criar("Frame", { -- área de toque maior que a barra visível
		Name = "Slider_" .. chave,
		Position = UDim2.fromOffset(0, 18),
		Size = UDim2.new(1, 0, 0, 22),
		BackgroundTransparency = 1,
		Active = true,
	}, item)
	local barra = criar("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 0, 6),
		BackgroundColor3 = COR_ITEM,
		BorderSizePixel = 0,
	}, area)
	arredondar(barra, UDim.new(1, 0))
	local cheio = criar("Frame", {
		BackgroundColor3 = COR_ATIVO,
		BorderSizePixel = 0,
	}, barra)
	arredondar(cheio, UDim.new(1, 0))
	local pino = criar("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = COR_TEXTO,
		BorderSizePixel = 0,
	}, barra)
	arredondar(pino, UDim.new(1, 0))

	local function atualizar()
		local fracao = (cfg[chave] - minimo) / (maximo - minimo)
		cheio.Size = UDim2.new(fracao, 0, 1, 0)
		pino.Position = UDim2.new(fracao, 0, 0.5, 0)
		valorTexto.Text = extras and extras.mostrar and extras.mostrar() or tostring(cfg[chave]) .. (unidade or "")
	end
	table.insert(atualizadores, atualizar)

	local function definir(posicao)
		local fracao = (posicao.X - area.AbsolutePosition.X) / area.AbsoluteSize.X
		fracao = math.max(0, math.min(1, fracao))
		local valor = minimo + (maximo - minimo) * fracao
		cfg[chave] = math.floor(valor / passo + 0.5) * passo
		if extras and extras.aoMudar then
			extras.aoMudar()
		end
		atualizar()
		aplicar()
	end

	aoArrastar(area, function(inicio, tipo)
		-- No toque, só ajusta se o dedo for para o lado. Assim rolar a lista não muda o valor sem querer.
		local ajustando, rolando = tipo ~= Enum.UserInputType.Touch, false
		if ajustando then
			aba.lista.ScrollingEnabled = false -- não rola a lista enquanto ajusta
			definir(inicio)
		end
		return function(posicao)
			if not ajustando and not rolando then
				local dx, dy = math.abs(posicao.X - inicio.X), math.abs(posicao.Y - inicio.Y)
				if dy > 8 and dy > dx then
					rolando = true
				elseif dx > 5 then
					ajustando = true
					aba.lista.ScrollingEnabled = false
				end
			end
			if ajustando then
				definir(posicao)
			end
		end, function()
			aba.lista.ScrollingEnabled = true
		end
	end)
	return item
end

local function adicionarBotao(aba, nome, acao)
	local botao = criar("TextButton", {
		Name = "Botao",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = COR_ITEM,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		Text = nome,
		TextColor3 = COR_TEXTO,
		TextSize = 13,
	}, novaLinha(aba, 30))
	arredondar(botao, UDim.new(0, 6))
	botao.Activated:Connect(acao)
	return botao
end

local function atualizarTudo()
	redesenhar()
	aplicar()
end

---------------------------------------------------------------- ABA INÍCIO (o que se usa toda hora)

local abaInicio = criarAba("Início", 1)

local tiro = { estado = "desligado" } -- preenchido na seção ATIRAR SOZINHO
adicionarSecao(abaInicio, "OLHAR PARA O ALVO")
adicionarOpcao(abaInicio, "Olhar para players", "olharPlayer")
adicionarOpcao(abaInicio, "Olhar para NPCs", "cameraSegue")
soCom(function()
	return cfg.olharPlayer or cfg.cameraSegue
end, abaInicio, adicionarOpcao(abaInicio, "Soltar assim que ele morrer", "soltarZero", 40))
do
	local avisar
	avisar = adicionarBotao(abaInicio, "Morreu e não soltou? Toque aqui", function()
		avisar.Text = tiro.ensinarMorte()
		task.delay(5, function()
			if gui.Parent then
				avisar.Text = "Morreu e não soltou? Toque aqui"
			end
		end)
	end)
	avisar.TextTruncate = Enum.TextTruncate.AtEnd
	soCom(function()
		return cfg.soltarZero and (cfg.olharPlayer or cfg.cameraSegue)
	end, abaInicio, avisar.Parent)
end
local statusCamera = texto(novaLinha(abaInicio, 28), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })

adicionarSecao(abaInicio, "PULAR SOZINHO QUANDO")
adicionarOpcao(abaInicio, "Alvo chegar perto", "pularPerto")
soCom("pularPerto", abaInicio, adicionarSlider(abaInicio, "Pular a partir de", "puloDistancia", 5, 100, 1, " studs"))
adicionarOpcao(abaInicio, "Player entrar no círculo", "pularNoCirculo")
local statusTexto = texto(novaLinha(abaInicio, 28), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })

function tiro.ligado()
	return cfg.atirarCirculo or cfg.atirar
end
adicionarSecao(abaInicio, "ATIRAR SOZINHO QUANDO")
adicionarOpcao(abaInicio, "Alvo entrar no círculo", "atirarCirculo")
adicionarOpcao(abaInicio, "Alvo estiver na mira", "atirar")
soCom(tiro.ligado, abaInicio, adicionarOpcao(abaInicio, "2 tiros em vida cheia", "atirarDuplo"))
soCom(tiro.ligado, abaInicio, adicionarOpcao(abaInicio, "Atirar em NPCs também", "atirarNpc"))
soCom(tiro.ligado, abaInicio, adicionarOpcao(abaInicio, "Atirar com parede", "atirarParede"))
soCom(tiro.ligado, abaInicio, adicionarSlider(abaInicio, "Tempo entre tiros", "tiroIntervalo", 50, 1000, 50, " ms"))
do
	local item = novaLinha(abaInicio, 32)
	tiro.status = texto(item, "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })
	soCom(tiro.ligado, abaInicio, item)
	-- Atira sem olhar nenhuma regra: mostra se o problema é o clique ou o reconhecimento do alvo
	soCom(tiro.ligado, abaInicio, adicionarBotao(abaInicio, "Testar: atirar agora", function()
		tiro.testarEm = os.clock() + 0.3 -- espera o dedo sair do botão
	end).Parent)
end

local lados = { ultimo = nil } -- preenchido na seção ALIADOS E INIMIGOS; ultimo = player do círculo
adicionarSecao(abaInicio, "ALIADOS E INIMIGOS")
do
	lados.resumo = texto(novaLinha(abaInicio, 48), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })
	local MODOS = { "automático", "todo mundo", "só time do Roblox" }
	local modo = adicionarBotao(abaInicio, "", function()
		cfg.ladosModo = cfg.ladosModo % #MODOS + 1
		lados.recomecar()
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		modo.Text = "Inimigos: " .. (MODOS[cfg.ladosModo] or MODOS[1])
	end)
	-- Você diz a sua cor, e o script para de tentar descobrir
	function lados.corFixa()
		return cfg.ladosModo == 1 and cfg.meuTime[tostring(game.GameId)] or nil
	end
	local meu = adicionarBotao(abaInicio, "", function()
		local agora = cfg.meuTime[tostring(game.GameId)]
		cfg.meuTime[tostring(game.GameId)] = agora == nil and "vermelho" or agora == "vermelho" and "azul" or nil
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		meu.Text = "Meu time aqui: " .. (cfg.meuTime[tostring(game.GameId)] or "automático")
	end)
	-- Corrige na hora quem o script pôs do lado errado
	lados.botao = adicionarBotao(abaInicio, "", function()
		lados.trocar()
	end)
	lados.botao.TextTruncate = Enum.TextTruncate.AtEnd
	soCom(function()
		return lados.corrigiu ~= nil and lados.corrigiu()
	end, abaInicio, adicionarBotao(abaInicio, "Apagar as minhas correções", function()
		lados.recomecar()
		redesenhar()
		aplicar()
	end).Parent)
	local copiar
	copiar = adicionarBotao(abaInicio, "Copiar diagnóstico dos times", function()
		copiar.Text = lados.diagnostico()
		task.delay(4, function()
			if gui.Parent then
				copiar.Text = "Copiar diagnóstico dos times"
			end
		end)
	end)
	copiar.TextTruncate = Enum.TextTruncate.AtEnd
end

adicionarSecao(abaInicio, "NA TELA")
adicionarOpcao(abaInicio, "Mostrar círculo", "visivel")
adicionarSlider(abaInicio, "Tamanho do círculo", "tamanho", 10, 800, 1, " px")
adicionarOpcao(abaInicio, "ESP (ver todos)", "espAtivo")
adicionarOpcao(abaInicio, "Full bright", "fullBright")
soCom("fullBright", abaInicio, adicionarSlider(abaInicio, "Força da luz", "fullBrightForca", 20, 100, 5, "%"))

local antiFling = { barrados = 0 } -- preenchido na seção ANTI FLING
adicionarSecao(abaInicio, "PROTEÇÃO")
adicionarOpcao(abaInicio, "Anti fling", "antiFling")
do
	local item = novaLinha(abaInicio, 28)
	antiFling.status = texto(item, "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })
	soCom("antiFling", abaInicio, item)
end
adicionarOpcao(abaInicio, "Seta: inimigo atrás", "setaAtras")
soCom("setaAtras", abaInicio, adicionarOpcao(abaInicio, "Seta para NPCs também", "setaNpc"))
soCom("setaAtras", abaInicio, adicionarSlider(abaInicio, "Distância da seta", "setaDistancia", 5, 100, 5, " studs"))

---------------------------------------------------------------- ABA MIRA (ajustes da trava e do círculo)

local abaMira = criarAba("Mira", 2)

adicionarSecao(abaMira, "TRAVA")
adicionarOpcao(abaMira, "Travar atrás da parede", "cameraParede")
adicionarOpcao(abaMira, "Sem limite de distância", "cameraSemLimite")
adicionarSlider(abaMira, "Velocidade da câmera", "cameraVelocidade", 1, 20, 1)
adicionarOpcao(abaMira, "Trocar de parte do corpo sozinho", "miraTroca", 40)
soCom("miraTroca", abaMira, adicionarSlider(abaMira, "Troca a cada", "miraTrocaTempo", 100, 1000, 50, " ms"))
do
	local PARTES = { "cabeça", "peito", "barriga", "braços", "pernas" }
	local escolher = adicionarBotao(abaMira, "", function()
		cfg.miraParte = cfg.miraParte % #PARTES + 1
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		escolher.Text = "Mirar em: " .. (PARTES[cfg.miraParte] or PARTES[1])
	end)
	soCom(function()
		return not cfg.miraTroca
	end, abaMira, escolher.Parent)
end
soCom(function()
	return cfg.miraTroca or cfg.miraParte == 1
end, abaMira, adicionarSlider(abaMira, "Altura na cabeça", "miraAltura", -300, 100, 25, "%"))
do
	local copiar
	copiar = adicionarBotao(abaMira, "Copiar diagnóstico da mira", function()
		copiar.Text = miraDoJogo.diagnostico()
		task.delay(4, function()
			if gui.Parent then
				copiar.Text = "Copiar diagnóstico da mira"
			end
		end)
	end)
	copiar.TextTruncate = Enum.TextTruncate.AtEnd
end

adicionarSecao(abaMira, "LUGAR DO CÍRCULO", true)
do
	local MODOS = { "automático", "com controle", "nunca" }
	local seguir = adicionarBotao(abaMira, "", function()
		cfg.seguirMira = cfg.seguirMira % #MODOS + 1
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		seguir.Text = "Seguir a mira: " .. (MODOS[cfg.seguirMira] or MODOS[1])
	end)
end
adicionarSlider(abaMira, "Posição horizontal", "posX", -50, 50, 0.5, "%")
adicionarSlider(abaMira, "Posição vertical", "posY", -50, 50, 0.5, "%")

adicionarSecao(abaMira, "APARÊNCIA DO CÍRCULO", true)
adicionarSlider(abaMira, "Espessura da linha", "espessura", 1, 20, 1, " px")
adicionarSlider(abaMira, "Opacidade da linha", "opacidadeLinha", 0, 100, 1, "%")
adicionarSlider(abaMira, "Linha: vermelho", "linhaR", 0, 255, 1)
adicionarSlider(abaMira, "Linha: verde", "linhaG", 0, 255, 1)
adicionarSlider(abaMira, "Linha: azul", "linhaB", 0, 255, 1)
adicionarOpcao(abaMira, "Arco-íris", "arcoIris")
soCom("arcoIris", abaMira, adicionarSlider(abaMira, "Velocidade do arco-íris", "velocidade", 1, 20, 1))
adicionarOpcao(abaMira, "Preencher círculo", "preencher")
soCom("preencher", abaMira, adicionarSlider(abaMira, "Opacidade do fundo", "opacidadeFundo", 0, 100, 1, "%"))
soCom("preencher", abaMira, adicionarSlider(abaMira, "Fundo: vermelho", "fundoR", 0, 255, 1))
soCom("preencher", abaMira, adicionarSlider(abaMira, "Fundo: verde", "fundoG", 0, 255, 1))
soCom("preencher", abaMira, adicionarSlider(abaMira, "Fundo: azul", "fundoB", 0, 255, 1))
adicionarBotao(abaMira, "Restaurar o círculo padrão", function()
	for _, chave in ipairs({
		"visivel", "tamanho", "posX", "posY", "seguirMira", "espessura", "opacidadeLinha", "linhaR", "linhaG", "linhaB",
		"arcoIris", "velocidade", "preencher", "opacidadeFundo", "fundoR", "fundoG", "fundoB",
	}) do
		cfg[chave] = PADRAO[chave]
	end
	atualizarTudo()
end)

---------------------------------------------------------------- ABA EXTRA

-- Só estes nomes são usados fora desta seção. O resto fica preso no "do", porque o Luau aceita no
-- máximo 200 variáveis locais ao mesmo tempo; passando disso, o script inteiro não abre.
local abaExtra, corpoNoCirculo, fps, andar, pessoa, vidaHud, bolinhaDelta, alvos, atualizarPulo, giroTela
do

abaExtra = criarAba("Extra", 4)

---------- Atualizar pelo GitHub

local REPOSITORIO = "kurofunways-cpu/Gyat"
local ARQUIVO_SCRIPT = "circulo.lua"
local atualizando = false
local botaoAtualizar

-- O código no fim do endereço evita receber uma cópia antiga guardada
local function baixar(endereco)
	return game:HttpGet(endereco .. "?circulo=" .. HttpService:GenerateGUID(false), true)
end

-- Confere se o que baixou é mesmo este script e devolve a versão
local function lerVersao(codigo)
	assert(type(codigo) == "string" and codigo:find("CÍRCULO HUD", 1, true), "arquivo inválido")
	local versao = codigo:match('local VERSAO%s*=%s*"([%d%.]+)"')
	assert(versao, "arquivo sem versão")
	return versao
end

-- Compara número por número: 1.10 é mais nova que 1.9
local function maisNova(nova, atual)
	local a, b = {}, {}
	for numero in nova:gmatch("%d+") do
		table.insert(a, tonumber(numero))
	end
	for numero in atual:gmatch("%d+") do
		table.insert(b, tonumber(numero))
	end
	for i = 1, math.max(#a, #b) do
		local x, y = a[i] or 0, b[i] or 0
		if x ~= y then
			return x > y
		end
	end
	return false
end

local function baixarUltima()
	-- Pelo último commit, porque o endereço da main pode demorar uns minutos para mudar
	local certo, codigo = pcall(function()
		local commit = HttpService:JSONDecode(baixar("https://api.github.com/repos/" .. REPOSITORIO .. "/commits/main"))
		assert(type(commit.sha) == "string" and commit.sha:match("^%x+$"), "commit inválido")
		local texto = baixar("https://raw.githubusercontent.com/" .. REPOSITORIO .. "/" .. commit.sha .. "/" .. ARQUIVO_SCRIPT)
		lerVersao(texto)
		return texto
	end)
	if certo then
		return codigo
	end
	return baixar("https://raw.githubusercontent.com/" .. REPOSITORIO .. "/main/" .. ARQUIVO_SCRIPT)
end

local function atualizarScript()
	if atualizando then
		return
	end
	atualizando = true
	botaoAtualizar.Text = "Procurando..."
	local certo, resultado = pcall(function()
		local codigo = baixarUltima()
		local versao = lerVersao(codigo)
		if not maisNova(versao, VERSAO) then
			-- a sua pode ser mais nova que a publicada, quando veio de um link de teste
			return maisNova(VERSAO, versao) and "No GitHub ainda é a v" .. versao or "Já é a última (v" .. versao .. ")"
		end
		local rodar, erro = loadstring(codigo)
		assert(rodar, erro or "o script novo tem erro")
		if not gui.Parent then
			return "" -- o menu foi fechado enquanto baixava
		end
		botaoAtualizar.Text = "Instalando v" .. versao
		if salvarEm then
			salvarAgora() -- a versão nova já abre com a última mudança
		end
		rodar() -- a versão nova fecha esta sozinha
		return ""
	end)
	atualizando = false
	if not certo then
		warn("Círculo HUD: não atualizou: " .. tostring(resultado))
		resultado = "Não deu certo, toque de novo"
	end
	if gui.Parent then
		botaoAtualizar.Text = resultado ~= "" and resultado or "Atualizar script"
		task.delay(3, function()
			if gui.Parent and not atualizando then
				botaoAtualizar.Text = "Atualizar script"
			end
		end)
	end
end

adicionarSecao(abaExtra, "ATUALIZAÇÃO (VERSÃO " .. VERSAO .. ")")
botaoAtualizar = adicionarBotao(abaExtra, "Atualizar script", atualizarScript)
texto(novaLinha(abaExtra, 32), podeSalvar and "Suas configurações são salvas sozinhas."
	or "Não dá para salvar as configurações aqui (sem writefile/readfile).", {
	TextColor3 = COR_TEXTO_FRACO,
	TextSize = 12,
})

---------- Servidores: trocar para outro ou escolher na lista
do
	local TeleportService = game:GetService("TeleportService")
	local ORDENS = { "mais cheios", "mais vazios", "menor ping" }
	local MAXIMO = 25 -- linhas de cada vez
	local LEMBRAR = 3 * 60 * 60 -- segundos
	-- Espera o jogo carregar e tenta 3 vezes. Se dois avisos chegarem juntos (a fila e o Auto Execute), só um abre.
	local ABRIR = [[local g = type(getgenv) == "function" and getgenv() or _G
if os.clock() - (g.CirculoHUD_abriu or -99) < 15 then return end
g.CirculoHUD_abriu = os.clock()
for i = 1, 3 do
	local certo, codigo = pcall(function()
		return game:HttpGet("https://raw.githubusercontent.com/]] .. REPOSITORIO .. "/main/" .. ARQUIVO_SCRIPT .. [[")
	end)
	local rodar, erro = loadstring(certo and codigo or "erro")
	if rodar then
		return rodar()
	end
	warn("Círculo HUD: não abriu sozinho: " .. tostring(certo and erro or codigo))
	task.wait(3)
end]]
	local ESPERAR = "if not game:IsLoaded() then game.Loaded:Wait() end\ntask.wait(1)\n"
	-- Na fila não dá para apagar o pedido. Então ele confere lá se você desligou a opção ou fechou no X.
	local NA_FILA = ESPERAR .. [[local leu, salvo = pcall(function()
	return game:GetService("HttpService"):JSONDecode(readfile("]] .. ARQUIVO .. [["))
end)
if leu and type(salvo) == "table" and (salvo.abrirSozinho == false or salvo.fechado == true) then return end
]] .. ABRIR
	local secao = adicionarSecao(abaExtra, "SERVIDORES", true)
	local servidores, mostrados = {}, 0 -- { id, jogadores, vagas, ping }
	local linhas = {}
	local ocupado, indo = false, nil -- indo = servidor para onde está trocando
	local proximaBusca = 0
	local status

	-- Deixa o HUD pronto para abrir sozinho no próximo servidor ou lugar, se o executor tiver essa função.
	-- Um pedido por servidor, mesmo executando o script de novo: a fila guarda todos.
	local function porNaFila()
		if not podeSalvar then
			return false -- sem salvar, lá ele não teria como saber que você desligou
		end
		local ambiente = type(getgenv) == "function" and getgenv() or _G
		if ambiente.CirculoHUD_fila ~= "fila " .. game.JobId then
			local certo = pcall(function()
				(queue_on_teleport or queueonteleport)(NA_FILA)
			end)
			ambiente.CirculoHUD_fila = certo and "fila " .. game.JobId or nil
			return certo
		end
		return true
	end

	local function avisar(frase)
		if gui.Parent then
			status.Text = frase
		end
	end

	-- Este servidor e os de antes, para a troca não te levar de volta
	local function lembrar(id)
		local vistos, agora = {}, os.time()
		for outro, hora in pairs(cfg.servidoresVistos) do
			if type(hora) == "number" and agora - hora < LEMBRAR then
				vistos[outro] = hora
			end
		end
		if id ~= "" then
			vistos[id] = agora
		end
		cfg.servidoresVistos = vistos
	end
	lembrar(game.JobId)

	-- Este servidor: região e quantas vezes você morreu nele. Fica salvo 3 dias, no máximo 200 servidores.
	local aqui = type(cfg.servidores[game.JobId]) == "table" and cfg.servidores[game.JobId] or { mortes = 0 }
	do
		local agora, guardados = os.time(), {}
		for id, dados in pairs(cfg.servidores) do
			if type(dados) == "table" and type(dados.em) == "number" and agora - dados.em < 3 * 24 * 60 * 60 then
				table.insert(guardados, { id = id, dados = dados })
			end
		end
		table.sort(guardados, function(a, b)
			return a.dados.em > b.dados.em
		end)
		cfg.servidores = {}
		for i = 1, math.min(200, #guardados) do
			cfg.servidores[guardados[i].id] = guardados[i].dados
		end
		aqui.em, aqui.mortes = agora, tonumber(aqui.mortes) or 0
		if game.JobId ~= "" then
			cfg.servidores[game.JobId] = aqui
		end
	end

	local linhaAqui, semRegiao = nil, "procurando a região"
	local function mostrarAqui()
		linhaAqui.Text = "Este servidor: " .. (aqui.lugar or aqui.perto and aqui.perto .. " de você" or semRegiao)
			.. string.format(". Você morreu %d %s aqui.", aqui.mortes, aqui.mortes == 1 and "vez" or "vezes")
	end

	-- O que aparece na lista sobre um servidor: região se souber, senão o ping que o Roblox manda
	local function resumo(servidor)
		local dados = cfg.servidores[servidor.id]
		local onde = dados and (dados.lugar or dados.perto) or servidor.ping and string.format("%d ms", servidor.ping)
		return string.format("%d/%d jog.%s%s", servidor.jogadores, servidor.vagas, onde and "  " .. onde or "",
			dados and string.format("  morreu %dx", dados.mortes or 0) or cfg.servidoresVistos[servidor.id] and "  (já foi)" or "")
	end

	local function buscar()
		local ordem = cfg.servidorOrdem == 2 and "Asc" or "Desc"
		local resposta = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId
			.. "/servers/Public?excludeFullGames=true&limit=100&sortOrder=" .. ordem))
		assert(type(resposta) == "table" and type(resposta.data) == "table", "resposta sem servidores")
		local lista = {}
		for _, item in ipairs(resposta.data) do
			local jogadores, vagas = tonumber(item.playing) or 0, tonumber(item.maxPlayers) or 0
			if type(item.id) == "string" and item.id ~= game.JobId and jogadores < vagas then
				table.insert(lista, { id = item.id, jogadores = jogadores, vagas = vagas, ping = tonumber(item.ping) })
			end
		end
		table.sort(lista, function(a, b)
			if cfg.servidorOrdem == 3 and a.ping ~= b.ping then
				return (a.ping or math.huge) < (b.ping or math.huge)
			elseif a.jogadores ~= b.jogadores then
				if cfg.servidorOrdem == 2 then
					return a.jogadores < b.jogadores
				end
				return a.jogadores > b.jogadores
			end
			return a.id < b.id
		end)
		return lista
	end

	-- Busca fora do menu, porque a resposta demora. "pronto" recebe a lista.
	local function comLista(pronto)
		if ocupado then
			return
		elseif os.clock() < proximaBusca then
			pronto(servidores) -- o Roblox bloqueia quem pergunta rápido demais
			return
		end
		ocupado = true
		avisar("Procurando servidores...")
		task.spawn(function()
			local certo, lista = pcall(buscar)
			ocupado = false
			if not gui.Parent then
				return
			elseif not certo then
				warn("Círculo HUD: servidores: " .. tostring(lista))
				avisar(tostring(lista):find("429", 1, true) and "O Roblox pediu para esperar. Tente em 1 minuto."
					or "Não consegui a lista. Tente de novo daqui a pouco.")
				return
			end
			proximaBusca = os.clock() + 10
			servidores = lista
			pronto(lista)
		end)
	end

	local function entrar(servidor)
		if indo then
			return
		end
		indo = servidor
		avisar(string.format("Entrando no servidor com %d/%d jogadores...", servidor.jogadores, servidor.vagas))
		lembrar(game.JobId)
		salvarAgora()
		if cfg.abrirSozinho then
			porNaFila()
		end
		local certo, erro = pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, servidor.id, jogador)
		end)
		if not certo then
			warn("Círculo HUD: troca de servidor: " .. tostring(erro))
			indo = nil
			avisar("Não deu para trocar. Tente outro servidor.")
		end
		task.delay(20, function()
			if indo == servidor then
				indo = nil
				avisar("Demorou demais. Tente outro servidor.")
			end
		end)
	end

	table.insert(conexoes, TeleportService.TeleportInitFailed:Connect(function(quem, resultado)
		if quem ~= jogador or not indo then
			return
		end
		local cheio = resultado == Enum.TeleportResult.GameFull or resultado == Enum.TeleportResult.GameEnded
		for i, servidor in ipairs(servidores) do
			if servidor == indo then
				table.remove(servidores, i) -- não oferece de novo
				break
			end
		end
		indo = nil
		avisar(cheio and "Esse servidor encheu ou fechou. Escolha outro." or "O jogo não deixou trocar. Tente outro servidor.")
	end))

	linhaAqui = texto(novaLinha(abaExtra, 32), "", { TextSize = 12 })
	mostrarAqui()

	-- Mortes: conta uma vez por morte. Cair, assistir outro player ou se transformar não conta.
	do
		local morto = nil -- nil = ainda não olhou: se você abriu o script já morto, essa não conta
		local avisoEm, vivoEm, olharEm = nil, nil, 0
		local corpoVisto, aoMorrer
		local function morreu()
			if morto == false then
				morto, vivoEm = true, nil
				aqui.mortes = aqui.mortes + 1
				aqui.em = os.time()
				salvarEm = os.clock() -- logo, porque o jogo pode trocar de lugar depois da morte
				mostrarAqui()
			end
		end
		table.insert(conexoes, RunService.PostSimulation:Connect(function()
			local agora = os.clock()
			if agora < olharEm then
				return
			end
			olharEm = agora + 0.15
			local corpo = jogador.Character
			local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
			if humanoide and humanoide ~= corpoVisto then
				corpoVisto = humanoide
				if aoMorrer then
					aoMorrer:Disconnect()
				end
				aoMorrer = humanoide.Died:Connect(morreu) -- renascer pode ser rápido demais para ver a vida em zero
			end
			local parado, _, certeza = alvos.euMorri()
			if certeza then
				avisoEm, vivoEm = avisoEm or agora, nil
				if morto == nil then
					morto = true
				elseif certeza == "vida" or agora - avisoEm > 1.5 then
					morreu()
				end
			elseif not parado then
				avisoEm, vivoEm = nil, vivoEm or agora
				if morto == nil or agora - vivoEm > 0.5 then
					morto = false
				end
			end
		end))
		table.insert(conexoes, { Disconnect = function()
			if aoMorrer then
				aoMorrer:Disconnect()
			end
		end })
	end

	-- Região deste servidor. O Roblox só conta para o servidor do jogo, então procura três pistas no aparelho:
	-- o que o próprio jogo mostra, o endereço no registro do Roblox e, sem nada disso, se você está perto.
	do
		-- siglas de aeroporto, como o Roblox chama cada região
		local SIGLAS = {
			AMS = "Holanda", ASH = "EUA leste", ATH = "Grécia", ATL = "EUA leste", BOM = "Índia", BUE = "Argentina",
			CDG = "França", CGK = "Indonésia", CHI = "EUA centro", CMH = "EUA centro", CPT = "África do Sul",
			DFW = "EUA centro", DUB = "Irlanda", EWR = "EUA leste", EZE = "Argentina", FRA = "Alemanha", GRU = "Brasil",
			HKG = "Hong Kong", HND = "Japão", IAD = "EUA leste", IST = "Turquia", JFK = "EUA leste", JNB = "África do Sul",
			KIX = "Japão", KUL = "Malásia", LAX = "EUA oeste", LGA = "EUA leste", LHR = "Inglaterra", LIM = "Peru",
			MIA = "EUA leste", MXP = "Itália", NRT = "Japão", ORD = "EUA centro", PDX = "EUA oeste", QRO = "México",
			SCL = "Chile", SEA = "EUA oeste", SFO = "EUA oeste", SIN = "Singapura", SJC = "EUA oeste", SYD = "Austrália",
			TLV = "Israel", WAW = "Polônia", ZRH = "Suíça",
		}
		-- 128.116.X: lista pública da comunidade (devforum 3094401, de 2024); endereço novo fica de fora
		local FAIXAS = {}
		for sigla, numeros in pairs({
			SEA = { 115 }, LAX = { 116, 1, 63 }, DFW = { 95 }, ORD = { 101, 48 }, ATL = { 22, 99 }, MIA = { 45, 127 },
			IAD = { 102, 53 }, LGA = { 32 }, LHR = { 33, 119 }, AMS = { 21 }, CDG = { 4, 122 }, FRA = { 5, 44, 123 },
			WAW = { 31, 124 }, BOM = { 104 }, NRT = { 55, 120 }, SIN = { 50, 97 }, SYD = { 51 }, SJC = { 117 },
		}) do
			for _, numero in ipairs(numeros) do
				FAIXAS[numero] = sigla
			end
		end
		local NOMES = { serverregion = true, serverlocation = true, servercountry = true, regiaodoservidor = true }

		local function limpar(valor)
			if type(valor) ~= "string" then
				return nil
			end
			valor = valor:gsub("<[^>]->", ""):gsub("%s+", " "):match("^[%s:%-]*(.-)[%s%.]*$")
			if SIGLAS[valor] then
				return SIGLAS[valor]
			end
			local baixo = valor:lower()
			if #valor < 2 or #valor > 30 or baixo:find("unknown", 1, true) or baixo:find("loading", 1, true)
				or baixo:find("%.%.%.") or baixo:find("n/a", 1, true) then
				return nil
			end
			return valor
		end

		local function peloJogo()
			local certo, sigla = pcall(function()
				return game.ServerRegion
			end)
			local achou = certo and limpar(sigla)
			if achou then
				return achou
			end
			for _, pasta in ipairs({ workspace, game:GetService("ReplicatedStorage") }) do
				for nome, valor in pairs(pasta:GetAttributes()) do
					achou = achou or NOMES[nome:lower():gsub("[^%a]", "")] and limpar(valor)
				end
				for _, item in ipairs(pasta:GetChildren()) do
					achou = achou or item:IsA("StringValue") and NOMES[item.Name:lower():gsub("[^%a]", "")] and limpar(item.Value)
				end
			end
			for _, item in ipairs(achou and {} or playerGui:GetDescendants()) do
				if item:IsA("TextLabel") and #item.Text < 80 and not item:IsDescendantOf(gui) then
					local frase = item.Text:lower()
					for _, comeco in ipairs({ "server region", "server location", "região do servidor" }) do
						local _, fim = frase:find(comeco, 1, true)
						if fim and frase:sub(fim + 1, fim + 3):find(":", 1, true) then
							achou = achou or limpar(item.Text:sub(fim + 1))
						end
					end
				end
			end
			return achou
		end

		local function peloRegistro()
			local certo, achou = pcall(function()
				for _, linha in ipairs(game:GetService("LogService"):GetLogHistory()) do
					local numero = tostring(linha.message):match("128%.116%.(%d+)%.%d+")
					local sigla = numero and FAIXAS[tonumber(numero)]
					if sigla then
						return SIGLAS[sigla]
					end
				end
				return nil
			end)
			return certo and achou or nil
		end

		local function peloPing()
			local certo, ping = pcall(function()
				return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if not certo or type(ping) ~= "number" or ping <= 0 then
				return nil
			end
			return ping < 90 and "perto" or ping < 170 and "meio longe" or "longe"
		end

		local function procurar(ultima)
			if gui.Parent and not aqui.lugar then
				aqui.lugar = peloJogo() or peloRegistro()
				aqui.perto = aqui.lugar and nil or peloPing() or aqui.perto
				salvarEm = os.clock() + 1
				semRegiao = ultima and "região desconhecida" or semRegiao
				mostrarAqui()
			end
		end
		-- o jogo pode demorar para mostrar, e o ping começa alto
		for _, espera in ipairs({ 3, 20, 60 }) do
			task.delay(espera, function()
				procurar(espera == 60)
			end)
		end
	end

	adicionarBotao(abaExtra, "Trocar de servidor", function()
		comLista(function(lista)
			local novos = {}
			for _, servidor in ipairs(lista) do
				-- com folga de 2 vagas, para não encher enquanto você entra
				if not cfg.servidoresVistos[servidor.id] and servidor.vagas - servidor.jogadores >= 2 then
					table.insert(novos, servidor)
				end
			end
			if #novos == 0 then
				avisar(#lista == 0 and "Não há outro servidor com vaga agora." or "Você já esteve em todos. Escolha um na lista.")
				return
			end
			entrar(novos[math.random(1, math.min(10, #novos))])
		end)
	end)

	local desenhar
	local mostrarMais
	desenhar = function(comecar)
		if comecar then
			for _, linhaAntiga in ipairs(linhas) do
				linhaAntiga:Destroy()
			end
			linhas, mostrados = {}, 0
		end
		if mostrarMais then
			mostrarMais:Destroy()
			mostrarMais = nil
		end
		local ate = math.min(#servidores, mostrados + MAXIMO)
		for i = mostrados + 1, ate do
			local servidor = servidores[i]
			local nome = resumo(servidor)
			local confirmarAte = 0
			local botao
			botao = adicionarBotao(secao, nome, function()
				if os.clock() < confirmarAte then
					entrar(servidor)
					return
				end
				-- pede outro toque, para você não sair do jogo por engano ao rolar a lista
				confirmarAte = os.clock() + 3
				botao.Text = "Toque de novo para entrar"
				task.delay(3, function()
					if botao.Parent and os.clock() >= confirmarAte then
						botao.Text = nome
					end
				end)
			end)
			table.insert(linhas, botao.Parent)
		end
		mostrados = ate
		if ate < #servidores then
			mostrarMais = adicionarBotao(secao, "Mostrar mais", function()
				desenhar(false)
			end).Parent
		end
		avisar(#servidores == 0 and "Não há outro servidor com vaga agora."
			or string.format("%d servidores com vaga. Mostrando %d.", #servidores, ate))
	end

	local ordem
	local function mostrarOrdem()
		ordem.Text = "Ordem: " .. (ORDENS[cfg.servidorOrdem] or ORDENS[1])
	end
	adicionarBotao(abaExtra, "Ver lista de servidores", function()
		comLista(function()
			desenhar(true)
		end)
	end)
	ordem = adicionarBotao(abaExtra, "", function()
		if ocupado then
			return
		end
		cfg.servidorOrdem = cfg.servidorOrdem % #ORDENS + 1
		salvarEm = os.clock() + 1
		mostrarOrdem()
		if mostrados > 0 then
			proximaBusca = 0 -- a ordem muda quais servidores o Roblox manda
			comLista(function()
				desenhar(true)
			end)
		end
	end)
	mostrarOrdem()
	status = texto(novaLinha(abaExtra, 32), "Escolha um servidor ou deixe o HUD escolher.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})

	---------- Abrir sozinho: a fila do executor vale dentro do Roblox; entrando pelo app, só o Auto Execute dele
	adicionarSecao(abaExtra, "ABRIR SOZINHO", true)
	adicionarOpcao(abaExtra, "Abrir de novo ao mudar de servidor ou de lugar", "abrirSozinho")
	local estado = texto(novaLinha(abaExtra, 32), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })
	table.insert(atualizadores, function()
		estado.Text = not cfg.abrirSozinho and "Desligado: só abre quando você executar."
			or porNaFila() and "Pronto. Se você fechar no X, ele não volta sozinho."
			or "Seu executor não deixa fazer isso. Use o Auto Execute, abaixo."
	end)
	local copiar
	copiar = adicionarBotao(abaExtra, "Copiar código do Auto Execute", function()
		local funcao = setclipboard or toclipboard
		local copiou = type(funcao) == "function" and pcall(funcao, ESPERAR .. ABRIR)
		if not copiou then
			print(ESPERAR .. ABRIR)
		end
		copiar.Text = copiou and "Copiado" or "Não deu para copiar. Está no console (F9)"
		task.delay(3, function()
			if gui.Parent then
				copiar.Text = "Copiar código do Auto Execute"
			end
		end)
	end)
	texto(novaLinha(abaExtra, 92), "Para abrir toda vez que entrar em um jogo: ligue Auto Execute nas configurações do Delta, "
		.. "salve o código copiado como um script nele e copie esse arquivo da pasta Delta/Scripts para Delta/Autoexecute.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})
end

---------- Trocar de arma com o controle, em jogo que não tem isso
do
	local GuiService = game:GetService("GuiService")
	local BOTOES = {
		{ nome = "L1 e R1", volta = Enum.KeyCode.ButtonL1, vai = Enum.KeyCode.ButtonR1 },
		{ nome = "setas ← e →", volta = Enum.KeyCode.DPadLeft, vai = Enum.KeyCode.DPadRight },
	}
	local JEITOS = { "automático", "teclas 1 a 9", "toque na tela" }
	local TECLAS = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
	local jogo = tostring(game.GameId) -- cada jogo tem o seu ajuste
	local certo, entrada = pcall(function()
		return game:GetService("VirtualInputManager")
	end)
	entrada = certo and entrada or nil

	local armas = {} -- Tools na ordem em que chegaram; a ordem da mochila muda a cada troca
	local vaga = 1 -- última vaga usada nos jeitos 2 e 3
	local usouTeclas = false -- o automático não achou Tools e foi para as teclas
	local duasEm = -100 -- última vez com duas Tools: no meio da troca pode sobrar uma só por um instante
	local roblox = nil -- o Roblox ou o jogo já troca com L1 e R1? nil = ainda não sei
	local apertados = {} -- [botão] = desde quando está apertado

	-- Nos jeitos 2 e 3 o script não escolhe a arma, só pede. O jogo pode não atender (recarregando, por
	-- exemplo), então confere se a arma na mão mudou antes de contar a vaga como trocada.
	local envio = nil -- { vaga, de, em, antes, mudou }: o último pedido
	local deuParaVer = 0 -- quantas vezes a troca apareceu neste jogo; sem isso não dá para conferir
	local vagaDe = {} -- [nome da arma] = vaga dela; false = aparece em mais de uma vaga, não serve
	local falhas = {} -- [vaga] = { vezes, em }: vaga vazia é pulada por um tempo
	local corpoDaVez = nil
	local marcando = nil -- lugares marcados agora: { { x, y } } de 0 a 1 da tela
	local toques = {} -- [toque] = { onde, em }, enquanto marca
	local ultimoAperto, ultimoBotao = 0, nil
	local status

	local function ajuste()
		local atual = cfg.trocaArmas[jogo]
		if type(atual) ~= "table" then
			atual = {}
			cfg.trocaArmas[jogo] = atual
		end
		atual.botoes = BOTOES[atual.botoes] and atual.botoes or 1
		atual.jeito = JEITOS[atual.jeito] and atual.jeito or 1
		atual.vagas = math.clamp(tonumber(atual.vagas) or 3, 2, #TECLAS)
		atual.lugares = type(atual.lugares) == "table" and atual.lugares or {}
		return atual
	end

	local function avisar(frase)
		if gui.Parent then
			status.Text = frase
		end
	end

	local function naMao()
		local corpo = jogador.Character
		return corpo and corpo:FindFirstChildOfClass("Tool")
	end

	local function conferirArmas()
		local tem, ordem = {}, {}
		for _, lugar in ipairs({ jogador:FindFirstChildOfClass("Backpack") or false, jogador.Character or false }) do
			for _, item in ipairs(lugar and lugar:GetChildren() or {}) do
				if item:IsA("Tool") then
					tem[item] = true
					table.insert(ordem, item)
				end
			end
		end
		for i = #armas, 1, -1 do
			if tem[armas[i]] then
				tem[armas[i]] = nil -- já está na lista
			else
				table.remove(armas, i)
			end
		end
		for _, item in ipairs(ordem) do
			if tem[item] then
				table.insert(armas, item)
			end
		end
		if #armas >= 2 then
			duasEm = os.clock()
		end
		return armas
	end

	-- A barra do próprio Roblox já troca com L1 e R1
	local function barraDoRoblox()
		local ok, ligada = pcall(function()
			return game:GetService("StarterGui"):GetCoreGuiEnabled(Enum.CoreGuiType.Backpack)
		end)
		return ok and ligada
	end

	-- Pela mochila do Roblox
	local function porTool(passo, guardar)
		local corpo = jogador.Character
		local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
		if not humanoide or humanoide.Health <= 0 then
			return
		elseif guardar then
			humanoide:UnequipTools()
			avisar("Arma guardada.")
			return
		end
		local antes = naMao()
		local atual = table.find(armas, antes)
		local proxima = atual and (atual - 1 + passo) % #armas + 1 or (passo > 0 and 1 or #armas)
		local arma, total, pedido = armas[proxima], #armas, ultimoAperto
		-- Para onde iria quem também trocasse com o mesmo botão. Na ponta, a barra do Roblox guarda a arma.
		local seguinte = armas[(proxima - 1 + passo) % total + 1]
		local naPonta = armas[proxima + passo] == nil
		humanoide:EquipTool(arma)
		avisar(string.format("Arma: %s (%d de %d)", arma.Name, proxima, total))
		if total < 2 then
			return
		end
		task.delay(0.2, function()
			local agora = naMao()
			if ultimoAperto ~= pedido or agora == arma or arma.Parent == nil then
				return
			elseif ajuste().botoes == 1 and ((agora == nil and naPonta and barraDoRoblox())
				or (agora ~= nil and agora == seguinte and seguinte ~= antes)) then
				roblox = true -- os dois trocaram: volta para a certa e, daqui em diante, deixa com o jogo
				humanoide:EquipTool(arma)
			else
				avisar("O jogo não aceitou a troca. Mude o jeito para teclas ou toque na tela.")
			end
		end)
	end

	---------- Conferir a troca nos jeitos 2 e 3

	-- Armas que aparecem no seu corpo ou na câmera: { [objeto] = nome }
	local function armasVisiveis()
		local achadas = {}
		for _, item in ipairs(jogador.Character and jogador.Character:GetChildren() or {}) do
			if item:IsA("Tool") or item:IsA("Model") then
				achadas[item] = item.Name
			end
		end
		local camera = workspace.CurrentCamera
		for _, item in ipairs(camera and camera:GetDescendants() or {}) do
			if item:IsA("Model") then
				achadas[item] = item.Name
			end
		end
		return achadas
	end

	local function nomeNaMao()
		for _, nome in pairs(armasVisiveis()) do
			if vagaDe[nome] then
				return nome
			end
		end
		return nil
	end

	local function conferirEnvio(agora)
		if not envio or envio.pronto then
			return
		end
		local visiveis = armasVisiveis()
		for item in pairs(visiveis) do
			if not envio.antes[item] then
				envio.mudou = true
			end
		end
		for item in pairs(envio.antes) do
			if not visiveis[item] then
				envio.mudou = true
			end
		end
		if agora - envio.em > 0.6 then
			envio.pronto = true
			if envio.mudou then
				deuParaVer = deuParaVer + 1
				falhas[envio.vaga] = nil
				for item, nome in pairs(visiveis) do
					local sabida = vagaDe[nome]
					if sabida == nil and not envio.antes[item] then
						vagaDe[nome] = envio.vaga -- chegou com esta troca
					elseif sabida and sabida ~= envio.vaga then
						vagaDe[nome] = false
					end
				end
			end
		end
	end

	-- A vaga que vem agora, contando a partir da arma que está mesmo na mão
	local function proximaVaga(passo, total)
		local agora = os.clock()
		if jogador.Character ~= corpoDaVez then
			corpoDaVez, envio, falhas = jogador.Character, nil, {}
		end
		conferirEnvio(agora)
		if envio and not envio.mudou and deuParaVer >= 2 and agora - envio.em > 0.35 then
			-- o jogo não atendeu: você continua na de antes, então não pula nenhuma
			local falha = falhas[envio.vaga]
			falhas[envio.vaga] = { vezes = (falha and agora - falha.em < 10 and falha.vezes or 0) + 1, em = agora }
			vaga = envio.de
		end
		local nome = nomeNaMao()
		if nome and not (envio and agora - envio.em < 0.6) then
			vaga = vagaDe[nome] -- você trocou de outro jeito, ou o jogo trocou
		end
		local proxima = vaga
		for _ = 1, total do
			proxima = (proxima - 1 + passo) % total + 1
			local falha = falhas[proxima]
			if not falha or falha.vezes < 2 or agora - falha.em > 10 then
				break
			end
		end
		envio = { vaga = proxima, de = vaga, em = agora, antes = armasVisiveis(), mudou = false }
		vaga = proxima
		return proxima
	end

	local soltarAntes = nil -- solta o que ainda estiver apertado
	local function simular(tipo, apertar, soltar)
		if soltarAntes then
			soltarAntes()
		end
		andar.simulei(tipo)
		if not entrada or not pcall(apertar) then
			avisar("O executor não deixa o script apertar. Tente outro jeito.")
			return false
		end
		local solto = false
		soltarAntes = function()
			if not solto then
				solto, soltarAntes = true, nil
				andar.simulei(tipo)
				pcall(soltar)
			end
		end
		task.delay(0.05, soltarAntes)
		return true
	end

	-- Como no teclado do computador
	local function porTecla(passo)
		local total = ajuste().vagas
		local proxima = proximaVaga(passo, total)
		local tecla = Enum.KeyCode[TECLAS[proxima]]
		if simular("Keyboard", function()
			entrada:SendKeyEvent(true, tecla, false, game)
		end, function()
			entrada:SendKeyEvent(false, tecla, false, game)
		end) then
			avisar(string.format("Tecla %d de %d. Não trocou? Use o jeito toque na tela.", proxima, total))
		end
	end

	local function menuEmCima(x, y)
		local margem = GuiService:GetGuiInset()
		local canto, tamanho = painel.AbsolutePosition, painel.AbsoluteSize
		x, y = x - margem.X, y - margem.Y
		return x >= canto.X and y >= canto.Y and x <= canto.X + tamanho.X and y <= canto.Y + tamanho.Y
	end

	-- Toca no lugar que você marcou
	local function porToque(passo)
		local lugares, camera = ajuste().lugares, workspace.CurrentCamera
		if #lugares == 0 or not camera then
			avisar("Falta marcar as armas na tela.")
			return
		end
		local proxima = proximaVaga(passo, #lugares)
		local x, y = lugares[proxima].x * camera.ViewportSize.X, lugares[proxima].y * camera.ViewportSize.Y
		if menuEmCima(x, y) then
			vaga, envio = envio.de, nil
			avisar("O menu está em cima da arma. Minimize ou arraste ele.")
			return
		end
		-- o tiro automático também clica: solta o dele antes, para um não atrapalhar o outro
		tiro.pausarAte = os.clock() + 0.1
		if tiro.soltar then
			tiro.soltar()
		end
		if simular("MouseButton1", function()
			entrada:SendMouseButtonEvent(x, y, 0, true, game, 0)
		end, function()
			entrada:SendMouseButtonEvent(x, y, 0, false, game, 0)
		end) then
			avisar(string.format("Toquei na arma %d de %d.", proxima, #lugares))
		end
	end

	-- O jeito de agora é pela mochila?
	local function vaiPorTool()
		if ajuste().jeito ~= 1 then
			return false
		end
		-- uma Tool só, já na mão: o jogo deve guardar as outras em outro lugar
		local serve = #armas >= 2 or (#armas == 1 and (os.clock() - duasEm < 3 or not naMao()))
		if usouTeclas == serve then
			usouTeclas = not serve
			redesenhar()
		end
		return serve
	end

	local function trocar(passo, guardar)
		if vaiPorTool() or (guardar and ajuste().jeito == 1) then
			porTool(passo, guardar)
		elseif guardar then
			return -- nos outros jeitos, cada jogo guarda de uma forma
		elseif ajuste().jeito == 3 then
			porToque(passo)
		else
			porTecla(passo)
		end
	end

	table.insert(conexoes, UserInputService.InputBegan:Connect(function(input)
		local meu = ajuste()
		local botoes = BOTOES[meu.botoes]
		local tecla = input.KeyCode
		if not meu.ligada or (tecla ~= botoes.vai and tecla ~= botoes.volta) then
			return
		elseif GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() or GuiService.SelectedObject then
			return -- você está em um menu
		end
		local agora = os.clock()
		-- o mesmo aperto avisado duas vezes, ou botão que treme, não pode pular uma arma
		local repetido = (apertados[tecla] and agora - apertados[tecla] < 0.3)
			or (ultimoBotao == tecla and agora - ultimoAperto < 0.07)
		if repetido then
			return
		end
		apertados[tecla] = agora
		local juntos = ultimoBotao ~= nil and ultimoBotao ~= tecla and agora - ultimoAperto < 0.12
		ultimoAperto, ultimoBotao = agora, tecla
		local passo = tecla == botoes.vai and 1 or -1

		conferirArmas()
		local comRoblox = meu.botoes == 1 and #armas > 0 and (roblox or barraDoRoblox())
		if comRoblox and (roblox or (roblox == nil and not vaiPorTool())) then
			-- a barra do Roblox troca com L1 e R1: espera por ela, e só troca se ela não trocar
			local antes = naMao()
			task.delay(roblox and 0.25 or 0.15, function()
				if ultimoAperto ~= agora then
					return
				elseif naMao() ~= antes then
					roblox = true
					avisar("Aqui o jogo já troca sozinho com L1 e R1.")
				else
					roblox = false
					trocar(passo, juntos)
				end
			end)
			return
		end
		trocar(passo, juntos)
	end))

	table.insert(conexoes, UserInputService.InputEnded:Connect(function(input)
		if input.KeyCode and apertados[input.KeyCode] then
			apertados[input.KeyCode] = nil
		end
	end))
	table.insert(conexoes, { Disconnect = function() -- não deixa nada apertado ao fechar
		if soltarAntes then
			soltarAntes()
		end
	end })

	---------- Marcar os lugares: só toque rápido vale, para girar a câmera não contar
	table.insert(conexoes, UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			local camera, margem = workspace.CurrentCamera, GuiService:GetGuiInset()
			local x, y = input.Position.X + margem.X, input.Position.Y + margem.Y
			if marcando then
				if not menuEmCima(x, y) then
					toques[input] = { x = x, y = y, em = os.clock() }
				end
			elseif camera and ajuste().ligada and ajuste().jeito == 3 and os.clock() - miraDoJogo.simulouEm > 0.1 then
				local menor = 30
				for i, lugar in ipairs(ajuste().lugares) do
					local longe = math.sqrt((lugar.x * camera.ViewportSize.X - x) ^ 2 + (lugar.y * camera.ViewportSize.Y - y) ^ 2)
					if longe < menor then
						menor, vaga, envio = longe, i, nil -- você escolheu essa com o dedo: continua a partir dela
					end
				end
			end
		end
	end))

	local marcar
	table.insert(conexoes, UserInputService.InputEnded:Connect(function(input)
		local toque, camera = toques[input], workspace.CurrentCamera
		toques[input] = nil
		if not toque or not marcando or not camera or #marcando >= #TECLAS or os.clock() - toque.em > 0.4 then
			return
		end
		local margem = GuiService:GetGuiInset()
		if math.abs(input.Position.X + margem.X - toque.x) > 15 or math.abs(input.Position.Y + margem.Y - toque.y) > 15 then
			return
		end
		table.insert(marcando, { x = toque.x / camera.ViewportSize.X, y = toque.y / camera.ViewportSize.Y })
		marcar.Text = "Pronto (" .. #marcando .. " marcadas)"
	end))

	---------- Menu
	local function botaoDoAjuste(nome, mudar)
		local botao
		botao = adicionarBotao(abaExtra, "", function()
			mudar(ajuste())
			salvarEm = os.clock() + 1
			redesenhar()
		end)
		table.insert(atualizadores, function()
			botao.Text = nome(ajuste())
		end)
		return botao.Parent
	end

	adicionarSecao(abaExtra, "TROCAR DE ARMA NO CONTROLE", true)
	botaoDoAjuste(function(meu)
		return "Trocar com o controle: " .. (meu.ligada and "ON" or "OFF")
	end, function(meu)
		meu.ligada = not meu.ligada
	end)
	botaoDoAjuste(function(meu)
		return "Botões: " .. BOTOES[meu.botoes].nome
	end, function(meu)
		meu.botoes = meu.botoes % #BOTOES + 1
	end)
	botaoDoAjuste(function(meu)
		return "Jeito: " .. JEITOS[meu.jeito]
	end, function(meu)
		meu.jeito = meu.jeito % #JEITOS + 1
		vaga, marcando, envio, vagaDe, falhas = 1, nil, nil, {}, {}
		marcar.Text = "Marcar as armas na tela"
		avisar(meu.jeito == 3 and "Toque em Marcar e mostre onde fica cada arma." or "Aperte o botão no controle para testar.")
	end)
	soCom(function()
		return ajuste().jeito == 2 or (ajuste().jeito == 1 and usouTeclas)
	end, abaExtra, botaoDoAjuste(function(meu)
		return "Quantas armas: " .. meu.vagas
	end, function(meu)
		meu.vagas = meu.vagas >= #TECLAS and 2 or meu.vagas + 1
	end))
	marcar = adicionarBotao(abaExtra, "Marcar as armas na tela", function()
		if not marcando then
			marcando, toques = {}, {}
			marcar.Text = "Pronto (0 marcadas)"
			avisar("Toque em cada arma do jogo, na ordem. Depois toque em Pronto.")
			return
		end
		if #marcando > 0 then
			ajuste().lugares = marcando
			salvarEm = os.clock() + 1
			envio, vagaDe, falhas = nil, {}, {}
			vaga = #marcando -- a última que você tocou é a que está na mão
			avisar(#marcando .. " armas marcadas. Teste com o controle.")
		else
			avisar("Nada foi marcado.")
		end
		marcando = nil
		marcar.Text = "Marcar as armas na tela"
	end)
	soCom(function()
		return ajuste().jeito == 3
	end, abaExtra, marcar.Parent)
	status = texto(novaLinha(abaExtra, 48), "Use em jogo que não troca de arma com o controle. Vale só para este jogo.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})

	-- Guarda a ordem em que as armas chegam, antes de você trocar
	local conferirEm = 0
	table.insert(conexoes, RunService.PreSimulation:Connect(function()
		local agora = os.clock()
		if agora >= conferirEm then
			local pedindo = envio ~= nil and not envio.pronto
			conferirEm = agora + (pedindo and 0.05 or 0.5)
			if pedindo then
				conferirEnvio(agora)
			elseif ajuste().ligada then
				conferirArmas()
			end
		end
	end))
end

---------- Minerar sozinho: a parte que anda e cava fica na seção MINERAR SOZINHO
do
	adicionarSecao(abaExtra, "MINERAR SOZINHO", true)
	local botao = adicionarBotao(abaExtra, "", function()
		tiro.minerar()
		redesenhar()
	end)
	table.insert(atualizadores, function()
		botao.Text = "Minerar: " .. (tiro.minerando and tiro.minerando() and "ON" or "OFF")
	end)
	tiro.statusMina = texto(novaLinha(abaExtra, 62), "Pegue a picareta, ligue, minimize o menu e ponha no círculo a pedra que quebra.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})
end

fps = { quadros = 0, total = 0, desde = os.clock() }
adicionarSecao(abaExtra, "DESEMPENHO", true)
adicionarOpcao(abaExtra, "Modo leve: sem skin, contorno e física", "modoLeve", 40)
fps.status = texto(novaLinha(abaExtra, 20), "FPS: medindo...", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })

---------- Velocidade de andar: cada jogo guarda a sua; jogo sem escolha fica como o jogo quiser

andar = {
	alvo = nil, -- velocidade escolhida neste jogo; nil = padrão do jogo
	humanoide = nil,
	original = nil, -- última velocidade que o próprio jogo colocou (sem contar 0)
	aplicado = nil, -- última velocidade que o script colocou
	nossas = {}, -- [velocidade] = true: todas que o script já colocou
}
do
	local jogo = tostring(game.GameId) -- o mesmo para todas as fases do mesmo jogo
	local salva = cfg.velocidades[jogo]
	if type(salva) == "number" then
		andar.alvo = salva
	end
	cfg.velocidadeAndar = andar.alvo or 16 -- só posiciona o controle; o que vale é a lista por jogo

	---------- Continuar andando depois de um clique ou tecla do script
	-- O Roblox acha que você largou o controle e troca para o teclado, e o boneco para até você mexer o
	-- analógico de novo. Enquanto isso, o script lê o analógico e anda por ele.
	local NOME_ANDAR = "CirculoHUD_andar_" .. os.clock()
	local andando, mexidas, paradoDesde = false, 0, nil
	local controles, encerrado = nil, false -- controles: só existe enquanto precisa

	local function analogico()
		for _, controle in ipairs(UserInputService:GetConnectedGamepads()) do
			for _, botao in ipairs(UserInputService:GetGamepadState(controle)) do
				if botao.KeyCode == Enum.KeyCode.Thumbstick1 and botao.Position.Magnitude > 0.2 then
					return botao.Position
				end
			end
		end
		return nil
	end

	local function pararDeAjudar()
		if andando then
			andando, paradoDesde = false, nil
			controles:Disconnect()
			RunService:UnbindFromRenderStep(NOME_ANDAR)
		end
	end

	andar.analogico = analogico

	-- Chamar sempre que o script mandar um clique ou tecla. "tipo" = nome do UserInputType.
	function andar.simulei(tipo)
		local ultimo = UserInputService:GetLastInputType().Name
		miraDoJogo.simulado, miraDoJogo.simulouEm = tipo, os.clock()
		mexidas = 0
		if andando or encerrado or not (ultimo:find("Gamepad", 1, true) or miraDoJogo.foiOScript(ultimo)) or not analogico() then
			return -- sem controle na mão, ou parado
		end
		andando = true
		controles = UserInputService.InputChanged:Connect(function(input)
			if input.KeyCode == Enum.KeyCode.Thumbstick1
				and UserInputService:GetLastInputType().Name:find("Gamepad", 1, true) then
				mexidas = mexidas + 1
			end
		end)
		-- logo depois do controle do Roblox, que roda em Input e mandaria parar
		RunService:BindToRenderStep(NOME_ANDAR, Enum.RenderPriority.Input.Value + 1, function()
			local corpo = jogador.Character
			local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
			local agora, lado = os.clock(), analogico()
			local usando = UserInputService:GetLastInputType().Name
			paradoDesde = not lado and (paradoDesde or agora) or nil
			if not humanoide or humanoide.Health <= 0 or humanoide.Sit
				or not (usando:find("Gamepad", 1, true) or miraDoJogo.foiOScript(usando))
				or (mexidas >= 3 and agora - miraDoJogo.simulouEm > 0.5) -- o controle do Roblox já voltou
				or (paradoDesde and agora - paradoDesde > 0.3) then
				pararDeAjudar()
			elseif lado then
				jogador:Move(Vector3.new(lado.X, 0, -lado.Y), true)
			end
		end)
	end
	table.insert(conexoes, { Disconnect = function()
		encerrado = true
		pararDeAjudar()
	end })

	-- Devolve a velocidade do jogo, se a atual ainda for a nossa
	function andar.devolver()
		local humanoide = andar.humanoide
		if humanoide and andar.aplicado and humanoide.WalkSpeed == andar.aplicado then
			humanoide.WalkSpeed = andar.original or game:GetService("StarterPlayer").CharacterWalkSpeed
		end
		andar.humanoide, andar.original, andar.aplicado = nil, nil, nil
	end

	-- Roda a cada quadro, porque muitos jogos colocam a velocidade deles de volta
	function andar.aplicar()
		if not andar.alvo then
			return
		end
		local personagem = jogador.Character
		local humanoide = personagem and personagem:FindFirstChildOfClass("Humanoid")
		if not humanoide or humanoide.Health <= 0 then
			return
		end
		local atual = humanoide.WalkSpeed
		if andar.humanoide ~= humanoide then
			andar.humanoide, andar.aplicado = humanoide, nil -- renasceu
			andar.original = atual > 0 and atual or nil
		elseif atual > 0 and atual ~= andar.aplicado and not andar.nossas[atual] then
			andar.original = atual -- o jogo mudou (correr, agachar...): lembra para devolver depois
		end
		if atual > 0 and atual ~= andar.alvo then -- em 0 o jogo quer você parado, então respeita
			humanoide.WalkSpeed = andar.alvo
			andar.aplicado = andar.alvo
			andar.nossas[andar.alvo] = true
		end
	end

	adicionarSecao(abaExtra, "VELOCIDADE DE ANDAR", true)
	adicionarSlider(abaExtra, "Velocidade neste jogo", "velocidadeAndar", 4, 200, 2, "", {
		mostrar = function()
			return andar.alvo and tostring(andar.alvo) or "padrão"
		end,
		aoMudar = function()
			andar.alvo = cfg.velocidadeAndar
			cfg.velocidades[jogo] = andar.alvo
			andar.mostrarStatus()
		end,
	})
	adicionarBotao(abaExtra, "Voltar ao padrão do jogo", function()
		andar.alvo = nil
		andar.devolver()
		cfg.velocidades[jogo] = nil
		cfg.velocidadeAndar = 16
		andar.mostrarStatus()
		atualizarTudo() -- também salva
	end)
	local status = texto(novaLinha(abaExtra, 32), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })

	function andar.mostrarStatus()
		status.Text = andar.alvo and ("Salva só para este jogo: " .. andar.alvo .. ".")
			or "Neste jogo você ainda não mudou: velocidade padrão."
	end
	andar.mostrarStatus()
end

---------- Visão: a do jogo ou 3ª pessoa, também salva por jogo

pessoa = {
	modo = nil, -- "terceira" ou nil = como o jogo quiser
	original = nil, -- { modo, minimo, maximo }: o que devolver
	empurrarAte = 0, -- até quando segurar o zoom na distância escolhida
	limparVisual = nil, -- a parte da câmera coloca aqui como devolver braços e corpo
	focoSuave = nil, -- posição do seu corpo com o atraso da câmera suave
	zoom = nil, -- distância atual, mudando aos poucos
	folga = 1, -- de 0 a 1: quanto do caminho até a câmera está livre de parede
	fator = 1, -- 1 = distância normal; menor = mais perto, ao mirar
	mirando = false,
	fovNormal = nil, -- campo de visão do jogo quando você não está mirando
	virou = false, -- true se o script mandou o corpo virar para a câmera
	preso = nil, -- { humanoide, auto }: corpo que o script está virando para o NPC travado
}
do
	local jogo = tostring(game.GameId)
	if cfg.visoes[jogo] == "terceira" then
		pessoa.modo = "terceira"
		pessoa.empurrarAte = os.clock() + 1
	end

	local function definirZoom(minimo, maximo)
		if math.abs(jogador.CameraMinZoomDistance - minimo) > 0.01 or math.abs(jogador.CameraMaxZoomDistance - maximo) > 0.01 then
			jogador.CameraMinZoomDistance = 0.5 -- abre primeiro, porque o mínimo não pode passar do máximo
			jogador.CameraMaxZoomDistance = maximo
			jogador.CameraMinZoomDistance = minimo
		end
	end

	function pessoa.devolver()
		local original = pessoa.original
		pessoa.original = nil
		pessoa.limparVisual()
		if original then
			jogador.CameraMode = original.modo
			definirZoom(original.minimo, original.maximo)
		end
	end

	-- Roda algumas vezes por segundo, porque o jogo pode tentar voltar
	function pessoa.aplicar()
		if not pessoa.modo then
			return
		end
		if not pessoa.original then
			pessoa.original = {
				modo = jogador.CameraMode,
				minimo = jogador.CameraMinZoomDistance,
				maximo = jogador.CameraMaxZoomDistance,
			}
		end
		if jogador.CameraMode ~= Enum.CameraMode.Classic then
			jogador.CameraMode = Enum.CameraMode.Classic
			pessoa.empurrarAte = os.clock() + 0.5
		end
		if os.clock() < pessoa.empurrarAte then
			definirZoom(cfg.visaoDistancia, cfg.visaoDistancia) -- leva a câmera até a distância escolhida
		else
			definirZoom(4, math.max(cfg.visaoDistancia, 30, pessoa.original.maximo)) -- depois o zoom fica livre, sem entrar em 1ª pessoa
		end
	end

	adicionarSecao(abaExtra, "VISÃO (1ª E 3ª PESSOA)", true)
	local botao
	local function mostrarNome()
		botao.Text = "Visão: " .. (pessoa.modo and "3ª pessoa" or "normal do jogo")
	end
	botao = adicionarBotao(abaExtra, "", function()
		if not pessoa.modo then
			pessoa.modo = "terceira"
			pessoa.empurrarAte = os.clock() + 0.5
		else
			pessoa.modo = nil
			pessoa.devolver()
		end
		cfg.visoes[jogo] = pessoa.modo
		salvarEm = os.clock() + 1
		mostrarNome()
		pessoa.aplicar()
	end)
	mostrarNome()
	adicionarSlider(abaExtra, "Distância da 3ª pessoa", "visaoDistancia", 5, 40, 1, "m", {
		aoMudar = function()
			pessoa.empurrarAte = os.clock() + 0.5
		end,
	})
	-- Vale só para este jogo, porque em outros a 3ª pessoa depois da morte é de propósito
	local manter
	local function mostrarManter()
		manter.Text = "Manter 1ª pessoa: " .. (cfg.primeiras[jogo] and "ON" or "OFF")
	end
	manter = adicionarBotao(abaExtra, "", function()
		cfg.primeiras[jogo] = not cfg.primeiras[jogo] or nil
		salvarEm = os.clock() + 1
		mostrarManter()
	end)
	mostrarManter()
	pessoa.rotulo = texto(novaLinha(abaExtra, 48), "", { -- a parte da câmera escreve aqui o que está fazendo
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})
	adicionarOpcao(abaExtra, "Câmera no ombro (só em 3ª pessoa)", "ombro", 40)
	soCom("ombro", abaExtra, adicionarSlider(abaExtra, "Lado do ombro", "ombroLado", -5, 5, 0.5, "m"))
	soCom("ombro", abaExtra, adicionarSlider(abaExtra, "Altura da câmera", "ombroAltura", -1, 5, 0.5, "m"))
	soCom("ombro", abaExtra, adicionarOpcao(abaExtra, "Seguir suave", "ombroSuave"))
	adicionarOpcao(abaExtra, "Ao mirar, aproximar e virar o corpo", "ombroMira", 40)
end

-- Música só para você. A lista "todas" se enche sozinha: arquivos da pasta do executor e biblioteca do Roblox
;(function()
	local secao = adicionarSecao(abaExtra, "MÚSICA")
	local PASTA = "CirculoHUD_musicas"
	local CATALOGO = "CirculoHUD_catalogo.json" -- as músicas já achadas, para não procurar tudo de novo
	local LINHAS = 8 -- músicas por página
	local MAXIMO = 1000
	-- A biblioteca não tem "me dê tudo": cada tipo devolve uma página por vez ("" = qualquer música)
	local TIPOS = { "", "phonk", "funk", "trap", "hip hop", "rock", "electronic", "pop", "lofi", "reggaeton", "samba", "metal" }
	local AssetService, SoundService = game:GetService("AssetService"), game:GetService("SoundService")
	local ContentProvider = game:GetService("ContentProvider")
	local pesquisadas, daPasta, todas = {}, {}, {}
	local verificadas, outras, tem = {}, {}, {} -- da biblioteca; tem[id] = a música
	local fila, lugar = {}, 0 -- a lista de onde a música atual saiu, e qual é
	local som, atual, querTocar, pulos = nil, nil, false, 0
	local carregando, parada = nil, nil -- quando começou a carregar; desde quando o tempo não anda
	local recado, recadoAte, pagina, pedido = nil, 0, 1, 0
	local naoTocam, peloTeste = {}, {} -- [id ou arquivo] = hora: as que este jogo não deixou tocar
	local recusada, testeVale, preparada = false, true, nil -- preparada = a próxima, já conferida
	local comecar = false -- apertou Tocar com a lista ainda vazia
	local guardarEm = nil
	local temPasta = type(listfiles) == "function" and type(getcustomasset) == "function"

	local function avisar(frase, segundos)
		recado, recadoAte = frase, os.clock() + (segundos or 5)
	end
	local function mesma(a, b)
		return a and b and a.id == b.id and a.arquivo == b.arquivo
	end
	local function chave(musica)
		return musica.id or musica.arquivo
	end
	local LISTAS = { "todas", "pesquisa", "minhas músicas", "pasta do Delta" }
	local function lista(qual)
		return ({ todas, pesquisadas, cfg.musicas, daPasta })[qual or cfg.musicaVer] or todas
	end
	-- Junta tudo em "todas", sem repetir e sem as que não tocam neste jogo
	local function montar()
		local ja = {}
		table.clear(todas)
		for _, origem in ipairs({ daPasta, verificadas, cfg.musicas, outras }) do
			for _, musica in ipairs(origem) do
				local qual = chave(musica)
				if qual and not ja[qual] and not naoTocam[qual] and (musica.id or temPasta) then
					ja[qual] = true
					table.insert(todas, musica)
				end
			end
		end
		if fila == todas and atual then
			for posicao, musica in ipairs(todas) do
				if mesma(musica, atual) then
					lugar = posicao
					return
				end
			end
			lugar = math.max(0, math.min(lugar, #todas + 1) - 1) -- a atual saiu: a próxima é a que ficou no lugar dela
		end
	end
	local function tempo(segundos)
		segundos = math.max(0, math.floor(segundos))
		return string.format("%d:%02d", segundos // 60, segundos % 60)
	end

	---------- Tocar
	local function lembrar()
		cfg.musicaAgora = querTocar and atual and { id = atual.id, arquivo = atual.arquivo, nome = atual.nome, em = os.time(),
			ver = fila ~= todas and cfg.musicaAgora.ver or nil, segundo = som and math.floor(som.TimePosition) or 0 } or {} -- o segundo é atualizado enquanto toca
		salvarEm = os.clock() + 1
	end
	local function calar()
		if som then
			som:Destroy()
			som = nil
		end
		carregando, parada, recusada = nil, nil, false
	end
	-- Pergunta ao Roblox antes da hora: false = recusou; nil = não deu para saber
	local function testar(musica, pronto)
		local resposta = nil
		pcall(function()
			local teste = pronto or criar("Sound", { SoundId = "rbxassetid://" .. musica.id })
			ContentProvider:PreloadAsync({ teste }, function(_, estado)
				if estado == Enum.AssetFetchStatus.Success then
					resposta = true
				elseif estado == Enum.AssetFetchStatus.Failure then
					resposta = false
				end
			end)
			if not pronto then
				teste:Destroy()
			end
		end)
		return resposta
	end
	local function marcar(musica, teste)
		naoTocam[chave(musica)] = os.time()
		peloTeste[chave(musica)] = teste
		guardarEm = guardarEm or os.clock() + 10
		montar()
	end
	local proxima
	local function tocar(musica, segundo)
		calar()
		atual, querTocar = musica, true
		local endereco = musica.id and "rbxassetid://" .. musica.id
		if musica.arquivo then
			local certo, achou = pcall(getcustomasset, PASTA .. "/" .. musica.arquivo)
			endereco = certo and achou or nil
		end
		if not endereco then
			avisar("Não consegui abrir " .. musica.nome)
			querTocar = false
			return
		end
		som = criar("Sound", { Name = "Som", SoundId = endereco, Volume = cfg.musicaVolume / 100 }, gui)
		local este = som
		este.Ended:Connect(function()
			if som == este then
				proxima(1, true)
			end
		end)
		carregando = os.clock()
		este:Play()
		if musica.id then
			task.spawn(function()
				if testar(musica, este) == false and som == este and testeVale then
					recusada = true
				end
			end)
		end
		if segundo and segundo > 1 then
			este.TimePosition = segundo
		end
		lembrar()
		redesenhar()
	end
	local function escolher(passo)
		local posicao = lugar
		for _ = 1, #fila do
			if cfg.musicaFim == 3 and #fila > 1 and passo > 0 then
				posicao = (math.max(1, posicao) + math.random(1, #fila - 1) - 1) % #fila + 1
			else
				posicao = (posicao + passo - 1) % #fila + 1
			end
			if not naoTocam[chave(fila[posicao])] then
				break
			end
		end
		return posicao
	end
	-- acabou = a música terminou sozinha
	function proxima(passo, acabou)
		if acabou and atual and (cfg.musicaFim == 2 or #fila == 0) then
			return tocar(atual)
		elseif #fila == 0 then
			return
		end
		local escolhida = passo > 0 and preparada and table.find(fila, preparada)
		lugar, preparada = escolhida or escolher(passo), nil
		tocar(fila[lugar])
	end
	-- Enquanto uma toca, deixa a seguinte conferida: assim não fica silêncio tentando as que não tocam
	local function preparar()
		preparada = nil
		local este = som
		task.spawn(function()
			for _ = 1, 8 do
				local musica = #fila > 1 and testeVale and fila[escolher(1)]
				if not musica or mesma(musica, atual) then
					return
				elseif musica.arquivo or testar(musica) ~= false then
					if som == este then
						preparada = musica
					end
					return
				elseif som ~= este or not testeVale or not gui.Parent then
					return
				end
				marcar(musica, true)
				redesenhar()
			end
		end)
	end
	local function tocarDaLista(qual)
		local daqui = lista()
		fila, lugar, pulos, preparada = daqui == todas and todas or table.clone(daqui), qual, 0, nil
		cfg.musicaAgora.ver = daqui ~= todas and cfg.musicaVer or nil
		tocar(fila[qual])
	end
	local function pausar()
		if not atual then
			if #lista() == 0 then
				cfg.musicaVer, pagina = 1, 1
			end
			if #lista() > 0 then
				tocarDaLista(cfg.musicaFim == 3 and math.random(1, #lista()) or 1)
			else
				comecar = true
				avisar("Carregando as músicas...", 15)
			end
			return
		end
		querTocar = not querTocar
		if not som then
			if querTocar then
				tocar(atual)
			end
		elseif querTocar then
			som:Resume()
			carregando, parada = carregando and os.clock(), nil
		else
			som:Pause()
		end
		lembrar()
		redesenhar()
	end

	---------- Procurar
	local function abrirPesquisa(frase)
		local procura = Instance.new("AudioSearchParams")
		procura.SearchKeyword = frase
		pcall(function()
			procura.AudioSubType = Enum.AudioSubType.Music
			procura.MinDuration = 30
		end)
		local novo, paginas = pcall(function()
			return AssetService:SearchAudioAsync(procura)
		end)
		if not novo then
			local motivo = paginas
			novo, paginas = pcall(function()
				return AssetService:SearchAudio(procura) -- nome antigo da mesma função
			end)
			if not novo then
				error(motivo, 0)
			end
		end
		return paginas
	end
	-- Põe o que veio na lista de todas. Primeiro quem o Roblox verificou: é quem costuma liberar para todos os jogos.
	local function juntar(itens)
		local boas, resto = {}, {}
		for _, item in ipairs(itens) do
			local id = string.format("%.0f", item.Id)
			local criador = type(item.Creator) == "table" and item.Creator or {}
			local boa = item.IsEndorsed or criador.IsVerifiedCreator
			if not tem[id] then
				local artista = type(item.Artist) == "string" and item.Artist ~= "" and item.Artist or nil
				tem[id] = { id = id, nome = tostring(item.Title) .. (artista and " - " .. artista or "") }
				table.insert(boa and verificadas or outras, tem[id])
				guardarEm = guardarEm or os.clock() + 10
			end
			table.insert(boa and boas or resto, tem[id])
		end
		montar()
		return table.move(resto, 1, #resto, #boas + 1, boas)
	end
	local function explicar(erro)
		erro = tostring(erro)
		return erro:find("429", 1, true) and "O Roblox pediu para esperar um minuto."
			or erro:find("expected array", 1, true) and "O Roblox não aceitou essa palavra. Tente outra."
			or "A biblioteca do Roblox falhou: " .. erro:sub(1, 70)
	end
	local function pesquisar(frase)
		frase = frase:match("^%s*(.-)%s*$")
		if frase == "" then
			return
		end
		cfg.musicaVer, pagina, pedido = 2, 1, pedido + 1
		local este, numero = pedido, frase:match("^%D*(%d%d%d%d%d%d+)%D*$")
		if numero then -- é um ID
			local musica = tem[numero] or { id = numero, nome = "ID " .. numero }
			pesquisadas = { musica }
			tocarDaLista(1)
			task.spawn(function()
				local certo, dados = pcall(function()
					return game:GetService("MarketplaceService"):GetProductInfo(tonumber(numero))
				end)
				if certo and type(dados) == "table" and dados.Name and gui.Parent then
					musica.nome = dados.Name
					redesenhar()
				end
			end)
			return
		end
		pesquisadas = {}
		avisar("Procurando " .. frase .. "...", 20)
		redesenhar()
		task.spawn(function()
			local certo, itens = pcall(function()
				return abrirPesquisa(frase):GetCurrentPage()
			end)
			if este ~= pedido or not gui.Parent then
				return -- você já pesquisou outra coisa
			end
			if certo then
				certo, itens = pcall(juntar, itens)
			end
			if certo then
				pesquisadas = itens
				avisar(#pesquisadas > 0 and #pesquisadas .. " achadas. Toque em uma." or "Não achei nada com esse nome.")
			else
				avisar(explicar(itens), 10)
			end
			redesenhar()
		end)
	end

	-- Enche a lista de todas aos poucos: o Roblox aceita poucos pedidos seguidos
	local fontes, fonte, meta, buscando, buscaEm, acabaram = {}, 0, 200, false, 0, false
	local function buscarMais()
		local escolhida = nil
		for _ = 1, #TIPOS do
			fonte = fonte % #TIPOS + 1
			fontes[fonte] = fontes[fonte] or { frase = TIPOS[fonte], falhas = 0 }
			if not fontes[fonte].acabou then
				escolhida = fontes[fonte]
				break
			end
		end
		if not escolhida then
			acabaram = true
			if #verificadas + #outras == 0 then -- nenhuma respondeu: tenta tudo de novo mais tarde
				fontes, acabaram, buscaEm = {}, false, os.clock() + 60
			end
			return
		end
		buscando = true
		task.spawn(function()
			local certo, itens = pcall(function()
				if not escolhida.paginas then
					escolhida.paginas = abrirPesquisa(escolhida.frase)
				elseif escolhida.paginas.IsFinished then
					escolhida.acabou = true
					return {}
				else
					escolhida.paginas:AdvanceToNextPageAsync()
				end
				return escolhida.paginas:GetCurrentPage()
			end)
			buscando, buscaEm = false, os.clock() + 2.5
			if not gui.Parent then
				return
			end
			if certo then
				certo, itens = pcall(juntar, itens)
			end
			if not certo then
				if tostring(itens):find("429", 1, true) then
					fonte, buscaEm = fonte - 1, os.clock() + 60 -- pedidos demais: a mesma, daqui a pouco
				else
					escolhida.falhas = escolhida.falhas + 1
					escolhida.acabou = escolhida.falhas >= 3
				end
				if #todas == 0 then
					avisar(explicar(itens), 10)
				end
			end
			if comecar and #todas > 0 then
				comecar, recadoAte = false, 0
				if not atual then
					cfg.musicaVer = 1
					tocarDaLista(cfg.musicaFim == 3 and math.random(1, #todas) or 1)
				end
			end
			redesenhar()
		end)
	end
	local function guardarCatalogo()
		guardarEm = nil
		if podeSalvar then
			pcall(function()
				local bloqueadas = {}
				local certo, velho = pcall(function()
					return HttpService:JSONDecode(readfile(CATALOGO))
				end)
				if certo and type(velho) == "table" and type(velho.naoTocam) == "table" then
					bloqueadas = velho.naoTocam
				end
				bloqueadas[tostring(game.GameId)] = naoTocam
				writefile(CATALOGO, HttpService:JSONEncode({ em = os.time(), verificadas = verificadas, outras = outras, naoTocam = bloqueadas }))
			end)
		end
	end
	local function lerCatalogo()
		if not podeSalvar then
			return
		end
		pcall(function()
			local dados = HttpService:JSONDecode(readfile(CATALOGO))
			local agora = os.time()
			for qual, hora in pairs(type(dados.naoTocam) == "table" and dados.naoTocam[tostring(game.GameId)] or {}) do
				if type(hora) == "number" and agora - hora < 3 * 24 * 60 * 60 then
					naoTocam[qual] = hora
				end
			end
			if agora - dados.em < 7 * 24 * 60 * 60 then
				for onde, origem in pairs({ [verificadas] = dados.verificadas, [outras] = dados.outras }) do
					for _, musica in ipairs(origem) do
						if type(musica.id) == "string" and type(musica.nome) == "string" and not tem[musica.id] then
							tem[musica.id] = { id = musica.id, nome = musica.nome }
							table.insert(onde, tem[musica.id])
						end
					end
				end
			end
		end)
	end
	local function lerPasta()
		table.clear(daPasta)
		if not temPasta then
			return
		end
		pcall(function()
			pcall(makefolder, PASTA)
			for _, caminho in ipairs(listfiles(PASTA)) do
				local arquivo = caminho:match("[^/\\]+$")
				local fim = arquivo and arquivo:lower():match("%.(%w+)$")
				if fim == "mp3" or fim == "ogg" or fim == "wav" or fim == "flac" then
					table.insert(daPasta, { arquivo = arquivo, nome = (arquivo:gsub("%.%w+$", "")) })
				end
			end
			table.sort(daPasta, function(a, b)
				return a.nome:lower() < b.nome:lower()
			end)
		end)
	end

	---------- Menu
	local status = texto(novaLinha(abaExtra, 36), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12, TextWrapped = true })
	local function fileira(botoes)
		local linha, feitos = novaLinha(abaExtra, 30), {}
		for i, dados in ipairs(botoes) do
			local item = criar("TextButton", {
				Name = "Botao", Position = UDim2.new((i - 1) / #botoes, i > 1 and 2 or 0, 0, 0), Size = UDim2.new(1 / #botoes, i < #botoes and -4 or -2, 1, 0),
				BackgroundColor3 = COR_ITEM, BorderSizePixel = 0, Font = Enum.Font.GothamMedium, Text = dados[1], TextColor3 = COR_TEXTO, TextSize = 13,
			}, linha)
			arredondar(item, UDim.new(0, 6))
			item.Activated:Connect(dados[2])
			feitos[i] = item
		end
		return feitos
	end
	local controles = fileira({
		{ "Anterior", function()
			pulos = 0
			proxima(-1)
		end },
		{ "Tocar", pausar },
		{ "Próxima", function()
			pulos = 0
			proxima(1)
		end },
	})
	table.insert(atualizadores, function()
		controles[2].Text = querTocar and "Pausar" or "Tocar"
		if som then
			som.Volume = cfg.musicaVolume / 100
		end
	end)
	adicionarSlider(abaExtra, "Volume da música", "musicaVolume", 0, 200, 5, "%")

	local caixa = criar("TextBox", {
		Name = "Pesquisa", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = COR_ITEM, BorderSizePixel = 0, Font = Enum.Font.Gotham,
		PlaceholderText = "Nome da música ou ID", Text = "", TextColor3 = COR_TEXTO, TextSize = 13, ClearTextOnFocus = false,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, novaLinha(abaExtra, 30))
	arredondar(caixa, UDim.new(0, 6))
	caixa.FocusLost:Connect(function(enter)
		if enter then
			pesquisar(caixa.Text)
		end
	end)
	adicionarBotao(abaExtra, "Pesquisar", function()
		pesquisar(caixa.Text)
	end)

	local trocar = adicionarBotao(abaExtra, "", function()
		cfg.musicaVer, pagina = cfg.musicaVer % (temPasta and 4 or 3) + 1, 1
		lerPasta()
		montar()
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		trocar.Text = "Lista: " .. (LISTAS[cfg.musicaVer] or LISTAS[1]) .. " (" .. #lista() .. ")"
	end)
	local vazia = texto(novaLinha(abaExtra, 48), "", { TextColor3 = COR_TEXTO_FRACO, TextSize = 12, TextWrapped = true })
	table.insert(atualizadores, function()
		vazia.Text = cfg.musicaVer == 1 and "Carregando as músicas..."
			or cfg.musicaVer == 2 and "Escreva o nome e toque em Pesquisar. O que achar também entra em todas."
			or cfg.musicaVer == 3 and "Nenhuma guardada. Toque no + de uma música da pesquisa."
			or "Ponha arquivos .mp3 ou .ogg na pasta " .. PASTA .. ", dentro da Workspace do Delta, e abra esta lista de novo."
	end)
	soCom(function()
		return #lista() == 0
	end, abaExtra, vazia.Parent)

	for i = 1, LINHAS do
		local function qual()
			return (pagina - 1) * LINHAS + i
		end
		local linha = novaLinha(abaExtra, 30)
		local nome = criar("TextButton", {
			Name = "Musica", Size = UDim2.new(1, -36, 1, 0), BackgroundColor3 = COR_ITEM, BorderSizePixel = 0, Font = Enum.Font.Gotham, Text = "",
			TextColor3 = COR_TEXTO, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		}, linha)
		arredondar(nome, UDim.new(0, 6))
		local guardar = criar("TextButton", {
			Name = "Guardar", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 32, 1, 0),
			BackgroundColor3 = COR_ITEM, BorderSizePixel = 0, Font = Enum.Font.GothamBold, Text = "+", TextColor3 = COR_TEXTO, TextSize = 16,
		}, linha)
		arredondar(guardar, UDim.new(0, 6))
		local function guardada(musica)
			for posicao, outra in ipairs(cfg.musicas) do
				if mesma(outra, musica) then
					return posicao
				end
			end
			return nil
		end
		nome.Activated:Connect(function()
			if lista()[qual()] then
				tocarDaLista(qual())
			end
		end)
		guardar.Activated:Connect(function()
			local musica = lista()[qual()]
			if not musica then
				return
			end
			local posicao = guardada(musica)
			if posicao then
				table.remove(cfg.musicas, posicao)
			elseif #cfg.musicas < 100 then
				table.insert(cfg.musicas, { id = musica.id, arquivo = musica.arquivo, nome = musica.nome })
			end
			pagina = math.max(1, math.min(pagina, math.ceil(#lista() / LINHAS)))
			salvarEm = os.clock() + 1
			redesenhar()
		end)
		table.insert(atualizadores, function()
			local musica = lista()[qual()]
			if musica then
				nome.Text = "  " .. (naoTocam[chave(musica)] and "(não toca) " or "") .. musica.nome
				nome.BackgroundColor3 = mesma(musica, atual) and COR_ATIVO or COR_ITEM
				guardar.Text = guardada(musica) and "-" or "+"
			end
		end)
		soCom(function()
			return lista()[qual()] ~= nil
		end, abaExtra, linha)
	end
	local function paginas()
		return math.max(1, math.ceil(#lista() / LINHAS))
	end
	local virar = fileira({
		{ "Voltar", function()
			pagina = (pagina - 2) % paginas() + 1
			redesenhar()
		end },
		{ "", function()
			pagina = pagina % paginas() + 1
			redesenhar()
		end },
	})
	table.insert(atualizadores, function()
		pagina = math.min(pagina, paginas())
		virar[2].Text = "Mais (" .. pagina .. " de " .. paginas() .. ")"
	end)
	soCom(function()
		return #lista() > LINHAS
	end, abaExtra, virar[1].Parent)
	local FINS = { "toca a próxima", "repete a mesma", "aleatória" }
	local fim = adicionarBotao(abaExtra, "", function()
		cfg.musicaFim, preparada = cfg.musicaFim % #FINS + 1, nil
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		fim.Text = "Quando acabar: " .. (FINS[cfg.musicaFim] or FINS[1])
	end)

	---------- Acompanhar
	local proximo, antes, aberta = 0, 0, false
	table.insert(conexoes, RunService.Heartbeat:Connect(function()
		local agora = os.clock()
		if agora < proximo then
			return
		end
		proximo = agora + 0.5
		-- Lista de todas: enche sozinha com a categoria aberta ou tocando, e busca mais quando você chega perto do fim
		local estava = aberta
		aberta = corpo.Visible and abaExtra.lista.Visible and not secao.fechada
		if aberta and not estava and #todas > 0 then
			lerPasta() -- você pode ter posto arquivo novo
			montar()
			redesenhar()
		end
		local seguindoTodas = querTocar and fila == todas
		if aberta or comecar or seguindoTodas then
			if aberta and cfg.musicaVer == 1 and pagina * LINHAS > meta - 40 or seguindoTodas and lugar > meta - 20 then
				meta = math.min(MAXIMO, meta + 60)
			end
			if #todas < meta and not buscando and not acabaram and agora >= buscaEm then
				buscarMais()
			end
		end
		if guardarEm and agora >= guardarEm and not buscando then
			guardarCatalogo()
		end
		local frase = atual and (querTocar and "Tocando: " or "Pausada: ") .. atual.nome or "Nada tocando"
		if som and carregando then
			if som.IsLoaded and som.TimeLength > 0 then
				carregando, pulos, antes = nil, 0, som.TimePosition
				if recusada then -- o teste disse que não, mas tocou: não dá para confiar nele aqui
					testeVale = false
					for qual in pairs(peloTeste) do
						naoTocam[qual] = nil
					end
				end
				naoTocam[chave(atual)] = nil
				montar()
				redesenhar()
				preparar()
			elseif not querTocar then
				carregando = agora
			elseif agora - carregando > (recusada and 1.5 or 8) then
				-- o dono do áudio não liberou para este jogo, ou o arquivo está com defeito
				local nome = atual.nome
				marcar(atual)
				calar()
				pulos = pulos + 1
				if pulos < 12 and #fila > 0 and (fila == todas or pulos < #fila) then
					avisar("Não toca neste jogo: " .. nome .. ". Tentando a próxima.")
					proxima(1)
				else
					querTocar = false
					avisar("Não toca neste jogo: " .. nome .. ". Tente outra.", 10)
					lembrar()
				end
				redesenhar()
				return
			else
				frase = "Carregando: " .. atual.nome
			end
		elseif som then
			frase = frase .. "\n" .. tempo(som.TimePosition) .. " de " .. tempo(som.TimeLength)
			if querTocar and math.abs(som.TimePosition - antes) < 0.01 then
				parada = parada or agora
				if agora - parada > 2 then
					-- aqui o jogo não deixa ou parou o som: muda de lugar e continua de onde estava
					parada = agora + 5
					local segundo = som.TimePosition
					som.Parent = som.Parent == gui and SoundService or gui
					som:Play()
					som.TimePosition = segundo
				end
			else
				parada = nil
			end
			antes = som.TimePosition
			if querTocar and antes > 0 then
				cfg.musicaAgora.segundo, cfg.musicaAgora.em = math.floor(antes), os.time()
			end
		end
		status.Text = agora < recadoAte and recado or frase
	end))
	table.insert(conexoes, { Disconnect = function()
		if cfg.fechado then
			cfg.musicaAgora = {} -- fechou no X: não volta tocando
		end
		salvarEm = salvarEm or os.clock()
		if guardarEm then
			guardarCatalogo()
		end
		calar()
	end })
	pcall(function()
		table.insert(conexoes, jogador.OnTeleport:Connect(salvarAgora)) -- troca de servidor: continua do mesmo ponto
	end)

	lerCatalogo()
	lerPasta()
	montar()
	-- Estava tocando antes de trocar de servidor ou atualizar? Continua.
	local ultima = cfg.musicaAgora
	if type(ultima.nome) == "string" and type(ultima.em) == "number" and os.time() - ultima.em < 15 * 60
		and (ultima.id or ultima.arquivo and temPasta) then
		local de = (ultima.ver == 3 or ultima.ver == 4) and lista(ultima.ver) or todas
		fila = de == todas and todas or table.clone(de)
		for posicao, musica in ipairs(fila) do
			lugar = mesma(musica, ultima) and posicao or lugar
		end
		local musica = fila[lugar] or { id = ultima.id, arquivo = ultima.arquivo, nome = ultima.nome }
		task.defer(function()
			if gui.Parent and not atual then
				tocar(musica, tonumber(ultima.segundo))
			end
		end)
	end
end)()

-- Girar: olha uma volta inteira (360) ou vira para o outro lado (180). Tela virada: tudo de cabeça para baixo, com os
-- HUDs e o toque, pela orientação da tela do próprio Roblox. Cada jogo tem o seu liga e desliga.
giroTela = { girando = nil }
adicionarSecao(abaExtra, "360 E TELA VIRADA")
do
	local jogo = tostring(game.GameId)
	function giroTela.ligado()
		return cfg.girosTela[jogo] ~= nil
	end
	function giroTela.graus()
		return cfg.girosTela[jogo] == 180 and 180 or 360
	end

	-- O 180 está usando o analógico ou o toque do script para virar o jogo
	function giroTela.virandoOJogo()
		return giroTela.girando ~= nil and giroTela.girando.quer ~= nil
	end

	---------- Tela virada
	local OPOSTA = { LandscapeLeft = "LandscapeRight", LandscapeRight = "LandscapeLeft" }
	-- Como o jogo queria a tela antes de virar. Fica fora do script, para a versão nova saber depois de atualizar.
	local ambiente = type(getgenv) == "function" and getgenv() or _G
	local eu, mudando, teimou, fechou = {}, false, 0, false
	local function orientar(valor)
		mudando = true
		local certo = pcall(function()
			playerGui.ScreenOrientation = valor
		end)
		mudando = false
		return certo
	end
	local function conferirVirada()
		if fechou then
			return
		end
		local quer, antes = cfg.telasViradas[jogo], ambiente.CirculoHUD_orientacao
		if quer ~= nil and not OPOSTA[quer] then
			quer = OPOSTA[playerGui.CurrentScreenOrientation.Name] or "LandscapeRight" -- o contrário de como está agora
			cfg.telasViradas[jogo] = quer
			salvarEm = os.clock() + 1
		end
		if quer then
			if not antes or antes.tela ~= playerGui then
				antes = { valor = playerGui.ScreenOrientation, tela = playerGui }
				ambiente.CirculoHUD_orientacao = antes
			end
			antes.dono = eu
			if playerGui.ScreenOrientation.Name ~= quer then
				orientar(Enum.ScreenOrientation[quer])
			end
		elseif antes then
			ambiente.CirculoHUD_orientacao = nil
			orientar(antes.valor)
		end
	end
	-- o jogo mudou a orientação dele: guarda a nova e vira de novo, sem brigar para sempre
	table.insert(conexoes, playerGui:GetPropertyChangedSignal("ScreenOrientation"):Connect(function()
		local antes = ambiente.CirculoHUD_orientacao
		if not mudando and antes and antes.dono == eu and cfg.telasViradas[jogo] and teimou < 8 then
			teimou = teimou + 1
			antes.valor = playerGui.ScreenOrientation
			task.delay(0.3, conferirVirada)
		end
	end))
	table.insert(conexoes, { Disconnect = function()
		fechou = true
		-- se for atualização, a versão nova assume antes disso e a tela não pisca
		task.delay(1.5, function()
			local antes = ambiente.CirculoHUD_orientacao
			if antes and antes.dono == eu then
				ambiente.CirculoHUD_orientacao = nil
				orientar(antes.valor)
			end
		end)
	end })

	local virar = adicionarBotao(abaExtra, "", function()
		cfg.telasViradas[jogo] = cfg.telasViradas[jogo] == nil and "virar" or nil
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		conferirVirada()
		virar.Text = "Tela inteira virada aqui: " .. (cfg.telasViradas[jogo] and "ON" or "OFF")
	end)
	soCom(function()
		return cfg.telasViradas[jogo] ~= nil
	end, abaExtra, adicionarBotao(abaExtra, "Não virou? Tentar o outro lado", function()
		cfg.telasViradas[jogo] = OPOSTA[cfg.telasViradas[jogo]]
		redesenhar()
		aplicar()
	end).Parent)

	---------- Girar: cada toque passa para o próximo
	local ligar = adicionarBotao(abaExtra, "", function()
		if not giroTela.ligado() then
			cfg.girosTela[jogo] = true
		else
			cfg.girosTela[jogo] = giroTela.graus() == 360 and 180 or nil
		end
		redesenhar()
		aplicar()
	end)
	table.insert(atualizadores, function()
		ligar.Text = "Girar aqui: " .. (not giroTela.ligado() and "OFF" or giroTela.graus() == 360 and "360, volta inteira" or "180, para o outro lado")
	end)

	local SETAS = { DPadUp = "seta ↑", DPadDown = "seta ↓", DPadLeft = "seta ←", DPadRight = "seta →" }
	local esperando = nil -- hora em que você tocou para escolher o botão
	local tecla
	local function mostrarTecla()
		local nome = cfg.giroTelaTecla
		tecla.Text = esperando and "Aperte o botão no controle..."
			or "Botão do controle: " .. (nome == "" and "nenhum" or SETAS[nome] or (nome:gsub("^Button", "")))
	end
	tecla = adicionarBotao(abaExtra, "", function()
		if esperando then
			esperando, cfg.giroTelaTecla = nil, "" -- tocou de novo sem escolher: fica sem botão
			salvarEm = os.clock() + 1
		else
			local agora = os.clock()
			esperando = agora
			task.delay(8, function()
				if esperando == agora and gui.Parent then
					esperando = nil
					mostrarTecla()
				end
			end)
		end
		mostrarTecla()
	end)
	table.insert(atualizadores, mostrarTecla)
	soCom(giroTela.ligado, abaExtra, tecla.Parent)
	soCom(giroTela.ligado, abaExtra, adicionarSlider(abaExtra, "Tempo do giro", "giroTelaTempo", 0.2, 2, 0.1, " s", {
		mostrar = function()
			return string.format("%.1f s", cfg.giroTelaTempo)
		end,
	}))

	local botao = criar("TextButton", {
		Name = "Giro360",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(52, 52),
		BackgroundColor3 = COR_FUNDO,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "360",
		TextColor3 = COR_TEXTO,
		TextSize = 16,
		Visible = false,
	}, gui)
	arredondar(botao, UDim.new(1, 0))
	table.insert(atualizadores, function()
		botao.Visible = giroTela.ligado()
		botao.Text = tostring(giroTela.graus())
		botao.Position = UDim2.fromScale(cfg.giroTelaX / 100, cfg.giroTelaY / 100)
	end)

	function giroTela.girar()
		if giroTela.ligado() and not giroTela.girando then
			giroTela.girando = { feito = 0, total = math.rad(giroTela.graus()) }
		end
	end

	-- arrastou: muda de lugar; só tocou: gira
	aoArrastar(botao, function(inicio)
		local x, y, mudou = cfg.giroTelaX, cfg.giroTelaY, false
		return function(posicao)
			local anda, tela = posicao - inicio, gui.AbsoluteSize
			mudou = mudou or anda.Magnitude > 12
			if mudou then
				cfg.giroTelaX = math.max(4, math.min(96, x + anda.X / tela.X * 100))
				cfg.giroTelaY = math.max(8, math.min(92, y + anda.Y / tela.Y * 100))
				botao.Position = UDim2.fromScale(cfg.giroTelaX / 100, cfg.giroTelaY / 100)
			end
		end, function()
			if mudou then
				salvarEm = os.clock() + 1
			else
				giroTela.girar()
			end
		end
	end)
	table.insert(conexoes, UserInputService.InputBegan:Connect(function(input)
		if not input.UserInputType.Name:find("^Gamepad") then
			return
		end
		local nome = input.KeyCode.Name
		if nome == "Unknown" or nome:find("^Thumbstick") then
			return
		elseif esperando then
			esperando, cfg.giroTelaTecla = nil, nome
			salvarEm = os.clock() + 1
			mostrarTecla()
		elseif nome == cfg.giroTelaTecla then
			giroTela.girar()
		end
	end))

	local VOLTA = 2 * math.pi
	local function diferenca(a, b)
		return math.abs((a - b + math.pi) % VOLTA - math.pi)
	end
	-- Gira uma direção para o lado, sem mexer na altura
	local function rodar(v, angulo)
		local c, s = math.cos(angulo), math.sin(angulo)
		return Vector3.new(v.X * c + v.Z * s, v.Y, v.Z * c - v.X * s)
	end
	-- Jogo que põe a câmera no lugar a cada quadro: para ficar virado para o outro lado, quem tem de virar é o jogo, do
	-- mesmo jeito que a arma acompanha a trava. Enquanto isso a tela já mostra o giro.
	local function virarOJogo(volta, camera, olha, dt)
		volta.quer = volta.quer or rodar(olha, math.pi)
		local fora = miraDoJogo.girarJogo(camera, olha, volta.quer, dt, 30)
		volta.perto = fora < 2.5 and (volta.perto or 0) + 1 or 0
		return volta.perto >= 3
	end
	-- Chamada no fim do quadro, com a câmera do jogo pronta
	function giroTela.aplicar(camera, dt)
		local volta = giroTela.girando
		if not volta then
			return
		end
		local quadro, meia = camera.CFrame, volta.total < VOLTA - 0.1
		local olha = quadro.LookVector
		local lado = math.atan2(-olha.X, -olha.Z)
		volta.comecou, volta.inicio = volta.comecou or os.clock(), volta.inicio or lado
		if volta.lado and volta.guarda == nil then
			-- o jogo continua de onde o script deixou a câmera, ou põe ela de volta no lugar a cada quadro?
			volta.guarda = diferenca(lado, volta.lado) < diferenca(lado, volta.lado - volta.feito)
		end
		local passo = math.min(volta.total - volta.feito, VOLTA * math.min(dt, 0.1) / cfg.giroTelaTempo)
		volta.feito = volta.feito + passo
		local acabou = volta.feito > volta.total - 0.001
		local angulo = volta.guarda and passo or volta.feito
		if meia and volta.guarda == false then
			local virou = virarOJogo(volta, camera, olha, dt)
			angulo = volta.inicio + volta.feito - lado -- a tela mostra o giro, não importa quanto o jogo já virou
			acabou = acabou and virou or os.clock() - volta.comecou > cfg.giroTelaTempo + 2
		end
		local lugar, foco = quadro.Position, camera.Focus.Position
		local longe = (lugar - foco).Magnitude
		if camera.CameraType ~= Enum.CameraType.Scriptable and longe > 1 and longe < 60 then
			lugar = foco + rodar(lugar - foco, angulo) -- 3ª pessoa: dá a volta em você
		end
		camera.CFrame = CFrame.lookAt(lugar, lugar + rodar(olha, angulo))
		volta.lado = lado + angulo
		if acabou then
			giroTela.girando = nil
			if volta.quer then
				miraDoJogo.soltarGiro()
			end
		end
	end
end

adicionarSecao(abaExtra, "PULO", true)
adicionarOpcao(abaExtra, "Pular também sentado ou montado (pode te derrubar)", "pularSentado", 40)

vidaHud = { minimizado = false } -- preenchido na seção VIDA
adicionarSecao(abaExtra, "MINHA VIDA", true)
adicionarOpcao(abaExtra, "Mostrar minha vida com o menu minimizado", "vidaMinimizado", 40)
adicionarBotao(abaExtra, "Vida errada? Trocar a fonte", function()
	vidaHud.trocarFonte()
end)
vidaHud.status = texto(novaLinha(abaExtra, 48), "", {
	TextColor3 = COR_TEXTO_FRACO,
	TextSize = 12,
})

bolinhaDelta = {} -- preenchido na seção ÍCONE DO DELTA
adicionarSecao(abaExtra, "ÍCONE DO DELTA", true)
adicionarOpcao(abaExtra, "Esconder o ícone do Delta", "esconderDelta")
adicionarOpcao(abaExtra, "Tirar também o toque no lugar dele", "deltaSumir")
adicionarBotao(abaExtra, "Escondeu outra coisa? Tentar outra", function()
	bolinhaDelta.tentarOutra()
end)
bolinhaDelta.status = texto(novaLinha(abaExtra, 36), "", {
	TextColor3 = COR_TEXTO_FRACO,
	TextSize = 12,
})

-- Verdadeiro se qualquer parte do corpo encostar no círculo
function corpoNoCirculo(camera, raiz, centroX, centroY, raio)
	local cima = camera:WorldToViewportPoint(raiz.Position + Vector3.new(0, 2.5, 0))
	local baixo = camera:WorldToViewportPoint(raiz.Position - Vector3.new(0, 3, 0))
	if cima.Z <= 0 or baixo.Z <= 0 then
		return false -- atrás da câmera
	end
	local metade = math.abs(baixo.Y - cima.Y) * 0.2 -- meia largura aproximada do corpo
	local esquerda, direita = math.min(cima.X, baixo.X) - metade, math.max(cima.X, baixo.X) + metade
	local topoY, baseY = math.min(cima.Y, baixo.Y), math.max(cima.Y, baixo.Y)

	-- distância do centro do círculo até o ponto mais próximo do corpo
	local dx = centroX - math.max(esquerda, math.min(direita, centroX))
	local dy = centroY - math.max(topoY, math.min(baseY, centroY))
	return dx * dx + dy * dy <= raio * raio
end

-- O alvo do pulo e do "Olhar para o player": quem entra no círculo vira o alvo e continua sendo
-- depois de sair, até outro entrar, morrer ou sair do jogo. Travado em alguém, o alvo é o travado.
alvos = {
	player = nil,
	travado = nil, -- a parte da câmera coloca aqui a função que devolve { nome, raiz } da trava
	travar = nil, -- idem: trava a câmera no player do círculo
	morreu = nil, -- idem: diz se o player está morto, mesmo com a vida do Roblox cheia
	euMorri = nil, -- idem: diz se você está morto, e o texto para o status
	zerou = nil, -- idem: a vida dele chegou a zero em algum lugar? Só usar com cfg.soltarZero
	recado = nil, -- { texto, ate }: por que soltou, para o status
	trocados = {}, -- [player] = { personagem, raiz, ... }: corpo que o jogo usa no lugar do normal
	semDono = {}, -- [modelo] = idem, quando dá para ver que é gente, mas não de quem
	inimigo = nil, -- a seção ALIADOS E INIMIGOS coloca aqui: recusa aliado no noCirculo
}

function alvos.partes(player)
	local personagem = player and player.Parent and player.Character
	local humanoide = personagem and personagem:FindFirstChildOfClass("Humanoid")
	local raiz = personagem and (personagem:FindFirstChild("HumanoidRootPart") or personagem.PrimaryPart)
	if humanoide and humanoide.Health > 0 and raiz and raiz:IsDescendantOf(workspace)
		and not alvos.morreu(player, personagem, humanoide, raiz) then
		return humanoide, raiz
	end
	return nil, nil
end

-- Player do círculo mais perto do centro. "serve" (opcional) recusa quem não vale: função(player, raiz)
function alvos.noCirculo(serve)
	local camera = workspace.CurrentCamera
	if not camera then
		return nil
	end
	local centroX, centroY = miraDoJogo.centro(camera)
	local melhor, menor = nil, math.huge
	for _, outro in ipairs(Players:GetPlayers()) do
		if outro ~= jogador then
			local _, raiz = alvos.partes(outro)
			if raiz and corpoNoCirculo(camera, raiz, centroX, centroY, cfg.tamanho / 2)
				and not alvos.trocado(outro) and not alvos.guardado(outro) -- ali só tem o corpo escondido dele
				and (not serve or serve(outro, raiz)) then
				local ponto = camera:WorldToViewportPoint(raiz.Position)
				local longe = (ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2
				if longe < menor then
					melhor, menor = outro, longe
				end
			end
		end
	end
	return melhor
end

-- Nome e raiz do alvo de agora, ou nil
function alvos.atual(entrou)
	alvos.player = entrou or alvos.player
	local travado = alvos.travado()
	if travado then
		return travado.nome, travado.raiz
	end
	local _, raiz = alvos.partes(alvos.player)
	if not raiz then
		alvos.player = nil
		return nil, nil
	end
	return alvos.player.DisplayName, raiz
end

local function puloBloqueado(humanoide)
	local forca = humanoide.UseJumpPower and humanoide.JumpPower or humanoide.JumpHeight
	return forca <= 0 or not humanoide:GetStateEnabled(Enum.HumanoidStateType.Jumping)
end

local proximoPulo = 0

-- Tenta pular e devolve o texto de status
function atualizarPulo()
	if not cfg.pularNoCirculo and not cfg.pularPerto then
		return "desligado"
	end
	local personagem = jogador.Character
	local humanoide = personagem and personagem:FindFirstChildOfClass("Humanoid")
	if not humanoide or humanoide.Health <= 0 then
		return "esperando seu personagem"
	end

	local entrou = alvos.noCirculo(alvos.inimigo)
	local motivo = cfg.pularNoCirculo and entrou and "player no círculo" or nil
	if cfg.pularPerto and not motivo then
		local minhaRaiz = personagem:FindFirstChild("HumanoidRootPart") or personagem.PrimaryPart
		local nome, raiz = alvos.atual(entrou)
		if not raiz or not minhaRaiz then
			return "sem alvo, coloque alguém no círculo"
		end
		local distancia = (raiz.Position - minhaRaiz.Position).Magnitude
		motivo = string.format("%s a %d studs", nome, math.floor(distancia + 0.5))
		if distancia > cfg.puloDistancia then
			return motivo
		end
	elseif not motivo then
		return "nenhum player no círculo"
	end
	if humanoide.Sit and not cfg.pularSentado then
		return motivo .. ", mas você está sentado"
	end
	if puloBloqueado(humanoide) then
		return motivo .. ", mas o jogo bloqueou o pulo"
	end

	humanoide.Jump = true
	-- Reforço para jogos em que só o Jump não basta
	local noChao = humanoide.FloorMaterial ~= Enum.Material.Air
	if noChao and not humanoide.Sit and os.clock() >= proximoPulo then
		proximoPulo = os.clock() + 0.25
		humanoide:ChangeState(Enum.HumanoidStateType.Jumping)
	end
	return motivo .. ", pulando"
end

end -- ABA EXTRA

---------------------------------------------------------------- ABA MIRA: LISTAS DE NPC

---------- Lista negra: NPCs que a trava não pega (o ESP continua mostrando)

local listaNegra = {
	secao = adicionarSecao(abaMira, "LISTA NEGRA DE NPCS", true),
	ultimo = nil, -- { modelo, nome, em }: último NPC travado
	aoIgnorar = nil, -- a parte da câmera coloca aqui como soltar a trava
}
do
	local TEMPO_DO_BOTAO = 4 -- segundos que o botão continua na tela depois de soltar
	local jogo = tostring(game.GameId) -- cada jogo tem a sua lista
	local bloqueados = {} -- [nome sem números] = true
	local soEstes = {} -- { modelo, nome }: ignorados um por um, não ficam salvos
	local linhas = {}

	-- "Zombie 1" e "Zombie 2" contam como o mesmo nome
	local function chaveDe(nome)
		local letras = nome:lower():gsub("[%d%s%p]", "")
		return letras ~= "" and letras or nome
	end

	local function nomesSalvos()
		local nomes = cfg.listaNegra[jogo]
		return type(nomes) == "table" and nomes or {}
	end

	local function guardar(nomes)
		cfg.listaNegra[jogo] = #nomes > 0 and nomes or nil
		salvarEm = os.clock() + 1
	end

	function listaNegra.ignorado(alvo)
		if alvo.nomeDaChave ~= alvo.nome then
			alvo.nomeDaChave, alvo.chaveNegra = alvo.nome, chaveDe(alvo.nome)
		end
		if bloqueados[alvo.chaveNegra] then
			return true
		end
		for _, item in ipairs(soEstes) do
			if item.modelo == alvo.personagem then
				return true
			end
		end
		return false
	end

	local desenhar

	local function novaLinhaDaLista(conteudo, acao)
		local botao = adicionarBotao(listaNegra.secao, conteudo, acao)
		botao.TextTruncate = Enum.TextTruncate.AtEnd
		table.insert(linhas, botao.Parent)
	end

	desenhar = function()
		for _, linhaAntiga in ipairs(linhas) do
			linhaAntiga:Destroy()
		end
		linhas, bloqueados = {}, {}

		local nomes = nomesSalvos()
		for i, nome in ipairs(nomes) do
			bloqueados[chaveDe(nome)] = true
			novaLinhaDaLista("✕  " .. nome, function()
				table.remove(nomes, i)
				guardar(nomes)
				desenhar()
			end)
		end
		for i, item in ipairs(soEstes) do
			novaLinhaDaLista("✕  " .. item.nome .. " (só este)", function()
				table.remove(soEstes, i)
				desenhar()
			end)
		end
		if #nomes + #soEstes > 1 then
			novaLinhaDaLista("Limpar a lista toda", function()
				soEstes = {}
				guardar({})
				desenhar()
			end)
		end
	end

	listaNegra.chaveDe = chaveDe

	-- Manda o NPC travado (ou o que acabou de soltar) para a lista
	local function ignorarAtual()
		local alvo = listaNegra.ultimo
		if not alvo or os.clock() - alvo.em > TEMPO_DO_BOTAO then
			return false
		end
		listaNegra.ultimo = nil
		if cfg.negraPorNome then
			if not bloqueados[chaveDe(alvo.nome)] then
				local nomes = nomesSalvos()
				table.insert(nomes, alvo.nome)
				guardar(nomes)
			end
		else
			table.insert(soEstes, { modelo = alvo.modelo, nome = alvo.nome })
		end
		desenhar()
		if listaNegra.aoIgnorar then
			listaNegra.aoIgnorar()
		end
		listaNegra.atualizarBotao()
		return true
	end

	-- Botão ao lado do menu: aparece só quando tem um NPC travado, mesmo com o menu minimizado
	local LARGURA_BOTAO = 170
	local botaoFora = criar("TextButton", {
		Name = "IgnorarNpc",
		Size = UDim2.fromOffset(LARGURA_BOTAO, ALTURA_TOPO),
		BackgroundColor3 = Color3.fromRGB(200, 55, 55),
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "",
		TextColor3 = COR_TEXTO,
		TextSize = 13,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Visible = false,
	}, painel)
	arredondar(botaoFora, UDim.new(0, 8))
	botaoFora.Activated:Connect(ignorarAtual)

	function listaNegra.atualizarBotao()
		local alvo = listaNegra.ultimo
		local mostrar = alvo ~= nil and os.clock() - alvo.em <= TEMPO_DO_BOTAO
		if mostrar then
			botaoFora.Text = "🚫 Ignorar " .. alvo.nome
			-- do lado direito do menu; se não couber na tela, do esquerdo
			local direita = painel.AbsolutePosition.X + painel.AbsoluteSize.X + 8 + LARGURA_BOTAO
			local cabe = direita <= gui.AbsoluteSize.X
			botaoFora.Position = cabe and UDim2.new(1, 8, 0, 0) or UDim2.new(0, -8 - LARGURA_BOTAO, 0, 0)
		end
		if botaoFora.Visible ~= mostrar then
			botaoFora.Visible = mostrar
		end
	end

	local botaoDaAba
	botaoDaAba = adicionarBotao(abaMira, "Ignorar o NPC travado agora", function()
		if not ignorarAtual() then
			botaoDaAba.Text = "Nenhum NPC travado"
			task.delay(2, function()
				if gui.Parent then
					botaoDaAba.Text = "Ignorar o NPC travado agora"
				end
			end)
		end
	end)
	adicionarOpcao(abaMira, "Ignorar todos com o mesmo nome", "negraPorNome", 40)
	texto(novaLinha(abaMira, 32), "Toque em um nome da lista para tirar ele dela.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})
	desenhar()
end

---------- Lista branca: NPCs que o script não reconheceu e você marcou na mão

local listaBranca = {
	secao = adicionarSecao(abaMira, "NPC QUE NÃO TRAVA", true),
	marcar = nil, -- a parte da câmera coloca aqui como descobrir o que está na mira
	aoTirar = nil,
}
do
	local jogo = tostring(game.GameId)
	local nomes = cfg.listaBranca[jogo]
	nomes = type(nomes) == "table" and nomes or {}
	local chaves, linhas = {}, {}

	function listaBranca.tem(nome)
		return next(chaves) ~= nil and chaves[listaNegra.chaveDe(nome)] == true
	end

	local desenhar
	local function guardar()
		cfg.listaBranca[jogo] = #nomes > 0 and nomes or nil
		salvarEm = os.clock() + 1
		desenhar()
	end

	desenhar = function()
		for _, linhaAntiga in ipairs(linhas) do
			linhaAntiga:Destroy()
		end
		linhas, chaves = {}, {}
		for i, nome in ipairs(nomes) do
			chaves[listaNegra.chaveDe(nome)] = true
			local botao = adicionarBotao(listaBranca.secao, "✕  " .. nome, function()
				table.remove(nomes, i)
				guardar()
				listaBranca.aoTirar()
			end)
			botao.TextTruncate = Enum.TextTruncate.AtEnd
			table.insert(linhas, botao.Parent)
		end
	end

	function listaBranca.adicionar(nome)
		if not listaBranca.tem(nome) then
			table.insert(nomes, nome)
			guardar()
		end
	end

	adicionarBotao(abaMira, "Marcar como NPC o que está no círculo", function()
		listaBranca.status.Text = listaBranca.marcar()
	end)
	adicionarBotao(abaMira, "Copiar diagnóstico do alvo", function()
		local certo, resposta = pcall(listaBranca.diagnosticar)
		listaBranca.status.Text = certo and resposta or "O diagnóstico deu erro: " .. tostring(resposta)
	end)
	listaBranca.status = texto(novaLinha(abaMira, 64), "Coloque o NPC no centro do círculo e toque no botão. Vale para todos com o mesmo nome.", {
		TextColor3 = COR_TEXTO_FRACO,
		TextSize = 12,
	})
	desenhar()
end

---------------------------------------------------------------- ABA ESP

-- Só estes nomes são usados fora desta seção. O resto fica preso no "do", porque o Luau aceita no
-- máximo 200 variáveis locais ao mesmo tempo; passando disso, o script inteiro não abre.
local pastaEsp, marcadores, guiEsp, telaSkin, sincronizarSkin, filtroRaio, apagarMarcador, acharRaiz,
	soLetras, acharMira, pontoDaMira, desenharTextos, CollectionService, vidaDoNpc, morte, modeloAcima,
	reconhecerNpc, candidatos, npcs, donoDoCorpo, avaliarCandidatos, corpoDePlayer, vivosEm, npcsVivos,
	npcNoCirculo, atualizarEsp
do

local abaEsp = criarAba("ESP", 3)

adicionarSecao(abaEsp, "GERAL")
adicionarOpcao(abaEsp, "Ativar ESP", "espAtivo")
adicionarOpcao(abaEsp, "Mostrar NPCs também", "espNpc")
adicionarOpcao(abaEsp, "Aliado verde, inimigo vermelho", "espCorLado", 40)
adicionarOpcao(abaEsp, "Ignorar meu time", "espIgnorarTime")
adicionarSlider(abaEsp, "Distância máxima", "espAlcance", 50, 5000, 50, "m")

do
	adicionarSecao(abaEsp, "NÃO MARCOU ALGUÉM?", true)
	local dica = "Ponha o player no círculo e toque no botão. Ele aprende esse tipo de corpo e copia um diagnóstico para mandar no chat do Claude."
	local resposta = nil
	adicionarBotao(abaEsp, "Ensinar o corpo que está no círculo", function()
		if resposta ~= "Olhando o que se mexe por 1 segundo..." then
			resposta = "Olhando o que se mexe por 1 segundo..."
			alvos.textoDosCorpos()
			local certo, frase = pcall(alvos.ensinarCorpo)
			resposta = certo and frase or "Deu erro: " .. tostring(frase)
			alvos.textoDosCorpos()
		end
	end)
	adicionarBotao(abaEsp, "Esquecer o que ensinei neste jogo", function()
		cfg.corpos[tostring(game.GameId)] = nil
		salvarEm = os.clock() + 1
		alvos.esquecerCorpos()
		resposta = "Esqueci. Voltou ao jeito automático."
		alvos.textoDosCorpos()
	end)
	local linhaDosCorpos = texto(novaLinha(abaEsp, 96), dica, { TextColor3 = COR_TEXTO_FRACO, TextSize = 12 })
	function alvos.textoDosCorpos()
		local ligados, soltos = 0, 0
		for player in pairs(alvos.trocados) do
			ligados = ligados + (alvos.trocado(player) and 1 or 0)
		end
		for _, dados in pairs(alvos.semDono) do
			soltos = soltos + (os.clock() - dados.em < 1 and 1 or 0)
		end
		linhaDosCorpos.Text = (resposta or dica) .. (ligados + soltos > 0
			and string.format("\nCorpos separados agora: %d com nome, %d sem nome.", ligados, soltos) or "")
	end
end

adicionarSecao(abaEsp, "O QUE MOSTRAR")
adicionarOpcao(abaEsp, "Contorno do corpo", "espCorpo")
adicionarOpcao(abaEsp, "Skin atrás da parede", "espSkin")
adicionarOpcao(abaEsp, "Nome", "espNome")
adicionarOpcao(abaEsp, "Vida", "espVida")
adicionarOpcao(abaEsp, "Distância", "espDistancia")
adicionarOpcao(abaEsp, "Linha até o player", "espLinha")

adicionarSecao(abaEsp, "CORES", true)
adicionarOpcao(abaEsp, "Usar a cor do time", "espCorDoTime")
adicionarSlider(abaEsp, "Preenchimento do corpo", "espFundo", 0, 100, 1, "%")
adicionarSlider(abaEsp, "Player: vermelho", "espR", 0, 255, 1)
adicionarSlider(abaEsp, "Player: verde", "espG", 0, 255, 1)
adicionarSlider(abaEsp, "Player: azul", "espB", 0, 255, 1)
adicionarSlider(abaEsp, "NPC: vermelho", "espNpcR", 0, 255, 1)
adicionarSlider(abaEsp, "NPC: verde", "espNpcG", 0, 255, 1)
adicionarSlider(abaEsp, "NPC: azul", "espNpcB", 0, 255, 1)

adicionarSecao(abaEsp, "AJUSTES FINOS", true)
adicionarOpcao(abaEsp, "Esconder nomes do Roblox", "espEsconderNome")
adicionarOpcao(abaEsp, "Reconhecer NPC realista ou diferente", "espNpcExtra", 40)
adicionarSlider(abaEsp, "Máximo de nomes", "espMaxNomes", 1, 50, 1)
adicionarSlider(abaEsp, "Máximo de NPCs", "espMaxNpcs", 1, 50, 1)
soCom("espSkin", abaEsp, adicionarSlider(abaEsp, "Máximo de skins", "espMaxSkins", 1, 15, 1))
soCom("espLinha", abaEsp, adicionarSlider(abaEsp, "Espessura da linha", "espFioEspessura", 1, 5, 1, " px"))
adicionarSlider(abaEsp, "Balanço", "espBalanco", 0, 200, 10, "%")
adicionarBotao(abaEsp, "Restaurar o ESP padrão", function()
	for chave, valor in pairs(PADRAO_ESP) do
		cfg[chave] = valor
	end
	atualizarTudo()
end)

-- Fica no workspace para não sumir quando você renasce (só existe no seu cliente)
pastaEsp = criar("Folder", { Name = "CirculoHUD_ESP" }, workspace)
marcadores = {} -- [player ou modelo do NPC] = { contorno, rotulo, corda, skin }

-- Tela do ESP: skins no fundo, linhas no meio e textos na frente (tudo atrás dos botões do jogo)
guiEsp = criar("ScreenGui", {
	Name = "CirculoHUD_TelaESP",
	ResetOnSpawn = false,
	ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = -100,
}, playerGui)
telaSkin = criar("ViewportFrame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 1,
	Visible = false,
}, guiEsp)
local camadaLinhas = criar("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 2,
}, guiEsp)
local camadaTextos = criar("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 3,
}, guiEsp)

local ATRIBUTO_PARTE = "CirculoHUD_Parte"
local REMOVER_DA_COPIA = { -- a cópia só precisa da aparência
	"LuaSourceContainer", "JointInstance", "WeldConstraint", "Constraint",
	"Sound", "LayerCollector", "Highlight", "AnimationController", "Animator",
}

-- Copia a aparência do personagem e liga cada parte da cópia à parte original
local function copiarSkin(personagem)
	local originais = {}
	for _, item in ipairs(personagem:GetDescendants()) do
		if item:IsA("BasePart") or item:IsA("Bone") then
			table.insert(originais, item)
			item:SetAttribute(ATRIBUTO_PARTE, #originais)
		end
	end

	local arquivavel = personagem.Archivable
	personagem.Archivable = true -- sem isso o Roblox não deixa copiar personagens
	local modelo = personagem:Clone()
	personagem.Archivable = arquivavel
	for _, parte in ipairs(originais) do
		parte:SetAttribute(ATRIBUTO_PARTE, nil)
	end
	if not modelo then
		return nil
	end

	local pares = {}
	for _, item in ipairs(modelo:GetDescendants()) do
		if item:IsA("BasePart") and item.Transparency >= 1
			and not item:FindFirstChildWhichIsA("Bone", true) and not item:FindFirstChildWhichIsA("BasePart", true) then
			item:Destroy() -- parte invisível só gastaria processamento
		elseif item:IsA("BasePart") then
			local numero = item:GetAttribute(ATRIBUTO_PARTE)
			if numero then
				item.Anchored = true
				table.insert(pares, { original = originais[numero], copia = item, osso = false })
			end
		elseif item:IsA("Bone") then
			local numero = item:GetAttribute(ATRIBUTO_PARTE)
			if numero then
				table.insert(pares, { original = originais[numero], copia = item, osso = true })
			end
		else
			for _, classe in ipairs(REMOVER_DA_COPIA) do
				if item:IsA(classe) then
					item:Destroy()
					break
				end
			end
		end
	end
	return {
		personagem = personagem,
		filhos = #personagem:GetChildren(),
		modelo = modelo,
		pares = pares,
		perdeuParte = false,
	}
end

-- Coloca a cópia na mesma pose do personagem
function sincronizarSkin(skin)
	for _, par in ipairs(skin.pares) do
		if par.original.Parent then
			if par.osso then
				par.copia.Transform = par.original.Transform -- pose da animação (corpo realista)
			else
				par.copia.CFrame = par.original.CFrame
			end
		else
			skin.perdeuParte = true
		end
	end
end

local function apagarSkin(marcador)
	if marcador.skin then
		marcador.skin.modelo:Destroy()
		marcador.skin = nil
	end
end

local function esconderSkin(marcador)
	if marcador.skin then
		marcador.skin.modelo.Parent = nil -- guarda para usar de novo
	end
end

-- Devolve true se a skin está na tela. sobra.copias limita quantas cópias novas por vez, para não dar tranco.
local function mostrarSkin(marcador, personagem, sobra)
	local skin = marcador.skin
	-- Refaz a cópia se ele renasceu, trocou de roupa ou pegou um item
	if skin and (skin.personagem ~= personagem or skin.perdeuParte
		or skin.filhos ~= #personagem:GetChildren()) then
		apagarSkin(marcador)
	end
	if not marcador.skin then
		if sobra.copias <= 0 then
			return false
		end
		sobra.copias = sobra.copias - 1
		marcador.skin = copiarSkin(personagem)
	end
	skin = marcador.skin
	if not skin then
		return false
	end
	if not skin.modelo.Parent then
		sincronizarSkin(skin)
		skin.modelo.Parent = telaSkin
	end
	return true
end

filtroRaio = RaycastParams.new()
filtroRaio.FilterType = Enum.RaycastFilterType.Exclude

-- Verdadeiro se algo tampa a cabeça, o tronco ou as pernas dele
local function atrasDeAlgo(camera, personagem, centro, meiaAltura)
	local ignorar = { personagem }
	if jogador.Character then
		table.insert(ignorar, jogador.Character)
	end
	filtroRaio.FilterDescendantsInstances = ignorar

	local olho = camera.CFrame.Position
	local pontos = { centro, centro + Vector3.new(0, meiaAltura, 0), centro - Vector3.new(0, meiaAltura, 0) }
	for _, ponto in ipairs(pontos) do
		if workspace:Raycast(olho, ponto - olho, filtroRaio) then
			return true
		end
	end
	return false
end

local function devolverNomeDoRoblox(marcador)
	local nome = marcador.nomeDoRoblox
	if nome then
		nome.humanoide.DisplayDistanceType = nome.tipo
		marcador.nomeDoRoblox = nil
	end
end

local function esconderNomeDoRoblox(marcador, humanoide)
	local nome = marcador.nomeDoRoblox
	if nome and nome.humanoide == humanoide then
		return
	end
	devolverNomeDoRoblox(marcador)
	marcador.nomeDoRoblox = { humanoide = humanoide, tipo = humanoide.DisplayDistanceType }
	humanoide.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
end

---------- Fio do balão: uma corda elástica, presa no nome e na cabeça, por onde passam ondas

local SEGMENTOS = 8
local TENSAO = 1000       -- maior = as ondas correm mais rápido
local RETORNO = 30        -- força que deixa o fio reto de novo
local ATRITO = 4          -- menor = balança por mais tempo
local VENTO = 3200        -- tamanho das ondas quando o corpo se mexe
local ARRASTO_FIO = 100   -- quanto o fio fica para trás quando ele anda
local ARRASTO_NOME = 60   -- quanto o nome fica para trás quando ele anda

local function criarCorda()
	local segmentos = {}
	for i = 1, SEGMENTOS do
		segmentos[i] = criar("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BorderSizePixel = 0,
			Visible = false,
		}, camadaLinhas)
	end
	local bolinha = criar("Frame", { -- marca onde o fio prende na cabeça
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		Visible = false,
	}, camadaLinhas)
	arredondar(bolinha, UDim.new(1, 0))
	return { segmentos = segmentos, bolinha = bolinha, pontos = nil, usados = 0, desenho = {} }
end

local function esconderCorda(corda)
	if corda and corda.usados > 0 then
		corda.pontos, corda.usados = nil, 0
		corda.bolinha.Visible = false
		for _, segmento in ipairs(corda.segmentos) do
			segmento.Visible = false
		end
	end
end

-- As posições do fio são contadas a partir da cabeça. Assim, quando só a câmera mexe,
-- o fio inteiro vai junto sem balançar.

-- Coloca o fio reto e parado, da cabeça até o nome em (x, y)
local function esticarCorda(corda, x, y)
	corda.pontos = {}
	for i = 0, SEGMENTOS do
		local t = 1 - i / SEGMENTOS
		corda.pontos[i + 1] = { x = x * t, y = y * t, velX = 0, velY = 0 }
	end
end

-- movimento = { lado, cima, agito }, medido no corpo do dono do nome
local function simularCorda(corda, x, y, movimento, tempo, dt)
	local pontos = corda.pontos
	pontos[1].x, pontos[1].y = x, y -- a outra ponta fica sempre em (0, 0), na cabeça

	local forca = cfg.espBalanco / 100 * math.min(1, math.abs(y) / 60) -- fio curto balança menos
	local puxaX = -movimento.lado * ARRASTO_FIO * forca
	local puxaY = movimento.cima * ARRASTO_FIO * 0.5 * forca
	local vento = VENTO * (0.1 + 0.9 * movimento.agito) * forca

	local passos = math.max(1, math.min(3, math.ceil(dt * 60 - 0.2))) -- com pouco FPS, divide para a física não explodir
	local passo = dt / passos
	for _ = 1, passos do
		for i = 2, SEGMENTOS do
			local p, antes, depois = pontos[i], pontos[i - 1], pontos[i + 1]
			local t = 1 - (i - 1) / SEGMENTOS
			local forcaX = (antes.x + depois.x - 2 * p.x) * TENSAO
				+ (x * t - p.x) * RETORNO
				+ puxaX + vento * math.sin(tempo + i * 1.05)
				- p.velX * ATRITO
			local forcaY = (antes.y + depois.y - 2 * p.y) * TENSAO
				+ (y * t - p.y) * RETORNO
				+ puxaY
				- p.velY * ATRITO
			p.velX = p.velX + forcaX * passo
			p.velY = p.velY + forcaY * passo
		end
		for i = 2, SEGMENTOS do
			local p = pontos[i]
			p.x = p.x + p.velX * passo
			p.y = p.y + p.velY * passo
		end
	end
end

-- Desenha um pedaço reto. Só mexe no que mudou, porque cada mudança custa.
local function desenharPedaco(corda, i, ax, ay, bx, by, espessura, tela)
	local segmento = corda.segmentos[i]
	local antes = corda.desenho[i]
	if not antes then
		antes = { x = -1e9, y = -1e9, tamanho = -1, giro = -1e9 }
		corda.desenho[i] = antes
	end
	local dx, dy = bx - ax, by - ay
	local x, y = (ax + bx) / 2, (ay + by) / 2
	local tamanho = math.ceil(math.sqrt(dx * dx + dy * dy) + espessura)
	local giro = math.deg(math.atan2(dy, dx))
	if math.abs(x - antes.x) + math.abs(y - antes.y) > 0.3 then
		antes.x, antes.y = x, y
		segmento.Position = UDim2.fromScale(x / tela.X, y / tela.Y)
	end
	if tamanho ~= antes.tamanho then
		antes.tamanho = tamanho
		segmento.Size = UDim2.fromOffset(tamanho, espessura)
	end
	if math.abs(giro - antes.giro) > 0.7 then
		antes.giro = giro
		segmento.Rotation = giro
	end
end

-- Move o fio e desenha: (nomeX, nomeY) e (cabecaX, cabecaY) são posições na tela.
-- Sem movimento (modo leve ou balanço em 0%), vira uma linha reta.
local function atualizarCorda(marcador, nomeX, nomeY, cabecaX, cabecaY, movimento, tela, dt)
	local corda = marcador.corda or criarCorda()
	marcador.corda = corda

	local espessura = cfg.espFioEspessura
	if corda.cor ~= marcador.cor or corda.espessura ~= espessura then
		corda.cor, corda.espessura = marcador.cor, espessura
		corda.desenho = {} -- refaz todos os tamanhos
		for _, segmento in ipairs(corda.segmentos) do
			segmento.BackgroundColor3 = marcador.cor
		end
		corda.bolinha.BackgroundColor3 = marcador.cor
		corda.bolinha.Size = UDim2.fromOffset(espessura + 4, espessura + 4)
	end
	local usados = movimento and SEGMENTOS or 1
	if corda.usados ~= usados then
		corda.usados = usados
		corda.bolinha.Visible = true
		for i, segmento in ipairs(corda.segmentos) do
			segmento.Visible = i <= usados
		end
	end

	if movimento then
		local x, y = nomeX - cabecaX, nomeY - cabecaY
		local primeiro = corda.pontos and corda.pontos[1]
		if not primeiro or math.abs(x - primeiro.x) + math.abs(y - primeiro.y) > 150 then
			esticarCorda(corda, x, y) -- acabou de aparecer ou deu um salto
		end
		simularCorda(corda, x, y, movimento, marcador.tempoVento, dt)
		for i = 1, SEGMENTOS do
			local a, b = corda.pontos[i], corda.pontos[i + 1]
			desenharPedaco(corda, i, cabecaX + a.x, cabecaY + a.y, cabecaX + b.x, cabecaY + b.y, espessura, tela)
		end
	else
		corda.pontos = nil
		desenharPedaco(corda, 1, nomeX, nomeY, cabecaX, cabecaY, espessura, tela)
	end
	corda.bolinha.Position = UDim2.fromScale(cabecaX / tela.X, cabecaY / tela.Y)
end

-- O contorno só é criado para quem realmente vai usar
local function contornar(marcador, personagem, cor)
	local contorno = marcador.contorno
	if not contorno then
		contorno = criar("Highlight", { DepthMode = Enum.HighlightDepthMode.AlwaysOnTop }, pastaEsp)
		marcador.contorno, marcador.contornoLigado = contorno, true
	end
	if marcador.contornoDe ~= personagem then
		marcador.contornoDe = personagem
		contorno.Adornee = personagem
	end
	if marcador.contornoCor ~= cor or marcador.contornoFundo ~= cfg.espFundo then
		marcador.contornoCor, marcador.contornoFundo = cor, cfg.espFundo
		contorno.FillColor, contorno.OutlineColor = cor, cor
		contorno.FillTransparency = 1 - cfg.espFundo / 100
	end
	if not marcador.contornoLigado then
		marcador.contornoLigado = true
		contorno.Enabled = true
	end
end

local function tirarContorno(marcador)
	if marcador.contornoLigado then
		marcador.contornoLigado = false
		marcador.contorno.Enabled = false
	end
end

function apagarMarcador(marcador)
	devolverNomeDoRoblox(marcador)
	apagarSkin(marcador)
	if marcador.contorno then
		marcador.contorno:Destroy()
	end
	marcador.rotulo:Destroy()
	if marcador.corda then
		marcador.corda.bolinha:Destroy()
		for _, segmento in ipairs(marcador.corda.segmentos) do
			segmento:Destroy()
		end
	end
end

local TOPO_PLAYER = 2.3 -- do centro do corpo até o alto da cabeça, em studs
local ESPACO_TEXTO = 0.7 -- da cabeça até o texto, em studs
local SUBIDA_MAXIMA = 110 -- quanto um texto pode subir para fugir dos outros, em pixels
local SUBIDA_PARA_LINHA = 8 -- subiu menos que isso, não precisa de linha

local LIMITES = { alcanceSkin = 250, contornos = 12 } -- skins em studs; contornos em quantidade

local function criarMarcador()
	local rotulo = texto(camadaTextos, "", {
		AnchorPoint = Vector2.new(0.5, 1), -- a posição marca a base do texto
		Size = UDim2.fromOffset(240, 40),
		Visible = false,
		Font = Enum.Font.GothamBold,
		RichText = true,
		TextWrapped = false,
		TextStrokeTransparency = 0,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Bottom,
	})
	return {
		contorno = nil, -- criado só quando precisa
		contornoLigado = false,
		rotulo = rotulo,
		textoVisivel = false,
		verEm = 0, -- quando testar a parede de novo
		escondido = false,
		skinEm = 0, -- última vez que a skin apareceu
		corda = nil, -- criada só quando o nome sobe
		npc = false,
		topo = TOPO_PLAYER,
		meio = 0, -- do centro (raiz) até o meio do corpo, em studs
		meiaAltura = 2,
		medirEm = 0,
		mostrarTexto = false,
		subida = nil, -- quanto o texto está acima do lugar normal, em pixels
		subidaAlvo = 0,
		velSubida = 0,
		lado = 0, -- quanto o texto está para o lado, em pixels
		velLado = 0,
		mira = nil, -- cabeça, mãos e pés dele
		miraDe = nil,
		miraEm = 0,
		posAntes = nil,
		velocidade = Vector3.new(),
		agito = 0,
		movimento = { lado = 0, cima = 0, agito = 0 },
		tempoVento = math.random() * 2 * math.pi, -- para cada fio ondular no seu tempo
	}
end

local function colorir(conteudo, r, g, b)
	return string.format('<font color="rgb(%d,%d,%d)">%s</font>', math.floor(r), math.floor(g), math.floor(b), conteudo)
end

-- Devolve o texto, quantas letras tem a linha mais longa e quantas linhas são
local function textoDoEsp(nome, vidaAtual, vidaMax, distancia)
	local linhas, letras = {}, 0
	if cfg.espNome then
		letras = utf8.len(nome) or #nome
		nome = nome:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		table.insert(linhas, nome)
	end

	local detalhes, letrasDetalhes = {}, 0
	if cfg.espVida and vidaAtual then
		local vida = math.ceil(vidaAtual) .. " HP"
		local fracao = vidaAtual / math.max(1, vidaMax or vidaAtual)
		if fracao ~= fracao or fracao > 1 then -- vida infinita ou acima do máximo
			fracao = 1
		end
		-- verde com vida cheia, amarelo na metade, vermelho quase morto
		table.insert(detalhes, colorir(vida, 255 * math.min(1, 2 - 2 * fracao), 255 * math.min(1, 2 * fracao), 70))
		letrasDetalhes = letrasDetalhes + #vida
	end
	if cfg.espDistancia then
		local metros = math.floor(distancia + 0.5) .. "m"
		table.insert(detalhes, colorir(metros, 255, 255, 255))
		letrasDetalhes = letrasDetalhes + #metros
	end
	if #detalhes > 0 then
		table.insert(linhas, table.concat(detalhes, "  "))
		letras = math.max(letras, letrasDetalhes + 2)
	end
	return table.concat(linhas, "\n"), letras, #linhas
end

-- Quem está longe ganha letra menor
local function tamanhoDoTexto(distancia)
	if distancia <= 60 then
		return 13
	elseif distancia <= 200 then
		return 11
	end
	return 10
end

-- Parte que representa a posição do personagem
function acharRaiz(personagem)
	local raiz = personagem:FindFirstChild("HumanoidRootPart") or personagem.PrimaryPart
		or personagem:FindFirstChild("HumanoidRootPart", true)
	if raiz and raiz:IsA("BasePart") then
		return raiz
	end
	-- Corpo diferente: usa a maior parte dele
	local maior, volume = nil, 0
	for _, item in ipairs(personagem:GetDescendants()) do
		if item:IsA("BasePart") then
			local atual = item.Size.X * item.Size.Y * item.Size.Z
			if atual > volume then
				maior, volume = item, atual
			end
		end
	end
	return maior
end

-- NPC pode ser pequeno, gigante ou ter a raiz no pé, então mede o corpo de 4 em 4 segundos
local function medirCorpo(marcador, modelo, raiz)
	if os.clock() < marcador.medirEm then
		return
	end
	marcador.medirEm = os.clock() + 4
	local centro, tamanho = modelo:GetBoundingBox()
	local meio = centro.Position.Y - raiz.Position.Y
	marcador.meio = math.max(-60, math.min(60, meio))
	marcador.topo = math.max(0.5, math.min(120, meio + tamanho.Y / 2))
	marcador.meiaAltura = math.max(0.3, math.min(2, tamanho.Y * 0.33))
end

-- Só as letras minúsculas do nome. Guarda os resultados, porque os mesmos nomes se repetem muito.
do
	local limpos, quantos = {}, 0
	soLetras = function(nome)
		local limpo = limpos[nome]
		if not limpo then
			limpo = nome:lower():gsub("[^%a]", "")
			quantos = quantos + 1
			if quantos > 5000 then
				limpos, quantos = {}, 1
			end
			limpos[nome] = limpo
		end
		return limpo
	end
end

local NOMES_MEMBRO = {
	"LeftHand", "RightHand", "LeftFoot", "RightFoot", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
}

-- Jogo que troca o nome da cabeça por letras sem sentido. A cabeça continua presa no pescoço, em cima do tronco
-- e com os encaixes de chapéu e de rosto.
local function cabecaSemNome(modelo)
	local tronco = modelo:FindFirstChild("Torso") or modelo:FindFirstChild("UpperTorso")
	if not tronco or not tronco:IsA("BasePart") then
		return nil
	end
	local presas = {}
	for _, item in ipairs(modelo:GetDescendants()) do
		if item:IsA("Motor6D") and (item.Part0 == tronco and item.Part1 or item.Part1 == tronco and item.Part0) then
			presas[item.Part0 == tronco and item.Part1 or item.Part0] = soLetras(item.Name):find("neck", 1, true) and 3 or 1
		end
	end
	local melhor, nota = nil, 2
	for _, item in ipairs(modelo:GetChildren()) do
		if item:IsA("BasePart") and item ~= tronco and item.Name ~= "HumanoidRootPart" and not table.find(NOMES_MEMBRO, item.Name) then
			local onde, pontos = tronco.CFrame:PointToObjectSpace(item.Position), presas[item] or 0
			if onde.Y > 0.6 and onde.Y < 3 and math.abs(onde.X) < 1.2 and math.abs(onde.Z) < 1.5 then
				pontos = pontos + 1
				for _, filho in ipairs(item:GetChildren()) do
					local nome = soLetras(filho.Name)
					if filho:IsA("Attachment") and (nome:find("^hat") or nome:find("^hair") or nome:find("^face")) then
						pontos = pontos + 2
						break
					end
				end
				pontos = pontos + ((item:FindFirstChildOfClass("SpecialMesh") or item:FindFirstChildOfClass("Decal")) and 1 or 0)
				if pontos > nota then
					melhor, nota = item, pontos
				end
			end
		end
	end
	return melhor
end

-- Acha a cabeça: a parte "Head", o osso da cabeça ou, se não tiver, perto do alto do corpo.
-- Também guarda mãos e pés, para saber quando o corpo se mexe.
function acharMira(modelo, raiz)
	local centro, tamanho = modelo:GetBoundingBox()
	local mira = {
		raiz = raiz,
		alto = centro.Position.Y + tamanho.Y * 0.4 - raiz.Position.Y,
		subirOsso = tamanho.Y * 0.06, -- o osso fica na base da cabeça, então sobe um pouco
		meiaCabeca = tamanho.Y * 0.06,
		membros = {},
	}
	for _, nome in ipairs(NOMES_MEMBRO) do
		local membro = modelo:FindFirstChild(nome)
		if membro and membro:IsA("BasePart") then
			table.insert(mira.membros, { item = membro, antes = nil })
		end
	end

	local cabeca = modelo:FindFirstChild("Head")
	if not (cabeca and cabeca:IsA("BasePart")) then
		cabeca = nil
		local osso, letras = nil, math.huge
		for _, item in ipairs(modelo:GetDescendants()) do
			local nome = soLetras(item.Name)
			if item:IsA("BasePart") and nome == "head" then
				cabeca = cabeca or item
			elseif item:IsA("Bone") then
				-- nome mais curto primeiro: "Head" ganha de "HeadTop_End"
				if nome:find("head", 1, true) and #nome < letras then
					osso, letras = item, #nome
				elseif #mira.membros < 4 and (nome:find("hand$") or nome:find("foot$")) then
					table.insert(mira.membros, { item = item, antes = nil })
				end
			end
		end
		cabeca = cabeca or not osso and cabecaSemNome(modelo) or nil
		mira.osso = osso
	end
	if cabeca then
		mira.cabeca = cabeca
		mira.meiaCabeca = math.min(3, cabeca.Size.Y / 2)
	end
	return mira
end

local function posicaoDe(item)
	if item:IsA("Bone") then
		return item.TransformedWorldCFrame.Position
	end
	return item.Position
end

function pontoDaMira(mira)
	if mira.cabeca and mira.cabeca.Parent then
		return mira.cabeca.Position
	elseif mira.osso and mira.osso.Parent then
		return posicaoDe(mira.osso) + Vector3.new(0, mira.subirOsso, 0)
	end
	return mira.raiz.Position + Vector3.new(0, mira.alto, 0)
end

-- A cabeça guardada ainda serve? Sem cabeça, procura de novo de 8 em 8 segundos
local function atualizarMira(marcador, personagem, raiz)
	local mira = marcador.mira
	if marcador.miraDe == personagem and mira.raiz == raiz then
		local parte = mira.cabeca or mira.osso
		if parte and parte.Parent or not parte and os.clock() < marcador.miraEm then
			return
		end
	else
		marcador.posAntes = nil
	end
	marcador.mira = acharMira(personagem, raiz)
	marcador.miraDe = personagem
	marcador.miraEm = os.clock() + 8
end

-- alvo = { personagem, nome, time, npc, humanoide, raiz, vida, vidaMax, distancia }
-- (humanoide e vida podem ser nil: nem todo NPC tem)
-- sobra = quantas skins, cópias e contornos ainda cabem; os mais próximos chegam primeiro
-- Devolve true se a skin dele está sendo mostrada através da parede
local function atualizarMarcador(alvo, marcador, camera, sobra)
	local personagem, raiz, distancia = alvo.personagem, alvo.raiz, alvo.distancia
	marcador.npc = alvo.npc

	if cfg.espEsconderNome and alvo.humanoide then
		esconderNomeDoRoblox(marcador, alvo.humanoide)
	else
		devolverNomeDoRoblox(marcador)
	end

	-- Fora da tela não gasta nada
	local ponto, tela = camera:WorldToViewportPoint(raiz.Position), camera.ViewportSize
	if ponto.Z <= 0 or ponto.X < -150 or ponto.X > tela.X + 150 or ponto.Y < -150 or ponto.Y > tela.Y + 150 then
		marcador.distancia = nil
		marcador.mostrarTexto = false
		tirarContorno(marcador)
		esconderSkin(marcador)
		return false
	end

	if alvo.npc or alvo.trocado then
		medirCorpo(marcador, personagem, raiz)
	end
	atualizarMira(marcador, personagem, raiz)

	local agora = os.clock()
	local comSkin = false
	if cfg.espSkin and not cfg.modoLeve and sobra.skins > 0 and distancia <= LIMITES.alcanceSkin then
		if agora >= marcador.verEm then
			marcador.verEm = agora + 0.2 + math.random() * 0.1 -- cada um testa em um momento diferente
			marcador.escondido = atrasDeAlgo(
				camera, personagem, raiz.Position + Vector3.new(0, marcador.meio, 0), marcador.meiaAltura)
		end
		if marcador.escondido and mostrarSkin(marcador, personagem, sobra) then
			comSkin = true
			sobra.skins = sobra.skins - 1
			marcador.skinEm = agora
		end
	end
	if not comSkin then
		esconderSkin(marcador)
		if marcador.skin and agora - marcador.skinEm > 10 then
			apagarSkin(marcador) -- não usa há um tempo: libera a memória
		end
	end

	local cor = sobra.corPlayer
	if alvo.npc then
		cor = sobra.corNpc
	elseif cfg.espCorDoTime and alvo.time then
		cor = alvo.time.TeamColor.Color
	elseif cfg.espCorLado and alvo.sabeLado then
		cor = alvo.aliado and lados.COR_ALIADO or lados.COR_INIMIGO
	end

	if cfg.espCorpo and not cfg.modoLeve and not comSkin and sobra.contornos > 0 then
		sobra.contornos = sobra.contornos - 1
		contornar(marcador, personagem, cor)
	else
		tirarContorno(marcador)
	end

	local conteudo, letras, linhas = textoDoEsp(alvo.nome, alvo.vida, alvo.vidaMax, distancia)
	local tamanho = tamanhoDoTexto(distancia)
	if marcador.conteudo ~= conteudo then
		marcador.conteudo = conteudo
		marcador.rotulo.Text = conteudo
	end
	if marcador.tamanho ~= tamanho then
		marcador.tamanho = tamanho
		marcador.rotulo.TextSize = tamanho
	end
	if marcador.cor ~= cor then
		marcador.cor = cor
		marcador.rotulo.TextColor3 = cor
	end

	-- usado por organizarTextos e desenharTextos
	marcador.distancia = distancia
	marcador.raiz = raiz
	marcador.largura = letras * tamanho * 0.62 -- largura aproximada em pixels
	marcador.altura = linhas * tamanho * 1.25
	return comSkin
end

-- Sobe o texto até não encostar em nenhum outro; devolve nil se teria que subir demais
local function acharEspaco(ocupados, x, y, largura, altura)
	local base = y
	local livre
	repeat
		livre = true
		for _, area in ipairs(ocupados) do
			if math.abs(x - area.x) < (largura + area.largura) / 2
				and base > area.base - area.altura and base - altura < area.base then
				base = area.base - area.altura - 4 -- espaço para balançar sem encostar
				livre = false
			end
		end
	until livre
	if y - base > SUBIDA_MAXIMA then
		return nil
	end
	return base
end

-- Players escolhem o lugar antes dos NPCs, e os mais próximos antes dos distantes.
-- Os outros empilham em cima ou ficam sem texto.
local function organizarTextos(camera)
	local fila = {}
	for _, marcador in pairs(marcadores) do
		if marcador.distancia then
			table.insert(fila, marcador)
		end
	end
	table.sort(fila, function(a, b)
		if a.npc ~= b.npc then
			return b.npc
		end
		return a.distancia < b.distancia
	end)

	local ocupados = {}
	local tela = camera.ViewportSize
	for _, marcador in ipairs(fila) do
		local ponto = camera:WorldToViewportPoint(marcador.raiz.Position + Vector3.new(0, marcador.topo + ESPACO_TEXTO, 0))
		local naTela = ponto.Z > 0 and ponto.X > -100 and ponto.X < tela.X + 100
			and ponto.Y > -100 and ponto.Y < tela.Y + 100

		local base = nil
		if naTela and marcador.altura > 0 and #ocupados < cfg.espMaxNomes then
			base = acharEspaco(ocupados, ponto.X, ponto.Y, marcador.largura, marcador.altura)
		end
		marcador.mostrarTexto = base ~= nil
		if base then
			marcador.subidaAlvo = ponto.Y - base
			table.insert(ocupados, {
				x = ponto.X, base = base, largura = marcador.largura, altura = marcador.altura,
			})
		end
	end
end

-- Deixa movimento pequeno visível e movimento enorme sob controle (16 = andar normal)
local function equilibrar(velocidade)
	local valor = math.min(40, 16 * (math.abs(velocidade) / 16) ^ 0.6)
	return velocidade < 0 and -valor or valor
end

-- Mede quanto o corpo se mexeu no mapa. A câmera não entra na conta.
-- lado e cima: para onde ele foi, visto da tela; agito: de 0 (parado) a 1 (correndo, dançando, batendo)
local function medirMovimento(marcador, camera, dt)
	dt = math.max(dt, 1 / 240)
	local posicao = pontoDaMira(marcador.mira)
	local andou = marcador.posAntes and posicao - marcador.posAntes or Vector3.new()
	marcador.posAntes = posicao
	if andou.Magnitude > 30 then
		andou = Vector3.new() -- teleporte não conta
	end
	local rapidez = math.min(1, dt * 12) -- suaviza os trancos da internet
	marcador.velocidade = marcador.velocidade:Lerp(andou / dt, rapidez)

	-- Mãos e pés em relação ao corpo: pega soco, dança, emote e giro
	local maior = 0
	local centro = marcador.raiz.Position
	for _, membro in ipairs(marcador.mira.membros) do
		if membro.item.Parent then
			local relativa = posicaoDe(membro.item) - centro
			if membro.antes then
				maior = math.max(maior, (relativa - membro.antes).Magnitude / dt)
			end
			membro.antes = relativa
		end
	end
	local agito = math.min(1, math.max(marcador.velocidade.Magnitude, maior * 0.7) / 14)
	marcador.agito = marcador.agito + (agito - marcador.agito) * math.min(1, dt * 6)

	local movimento = marcador.movimento
	movimento.lado = equilibrar(marcador.velocidade:Dot(camera.CFrame.RightVector))
	movimento.cima = equilibrar(marcador.velocidade.Y)
	movimento.agito = marcador.agito
	return movimento
end

-- Física do nome: sobe quicando como um balão solto e é puxado pelo corpo do dono
local function moverBalao(marcador, movimento, dt)
	if not marcador.subida then -- acabou de aparecer: sai da cabeça e sobe
		marcador.subida, marcador.velSubida = 0, 0
		marcador.lado, marcador.velLado = 0, 0
	end
	marcador.tempoVento = marcador.tempoVento + dt * (2 + 7 * movimento.agito) -- ondula mais rápido com mais agito
	local solto = math.min(1, marcador.subidaAlvo / 40) * cfg.espBalanco / 100 -- fio curto balança menos

	-- Pulou: o nome atrasa e depois quica
	marcador.velSubida = marcador.velSubida
		+ ((marcador.subidaAlvo - marcador.subida) * 90 - marcador.velSubida * 8
			- movimento.cima * 15 * solto) * dt
	marcador.subida = marcador.subida + marcador.velSubida * dt
	if marcador.subida < 0 then
		marcador.subida, marcador.velSubida = 0, 0
	end

	-- Andou: o nome fica para trás; parou: volta balançando
	marcador.velLado = marcador.velLado
		+ (-movimento.lado * ARRASTO_NOME * solto - marcador.lado * 50 - marcador.velLado * 3) * dt
	marcador.lado = marcador.lado + marcador.velLado * dt

	local limite = math.min(28, marcador.subida * 0.4) * cfg.espBalanco / 100
	if math.abs(marcador.lado) > limite then
		marcador.lado = marcador.lado > 0 and limite or -limite
		marcador.velLado = 0
	end
end

-- A cada quadro: move os nomes e os fios
function desenharTextos(camera, dtReal)
	local dt = math.min(dtReal, 1 / 30) -- uma travada não faz a física explodir
	local tela = camera.ViewportSize
	local comFisica = not cfg.modoLeve and cfg.espBalanco > 0
	for _, marcador in pairs(marcadores) do
		local ponto = marcador.mostrarTexto
			and camera:WorldToViewportPoint(marcador.raiz.Position + Vector3.new(0, marcador.topo + ESPACO_TEXTO, 0))
		if ponto and ponto.Z > 0 then
			-- nome logo acima da cabeça não balança, então não precisa de física
			local movimento = nil
			if comFisica and (marcador.subidaAlvo > SUBIDA_PARA_LINHA or (marcador.subida or 0) > 0.5) then
				movimento = medirMovimento(marcador, camera, dtReal)
				moverBalao(marcador, movimento, dt)
			else
				marcador.subida = marcador.subidaAlvo
				marcador.lado, marcador.velLado, marcador.velSubida = 0, 0, 0
				marcador.posAntes = nil
			end

			local x, base = ponto.X + marcador.lado, ponto.Y - marcador.subida
			if not marcador.textoVisivel or math.abs(x - marcador.telaX) + math.abs(base - marcador.telaY) > 0.3 then
				marcador.telaX, marcador.telaY = x, base
				marcador.rotulo.Position = UDim2.fromScale(x / tela.X, base / tela.Y)
			end
			if not marcador.textoVisivel then
				marcador.textoVisivel = true
				marcador.rotulo.Visible = true
			end

			if cfg.espLinha and marcador.subida > SUBIDA_PARA_LINHA then
				-- prende no alto da cabeça de verdade, então segue a animação também
				local cabeca = camera:WorldToViewportPoint(
					pontoDaMira(marcador.mira) + Vector3.new(0, marcador.mira.meiaCabeca, 0))
				atualizarCorda(marcador, x, base + 2, cabeca.X, cabeca.Y, movimento, tela, dt)
			else
				esconderCorda(marcador.corda)
			end
		elseif marcador.textoVisivel then
			marcador.textoVisivel = false
			marcador.subida = nil
			marcador.posAntes = nil
			marcador.rotulo.Visible = false
			esconderCorda(marcador.corda)
		end
	end
end

---------- NPCs: como reconhecer
-- 1. Tem Humanoid (o normal do Roblox)
-- 2. Tem ossos ou partes com nome de corpo (cabeça, tronco, braço, perna) e se mexe
-- 3. É animado por AnimationController e tem vida ou muitos ossos
-- 4. Está numa pasta ou tem uma tag tipo "NPCs", "Enemies", "Zombies"

CollectionService = game:GetService("CollectionService")

local PISTAS = {} -- nomes de pastas e tags
for _, nome in ipairs({
	"npc", "npcs", "enemy", "enemies", "mob", "mobs", "zombie", "zombies", "monster", "monsters",
	"bot", "bots", "boss", "bosses", "creature", "creatures", "animal", "animals", "villager", "villagers",
	"inimigo", "inimigos", "zumbi", "zumbis", "monstro", "monstros", "animais",
}) do
	PISTAS[nome] = true
end

-- Nome de pasta ou tag que fala de NPC: "Enemies", "ZombieFolder", "ActiveNPCs"... mas não "EnemySpawns"
local ehPista
do
	local PALAVRAS = {
		"npc", "enem", "zombi", "zumbi", "monst", "infect", "hostil", "inimig", "mutant", "bandit", "creatur", "undead",
	}
	local vistas = {}
	ehPista = function(nome)
		local resposta = vistas[nome]
		if resposta == nil then
			local limpo = soLetras(nome)
			resposta = PISTAS[limpo] == true
			if not limpo:find("spawn", 1, true) and not limpo:find("point", 1, true) and not limpo:find("drop", 1, true) then
				for _, palavra in ipairs(PALAVRAS) do
					resposta = resposta or limpo:find(palavra, 1, true) ~= nil
				end
			end
			vistas[nome] = resposta
		end
		return resposta
	end
end

local PALAVRAS_OSSO = {
	cabeca = { "head", "skull", "cabeca" },
	tronco = { "spine", "chest", "torso", "pelvis", "hips", "neck" },
	braco = { "arm", "hand", "shoulder", "clavicle" },
	perna = { "leg", "foot", "thigh", "calf", "knee", "shin" },
}
local NOMES_PARTE = {
	head = "cabeca", body = "tronco", chest = "tronco", torso = "tronco", uppertorso = "tronco", lowertorso = "tronco", humanoidrootpart = "tronco",
}
for _, lado in ipairs({ "left", "right" }) do
	for _, nome in ipairs({ "arm", "upperarm", "lowerarm", "hand" }) do
		NOMES_PARTE[lado .. nome] = "braco"
	end
	for _, nome in ipairs({ "leg", "upperleg", "lowerleg", "foot" }) do
		NOMES_PARTE[lado .. nome] = "perna"
	end
end

local NOMES_VIDA = { "Health", "health", "HP", "Hp", "hp", "CurrentHealth", "Vida", "vida" }
local NOMES_VIDA_MAX = { "MaxHealth", "maxHealth", "maxhealth", "MaxHP", "MaxHp", "maxHp", "VidaMax", "VidaMaxima" }

local function parteDoCorpo(nome, osso)
	nome = soLetras(nome)
	if not osso then
		return NOMES_PARTE[nome]
	end
	nome = nome:gsub("armature", ""):gsub("handle", "") -- não são braço nem mão
	for categoria, palavras in pairs(PALAVRAS_OSSO) do
		for _, palavra in ipairs(palavras) do
			if nome:find(palavra, 1, true) then
				return categoria
			end
		end
	end
	return nil
end

-- Procura um número com um desses nomes. Devolve o nome do atributo ou o objeto de valor.
local function acharCampo(modelo, nomes)
	for _, nome in ipairs(nomes) do
		if type(modelo:GetAttribute(nome)) == "number" then
			return nome, nil
		end
		local objeto = modelo:FindFirstChild(nome)
		if objeto and objeto:IsA("ValueBase") and type(objeto.Value) == "number" then
			return nil, objeto
		end
	end
	return nil, nil
end

local function lerCampo(modelo, atributo, objeto)
	local valor = nil
	if atributo then
		valor = modelo:GetAttribute(atributo)
	elseif objeto then
		valor = objeto.Value
	end
	return type(valor) == "number" and valor or nil
end

local function lerNumero(modelo, nomes)
	return lerCampo(modelo, acharCampo(modelo, nomes))
end

-- Vida do próprio jogo primeiro, depois a do Humanoid; nil quando não dá para saber.
-- info lembra onde a vida fica e só procura de novo a cada 3 segundos.
function vidaDoNpc(modelo, humanoide, info)
	if os.clock() >= (info.vidaEm or 0) then
		info.vidaEm = os.clock() + 3 + math.random()
		info.vidaAtributo, info.vidaObjeto = acharCampo(modelo, NOMES_VIDA)
		info.maxAtributo, info.maxObjeto = acharCampo(modelo, NOMES_VIDA_MAX)
	end
	-- O Humanoid já teve vida e zerou: morreu, mesmo que outro campo do jogo continue em 100
	if humanoide and humanoide.MaxHealth > 0 then
		info.teveHumanoide = info.teveHumanoide or humanoide.Health > 0
		if info.teveHumanoide and humanoide.Health <= 0 then
			return 0, humanoide.MaxHealth
		end
	end
	-- Vida que está em 0 desde o começo quase sempre é um campo que o jogo não usa, não um NPC morto
	local vida = lerCampo(modelo, info.vidaAtributo, info.vidaObjeto)
	info.teveVida = info.teveVida or (vida ~= nil and vida > 0)
	if vida and info.teveVida then
		return vida, lerCampo(modelo, info.maxAtributo, info.maxObjeto)
	end
	if humanoide and humanoide.MaxHealth > 0 then
		if not info.teveHumanoide and info.raiz then
			info.nasceuEm = info.nasceuEm or info.raiz.Position
			if (info.raiz.Position - info.nasceuEm).Magnitude > 4 then
				return nil, nil -- "morto" que anda está vivo: o jogo guarda a vida em outro lugar
			end
		end
		return humanoide.Health, humanoide.MaxHealth
	end
	return nil, nil
end

---------- Outros sinais de morte, para jogo que não mostra a vida do NPC

morte = {}
do
	local MORTO = {
		dead = true, isdead = true, died = true, killed = true, iskilled = true, morto = true, corpse = true, iscorpse = true,
	}
	local VIVO = { alive = true, isalive = true, vivo = true }
	local ESTADO = { state = true, status = true, currentstate = true, estado = true, action = true }

	local function valorDizMorto(nome, valor)
		nome = soLetras(nome)
		if type(valor) == "boolean" then
			return (MORTO[nome] and valor) or (VIVO[nome] and not valor) or false
		elseif type(valor) == "string" and ESTADO[nome] then
			valor = soLetras(valor)
			return MORTO[valor] or valor == "death" or valor == "dying" or false
		end
		return false
	end

	local function falaDeCorpo(nome)
		nome = soLetras(nome)
		return nome:find("corpse", 1, true) ~= nil or nome:find("ragdoll", 1, true) ~= nil or nome:find("cadaver", 1, true) ~= nil
	end

	-- "RagdollCharacter" pode ser só o jogo marcando quem um dia pode cair. Em quem está vivo, de pé e com a etiqueta
	-- desde o começo, não quer dizer que morreu.
	local CAIDO = { Dead = true, Physics = true, Ragdoll = true, FallingDown = true, PlatformStanding = true }
	local function dePeComEtiqueta(info, tag, primeira)
		info.etiquetas = info.etiquetas or {}
		if primeira then
			info.etiquetas[tag] = true
		end
		local humanoide = info.humanoide
		if not info.etiquetas[tag] or not humanoide or humanoide.Health <= 0 or humanoide.PlatformStand then
			return false
		end
		return not CAIDO[humanoide:GetState().Name]
	end

	local function procurarSinal(modelo, info)
		for nome, valor in pairs(modelo:GetAttributes()) do
			if valorDizMorto(nome, valor) then
				return true
			end
		end
		for _, item in ipairs(modelo:GetChildren()) do
			if item:IsA("ValueBase") and valorDizMorto(item.Name, item.Value) then
				return true
			elseif soLetras(item.Name):find("corpse", 1, true) then
				return true -- "CorpseLoot": o corpo já pode ser saqueado
			end
		end
		local primeira = info.etiquetas == nil
		for _, tag in ipairs(CollectionService:GetTags(modelo)) do
			if MORTO[soLetras(tag)] then
				return true
			elseif falaDeCorpo(tag) and not (soLetras(tag):find("ragdoll", 1, true) and dePeComEtiqueta(info, tag, primeira)) then
				return true
			end
		end
		info.etiquetas = info.etiquetas or {}

		-- "Dead Soldier" pode ser só o nome do inimigo: o nome só conta se mudou depois de visto
		local pai = modelo.Parent
		info.nomeInicial, info.paiInicial = info.nomeInicial or modelo.Name, info.paiInicial or pai
		if modelo.Name ~= info.nomeInicial and (falaDeCorpo(modelo.Name) or soLetras(modelo.Name):find("^dead")) then
			return true
		end
		if pai and pai ~= workspace then
			return falaDeCorpo(pai.Name) or (pai ~= info.paiInicial and soLetras(pai.Name):find("^dead") ~= nil)
		end
		return false
	end

	-- Morreu por algum sinal? "rapido" confere mais vezes, para o NPC travado
	function morte.sinal(modelo, info, rapido)
		local humanoide = info.humanoide
		if humanoide and not humanoide:IsDescendantOf(modelo) then
			local novo = modelo:FindFirstChildWhichIsA("Humanoid", true)
			if not novo then
				return true -- o jogo tirou o Humanoid: virou só um corpo
			end
			info.humanoide = novo
		end
		if info.caiuEm then
			if info.raiz and (info.raiz.Position - info.caiuEm).Magnitude < 3 then
				return true
			end
			info.caiuEm, info.quieto = nil, nil -- saiu do lugar: estava vivo, ou o jogo reaproveitou o corpo
		end
		local agora = os.clock()
		if rapido then
			info.sinalEm = math.min(info.sinalEm or 0, agora + 0.3)
		end
		if agora >= (info.sinalEm or 0) then
			info.sinalEm = agora + (rapido and 0.3 or 1 + math.random() * 0.5)
			info.sinal = procurarSinal(modelo, info)
		end
		return info.sinal
	end

	-- Deitado no chão e sem se mexer = morto. Deitado, mas ainda não dá para saber = dúvida.
	-- Quem rasteja se mexe, então continua valendo.
	function morte.caiu(modelo, info, mira)
		local agora = os.clock()
		local cabeca = pontoDaMira(mira)
		if not info.quieto then
			info.quieto, info.quietoEm = cabeca, agora
		elseif (cabeca - info.quieto).Magnitude > 0.7 then
			info.quieto, info.quietoEm, info.jaMexeu = cabeca, agora, true
		end
		if not info.tamanho then
			local _, tamanho = modelo:GetBoundingBox()
			info.tamanho = math.min(7, math.max(tamanho.X, tamanho.Y, tamanho.Z))
		end
		if info.tamanho < 3.5 then
			return false, false -- bicho pequeno vive perto do chão
		end

		filtroRaio.FilterDescendantsInstances = { modelo, jogador.Character }
		local chao = workspace:Raycast(cabeca, Vector3.new(0, -12, 0), filtroRaio)
		if not chao or chao.Distance > info.tamanho * 0.3 then
			return false, false
		end
		if agora - info.quietoEm > 1.2 then
			info.caiuEm = info.raiz and info.raiz.Position
			return true, false
		end
		return false, not info.jaMexeu
	end
end

local function temPista(modelo)
	for _, tag in ipairs(CollectionService:GetTags(modelo)) do
		if ehPista(tag) then
			return true
		end
	end
	local acima = modelo.Parent
	while acima and acima ~= workspace do
		if ehPista(acima.Name) then
			return true
		end
		acima = acima.Parent
	end
	return false
end

-- Contorno vermelho que o próprio jogo (ou outro script) coloca em inimigo
local destacados = {} -- [modelo] = Highlight

local function vermelho(destaque)
	if not destaque or not destaque.Parent then
		return false
	end
	for _, opcao in ipairs({ { destaque.OutlineColor, destaque.OutlineTransparency }, { destaque.FillColor, destaque.FillTransparency } }) do
		local cor = opcao[1]
		if opcao[2] < 0.95 and cor.R > 0.5 and cor.G < 0.45 and cor.B < 0.45 then
			return true
		end
	end
	return false
end

function modeloAcima(item)
	while item and item ~= workspace do
		if item:IsA("Model") then
			return item
		end
		item = item.Parent
	end
	return nil
end

-- Corpo de player que você ensinou: está na mesma pasta, ou tem as mesmas peças
do
	local jogo = tostring(game.GameId)
	local function formaDe(modelo)
		local nomes, vistos = {}, {}
		for _, item in ipairs(modelo:GetChildren()) do
			if item:IsA("BasePart") and not vistos[item.Name] then
				vistos[item.Name] = true
				table.insert(nomes, item.Name)
			end
		end
		table.sort(nomes)
		return #nomes >= 3 and table.concat(nomes, ",", 1, math.min(#nomes, 12)) or nil
	end

	-- Figura de menu, pódio ou ranking: tem o corpo e até o nome de um player, mas não é ele
	function alvos.nomeDeVitrine(caminho)
		caminho = soLetras(caminho)
		for _, palavra in ipairs({ "showcase", "vitrine", "podium", "leaderboard", "statue", "mannequin", "manequim", "previewroom",
			"menuroom", "menuscene", "displayroom", "toplayers", "topplayers", "halloffame" }) do
			if caminho:find(palavra, 1, true) then
				return true
			end
		end
		return false
	end

	function alvos.aprendido(modelo)
		local sabe = cfg.corpos[jogo]
		if type(sabe) ~= "table" or not modelo.Parent then
			return false
		end
		for _, caminho in ipairs(type(sabe.caminhos) == "table" and sabe.caminhos or {}) do
			if modelo.Parent.Name == caminho:match("[^/]*$") and not alvos.nomeDeVitrine(caminho) and modelo.Parent:GetFullName():gsub("%.", "/") == caminho then
				return true
			end
		end
		local formas = type(sabe.formas) == "table" and sabe.formas or {}
		return #formas > 0 and table.find(formas, formaDe(modelo) or "") ~= nil
	end

	-- Devolve a frase do que aprendeu, ou nil
	function alvos.aprenderCorpo(modelo)
		local sabe = type(cfg.corpos[jogo]) == "table" and cfg.corpos[jogo] or {}
		sabe.caminhos = type(sabe.caminhos) == "table" and sabe.caminhos or {}
		sabe.formas = type(sabe.formas) == "table" and sabe.formas or {}
		local pasta, frase = modelo.Parent, nil
		if pasta and pasta ~= workspace and #pasta:GetChildren() <= 150 then
			local caminho = pasta:GetFullName():gsub("%.", "/")
			if not table.find(sabe.caminhos, caminho) then
				table.insert(sabe.caminhos, caminho)
			end
			frase = "Aprendi: os corpos ficam em " .. pasta.Name .. "."
		else
			local forma = formaDe(modelo)
			if forma then
				if not table.find(sabe.formas, forma) then
					table.insert(sabe.formas, forma)
				end
				frase = "Aprendi pelas peças do corpo."
			end
		end
		if frase then
			cfg.corpos[jogo] = sabe
			salvarEm = os.clock() + 1
		end
		return frase
	end
end

-- Devolve se é NPC, o Humanoid dele (se tiver), quantas partes de gente ele tem e se ainda precisa se mexer
-- para valer (boneco parado do mapa também tem cabeça e braço)
function reconhecerNpc(modelo)
	local humanoide = modelo:FindFirstChildOfClass("Humanoid")
	if humanoide then
		return true, humanoide, 5
	elseif alvos.aprendido(modelo) then
		return true, modelo:FindFirstChildWhichIsA("Humanoid", true), 4, true
	elseif listaBranca.tem(modelo.Name) then
		return true, modelo:FindFirstChildWhichIsA("Humanoid", true)
	end
	local nomeLimpo = soLetras(modelo.Name)
	if nomeLimpo:find("point$") or nomeLimpo:find("marker", 1, true)
		or nomeLimpo == "spawn" or nomeLimpo == "spawns" or nomeLimpo == "spawner" or nomeLimpo == "spawnlocation" then
		return false, nil -- "AnchorPoint", "SpawnPoint", "Waypoint": marcação do mapa
	end

	-- Grupo é quando dois ou mais modelos de dentro têm a sua própria cabeça ou animação.
	-- Um NPC sozinho pode ter duas partes "Head" (cabeça e capacete, por exemplo).
	local itens = modelo:GetDescendants()
	local dentro, humanoides, corpos, quantosCorpos = nil, 0, {}, 0
	local proprio = modelo:FindFirstChildOfClass("AnimationController") ~= nil or modelo:FindFirstChild("Head") ~= nil
	for _, item in ipairs(itens) do
		if item:IsA("Humanoid") then
			dentro, humanoides = item, humanoides + 1
		elseif item:IsA("AnimationController") or (item:IsA("BasePart") and soLetras(item.Name) == "head") then
			local dele = modeloAcima(item)
			if dele ~= modelo and not corpos[dele] then
				corpos[dele] = true
				quantosCorpos = quantosCorpos + 1
			end
		end
	end
	if humanoides > 1 or (quantosCorpos > 1 and not proprio) then
		return false, nil -- é um grupo: cada NPC de dentro é reconhecido sozinho
	elseif dentro then
		-- Humanoid numa pasta do próprio modelo, ou num corpo interno de um NPC que guarda a vida fora
		local dele = modeloAcima(dentro) == modelo or lerNumero(modelo, NOMES_VIDA) ~= nil
		return dele, dele and dentro or nil
	end
	if #itens > 2000 then
		return false, nil -- grande demais: deve ser um pedaço do mapa
	end
	local partes, ossos, corpo = 0, 0, 0
	local animado, juntas, placaDeVida = false, false, false
	local destaque = vermelho(destacados[modelo])
	local achadas = {}
	for _, item in ipairs(itens) do
		local osso, parte = item:IsA("Bone"), item:IsA("BasePart")
		if osso then
			ossos = ossos + 1
		elseif parte then
			partes = partes + (item.Transparency < 1 and 1 or 0) -- modelo todo invisível não é NPC
		elseif item:IsA("AnimationController") then
			animado = true
		elseif item:IsA("Motor6D") then
			juntas = true
		elseif item:IsA("Highlight") then
			destaque = destaque or vermelho(item)
		elseif item:IsA("GuiObject") and not placaDeVida then -- barra de vida em cima da cabeça
			local nome = soLetras(item.Name)
			placaDeVida = nome:find("health", 1, true) ~= nil or nome:find("^hp") ~= nil or nome:find("hp$") ~= nil
		end
		local categoria = (osso or parte) and parteDoCorpo(item.Name, osso)
		if categoria and not achadas[categoria] then
			achadas[categoria] = true
			corpo = corpo + 1
		end
	end
	if partes == 0 then
		return false, nil
	end

	local temVida = placaDeVida or lerNumero(modelo, NOMES_VIDA) ~= nil
	local seMexe = animado or juntas or ossos > 0
	local direto = modelo.Parent ~= nil and modelo.Parent ~= workspace and ehPista(modelo.Parent.Name)
	if destaque and modelo:GetExtentsSize().Magnitude < 80 then
		return true, nil
	end
	local sim = (corpo >= 2 and seMexe)
		or (animado and ossos >= 12)
		or (temVida and (corpo >= 1 or animado))
		or direto
		or ((corpo >= 1 or animado or temVida) and temPista(modelo))
	if not sim and corpo >= 3 then
		return true, nil, corpo, true -- montado sem junta nenhuma: o jogo move peça por peça
	end
	return sim and true or false, nil, corpo
end

---------- NPCs: procurar no mapa

local GATILHOS = {
	Humanoid = true, AnimationController = true, Bone = true, Motor6D = true, Highlight = true, BillboardGui = true,
}
candidatos = {} -- [modelo] = { quando, tentativa }, para avaliar aos poucos
local placas = {} -- [modelo] = BillboardGui que fica fora dele e aponta para ele
alvos.letreiros, alvos.textosNovos = {}, {} -- [BillboardGui] e [texto] = true: podem ter o nome de um player
npcs = {} -- [modelo] = { humanoide, raiz }

-- O corpo pode estar em um modelo dentro do NPC; aqui acha o modelo de fora
function donoDoCorpo(modelo)
	if listaBranca.tem(modelo.Name) then
		return modelo
	end
	local dono, acima = modelo, modelo.Parent
	while acima and acima ~= workspace do
		if acima:IsA("Model") and (acima:FindFirstChildOfClass("Humanoid") or alvos.aprendido(acima)
			or acima:FindFirstChildOfClass("AnimationController")
			or lerNumero(acima, NOMES_VIDA)
			or Players:GetPlayerFromCharacter(acima)) then
			dono = acima
		end
		acima = acima.Parent
	end
	return dono
end

local function anotarCandidato(item)
	local classe = item.ClassName
	if classe == "Model" then
		local pai = item.Parent
		if not listaBranca.tem(item.Name) and (not pai or pai == workspace or not ehPista(pai.Name)) and not alvos.aprendido(item) then
			return
		end
	elseif not GATILHOS[classe] and not (item.Name == "Head" and item:IsA("BasePart")) then
		return
	end
	local modelo = modeloAcima(item)
	if classe == "Highlight" then
		if item:IsDescendantOf(pastaEsp) then
			return -- contorno do próprio script
		end
		modelo = item.Adornee and modeloAcima(item.Adornee) or modelo
		if modelo then
			destacados[modelo] = item
		end
	elseif classe == "BillboardGui" then
		alvos.letreiros[item] = true
	elseif classe == "TextLabel" and alvos.lendoNomes then
		alvos.textosNovos[item] = true
	end
	if classe == "BillboardGui" and item.Adornee then
		modelo = modeloAcima(item.Adornee) or modelo
		if modelo then
			placas[modelo] = item
		end
	end
	if modelo and not candidatos[modelo] then
		candidatos[modelo] = { quando = os.clock() + 0.5, tentativa = 1 } -- espera o corpo carregar
	end
end
table.insert(conexoes, workspace.DescendantAdded:Connect(anotarCandidato))
table.insert(conexoes, workspace.DescendantRemoving:Connect(function(item)
	candidatos[item] = nil
	npcs[item] = nil
	destacados[item], placas[item], alvos.letreiros[item] = nil, nil, nil
end))
-- contornos e placas de vida também podem ficar guardados na tela do player
table.insert(conexoes, playerGui.DescendantAdded:Connect(function(item)
	if item.ClassName == "TextLabel" and alvos.lendoNomes then
		alvos.textosNovos[item] = true
	elseif (item.ClassName == "Highlight" or item.ClassName == "BillboardGui") and item.Adornee then
		anotarCandidato(item)
	end
end))
local function olharTudo()
	for i, item in ipairs(workspace:GetDescendants()) do
		if i % 1500 == 0 then
			task.wait() -- mapa grande: um pedaço por quadro
			if not guiEsp.Parent then
				return -- o menu foi fechado
			end
		end
		if item.Parent then
			anotarCandidato(item)
		end
	end
end
task.spawn(olharTudo)

-- Mudou o que foi ensinado: avalia de novo tudo o que não é NPC comum
function alvos.esquecerCorpos()
	for modelo, info in pairs(npcs) do
		if info.aprendido or info.mexer then
			npcs[modelo] = nil
		end
	end
	alvos.trocados, alvos.semDono = {}, {}
	task.spawn(olharTudo)
end

-- Avalia no máximo 2 milésimos de segundo por vez, para não travar
function avaliarCandidatos()
	local inicio = os.clock()
	for modelo, espera in pairs(candidatos) do
		if os.clock() - inicio > 0.002 then
			break
		end
		if inicio >= espera.quando then
			local depois = nil
			if modelo:IsDescendantOf(workspace) then
				local dono = donoDoCorpo(modelo)
				local sim, humanoide, corpo, mexer = reconhecerNpc(dono)
				if npcs[dono] and npcs[dono].soEste then
					depois = nil -- marcado na mão: não precisa avaliar
				elseif sim then
					npcs[dono] = npcs[dono] or { mexer = mexer }
					npcs[dono].humanoide, npcs[dono].corpo = humanoide, corpo or 1
					npcs[dono].aprendido = alvos.aprendido(dono)
					npcs[dono].manual = listaBranca.tem(dono.Name)
				else
					npcs[dono] = nil -- antes parecia um NPC, agora virou um grupo
					if espera.tentativa == 1 then
						depois = { quando = inicio + 5, tentativa = 2 } -- pode ter faltado carregar algo
					end
				end
			end
			candidatos[modelo] = depois
		end
	end
end

-- Arma ou corpo dentro de um NPC ou player já marcado não ganha outra marca
local function dentroDeOutro(modelo, info)
	local acima = modelo.Parent
	while acima and acima ~= workspace do
		local fora = npcs[acima]
		if fora and info.humanoide and not fora.humanoide then
			fora.recipiente = true -- o de dentro tem Humanoid e o de fora não: o de fora é só a caixa
		elseif (fora and not fora.recipiente) or (acima:IsA("Model") and Players:GetPlayerFromCharacter(acima)) then
			return true
		end
		acima = acima.Parent
	end
	return false
end

-- Alguns jogos escondem o personagem normal do player e usam outro corpo no lugar.
-- Esse corpo (e bicho ou objeto que pertence a um player) não é NPC.
corpoDePlayer = (function() -- função só para ter o seu próprio limite de variáveis locais
	-- dizem quem o corpo é
	local CAMPOS_DE_IDENTIDADE = {
		"UserId", "PlayerId", "PlayerUserId", "CharacterOwnerUserId", "PlayerName", "Username",
	}
	-- dizem só quem cuida dele: muitos jogos marcam assim o player que move ou é o alvo do NPC
	local CAMPOS_DE_DONO = { "OwnerUserId", "OwnerId", "Player", "Owner", "OwnerName", "Controller", "ControlledBy" }
	local PASTAS_DE_PLAYER = { players = true, playercharacters = true, playermodels = true, jogadores = true }
	local PALAVRAS_DE_CORPO = { "char", "body", "rig", "morph", "avatar", "corpo" }

	-- Dados dos players do servidor, refeitos 1 vez por segundo e usados por todos os NPCs
	local lista, corpos, refazerEm = {}, {}, 0

	-- Alguma parte do corpo normal aparece? O seu fica invisível só para você em 1ª pessoa, e isso não conta.
	local function aparece(corpo, meu)
		if not corpo or not corpo:IsDescendantOf(workspace) then
			return false
		end
		local vistas = 0
		for _, item in ipairs(corpo:GetChildren()) do
			if item:IsA("BasePart") and item.Transparency < 0.9 and (meu or item.LocalTransparencyModifier < 0.9) then
				vistas = vistas + 1
			end
		end
		return vistas >= 2
	end

	-- O jogo usa corpo próprio para todo mundo? Vale quando o seu também está escondido, por 3 segundos.
	local trocaDesde, trocaGeral = nil, false
	local euLonge = false -- o seu corpo normal não é o que a câmera segue
	-- O jogo não deixa no seu aparelho o personagem dos outros, só o seu. O corpo deles é montado pelo próprio jogo,
	-- sem nome nenhum. Vale quando falta o personagem de metade dos players por 3 segundos.
	local semCorpo, faltaDesde, quantosFaltam, avatares = false, nil, 0, setmetatable({}, { __mode = "k" })
	local function conferirTroca()
		local outros, faltam, eu = 0, 0, nil
		quantosFaltam = 0
		for _, dados in ipairs(lista) do
			if dados.player == jogador then
				eu = dados
			else
				outros = outros + 1
				faltam = faltam + (dados.escondido and 1 or 0)
				quantosFaltam = quantosFaltam + (dados.semNada and 1 or 0)
				-- guardados todos no mesmo canto: ali não tem ninguém de verdade
				dados.guardado = false
				for _, outro in ipairs(dados.sumido and dados.posicao and lista or {}) do
					if outro ~= dados and outro.sumido and outro.posicao and (outro.posicao - dados.posicao).Magnitude < 6 then
						dados.guardado = true
						break
					end
				end
			end
		end
		if outros > 0 and quantosFaltam * 2 >= outros then
			faltaDesde = faltaDesde or os.clock()
			semCorpo = semCorpo or os.clock() - faltaDesde >= 3
		elseif quantosFaltam * 4 < outros or outros == 0 then
			faltaDesde, semCorpo = nil, false
		end
		local camera = workspace.CurrentCamera
		local meuLonge = eu and camera and (eu.sumido or not eu.posicao
			or math.min((eu.posicao - camera.CFrame.Position).Magnitude, (eu.posicao - camera.Focus.Position).Magnitude) > 60)
		euLonge = meuLonge and true or false
		if meuLonge and outros > 0 and faltam * 2 >= outros then
			trocaDesde = trocaDesde or os.clock()
			trocaGeral = trocaGeral or os.clock() - trocaDesde >= 3
		elseif eu and not meuLonge then
			trocaDesde, trocaGeral = nil, false
		end
	end

	local function dadosDe(player)
		for _, dados in ipairs(lista) do
			if dados.player == player then
				return dados
			end
		end
		return nil
	end

	local function atualizarPlayers()
		if os.clock() < refazerEm then
			return
		end
		refazerEm = os.clock() + 1
		lista, corpos = {}, {}
		for _, outro in ipairs(Players:GetPlayers()) do
			local corpo = outro.Character
			local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
			local cabeca = corpo and corpo:FindFirstChild("Head")
			local sumido = not aparece(corpo, outro == jogador)
			table.insert(lista, {
				player = outro,
				sumido = sumido, -- não tem corpo normal, ou ele está todo invisível
				semNada = not corpo or not corpo:IsDescendantOf(workspace),
				-- personagem normal escondido: o player deve estar usando outro corpo
				escondido = sumido or not raiz or raiz.Anchored
					or (outro ~= jogador and cabeca ~= nil and cabeca:IsA("BasePart") and cabeca.Transparency >= 0.9),
				nome = outro.Name,
				id = outro.UserId,
				idTexto = tostring(outro.UserId),
				apelido = not PISTAS[soLetras(outro.DisplayName)] and outro.DisplayName or nil,
				posicao = raiz and raiz.Position,
			})
			-- o player guarda uma referência ao corpo que está usando ("Target" ou "Quest" não contam)
			for _, item in ipairs(outro:GetChildren()) do
				if item:IsA("ObjectValue") and item.Value then
					local nome = soLetras(item.Name)
					for _, palavra in ipairs(PALAVRAS_DE_CORPO) do
						if nome:find(palavra, 1, true) then
							local parte = item.Value
							while parte and parte ~= workspace and parte ~= game do
								corpos[parte] = lista[#lista]
								parte = parte.Parent
							end
							break
						end
					end
				end
			end
		end
		conferirTroca()
	end

	-- Se o valor aponta para um player do servidor, devolve os dados dele
	local function qualPlayer(valor)
		if typeof(valor) == "Instance" then
			local player = valor:IsA("Player") and valor or Players:GetPlayerFromCharacter(valor)
			valor = player and player.UserId
		end
		for _, outro in ipairs(lista) do
			if valor == outro.id or valor == outro.idTexto or valor == outro.nome then
				return outro
			end
		end
		return nil
	end

	local function lerCampos(modelo, campos)
		for _, campo in ipairs(campos) do
			local outro = qualPlayer(modelo:GetAttribute(campo))
			local objeto = not outro and modelo:FindFirstChild(campo)
			if objeto and objeto:IsA("ValueBase") then
				outro = qualPlayer(objeto.Value)
			end
			if outro then
				return outro
			end
		end
		return nil
	end

	-- O nome que o jogo escreve em cima do corpo. Devolve de quem é, e se tem alguma placa aparecendo.
	local function pelaPlaca(modelo)
		local guis, achou, aparecendo = { placas[modelo] }, nil, false
		for _, item in ipairs(modelo:GetDescendants()) do
			if item:IsA("BillboardGui") then
				table.insert(guis, item)
			end
		end
		for _, gui in ipairs(guis) do
			for _, item in ipairs(gui:GetDescendants()) do
				if item:IsA("TextLabel") or item:IsA("TextButton") then
					local escrito = item.Text:gsub("<[^>]->", ""):match("^%s*(.-)%s*$"):lower()
					if #escrito >= 2 then
						aparecendo = aparecendo or not tonumber((escrito:gsub("[%s%%/hpHP]", ""))) and gui.Enabled and item.Visible and item.TextTransparency < 0.95
						for _, outro in ipairs(lista) do
							if escrito == outro.nome:lower() or outro.apelido and escrito == outro.apelido:lower() then
								achou = achou or outro
							end
						end
					end
				end
			end
		end
		return achou, aparecendo
	end

	-- Devolve se é de um player e, quando dá para saber, os dados de quem
	local function temVinculo(modelo, humanoide, placaDe)
		if Players:GetPlayerFromCharacter(modelo) then
			return true
		end
		local dono = corpos[modelo] or lerCampos(modelo, CAMPOS_DE_IDENTIDADE)
		if dono then
			return true, dono
		end
		dono = lerCampos(modelo, CAMPOS_DE_DONO)
		if dono and dono.escondido then
			return true, dono
		end

		-- nome do player no modelo ("kylo", "kylo_Body") ou no nome que aparece em cima dele
		local nome, exibido = modelo.Name, humanoide and humanoide.DisplayName
		for _, outro in ipairs(lista) do
			if nome == outro.nome or nome == outro.idTexto
				or (#outro.nome >= 5 and nome:find(outro.nome, 1, true))
				or (outro.apelido and (nome == outro.apelido or exibido == outro.apelido)) then
				return true, outro
			end
		end
		if placaDe and placaDe.escondido then
			return true, placaDe
		end

		-- pasta com o nome do player ou pasta só de players
		local acima = modelo.Parent
		while acima and acima ~= workspace do
			local daPasta = qualPlayer(acima.Name)
			if daPasta or PASTAS_DE_PLAYER[soLetras(acima.Name)] then
				return true, daPasta
			end
			acima = acima.Parent
		end
		return false
	end

	-- Corpo que anda exatamente junto com um player é dele, mesmo sem nenhum nome ligando os dois
	local function grudadoEmPlayer(posicao)
		for _, outro in ipairs(lista) do
			if outro.posicao and (outro.posicao - posicao).Magnitude < 1.5 then
				return outro
			end
		end
		return nil
	end

	function alvos.contarComigo(info, camera)
		local agora = os.clock()
		if agora >= (info.comigoEm or 0) then
			info.comigoEm = agora + 0.5
			local onde = info.raiz.Position
			local perto = math.min((onde - camera.CFrame.Position).Magnitude, (onde - camera.Focus.Position).Magnitude)
			info.comigo = perto < 4 and (info.comigo or 0) + 1 or perto < 9 and info.comigo or 0
		end
	end
	function alvos.longeDoMeu()
		return euLonge
	end

	-- Parado, preso no lugar e com nome de vitrine
	local function ehVitrine(modelo, info)
		local raiz = info.raiz
		if info.saiuDoLugar or not raiz or not raiz.Anchored then
			return false
		end
		info.nasceuEm = info.nasceuEm or raiz.Position
		info.saiuDoLugar = (raiz.Position - info.nasceuEm).Magnitude > 3 or nil
		if info.vitrine == nil then
			info.vitrine = alvos.nomeDeVitrine(modelo:GetFullName())
		end
		return info.vitrine and not info.saiuDoLugar
	end

	-- Corpo de gente, com roupa ou acessório de avatar, fora de pasta de bicho ou de cadáver
	local function pareceAvatar(modelo, info)
		local agora = os.clock()
		if agora < (info.avatarEm or 0) then
			return info.avatar
		end
		-- acabou de aparecer: a roupa pode chegar um pouco depois
		info.avatarVezes = (info.avatarVezes or 0) + 1
		info.avatarEm = agora + (info.avatarVezes < 8 and 0.4 or 4 + math.random())
		info.avatar = false
		if info.manual or (info.corpo or 1) < 4 or not (modelo:FindFirstChild("Right Arm") or modelo:FindFirstChild("RightUpperArm")) then
			return false
		end
		local acima = modelo
		while acima and acima ~= workspace do
			local nome = soLetras(acima.Name)
			for _, palavra in ipairs({ "npc", "enem", "zomb", "mob", "monster", "boss", "corpse", "cadaver", "ragdoll", "dead", "dummy", "bot" }) do
				if nome:find(palavra, 1, true) and nome ~= "bottom" then
					return false
				end
			end
			acima = acima.Parent
		end
		if not info.humanoide then
			info.avatar = true -- corpo inteiro montado pelo jogo: a roupa vem pintada nas peças
			return true
		end
		local tipos, quantos = {}, info.humanoide:FindFirstChildOfClass("HumanoidDescription") and 1 or 0
		for _, item in ipairs(modelo:GetChildren()) do
			local tipo = item:IsA("Accessory") and "Accessory" or item:IsA("Clothing") and item.ClassName or item:IsA("BodyColors") and "BodyColors"
			if tipo and not tipos[tipo] then
				tipos[tipo], quantos = true, quantos + 1
			end
		end
		info.avatar = quantos >= 2
		return info.avatar
	end

	-- Sem personagem para ninguém: o corpo de avatar solto no mapa é de um player. Se tiver bem mais corpos do que
	-- players faltando, são NPCs com roupa.
	local function corpoDeQuemFalta(modelo, info)
		if not faltaDesde or not pareceAvatar(modelo, info) then
			return false
		end
		local agora, quantos = os.clock(), 0
		avatares[modelo] = agora -- já conta durante os 3 segundos de espera
		if not semCorpo then
			return false
		end
		for _, em in pairs(avatares) do
			quantos = quantos + (agora - em < 1 and 1 or 0)
		end
		return quantos <= quantosFaltam + 2
	end

	function alvos.comoEstao()
		local quantos = 0
		for _, em in pairs(avatares) do
			quantos = quantos + (os.clock() - em < 1 and 1 or 0)
		end
		return string.format("sem personagem: %d (%s), corpos de avatar: %d, troca geral %s, meu corpo longe %s", quantosFaltam,
			semCorpo and "jogo esconde" or "normal", quantos, tostring(trocaGeral), tostring(euLonge))
	end

	-- Guarda o corpo que é de player mas não é o Character dele. Devolve true se é gente, e não NPC.
	local function guardarCorpo(modelo, info, dePlayer, camera)
		if ehVitrine(modelo, info) then
			return true -- não é ninguém
		end
		local dono = info.de or info.peloNome and dadosDe(info.peloNome) or (info.grudado or 0) >= 3 and info.colado or nil
		if info.normal then
			return false -- é o Character mesmo
		elseif dono and dono.player == jogador then
			alvos.meuCorpo = modelo
			return true
		end
		local quem = dono and dono.player
		if not quem and not dePlayer and not info.aprendido and not trocaGeral and not corpoDeQuemFalta(modelo, info) then
			return false
		elseif (info.corpo or 1) < 2 and not info.aprendido then
			return false -- arma ou enfeite
		end
		local agora = os.clock()
		local dados = info.dados or { personagem = modelo }
		info.dados = dados
		dados.raiz, dados.humanoide, dados.placa, dados.corpo = info.raiz, info.humanoide, info.placa == true, info.corpo or 1
		dados.avaliado, dados.cor = info.votos ~= nil, info.cor
		if (info.votos or 0) ~= 0 then
			dados.placa = info.votos > 0
		end
		if quem then
			local antes = alvos.trocados[quem]
			if not antes or antes.personagem == modelo or agora - antes.em > 1 or antes.corpo < dados.corpo then
				dados.em = agora
				alvos.trocados[quem] = dados
			end
			if alvos.trocados[quem] == dados then
				alvos.semDono[modelo] = nil -- agora tem dono
			end
			return true
		end
		-- sem dono: o que fica junto da sua câmera é você
		alvos.contarComigo(info, camera)
		dados.talvezEu = (info.comigo or 0) > 0
		if (info.comigo or 0) >= 3 then
			alvos.meuCorpo = modelo
		else
			dados.em = agora
			alvos.semDono[modelo] = dados
		end
		return true
	end
	alvos.guardarCorpo = guardarCorpo

	-- O corpo que está no lugar do normal, se o normal estiver escondido ou em outro canto
	function alvos.trocado(player)
		local troca = alvos.trocados[player]
		if not troca or os.clock() - troca.em > 1 or not troca.raiz.Parent or troca.personagem == player.Character then
			return nil
		end
		local corpo = player.Character
		local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
		local dados = dadosDe(player)
		if not raiz or dados and dados.sumido
			or (trocaGeral or euLonge or dados and dados.escondido) and (raiz.Position - troca.raiz.Position).Magnitude > 8 then
			return troca -- com o corpo normal à vista, o outro com o nome dele é cadáver, cópia ou bicho
		end
		return nil
	end

	-- Sem times para ler: se só alguns corpos têm o nome em cima, esses são os aliados
	function alvos.soUnsTemNome()
		local com, sem = false, false
		for _, grupo in ipairs({ alvos.trocados, alvos.semDono }) do
			for _, dados in pairs(grupo) do
				if os.clock() - dados.em < 1 then
					com, sem = com or dados.placa == true, sem or not dados.placa
				end
			end
		end
		return com and sem
	end

	---------- Nomes que o jogo desenha em cima dos corpos
	-- Em muitos FPS só o aliado tem o nome em cima. O texto pode estar no corpo, em um ponto solto do mapa ou
	-- na tela. Então procura todo texto com o nome de um player e vê qual corpo está debaixo dele.
	local etiquetas = {} -- [TextLabel] = true
	local exatos, exatosDe = {}, nil -- [nome em minúsculas] = dados do player
	local lerEm, procurarEm = 0, 0

	local function deQuemEh(escrito, pedaco)
		if exatosDe ~= lista then
			exatos, exatosDe = {}, lista
			for _, outro in ipairs(lista) do
				exatos[outro.nome:lower()] = outro
				if outro.apelido then
					exatos[outro.apelido:lower()] = exatos[outro.apelido:lower()] or outro
				end
			end
		end
		if #escrito < 2 or #escrito > 200 then
			return nil
		end
		escrito = escrito:gsub("<[^>]->", ""):match("^%s*(.-)%s*$"):lower()
		if exatos[escrito] or not pedaco then
			return exatos[escrito]
		end
		for nome, outro in pairs(exatos) do -- "[CLÃ] Fulano", "Fulano 100 HP"
			if #nome >= 3 and escrito:find("%f[%w_]" .. nome:gsub("%p", "%%%0") .. "%f[^%w_]") then
				return outro
			end
		end
		return nil
	end

	local function guardarTexto(item, pedaco)
		if (item:IsA("TextLabel") or item:IsA("TextButton")) and deQuemEh(item.Text, pedaco)
			and not item:IsDescendantOf(gui) and not item:IsDescendantOf(guiEsp) and not item:IsDescendantOf(pastaEsp) then
			etiquetas[item] = true
		end
	end

	local function ondeFica(ancora)
		if not ancora then
			return nil
		elseif ancora:IsA("Attachment") then
			return ancora.WorldPosition
		elseif ancora:IsA("BasePart") then
			return ancora.Position
		end
		return ancora:IsA("Model") and ancora:GetPivot().Position or nil
	end

	local corDaEtiqueta, aVista
	-- "azul" ou "vermelho", que são as cores de time mais comuns
	local function corDe(cor)
		if cor.R > 0.3 and cor.R > 1.7 * math.max(cor.G, cor.B) then
			return "vermelho"
		end
		return cor.B > 0.3 and cor.B > 1.4 * math.max(cor.R, cor.G) and "azul" or nil
	end

	alvos.corDe = corDe
	function alvos.corDaEtiqueta(item)
		return corDaEtiqueta(item)
	end
	function alvos.aVista(camera, modelo, ponto)
		return aVista(camera, { modelo = modelo }, ponto)
	end

	-- A cor do time em um texto: a dele, ou a da linha do placar em que está
	function corDaEtiqueta(item)
		local cor, acima = corDe(item.TextColor3), item
		for _ = 1, 6 do
			if cor or not acima or acima == playerGui then
				break
			elseif acima:IsA("GuiObject") and acima.BackgroundTransparency < 0.95 then
				cor = corDe(acima.BackgroundColor3)
			end
			local nome = acima.Name:lower()
			cor = cor or (nome == "blue" or nome:find("blueteam", 1, true) or nome:find("teamblue", 1, true) or nome:find("azul", 1, true)) and "azul"
				or (nome == "red" or nome:find("redteam", 1, true) or nome:find("teamred", 1, true) or nome:find("vermelho", 1, true)) and "vermelho" or nil
			acima = acima.Parent
		end
		return cor
	end

	-- Os nomes que estão aparecendo agora: { player, lugar no mapa } ou { player, x, y na tela }
	local function nomesAgora(tela)
		local nomes = {}
		for item in pairs(etiquetas) do
			local dono = item:IsDescendantOf(game) and deQuemEh(item.Text, true)
			if not dono then
				etiquetas[item] = nil
			elseif dono.player ~= jogador and item.TextTransparency < 0.95 then
				local letreiro = item:FindFirstAncestorWhichIsA("BillboardGui")
				if letreiro then
					local lugar = letreiro.Enabled and miraDoJogo.visivel(item) and ondeFica(letreiro.Adornee or letreiro.Parent)
					if lugar then
						table.insert(nomes, { player = dono.player, cor = corDe(item.TextColor3), lugar = lugar + letreiro.StudsOffsetWorldSpace + letreiro.StudsOffset * Vector3.new(0, 1, 0) })
					end
				elseif miraDoJogo.visivel(item) then
					local x, y = miraDoJogo.centroDe(item)
					if x > 0 and y > 0 and x < tela.X and y < tela.Y then
						table.insert(nomes, { player = dono.player, cor = corDe(item.TextColor3), x = x, y = y, item = item })
					end
				end
			end
		end
		return nomes
	end

	-- Letras feitas de imagem não têm texto para ler. Aí vale qualquer desenho que ande junto com a cabeça:
	-- letreiro do mapa com texto ou imagem, ou peça da tela que muda de lugar.
	local soltos, antesEm, nomeVistoEm = {}, {}, -99 -- soltos = [peça da tela] = true: já se mexeu
	local comecouEm = setmetatable({}, { __mode = "k" }) -- [peça] = x da primeira vez em cima de uma cabeça
	local moldes = setmetatable({}, { __mode = "k" }) -- [pai ou avô] = { [nome da peça] = true }: ali ficam nomes de gente
	local function ehMolde(item)
		local chave = item.ClassName .. "/" .. item.Name
		for _, acima in ipairs({ item.Parent, item.Parent and item.Parent.Parent }) do
			if moldes[acima] and moldes[acima][chave] then
				return true
			end
		end
		return false
	end
	-- Esta peça ficou em cima de uma cabeça enquanto se mexia: as irmãs dela também são nomes
	local function virarMolde(item)
		local chave = item.ClassName .. "/" .. item.Name
		for _, acima in ipairs({ item.Parent, item.Parent and item.Parent.Parent }) do
			if acima and acima ~= playerGui then
				moldes[acima] = moldes[acima] or {}
				moldes[acima][chave] = true
			end
		end
	end
	local function procurarSoltos(tela)
		local agora = {}
		for _, item in ipairs(playerGui:GetDescendants()) do
			if (item:IsA("ImageLabel") or item:IsA("TextLabel")) and not etiquetas[item] then
				local tamanho = item.AbsoluteSize
				if item:IsA("TextLabel") and (#item.Text < 2 or tonumber((item.Text:gsub("[%s%%/%+%-]", "")))) then
					tamanho = Vector2.new(0, 0) -- vida ou dano, que o inimigo também mostra
				end
				if tamanho.Y > 2 and tamanho.Y < tela.Y * 0.2 and tamanho.X < tela.X * 0.5 and not item:IsDescendantOf(gui) and not item:IsDescendantOf(guiEsp)
					and not item:FindFirstAncestorWhichIsA("BillboardGui") then
					local canto = item.AbsolutePosition
					local antes = antesEm[item]
					agora[item] = antes or canto -- compara com o primeiro lugar em que apareceu
					if antes and (math.abs(antes.X - canto.X) + math.abs(antes.Y - canto.Y)) > 6 or not soltos[item] and ehMolde(item) then
						soltos[item] = soltos[item] or 0
					end
				end
			elseif item:IsA("BillboardGui") then
				alvos.letreiros[item] = true
			end
		end
		antesEm = agora
		for item in pairs(soltos) do
			if not agora[item] then
				soltos[item] = nil
			end
		end
	end

	local function corDoDesenho(item)
		return corDe(item:IsA("ImageLabel") and item.ImageColor3 or item.TextColor3)
	end

	-- Mesma lista de nomesAgora, mas sem saber de quem é
	local function desenhosAgora(tela)
		local nomes, pecas, quantos = {}, {}, 0
		for letreiro in pairs(alvos.letreiros) do
			local lugar = letreiro.Parent and letreiro.Enabled and not letreiro:IsDescendantOf(guiEsp) and not letreiro:IsDescendantOf(pastaEsp)
				and ondeFica(letreiro.Adornee or letreiro.Parent)
			for _, item in ipairs(lugar and letreiro:GetDescendants() or {}) do
				-- número solto costuma ser vida, que o inimigo também tem
				if (item:IsA("ImageLabel") or item:IsA("TextLabel") and #item.Text >= 2 and not tonumber((item.Text:gsub("[%s%%/]", "")))) and miraDoJogo.visivel(item) then
					table.insert(nomes, { cor = corDoDesenho(item), lugar = lugar + letreiro.StudsOffsetWorldSpace + letreiro.StudsOffset * Vector3.new(0, 1, 0) })
					break
				end
			end
		end
		for item in pairs(soltos) do
			if quantos < 80 and item:IsDescendantOf(playerGui) and miraDoJogo.visivel(item) then
				quantos = quantos + 1
				local x, y = miraDoJogo.centroDe(item)
				if x > 0 and y > 0 and x < tela.X and y < tela.Y then
					table.insert(pecas, { cor = corDoDesenho(item), x = x, y = y, meio = item.AbsoluteSize.X / 2, item = item })
				end
			end
		end
		-- letra por letra: junta as vizinhas da mesma linha em um nome só
		table.sort(pecas, function(a, b)
			return a.x < b.x
		end)
		local juntos = {}
		for _, peca in ipairs(pecas) do
			local dono = nil
			for _, junto in ipairs(juntos) do
				if math.abs(junto.y - peca.y) < tela.Y * 0.012 and peca.x - peca.meio - junto.fim < tela.Y * 0.03 then
					dono = junto
				end
			end
			if not dono then
				dono = { y = peca.y, comeco = peca.x - peca.meio, cor = peca.cor, item = peca.item }
				table.insert(juntos, dono)
			end
			dono.fim = peca.x + peca.meio
		end
		for _, junto in ipairs(juntos) do
			table.insert(nomes, { cor = junto.cor, x = (junto.comeco + junto.fim) / 2, y = junto.y, desenho = true, item = junto.item })
		end
		return nomes
	end

	-- Dá para ver este ponto? Parede invisível e peça sem colisão do mapa não contam.
	function aVista(camera, corpo, ponto)
		local olho, ignorar = camera.CFrame.Position, { corpo.modelo, camera, jogador.Character or camera, alvos.meuCorpo or camera }
		for _ = 1, 6 do
			filtroRaio.FilterDescendantsInstances = ignorar
			local toque = workspace:Raycast(olho, ponto - olho, filtroRaio)
			if not toque then
				return true
			elseif toque.Instance.Transparency < 0.5 and toque.Instance.CanCollide then
				return false
			end
			table.insert(ignorar, toque.Instance)
		end
		return false
	end

	-- Aviso de morte e texto parado na tela também passam por cima de alguém. O nome de verdade anda junto com
	-- a cabeça. Devolve true (anda junto), false (não anda) ou nil (ninguém se mexeu ainda).
	local acompanha = setmetatable({}, { __mode = "k" }) -- [peça] = { x, y, modelo, altoX, altoY, junto }
	local function andaJunto(nome, corpo)
		local antes = acompanha[nome.item]
		local agora = { x = nome.x, y = nome.y, modelo = corpo.modelo, altoX = corpo.alto.X, altoY = corpo.alto.Y, junto = antes and antes.junto or 0 }
		if antes and antes.modelo == corpo.modelo then
			local corpoX, corpoY = corpo.alto.X - antes.altoX, corpo.alto.Y - antes.altoY
			local andou = math.sqrt(corpoX * corpoX + corpoY * corpoY)
			if andou > 3 then
				local fora = math.sqrt((nome.x - antes.x - corpoX) ^ 2 + (nome.y - antes.y - corpoY) ^ 2)
				agora.junto = fora <= math.max(3, andou * 0.5) and math.min(6, agora.junto + 1) or math.max(-3, agora.junto - 2)
			else
				agora.x, agora.y, agora.altoX, agora.altoY = antes.x, antes.y, antes.altoX, antes.altoY -- soma os passinhos
			end
		end
		acompanha[nome.item] = agora
		if agora.junto >= 2 then
			return true
		end
		return agora.junto < 0 and false or nil
	end

	-- 10 vezes por segundo, só em jogo que troca os corpos
	local function lerNomes(camera)
		local agora, tela = os.clock(), camera.ViewportSize
		if agora < lerEm then
			return
		end
		lerEm, alvos.lendoNomes = agora + 0.1, true
		if agora >= procurarEm then
			procurarEm = agora + (lados.corFixa() and 0.6 or 2)
			for letreiro in pairs(alvos.letreiros) do
				for _, item in ipairs(letreiro:GetDescendants()) do
					guardarTexto(item, true)
				end
			end
			for _, item in ipairs(playerGui:GetDescendants()) do
				guardarTexto(item, item:IsA("TextLabel") and #item.Text <= 24)
			end
			if agora - nomeVistoEm > 8 or lados.corFixa() then
				procurarSoltos(tela)
			end
			-- de que cor o placar mostra cada um, mesmo fechado
			alvos.corNoPlacar = {}
			for item in pairs(etiquetas) do
				local dono = item:IsDescendantOf(playerGui) and deQuemEh(item.Text, true)
				if dono and not alvos.corNoPlacar[dono.player] then
					alvos.corNoPlacar[dono.player] = corDaEtiqueta(item)
				end
			end
		end
		for item in pairs(alvos.textosNovos) do
			guardarTexto(item, #item.Text <= 24)
		end
		alvos.textosNovos = {}

		-- o alto de cada corpo, no mapa e na tela
		local nomes, corposDaVez = nomesAgora(tela), {}
		alvos.nomesNaTela, alvos.corposNaTela = #nomes, 0
		if agora - nomeVistoEm > 8 or lados.corFixa() then -- bot tem nome que não é de nenhum player
			for _, desenho in ipairs(desenhosAgora(tela)) do
				table.insert(nomes, desenho)
			end
		end
		alvos.nomesNaTela = #nomes
		for modelo, info in pairs(npcs) do
			if info.raiz and info.raiz.Parent and not info.normal and not info.recipiente
				and ((info.corpo or 1) >= 2 or info.humanoide or lados.corFixa()) and (info.comigo or 0) < 3 and modelo ~= alvos.meuCorpo then
				if agora >= (info.topoEm or 0) then
					info.topoEm = agora + 3
					local centro, tamanho = modelo:GetBoundingBox()
					info.topo = math.max(0.5, math.min(12, centro.Position.Y + tamanho.Y / 2 - info.raiz.Position.Y))
				end
				local lugar = info.raiz.Position
				local alto = camera:WorldToViewportPoint(lugar + Vector3.new(0, info.topo, 0))
				alvos.corposNaTela = alvos.corposNaTela + (alto.Z > 0 and 1 or 0)
				table.insert(corposDaVez, { modelo = modelo, info = info, lugar = lugar, alto = alto,
					altura = math.abs(camera:WorldToViewportPoint(lugar).Y - alto.Y), longe = (lugar - camera.CFrame.Position).Magnitude })
			end
		end
		-- cada nome fica com o corpo mais perto dele
		for _, nome in ipairs(nomes) do
			local melhor, menor = nil, math.huge
			for _, corpo in ipairs(corposDaVez) do
				local custo = nil
				if nome.lugar then
					local para = nome.lugar - corpo.lugar
					local lado = (para * Vector3.new(1, 0, 1)).Magnitude
					custo = lado < 3 and para.Y > -2 and para.Y < corpo.info.topo + 6 and lado or nil
				elseif corpo.alto.Z > 0 then
					local lado, sobe = math.abs(nome.x - corpo.alto.X), corpo.alto.Y - nome.y
					if lado < math.max(tela.Y * 0.03, corpo.altura * 0.6) and sobe < math.max(tela.Y * 0.14, corpo.altura * 1.3)
						and sobe > (nome.desenho and 0 or -math.max(tela.Y * 0.02, corpo.altura * 0.5)) then
						custo = lado + math.abs(sobe) * 0.5
					end
				end
				if custo and custo < menor and (not corpo.comNome or custo < corpo.custo) then
					melhor, menor = corpo, custo
				end
			end
			if melhor and nome.item and not ehMolde(nome.item) then
				local junto = andaJunto(nome, melhor)
				if not junto then
					melhor.duvida = junto == nil -- pode ser nome ou não: não conta nem a favor nem contra
					melhor = nil
				end
			end
			if melhor then
				melhor.nome, melhor.cor, melhor.custo, melhor.comNome = nome.player or melhor.nome, nome.cor, menor, true
				if nome.player then
					nomeVistoEm = agora
				elseif nome.item and soltos[nome.item] then
					-- dez vezes em cima de uma cabeça, e em mais de um lugar da tela
					local andou = nome.item.AbsolutePosition
					local conta = soltos[nome.item] + 1
					soltos[nome.item] = conta
					comecouEm[nome.item] = comecouEm[nome.item] or andou.X
					if conta >= 10 and math.abs(andou.X - comecouEm[nome.item]) > 12 and not ehMolde(nome.item) then
						virarMolde(nome.item)
					end
				end
			end
		end

		local sabe, maisLonge, comNome, semNome, raios = lados.porNome() or lados.corFixa() ~= nil, 0, false, false, 0
		local cores, atravessa = {}, false
		for _, corpo in ipairs(corposDaVez) do
			local info = corpo.info
			if corpo.comNome then
				-- nome que só aparece em quem está na mira não diz o lado
				local naMira = math.abs(corpo.alto.X - tela.X / 2) < tela.Y * 0.1 and math.abs(corpo.alto.Y - tela.Y / 2) < tela.Y * 0.15
				if sabe or not naMira or (info.votos or 0) > 0 then
					info.votos = math.min(8, math.max(0, info.votos or 0) + 1)
					maisLonge = math.max(maisLonge, corpo.longe)
				end
				info.longeComNome, info.semNomeDesde = math.max(info.longeComNome or 0, corpo.longe), nil
				if not naMira then
					alvos.nomeAte, alvos.nomeEm = math.max(alvos.nomeAte or 0, corpo.longe), agora
				end
				-- nome que aparece através da parede é marca de aliado: de inimigo nenhum jogo mostra
				if not sabe and not naMira and info.votos and info.votos >= 3 and raios < 4 then
					raios = raios + 1
					if not aVista(camera, corpo, corpo.lugar + Vector3.new(0, info.topo * 0.6, 0)) then
						info.atras = (info.atras or 0) + 1
						atravessa = atravessa or info.atras >= 8
					end
				end
				info.cor = corpo.cor or info.cor
				if corpo.nome then
					info.nomes = info.nomes or {}
					info.nomes[corpo.nome] = (info.nomes[corpo.nome] or 0) + 1
					if info.nomes[corpo.nome] >= 3 and info.nomes[corpo.nome] > (info.nomes[info.peloNome] or 0) then
						info.peloNome = corpo.nome
					end
				end
			end
			comNome = comNome or (info.votos or 0) >= 3
			if info.cor then
				cores[info.cor] = true
			end
		end
		for _, corpo in ipairs(corposDaVez) do
			local info, alto = corpo.info, corpo.alto
			local naTela = alto.Z > 0 and alto.X > tela.X * 0.03 and alto.X < tela.X * 0.97 and alto.Y > tela.Y * 0.05 and alto.Y < tela.Y * 0.95
			-- sem nome só diz algo se ele está à vista e mais perto do que alguém com nome
			local haPouco = agora - (alvos.nomeEm or -99) < 10
			local perto = corpo.longe <= math.max(maisLonge, haPouco and alvos.nomeAte or 0) * 1.1 or sabe and corpo.longe < 120
			if not corpo.comNome and (info.votos or 0) > 0 then
				-- era aliado e o nome sumiu. Se sumiram todos, deve ser a luneta ou um menu: espera 4 segundos
				info.semNomeDesde = info.semNomeDesde or agora
				perto = corpo.longe <= math.max(maisLonge, info.longeComNome or 0) * 1.1 and (maisLonge > 0 or agora - info.semNomeDesde > 4)
			end
			if not corpo.comNome and not corpo.duvida and naTela and perto and raios < 8 then
				raios = raios + 1
				if aVista(camera, corpo, corpo.lugar + Vector3.new(0, info.topo * 0.6, 0)) then
					info.votos = math.max(-8, (info.votos or 0) - 1)
				elseif sabe then
					info.votos = info.votos or 0
				end
			end
			semNome = semNome or (info.votos or 0) <= -5
			if (info.votos or 0) <= -3 then
				alvos.temSemNome = true
			elseif (info.votos or 0) >= 3 and not info.contado then
				info.contado = true
				alvos.quantosComNome = (alvos.quantosComNome or 0) + 1
			end
		end
		if euLonge and comNome then
			trocaGeral, trocaDesde = true, trocaDesde or agora -- tem nome de player em cima de corpo que não é o normal
		end
		-- nome azul em uns e vermelho em outros: quem diz o lado é a cor, e não ter ou não nome
		if cores.azul and cores.vermelho then
			alvos.duasCoresEm = agora
		elseif (comNome and semNome or atravessa) and not sabe and agora - (alvos.duasCoresEm or -99) > 30 then
			lados.aprendeuNome()
		end
	end

	-- Players que o jogo mostra com outro corpo, no mesmo formato da lista de NPCs. Nos jogos normais a lista
	-- é vazia e não custa nada.
	local gentes, gentesDe = {}, nil
	function alvos.gentes(camera)
		atualizarPlayers()
		-- jogo em que a arma já precisou do toque do script é um FPS com regras próprias: liga sozinho
		local precisa = trocaGeral or euLonge or lados.corFixa() ~= nil or cfg.giros[tostring(game.GameId)] ~= nil or cfg.corpos[tostring(game.GameId)] ~= nil
		for _, dados in ipairs(precisa and {} or lista) do
			precisa = precisa or dados.escondido and dados.player ~= jogador
		end
		if not precisa then
			alvos.lendoNomes, alvos.textosNovos = false, {}
			gentes, gentesDe = {}, nil
			return gentes
		end
		lerNomes(camera)
		npcsVivos(camera)
		if gentesDe == vivosEm then
			return gentes
		end
		gentes, gentesDe = {}, vivosEm
		local function por(dados, player)
			if os.clock() - dados.em > 0.6 or dados.talvezEu or not dados.raiz or not dados.raiz.Parent then
				return
			end
			local alvo = dados.alvo or { personagem = dados.personagem, gente = true }
			dados.alvo = alvo
			alvo.player, alvo.raiz, alvo.humanoide = player, dados.raiz, dados.humanoide
			alvo.vida, alvo.vidaMax, alvo.dados = dados.vida, dados.vidaMax, dados
			local sabe, pelo = false, nil
			alvo.aliado, sabe, pelo = lados.doCorpo(dados, player)
			-- acabou de aparecer: espera um instante para ver se vem um nome em cima
			dados.vistoEm = dados.vistoEm or os.clock()
			alvo.conferir = pelo == "nome" and not alvo.aliado and not dados.avaliado and os.clock() - dados.vistoEm < 0.3
			alvo.nome = player and player.DisplayName or sabe and (alvo.aliado and "Aliado" or "Inimigo") or "Jogador"
			table.insert(gentes, alvo)
		end
		for player, dados in pairs(alvos.trocados) do
			if player.Parent and alvos.trocado(player) then
				por(dados, player)
			end
		end
		for _, dados in pairs(alvos.semDono) do
			por(dados, nil)
		end
		return gentes
	end

	-- O corpo separado mais perto do meio do círculo
	function alvos.genteNoCirculo(camera)
		local melhor, menor = nil, math.huge
		for _, alvo in ipairs(camera and alvos.gentes(camera) or {}) do
			local centroX, centroY = miraDoJogo.centro(camera)
			if alvo.raiz.Parent and npcNoCirculo(camera, alvo, centroX, centroY, cfg.tamanho / 2) then
				local ponto = camera:WorldToViewportPoint(alvo.raiz.Position)
				local longe = (ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2
				if longe < menor then
					melhor, menor = alvo, longe
				end
			end
		end
		return melhor
	end

	-- Para o diagnóstico: o que o script sabe do jogo e o que está desenhado perto da cabeça de cada corpo
	function alvos.verCorpos(camera, limpar)
		atualizarPlayers()
		local linhas, tela, contagem = {}, camera.ViewportSize, 0
		table.insert(linhas, "troca geral " .. tostring(trocaGeral) .. ", meu corpo normal longe " .. tostring(euLonge) .. ", lendo " .. tostring(alvos.lendoNomes))
		for i, dados in ipairs(lista) do
			if i <= 10 then
				table.insert(linhas, (dados.player == jogador and "eu: " or "p: ") .. limpar(alvos.estadoDoPlayer(dados.player), 200))
			end
		end
		local quantos = { textos = 0, soltos = 0, letreiros = 0 }
		for nome, lote in pairs({ textos = etiquetas, soltos = soltos, letreiros = alvos.letreiros }) do
			for _ in pairs(lote) do
				quantos[nome] = quantos[nome] + 1
			end
		end
		table.insert(linhas, "textos " .. quantos.textos .. ", soltos " .. quantos.soltos .. ", letreiros " .. quantos.letreiros)
		local margem = game:GetService("GuiService"):GetGuiInset()
		for modelo, info in pairs(npcs) do
			local alto = info.raiz and info.raiz.Parent and camera:WorldToViewportPoint(info.raiz.Position + Vector3.new(0, info.topo or 2, 0))
			if alto and alto.Z > 0 and alto.X > 0 and alto.X < tela.X and alto.Y > 0 and alto.Y < tela.Y and contagem < 7 then
				contagem = contagem + 1
				table.insert(linhas, string.format("NA TELA %d: %s em %s, %d studs, votos %s, comigo %s", contagem, limpar(modelo.Name), limpar(modelo.Parent and modelo.Parent.Name or "-"),
					(info.raiz.Position - camera.CFrame.Position).Magnitude, tostring(info.votos), tostring(info.comigo)))
				local vistos = 0
				for _, sobe in ipairs({ 0.02, 0.05, 0.09 }) do
					local leu, itens = pcall(function()
						return playerGui:GetGuiObjectsAtPosition(alto.X - margem.X, alto.Y - tela.Y * sobe - margem.Y)
					end)
					for _, item in ipairs(leu and itens or {}) do
						if vistos < 6 and not item:IsDescendantOf(gui) and item.AbsoluteSize.X < tela.X * 0.5 then
							vistos = vistos + 1
							table.insert(linhas, "  tela: " .. item.ClassName .. " " .. limpar(item:GetFullName():sub(-90), 90) .. (item:IsA("TextLabel") and " \"" .. limpar(item.Text:sub(1, 30)) .. "\"" or ""))
						end
					end
				end
				for letreiro in pairs(alvos.letreiros) do
					local onde = letreiro.Parent and ondeFica(letreiro.Adornee or letreiro.Parent)
					if onde and (onde - info.raiz.Position).Magnitude < 9 and vistos < 9 then
						vistos = vistos + 1
						local dentro = {}
						for i, item in ipairs(letreiro:GetDescendants()) do
							if i <= 8 then
								table.insert(dentro, item.ClassName .. (item:IsA("TextLabel") and "\"" .. limpar(item.Text:sub(1, 20)) .. "\"" or ""))
							end
						end
						table.insert(linhas, "  letreiro: " .. limpar(letreiro:GetFullName():sub(-90), 90) .. (letreiro.Enabled and "" or " (desligado)") .. " { " .. table.concat(dentro, ", ") .. " }")
					end
				end
			end
		end
		return linhas
	end

	-- Para o diagnóstico: { texto na tela ou no mapa, aparecendo }, e os corpos
	function alvos.verNomes()
		return etiquetas, npcs
	end

	-- Este jogo esconde o corpo normal de todo mundo?
	function alvos.todosEscondidos()
		return trocaGeral
	end

	-- Corpo normal invisível, empilhado com os outros em um canto do mapa: não tem ninguém ali
	function alvos.guardado(player)
		atualizarPlayers()
		local dados = dadosDe(player)
		return dados ~= nil and dados.guardado == true
	end

	-- O que o diagnóstico mostra de cada player, sem o nome
	function alvos.estadoDoPlayer(player)
		local dados, corpo = dadosDe(player), player.Character
		local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
		return string.format("corpo normal: %s%s%s | corpo separado: %s", corpo and corpo.Parent and corpo.Parent:GetFullName() or "não tem",
			raiz and string.format(" em %d, %d, %d", raiz.Position.X, raiz.Position.Y, raiz.Position.Z) or " sem raiz",
			dados and (dados.sumido and ", invisível" or ", aparece") .. (dados.guardado and ", guardado" or "") or "",
			alvos.trocados[player] and alvos.trocados[player].personagem:GetFullName() or "não achei")
	end

	-- Devolve se é de player e se ainda está em dúvida
	return function(modelo, info)
		local agora = os.clock()
		atualizarPlayers()
		if agora >= (info.vinculoEm or 0) then
			info.vinculoEm = agora + 4 + math.random() * 2 -- cada NPC em um momento diferente
			local placaDe, aparecendo = pelaPlaca(modelo)
			info.placa = aparecendo
			info.normal = Players:GetPlayerFromCharacter(modelo) ~= nil
			info.vinculo, info.de = temVinculo(modelo, info.humanoide, placaDe)
		end
		if agora >= (info.grudadoEm or 0) then
			info.grudadoEm = agora + 1
			-- visto longe de todos 3 vezes seguidas, é um NPC de verdade: pode colar em você à vontade
			local colado = info.raiz ~= nil and not info.livre and grudadoEmPlayer(info.raiz.Position)
			info.colado = colado or nil
			info.grudado = colado and (info.grudado or 0) + 1 or 0
			info.longe = colado and 0 or (info.longe or 0) + 1
			info.livre = info.livre or (info.raiz ~= nil and info.longe >= 3)
		end
		return info.vinculo or info.grudado >= 3, info.grudado > 0
	end
end)()

-- Todos os NPCs vivos. A parte pesada roda 4 vezes por segundo; o ESP e a câmera usam a mesma lista.
local vivos = {}
vivosEm = 0

-- Nome do NPC. Muitos jogos dão um número ao modelo e guardam a espécie em outro lugar: atributo, valor,
-- placa, aviso de interação, pasta, peça, animação ou o molde no ReplicatedStorage. Só procura quando o
-- nome normal não serve, e guarda o que achou.
local nomeDoNpc = (function() -- função só para ter o seu próprio limite de variáveis locais
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local CAMPOS = { "displayname", "animalname", "animal", "species", "specie", "especie", "creaturename", "creature", "mobname",
		"mob", "npcname", "monstername", "monster", "entityname", "breed", "raca", "race", "animaltype", "creaturetype", "mobtype",
		"npctype", "entitytype", "modelname", "rigname", "kind", "name", "nome", "title", "type", "tipo", "class", "variant" }
	local NUMEROS = { "animalid", "speciesid", "creatureid", "mobid", "npcid", "typeid", "entityid", "id" }
	local ordemDe, ehNumero = {}, {}
	for i, nome in ipairs(CAMPOS) do
		ordemDe[nome] = i
	end
	for _, nome in ipairs(NUMEROS) do
		ehNumero[nome] = true
	end

	-- Palavras que não dizem qual é o bicho
	local GENERICO = {}
	for palavra in ([[model npc npcs animal animals animais rig humanoid character characters mob mobs enemy enemies entity entities
		creature creatures instance part meshpart mesh root rootpart body clone unit units monster monsters object item spawn spawns
		spawned spawner id uid guid new default test bot actor agent alive dead live active wild pet pets male female adult baby common
		uncommon rare epic legendary mythic hostile passive neutral friendly aggressive none nil null true false unknown idle walk run
		folder config data stats info settings workspace map world zone area region terrain forest island biome server client storage
		ignore debris assets models head torso arm leg left right upper lower hand foot primary handle hitbox collision humanoidrootpart
		health owner press hold tame feed skin hungry sleeping level energy the and killable huntable interactable tag name text label
		prey predator herbivore carnivore bichos criaturas inimigos vivo morto macho femea]]):gmatch("%a+") do
		GENERICO[palavra] = true
	end
	-- Para achar a espécie no meio do nome de uma peça, animação ou som
	local BICHO = {}
	for palavra in ([[deer wolf bear fox rabbit hare boar moose elk cow bull pig sheep ram horse chicken rooster hen duck goose swan goat
		lion lioness tiger elephant crocodile croc alligator gator snake python cobra spider tarantula turtle tortoise shark fish salmon
		trout bass tuna whale dolphin orca seal walrus otter beaver bird eagle owl hawk falcon vulture crow raven parrot turkey pheasant
		flamingo ostrich emu penguin frog toad lizard gecko iguana chameleon komodo dragon monkey gorilla ape chimp chimpanzee orangutan
		baboon panda cat dog dingo mouse rat squirrel hedgehog porcupine badger skunk raccoon weasel ferret mole bat bison buffalo ox yak
		zebra giraffe hippo hippopotamus rhino rhinoceros cheetah leopard jaguar panther puma cougar lynx bobcat ocelot hyena coyote
		jackal meerkat antelope gazelle impala oryx pronghorn caribou reindeer stag doe camel donkey mule llama alpaca kangaroo wallaby
		koala wombat platypus sloth anteater armadillo capybara tapir warthog mammoth sabertooth unicorn griffin phoenix crab lobster
		scorpion bee wasp ant beetle butterfly moth octopus squid jellyfish stingray dinosaur dino raptor velociraptor trex tyrannosaurus
		triceratops stegosaurus brachiosaurus spinosaurus allosaurus carnotaurus ankylosaurus parasaurolophus pteranodon pterodactyl
		dilophosaurus mosasaurus veado cervo lobo urso raposa coelho javali alce vaca touro porco ovelha cavalo galinha pato cabra leao
		tigre elefante jacare crocodilo cobra aranha tartaruga tubarao peixe passaro aguia coruja macaco gato cachorro rato onca capivara
		]]):gmatch("%a+") do
		BICHO[palavra] = true
	end

	local INVISIVEL = { [0xA0] = true, [0xAD] = true, [0x115F] = true, [0x1160] = true, [0x180E] = true, [0x2800] = true,
		[0x3000] = true, [0x3164] = true, [0xFEFF] = true, [0xFFA0] = true }

	-- "RedDeer_2" -> { "red", "deer" }
	local function palavras(nome)
		local lista = {}
		for palavra in nome:gsub("(%l)(%u)", "%1 %2"):gsub("(%u)(%u%l)", "%1 %2"):gmatch("[%a\128-\255]+") do
			table.insert(lista, palavra:lower())
		end
		return lista
	end

	-- Só o que aparece na tela: sem marcação, letra invisível e código no lugar do número de série
	local limpos, quantos = {}, 0
	local function limpar(nome)
		local pronto = limpos[nome]
		if pronto then
			return pronto
		end
		local texto = nome:gsub("<[^>]->", "")
		if utf8.len(texto) and texto:find("[\128-\255]") then
			local letras = {}
			for _, codigo in utf8.codes(texto) do
				if not INVISIVEL[codigo] and not (codigo >= 0x2000 and codigo <= 0x200F) and not (codigo >= 0x2028 and codigo <= 0x206F) then
					table.insert(letras, utf8.char(codigo))
				end
			end
			texto = table.concat(letras)
		end
		texto = texto:gsub("{?%x%x%x%x%x%x%x%x%-%x+%-%x+%-%x+%-%x+}?", "")
		texto = texto:gsub("[%s_%-#:%.]*%d%d%d%d+$", ""):gsub("^%d%d%d%d+[%s_%-#:%.]*", ""):gsub("^%s+", ""):gsub("%s+$", "")
		-- três números só saem de nome de bicho: "SCP-173" precisa deles
		local semFim = texto:match("^(.-)[%s_%-#:%.]*%d%d%d$")
		for _, palavra in ipairs(semFim and palavras(semFim) or {}) do
			if BICHO[palavra] then
				texto = semFim
			end
		end
		quantos = quantos + 1
		if quantos > 3000 then
			limpos, quantos = {}, 1
		end
		limpos[nome] = texto
		return texto
	end

	-- 2 = diz o que ele é; 1 = tem letras, mas é genérico ("Animal"); 0 = número, código ou vazio
	local function qualidade(nome)
		if nome == "" or #nome > 40 or (nome:find("^[%x%-]+$") and nome:find("%d") and #nome >= 6) then
			return 0
		end
		local nota = 0
		for _, palavra in ipairs(palavras(nome)) do
			if #palavra >= 3 or BICHO[palavra] or (#palavra == 2 and not nome:find("%d")) then
				nota = math.max(nota, GENERICO[palavra] and 1 or 2)
			end
		end
		return nota
	end

	local function dePlayer(nome)
		for _, player in ipairs(Players:GetPlayers()) do
			if nome == player.Name or nome == player.DisplayName then
				return true
			end
		end
		return false
	end

	local function bonito(nome)
		return (nome:gsub("_", " "):gsub("(%l)(%u)", "%1 %2"):gsub("%s+", " "))
	end

	local function serve(valor)
		if type(valor) ~= "string" then
			return nil
		end
		local nome = limpar(valor)
		return qualidade(nome) == 2 and not dePlayer(nome) and bonito(nome) or nil
	end

	local function bichoEm(nome)
		for _, palavra in ipairs(palavras(nome)) do
			if BICHO[palavra] then
				return palavra:sub(1, 1):upper() .. palavra:sub(2)
			end
		end
		return nil
	end

	-- Passa por atributos e valores do modelo, também em pastas
	local function camposDe(item, fundo, usar)
		for nome, valor in pairs(item:GetAttributes()) do
			usar(soLetras(nome), valor)
		end
		for _, filho in ipairs(item:GetChildren()) do
			if filho:IsA("ValueBase") then
				usar(soLetras(filho.Name), filho.Value)
			elseif fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) then
				camposDe(filho, fundo - 1, usar)
			end
		end
	end

	local function porCampo(modelo)
		local melhor, ordem, numero = nil, math.huge, nil
		camposDe(modelo, 2, function(nome, valor)
			if typeof(valor) == "Instance" then
				valor = valor.Name
			end
			local minha = ordemDe[nome]
			if minha and minha < ordem and serve(valor) then
				melhor, ordem = serve(valor), minha
			elseif ehNumero[nome] and (type(valor) == "number" or type(valor) == "string") then
				numero = tostring(valor)
			end
		end)
		return melhor, numero
	end

	-- O texto da placa sem nível, vida e distância
	local function daPlaca(texto)
		texto = texto:gsub("<[^>]->", ""):gsub("%b[]", ""):gsub("%b()", ""):gsub("[\r\n].*", "")
		texto = texto:gsub("%f[%a][Ll][Ee]?[Vv][Ee]?[Ll]?%.?%s*%d+", ""):gsub("%f[%a][Nn][íi]vel%s*%d+", "")
		texto = texto:gsub("%d+%s*/%s*%d+", ""):gsub("%d+%s*[Hh][Pp]", ""):gsub("[%d%%|:/%-]+", " ")
		return texto:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	end

	-- Moldes do ReplicatedStorage: qual modelo com nome usa cada malha. Lê aos poucos, uma vez, para não travar.
	local moldes, porNumero, pedido = {}, {}, false
	local function lerMoldes()
		if pedido then
			return
		end
		pedido = true
		task.spawn(function()
			for i, item in ipairs(ReplicatedStorage:GetDescendants()) do
				if i % 400 == 0 then
					task.wait()
				end
				local malha = item:IsA("MeshPart") and item.MeshId or item:IsA("SpecialMesh") and item.MeshId
				if malha and malha ~= "" and not moldes[malha] then
					local acima = item.Parent
					while acima and acima ~= ReplicatedStorage do
						if acima:IsA("Model") and serve(acima.Name) then
							moldes[malha] = serve(acima.Name)
							break
						end
						acima = acima.Parent
					end
				elseif item.Name:find("^%d+$") and not porNumero[item.Name] then
					local pai = item.Parent.Name:lower() -- "Animals.7", "MobData.12"
					for _, palavra in ipairs({ "animal", "creature", "mob", "npc", "species", "monster", "enem" }) do
						if pai:find(palavra, 1, true) then
							porNumero[item.Name] = item
						end
					end
				end
			end
		end)
	end

	local function procurar(modelo, humanoide)
		local nome, numero = porCampo(modelo)
		if nome then
			return nome
		end
		lerMoldes()
		local dentro = modelo:GetDescendants()
		local gente = modelo:FindFirstChild("Right Arm") or modelo:FindFirstChild("RightUpperArm")
		local daTela, malhas = nil, {}
		for _, item in ipairs(dentro) do
			if item:IsA("ProximityPrompt") and serve(item.ObjectText) then
				return serve(item.ObjectText)
			elseif item:IsA("TextLabel") and item:FindFirstAncestorOfClass("BillboardGui") then
				local texto = serve(daPlaca(item.Text))
				local chave = soLetras(item.Name)
				if texto and (not daTela or chave:find("name", 1, true) or chave:find("nome", 1, true)) then
					daTela = texto
				end
			elseif (item:IsA("MeshPart") or item:IsA("SpecialMesh")) and item.MeshId ~= "" then
				table.insert(malhas, item.MeshId)
			end
		end
		if daTela then
			return daTela
		end
		for _, malha in ipairs(malhas) do
			if moldes[malha] then
				return moldes[malha]
			end
		end
		-- uma palavra que é nome de bicho, em pasta, tag, peça, som ou animação
		local nomes, acima = {}, modelo.Parent
		for _ = 1, 3 do
			if acima and acima ~= workspace and acima ~= game then
				table.insert(nomes, acima.Name)
				acima = acima.Parent
			end
		end
		local tags = CollectionService:GetTags(modelo)
		for _, tag in ipairs(tags) do
			table.insert(nomes, tag)
		end
		for _, item in ipairs(gente and {} or dentro) do -- o "Bat" na mão de uma pessoa não é um morcego
			table.insert(nomes, item.Name)
		end
		local dono = humanoide or modelo:FindFirstChildOfClass("AnimationController")
		local animador = dono and dono:FindFirstChildOfClass("Animator")
		for _, faixa in ipairs(animador and not gente and animador:GetPlayingAnimationTracks() or {}) do
			table.insert(nomes, faixa.Name)
			table.insert(nomes, faixa.Animation and faixa.Animation.Name or "")
		end
		for _, texto in ipairs(nomes) do
			local bicho = bichoEm(texto)
			if bicho then
				return bicho
			end
		end
		for _, tag in ipairs(tags) do
			if serve(tag) then
				return serve(tag)
			end
		end
		nome = numero and porNumero[numero] and porCampo(porNumero[numero])
		if nome then
			return nome
		end
		-- pasta com nome próprio, quando ela guarda só este tipo de coisa
		local pasta = modelo.Parent
		if pasta and pasta ~= workspace and pasta:IsA("Folder") and pasta.Parent ~= workspace then
			return serve(pasta.Name)
		end
		return nil
	end

	return function(modelo, humanoide, info)
		for _, original in ipairs({ humanoide and humanoide.DisplayName or "", modelo.Name }) do
			local nome = limpar(original)
			if qualidade(nome) == 2 then
				return nome
			end
		end
		-- o nome normal não serve: procura, e confere de novo de vez em quando, porque pode carregar depois
		local agora = os.clock()
		if agora >= (info.nomeEm or 0) then
			info.nomeEm = agora + (info.nomeAchado and 20 or 4) + math.random()
			info.nomeAchado = procurar(modelo, humanoide) or info.nomeAchado
		end
		if info.nomeAchado then
			return info.nomeAchado
		end
		for _, original in ipairs({ humanoide and humanoide.DisplayName or "", modelo.Name }) do
			if qualidade(limpar(original)) == 1 then
				return limpar(original)
			end
		end
		local gente = modelo:FindFirstChild("Right Arm") or modelo:FindFirstChild("RightUpperArm")
		return gente and "NPC" or "Animal"
	end
end)()

-- Corpo sem junta só vale depois de sair do lugar
local function mexeu(info, modelo)
	if info.mexer then
		if not info.raiz or not info.raiz.Parent then
			info.raiz, info.comecou = acharRaiz(modelo), nil
		end
		if info.raiz then
			info.comecou = info.comecou or info.raiz.Position
			if (info.raiz.Position - info.comecou).Magnitude > 2 then
				info.mexer = nil
			end
		end
	end
	return not info.mexer
end

function npcsVivos(camera)
	local agora = os.clock()
	if agora < vivosEm then
		return vivos
	end
	vivosEm = agora + 0.25
	vivos = {}
	for modelo, info in pairs(npcs) do
		local humanoide = info.humanoide
		if not info.recipiente and mexeu(info, modelo) then
			if agora >= (info.foraEm or 0) then
				info.foraEm = agora + 3 + math.random()
				-- braços de 1ª pessoa ficam guardados na câmera, bem perto dela; NPC guardado lá fica longe
				local perto = info.raiz and (info.raiz.Position - camera.CFrame.Position).Magnitude < 12
				info.fora = not info.manual
					and ((modelo:IsDescendantOf(camera) and perto ~= false) or dentroDeOutro(modelo, info))
			end
			if not info.fora then
				if not info.raiz or not info.raiz.Parent then
					info.raiz = acharRaiz(modelo)
				end
				if info.raiz then
					local vida, vidaMax = vidaDoNpc(modelo, humanoide, info)
					local dePlayer, duvida = corpoDePlayer(modelo, info)
					local vivo = (not vida or vida > 0) and not morte.sinal(modelo, info)
					local gente = vivo and alvos.guardarCorpo(modelo, info, dePlayer, camera)
					if vivo and not gente and alvos.lendoNomes and alvos.longeDoMeu() then
						alvos.contarComigo(info, camera)
						if (info.comigo or 0) >= 3 then
							alvos.meuCorpo, vivo = modelo, false -- é você
						end
					end
					if gente and info.dados then
						info.dados.vida, info.dados.vidaMax = vida, vidaMax
					end
					if vivo and not dePlayer and not (gente and not info.dados) and not (gente and (info.comigo or 0) >= 3) and (humanoide or info.manual or cfg.espNpcExtra) then
						local alvo = info.alvo or { personagem = modelo, npc = true }
						info.alvo = alvo
						alvo.gente = gente -- o ESP já marca como player
						alvo.nome = nomeDoNpc(modelo, humanoide, info)
						alvo.duvida = duvida -- a câmera não trava enquanto não tiver certeza
						alvo.humanoide, alvo.raiz = humanoide, info.raiz
						alvo.vida, alvo.vidaMax = vida, vidaMax
						alvo.aliado, alvo.sabeLado, alvo.conferir = nil, nil, nil
						if lados.corFixa() or lados.temRegra() then
							info.vistoEm = info.vistoEm or agora
							alvo.dados = alvo.dados or { personagem = modelo }
							alvo.dados.placa, alvo.dados.cor = (info.votos or 0) > 0 or (info.votos or 0) == 0 and info.placa == true, info.cor
							alvo.aliado, alvo.sabeLado = lados.doCorpo(alvo.dados, nil)
							alvo.conferir = not alvo.aliado and info.votos == nil and agora - info.vistoEm < 0.3 and not lados.temRegra()
						end
						table.insert(vivos, alvo)
					end
				end
			end
		end
	end
	return vivos
end

-- Algum pedaço do corpo do NPC encosta no círculo? Usa o tamanho de verdade dele, porque a raiz
-- pode ficar no pé, e o NPC pode ser pequeno ou gigante.
function npcNoCirculo(camera, alvo, centroX, centroY, raio)
	if os.clock() >= (alvo.medirEm or 0) then
		alvo.medirEm = os.clock() + 3
		local centro, tamanho = alvo.personagem:GetBoundingBox()
		alvo.desvio = centro.Position - alvo.raiz.Position
		alvo.meiaAltura = math.max(0.5, math.min(40, tamanho.Y / 2))
		alvo.largura = math.max(0.15, math.min(0.6, math.max(tamanho.X, tamanho.Z) / math.max(1, tamanho.Y) * 0.35))
	end
	local meio = alvo.raiz.Position + alvo.desvio
	local cima = camera:WorldToViewportPoint(meio + Vector3.new(0, alvo.meiaAltura, 0))
	local baixo = camera:WorldToViewportPoint(meio - Vector3.new(0, alvo.meiaAltura, 0))
	if cima.Z <= 0 or baixo.Z <= 0 then
		return false
	end
	local metade = math.abs(baixo.Y - cima.Y) * alvo.largura
	local x = math.max(math.min(cima.X, baixo.X) - metade, math.min(math.max(cima.X, baixo.X) + metade, centroX))
	local y = math.max(math.min(cima.Y, baixo.Y), math.min(math.max(cima.Y, baixo.Y), centroY))
	return (centroX - x) ^ 2 + (centroY - y) ^ 2 <= raio * raio
end

local function maisPerto(a, b)
	return a.distancia < b.distancia
end

function atualizarEsp()
	if not cfg.espAtivo then
		if next(marcadores) then
			for _, marcador in pairs(marcadores) do
				apagarMarcador(marcador)
			end
			marcadores = {}
			telaSkin.Visible = false
		end
		return
	end

	local camera = workspace.CurrentCamera
	if not camera then
		return
	end
	local personagem = jogador.Character
	local minhaRaiz = personagem and personagem:FindFirstChild("HumanoidRootPart")
	local origem = minhaRaiz and minhaRaiz.Position or camera.CFrame.Position
	if (origem - camera.CFrame.Position).Magnitude > 80 and (origem - camera.Focus.Position).Magnitude > 80 then
		origem = camera.CFrame.Position -- o seu corpo normal também está guardado longe daqui
	end

	-- Junta quem vai ser marcado. Esta busca também acha o corpo que o jogo usa no lugar do normal.
	local vivosAgora = npcsVivos(camera)
	local corposDoJogo = alvos
	local alvos = {}
	local sabeLado = lados.sabe()

	corposDoJogo.gentes(camera) -- lê os nomes em cima dos corpos
	for _, outro in ipairs(Players:GetPlayers()) do
		local corpo = outro ~= jogador and outro.Character
		local raiz = corpo and acharRaiz(corpo)
		local troca = outro ~= jogador and corposDoJogo.trocado(outro) or nil
		if troca then
			corpo, raiz = troca.personagem, troca.raiz
		elseif raiz and corposDoJogo.guardado(outro) then
			raiz = nil
		end
		local aliado, sabeDele = raiz and lados.aliado(outro), sabeLado
		if troca then
			aliado, sabeDele = lados.doCorpo(troca, outro)
		end
		if raiz and not (cfg.espIgnorarTime and aliado) then
			local humanoide = corpo:FindFirstChildOfClass("Humanoid")
			local distancia = (raiz.Position - origem).Magnitude
			local vida, vidaMax = humanoide and humanoide.Health, humanoide and humanoide.MaxHealth
			if troca then
				vida, vidaMax = troca.vida or lerNumero(outro, NOMES_VIDA), troca.vidaMax or lerNumero(outro, NOMES_VIDA_MAX)
			end
			if distancia <= cfg.espAlcance and not (humanoide and humanoide.Health <= 0) then
				table.insert(alvos, {
					chave = outro,
					personagem = corpo,
					nome = outro.DisplayName,
					time = outro.Team,
					aliado = aliado,
					sabeLado = sabeDele, -- sem times no jogo, fica a cor normal
					npc = false,
					trocado = troca ~= nil,
					humanoide = humanoide,
					raiz = raiz,
					vida = vida,
					vidaMax = vidaMax,
					distancia = distancia,
				})
			end
		end
	end
	-- é gente, mas o jogo não diz de quem é o corpo
	for modelo, dados in pairs(corposDoJogo.semDono) do
		local aliado, sabeDele = lados.doCorpo(dados, nil)
		if os.clock() - dados.em > 1 or not dados.raiz.Parent then
			corposDoJogo.semDono[modelo] = nil
		elseif not (cfg.espIgnorarTime and aliado) then
			local distancia = (dados.raiz.Position - origem).Magnitude
			if distancia <= cfg.espAlcance then
				table.insert(alvos, {
					chave = modelo,
					personagem = modelo,
					nome = sabeDele and (aliado and "Aliado" or "Inimigo") or "Jogador",
					aliado = aliado,
					sabeLado = sabeDele,
					npc = false,
					trocado = true,
					humanoide = dados.humanoide,
					raiz = dados.raiz,
					vida = dados.vida,
					vidaMax = dados.vidaMax,
					distancia = distancia,
				})
			end
		end
	end
	if cfg.espNpc then
		local proximos = {}
		for _, alvo in ipairs(vivosAgora) do
			if alvo.raiz.Parent and not alvo.gente and not (cfg.espIgnorarTime and alvo.aliado) then
				alvo.chave = alvo.personagem
				alvo.distancia = (alvo.raiz.Position - origem).Magnitude
				if alvo.distancia <= cfg.espAlcance then
					table.insert(proximos, alvo)
				end
			end
		end
		table.sort(proximos, maisPerto)
		for i = 1, math.min(#proximos, cfg.espMaxNpcs) do
			table.insert(alvos, proximos[i])
		end
	end
	table.sort(alvos, maisPerto)

	local sobra = {
		skins = cfg.espMaxSkins,
		copias = 1,
		contornos = LIMITES.contornos,
		corPlayer = Color3.fromRGB(cfg.espR, cfg.espG, cfg.espB),
		corNpc = Color3.fromRGB(cfg.espNpcR, cfg.espNpcG, cfg.espNpcB),
	}
	local algumaSkin, vistos = false, {}
	for _, alvo in ipairs(alvos) do
		local chave = alvo.chave
		vistos[chave] = true
		marcadores[chave] = marcadores[chave] or criarMarcador()
		if atualizarMarcador(alvo, marcadores[chave], camera, sobra) then
			algumaSkin = true
		end
	end

	-- Apaga a marca de quem saiu do jogo, morreu ou ficou longe demais
	for chave, marcador in pairs(marcadores) do
		if not vistos[chave] then
			apagarMarcador(marcador)
			marcadores[chave] = nil
		end
	end
	if telaSkin.Visible ~= algumaSkin then
		telaSkin.Visible = algumaSkin
	end
	organizarTextos(camera)
end

end -- ABA ESP

---------------------------------------------------------------- CÂMERA SEGUE NPC

-- Enquanto trava, o script decide a posição e a direção da câmera por último, em cada quadro.
-- Não troca o CameraType: mudar para Scriptable solta o mouse, e alguns jogos acham que um menu abriu
-- e bloqueiam o movimento. A câmera do jogo continua ligada por baixo e retoma sozinha ao soltar.

local seguindo = nil -- { player (se for player), modelo, humanoide, raiz, mira, nome, visao, info, sumiuEm }
local ultimoManual = 0 -- última vez que você mexeu na câmera
local toquesCamera = {} -- [toque] = { inicio, base, baseEm, atual }
local PAUSA_PARA_TRAVAR = 0.1 -- segundos sem mexer até poder travar de novo
-- Travado, precisa mexer com vontade: esbarrão no analógico ou dedo tremendo não solta
local TREMIDA = { solto = 4, travado = 10 } -- pixels em 0,15 s
local ZONA_MORTA = { solto = 0.3, travado = 0.45 } -- força do analógico direito

local function pararDeSeguir(porque)
	if seguindo and porque == "alvo" and alvos.lendoNomes then
		lados.morreuNaMira(seguindo)
	end
	if seguindo and miraDoJogo.anotar then
		miraDoJogo.anotar("SOLTOU: " .. (porque or "outro motivo"))
	end
	local tinha = seguindo
	seguindo = nil
	if miraDoJogo.soltarGiro and (tinha or not giroTela.virandoOJogo()) then
		-- o alvo morreu: pode vir outro já, então a arma continua de onde estava em vez de recomeçar
		miraDoJogo.soltarGiro(porque == "alvo")
	end
end

listaNegra.aoIgnorar = pararDeSeguir

function alvos.travado()
	return seguindo
end

-- Player morto em jogo que não usa a vida do Roblox: olha a vida e os avisos do próprio jogo, no
-- corpo e no Player, e o corpo caído. Aviso que já estava ligado quando ele foi visto não conta,
-- porque em muitos jogos quem está no lobby fica como "Alive = false".
do
	local fichas = {} -- [player] = { modelo, humanoide, raiz, aviso, doPlayer = { aviso } }

	local function avisou(item, info, rapido)
		local sinal = morte.sinal(item, info, rapido) and true or false
		if info.aviso == nil then
			info.aviso = sinal
		elseif not sinal then
			info.aviso = false
		end
		return sinal and not info.aviso
	end

	function alvos.morreu(player, modelo, humanoide, raiz)
		local info = fichas[player]
		if not info or info.modelo ~= modelo then
			info = { modelo = modelo, doPlayer = {} } -- corpo novo: renasceu
			fichas[player] = info
		end
		info.humanoide, info.raiz = humanoide, raiz
		if humanoide:GetState() == Enum.HumanoidStateType.Dead then
			return true
		end
		local vida = vidaDoNpc(modelo, humanoide, info)
		if vida and vida <= 0 or cfg.soltarZero and alvos.zerou(modelo, player) then
			return true
		end
		local rapido = seguindo ~= nil and seguindo.player == player
		-- os dois sempre são lidos, para saber como estavam antes
		local noCorpo, noPlayer = avisou(modelo, info, rapido), avisou(player, info.doPlayer, rapido)
		return noCorpo or noPlayer
	end

	-- Caído no chão e parado. Só vale com o corpo tombado: quem deita para atirar continua reto por dentro.
	-- Devolve: caído, em dúvida
	function alvos.caiu(player, raiz, mira)
		local info = fichas[player]
		if not info then
			return false, false
		elseif raiz.CFrame.UpVector.Y > 0.6 then
			info.quieto = nil
			return false, false
		end
		return morte.caiu(info.modelo, info, mira)
	end

	function alvos.esquecer(player)
		fichas[player] = nil
	end
end

-- Opção "Soltar assim que ele morrer": olha todos os lugares em que o jogo mostra a vida do alvo (corpo,
-- player, pastas, texto e barra em cima da cabeça). Basta um deles cair a zero. Um lugar que já estava em
-- zero quando o alvo foi visto não conta, porque é campo que o jogo não usa.
do
	local VIDA = { health = true, hp = true, currenthealth = true, currenthp = true, playerhealth = true, playerhp = true,
		humanoidhealth = true, hitpoints = true, healthvalue = true, vida = true, vidaatual = true }
	-- [modelo] = { em, lugares = { [chave] = { ler, teve } }, correu, visto, e os sinais de morte }
	local fichas = {}
	local mentem = {} -- [chave] = true: zera com o alvo vivo neste jogo
	local limparEm = 0

	local function numeroDoTexto(texto, deVida)
		texto = texto:gsub("<[^>]->", ""):gsub("(%d),(%d%d%d)", "%1%2"):lower()
		local atual, maximo = texto:match("^%s*(%d+%.?%d*)%s*/%s*(%d+)")
		if atual and (deVida or tonumber(maximo) >= 50) then
			return tonumber(atual)
		end
		atual = texto:match("(%d+%.?%d*)%s*hp") or texto:match("hp%s*:?%s*(%d+%.?%d*)") or texto:match("health%s*:?%s*(%d+%.?%d*)")
			or texto:match("vida%s*:?%s*(%d+%.?%d*)") or (deVida and texto:match("^%s*(%d+%.?%d*)%s*%%?%s*$"))
		return tonumber(atual)
	end

	local function falaDeVida(item, ate)
		while item and item ~= ate do
			local nome = soLetras(item.Name)
			if nome:find("health", 1, true) or nome:find("vida", 1, true) or nome == "hp" or nome:find("^hpb") or nome:find("^hpf") then
				return true
			end
			item = item.Parent
		end
		return false
	end

	local function procurar(modelo, player, ficha)
		local achados = {}
		local function por(chave, ler)
			if not mentem[chave] and not achados[chave] then
				achados[chave] = ficha.lugares[chave] or { teve = false }
				achados[chave].ler = ler
			end
		end
		local function campos(item, caminho, fundo)
			for nome, valor in pairs(item:GetAttributes()) do
				if type(valor) == "number" and VIDA[soLetras(nome)] then
					por(caminho .. "@" .. nome, function()
						return item:GetAttribute(nome)
					end)
				end
			end
			for _, filho in ipairs(item:GetChildren()) do
				if filho:IsA("ValueBase") then
					if type(filho.Value) == "number" and VIDA[soLetras(filho.Name)] then
						por(caminho .. filho.Name, function()
							return filho.Parent and filho.Value
						end)
					end
				elseif fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) then
					campos(filho, caminho .. filho.Name .. ".", fundo - 1)
				end
			end
		end
		campos(modelo, "corpo.", 2)
		if player then
			campos(player, "player.", 2)
		end
		for _, placa in ipairs(modelo:GetDescendants()) do
			for _, item in ipairs(placa:IsA("BillboardGui") and placa:GetDescendants() or {}) do
				local deVida = falaDeVida(item, placa.Parent)
				if item:IsA("TextLabel") and numeroDoTexto(item.Text, deVida) then
					por("texto." .. placa.Name .. "." .. item.Name, function()
						return item:IsDescendantOf(modelo) and numeroDoTexto(item.Text, deVida)
					end)
				elseif deVida and (item:IsA("Frame") or item:IsA("ImageLabel")) and item.Size.X.Scale > 0 then
					por("barra." .. placa.Name .. "." .. item.Name, function()
						-- barra cheia = 100; só vale a que encolhe pela largura
						return item:IsDescendantOf(modelo) and item.Size.X.Offset == 0 and item.Size.X.Scale * 100
					end)
				end
			end
		end
		-- texto e barra somem da busca quando zeram ou o jogo troca a placa: guarda os que já conhecia
		for chave, lugar in pairs(ficha.lugares) do
			if not achados[chave] and not mentem[chave] and lugar.ler() then
				achados[chave] = lugar
			end
		end
		ficha.lugares = achados
	end

	---------- Sinais de morte, para jogo que não mostra a vida
	-- Cada um só vale se o alvo foi visto vivo antes, sem esse sinal.
	local CORPO = { Head = true, Torso = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true,
		UpperTorso = true, LowerTorso = true, LeftUpperArm = true, LeftLowerArm = true, RightUpperArm = true, RightLowerArm = true,
		LeftUpperLeg = true, LeftLowerLeg = true, RightUpperLeg = true, RightLowerLeg = true }
	local MORTES = { deaths = true, death = true, mortes = true, died = true, timesdied = true, totaldeaths = true, wipeouts = true }
	local KILLS = { kills = true, kill = true, kos = true, ko = true, eliminations = true, elims = true, abates = true, totalkills = true }
	-- Avisos do próprio jogo, também dentro de pastas: muitos deixam a vida em 5 ou 10 e só ligam um destes
	local AVISA = { dead = true, isdead = true, died = true, morto = true, sdeath = true, ko = true, isko = true, knocked = true,
		isknocked = true, knockedout = true, knockeddown = true, downed = true, isdowned = true, down = true, isdown = true,
		ragdolled = true, isragdolled = true, ragdoll = true, unconscious = true, incapacitated = true, derrubado = true }
	local AVISA_VIVO = { alive = true, isalive = true, vivo = true }
	local ESTADO = { state = true, status = true, currentstate = true, estado = true, condition = true, playerstate = true }
	local jogo = tostring(game.GameId)
	local caixa = nil -- o que mudou no alvo travado: { nome, modelo, player, antes, agora, linhas, contas, em }

	-- Atributos e valores, de qualquer nome: [chave] = valor em texto
	local function copiarCampos(item, caminho, fundo, destino)
		for nome, valor in pairs(item:GetAttributes()) do
			destino[caminho .. "@" .. nome] = tostring(valor)
		end
		for _, filho in ipairs(item:GetChildren()) do
			if filho:IsA("ValueBase") then
				destino[caminho .. filho.Name] = tostring(filho.Value)
			elseif fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) then
				copiarCampos(filho, caminho .. filho.Name .. ".", fundo - 1, destino)
			end
		end
	end

	-- Algum aviso de morte ligado? Devolve a chave dele
	local function avisoLigado(campos)
		for chave, valor in pairs(campos) do
			local nome = soLetras(chave:match("[^@]+$"):match("([^%.]+%.?[^%.]?)$") or chave)
			local curto = soLetras(chave:match("[^%.@]+$") or chave)
			if not mentem[chave] and (((AVISA[curto] or AVISA[nome]) and valor == "true") or (AVISA_VIVO[curto] and valor == "false")
				or (ESTADO[curto] and AVISA[soLetras(valor)])) then
				return chave
			end
		end
		return nil
	end

	local function contador(player, nomes)
		local total, achou = 0, false
		local campos = {}
		if player then
			copiarCampos(player, "", 2, campos)
		end
		for chave, valor in pairs(campos) do
			if nomes[soLetras(chave:match("[^%.@]+$") or chave)] and tonumber(valor) then
				total, achou = total + tonumber(valor), true
			end
		end
		return achou and total or nil
	end

	local function animacoes(modelo, humanoide)
		local dono = humanoide or modelo:FindFirstChildOfClass("AnimationController")
		local animador = dono and dono:FindFirstChildOfClass("Animator")
		local nomes, deMorte = {}, false
		for _, faixa in ipairs(animador and animador:GetPlayingAnimationTracks() or {}) do
			local nome = (faixa.Name .. " " .. (faixa.Animation and faixa.Animation.Name or "")):lower()
			table.insert(nomes, faixa.Name)
			if nome:find("death", 1, true) or nome:find("dying", 1, true) or nome:find("morte", 1, true)
				or nome:find("%f[%a]die%f[%A]") or nome:find("%f[%a]dead%f[%A]") then
				deMorte = true
			end
		end
		return nomes, deMorte
	end

	local function corpoAgora(modelo, humanoide, raiz)
		local nomes, deMorte = animacoes(modelo, humanoide)
		local retrato = { animacoes = #nomes, nomes = table.concat(nomes, ","), deMorte = deMorte, juntas = 0, soltas = 0, visivel = 0 }
		for _, item in ipairs(modelo:GetDescendants()) do
			if item:IsA("Motor6D") then
				local ponta = item.Enabled and item.Part1
				if ponta and CORPO[ponta.Name] and ponta.Parent == modelo then
					retrato.juntas = retrato.juntas + 1
				end
			elseif item:IsA("BallSocketConstraint") then
				retrato.soltas = retrato.soltas + (item.Enabled and 1 or 0)
			elseif item:IsA("BasePart") and CORPO[item.Name] and item.Parent == modelo and item.Transparency < 0.9 then
				retrato.visivel = retrato.visivel + 1
			end
		end
		retrato.caido = humanoide ~= nil and (humanoide.PlatformStand or humanoide:GetState() == Enum.HumanoidStateType.Physics
			or humanoide:GetState() == Enum.HumanoidStateType.PlatformStanding)
		retrato.parado = raiz ~= nil and raiz.AssemblyLinearVelocity.Magnitude < 1
		return retrato
	end

	-- Devolve por que ele parece morto, ou nil. "travado" confere mais vezes.
	local function sinalDeMorte(modelo, player, ficha, travado)
		local agora = os.clock()
		if agora < (ficha.sinalEm or 0) then
			return ficha.sinal
		end
		local humanoide = modelo:FindFirstChildOfClass("Humanoid")
		local raiz = modelo:FindFirstChild("HumanoidRootPart") or modelo.PrimaryPart
		-- conferir o corpo custa FPS: rápido só no travado, e devagar em quem está longe da mira
		local camera = workspace.CurrentCamera
		local caminho = raiz and camera and raiz.Position - camera.CFrame.Position
		local naFrente = caminho and caminho.Magnitude > 0.1 and caminho.Unit:Dot(camera.CFrame.LookVector) > 0.9
		ficha.sinalEm = agora + (travado and 0.1 or naFrente and 0.4 or 2 + math.random())
		local antes, corpo = ficha.vivo, corpoAgora(modelo, humanoide, raiz)
		local campos = {}
		copiarCampos(modelo, "corpo.", 2, campos)
		if player then
			copiarCampos(player, "player.", 2, campos)
		end
		local aviso = avisoLigado(campos)
		if not antes then
			antes = { juntas = 0, soltas = corpo.soltas, visivel = 0, animacoes = 0, caido = corpo.caido, aviso = aviso }
			ficha.vivo = antes
			-- já apareceu mole no chão: é o corpo que o jogo deixa depois da morte
			ficha.cadaver = corpo.visivel >= 3 and corpo.animacoes == 0 and corpo.juntas == 0 and (corpo.soltas >= 3 or corpo.caido)
		end

		local motivo, espera = nil, 0
		if ficha.cadaver and corpo.juntas == 0 and corpo.animacoes == 0 then
			motivo = "é um corpo no chão"
		elseif aviso and not antes.aviso then
			motivo = "o jogo marcou a morte"
			ficha.chave = aviso
		elseif corpo.deMorte then
			motivo = "animação de morte"
		elseif corpo.caido and not antes.caido then
			motivo, espera = "corpo mole", 0.3
		elseif antes.juntas >= 4 and corpo.juntas <= antes.juntas - 3 then
			motivo, espera = "corpo mole", 0.1
		elseif corpo.soltas >= antes.soltas + 3 then
			motivo, espera = "corpo mole", 0.1
		elseif antes.visivel >= 3 and corpo.visivel == 0 then
			motivo, espera = "corpo sumiu", 0.1
		elseif antes.animacoes > 0 and corpo.animacoes == 0 and corpo.parado then
			motivo, espera = "parou de se mexer", 0.5
		end
		for chave, valor in pairs(type(cfg.sinaisMorte[jogo]) == "table" and cfg.sinaisMorte[jogo] or {}) do
			if not motivo and not mentem[chave] and campos[chave] == valor then
				motivo, espera = "sinal do jogo", 0
				ficha.chave = chave
			end
		end

		if not motivo then
			ficha.sinalDesde, ficha.sinal = nil, nil
			antes.juntas, antes.visivel = math.max(antes.juntas, corpo.juntas), math.max(antes.visivel, corpo.visivel)
			antes.soltas = math.min(antes.soltas, corpo.soltas)
			antes.animacoes = math.max(antes.animacoes, corpo.animacoes)
			antes.caido = antes.caido and corpo.caido
			antes.aviso = aviso and antes.aviso
			return nil
		end
		ficha.sinalDesde = ficha.sinalDesde or agora
		ficha.sinal = agora - ficha.sinalDesde >= espera and motivo or nil
		return ficha.sinal
	end

	-- Acontecimentos, que só dá para ver enquanto ele está travado. Valem até ele correr de novo.
	local function acontecimento(ficha, player, raiz)
		local agora = os.clock()
		if raiz then
			local antes, passou = ficha.onde, agora - (ficha.ondeEm or agora)
			ficha.onde, ficha.ondeEm = raiz.Position, agora
			if antes and passou < 0.3 and (raiz.Position - antes).Magnitude > 50 then
				return "foi para longe"
			end
		end
		if agora >= (ficha.contarEm or 0) then
			ficha.contarEm = agora + 0.1
			local mortes, kills = contador(player, MORTES), contador(jogador, KILLS)
			local morreu = mortes and ficha.mortes and mortes > ficha.mortes
			local matei = kills and ficha.kills and kills > ficha.kills
			ficha.mortes, ficha.kills = mortes, kills
			return morreu and "contou uma morte" or matei and "você matou" or nil
		end
		return nil
	end

	local function registrar(alvo)
		local agora = os.clock()
		if not caixa or caixa.modelo ~= alvo.modelo then
			caixa = { nome = alvo.nome, modelo = alvo.modelo, player = alvo.player or alvo.dono, linhas = {}, contas = {}, desde = agora, em = 0 }
		end
		if agora < caixa.em or not caixa.modelo.Parent then
			return
		end
		caixa.em = agora + 0.1
		local campos, humanoide = {}, caixa.modelo:FindFirstChildOfClass("Humanoid")
		copiarCampos(caixa.modelo, "corpo.", 2, campos)
		if caixa.player then
			copiarCampos(caixa.player, "player.", 2, campos)
		end
		if humanoide then
			campos["humanoide.Health"], campos["humanoide.MaxHealth"] = tostring(humanoide.Health), tostring(humanoide.MaxHealth)
			campos["humanoide.estado"], campos["humanoide.PlatformStand"] = humanoide:GetState().Name, tostring(humanoide.PlatformStand)
			campos["humanoide.WalkSpeed"] = tostring(humanoide.WalkSpeed)
		end
		local raiz = caixa.modelo:FindFirstChild("HumanoidRootPart") or caixa.modelo.PrimaryPart
		local corpo = corpoAgora(caixa.modelo, humanoide, raiz)
		campos["visto.juntas"], campos["visto.soltas"], campos["visto.visivel"] = tostring(corpo.juntas), tostring(corpo.soltas), tostring(corpo.visivel)
		campos["visto.animacoes"], campos["visto.parado"] = corpo.nomes, tostring(corpo.parado)
		campos["visto.preso"], campos["visto.pasta"] = tostring(raiz and raiz.Anchored), caixa.modelo.Parent.Name
		local arma = caixa.modelo:FindFirstChildOfClass("Tool")
		campos["visto.arma"] = arma and arma.Name or "nenhuma"
		copiarCampos(jogador, "eu.", 2, campos)
		if caixa.agora then
			for chave, valor in pairs(campos) do
				if caixa.agora[chave] ~= valor then
					caixa.contas[chave] = (caixa.contas[chave] or 0) + 1
					if caixa.contas[chave] <= 12 then -- o que muda sem parar não ajuda
						table.insert(caixa.linhas, { em = agora, chave = chave, antes = tostring(caixa.agora[chave]), depois = valor })
					end
				end
			end
			while #caixa.linhas > 120 do
				table.remove(caixa.linhas, 1)
			end
		else
			caixa.antes = campos
		end
		caixa.agora = campos
	end

	-- Escolhe o que mudou nele agora há pouco e que os outros players vivos não têm
	local function aprender()
		local agora, achados = os.clock(), {}
		for _, linha in ipairs(caixa.linhas) do
			local chave, valor = linha.chave, caixa.agora[linha.chave]
			if agora - linha.em < 15 and caixa.contas[chave] <= 3 and (chave:find("^corpo%.") or chave:find("^player%."))
				and valor ~= nil and valor ~= caixa.antes[chave] and #valor <= 40 then
				local outros, iguais = 0, 0
				for _, outro in ipairs(Players:GetPlayers()) do
					if outro ~= caixa.player and outro.Character then
						local campos = {}
						copiarCampos(outro.Character, "corpo.", 2, campos)
						copiarCampos(outro, "player.", 2, campos)
						outros, iguais = outros + 1, iguais + (campos[chave] == valor and 1 or 0)
					end
				end
				local nome = soLetras(chave:match("[^%.@]+$") or chave)
				local pontos = linha.em - agora -- o mais recente ganha
				for _, palavra in ipairs({ "dead", "died", "alive", "down", "knock", "ragdoll", "state", "status", "morto", "vivo", "kill", "health" }) do
					pontos = pontos + (nome:find(palavra, 1, true) and 100 or 0)
				end
				-- contador, ou texto com o nome de alguém: não repete igual na próxima morte
				local unico = tonumber(valor) ~= nil and tonumber(valor) ~= 0
				for _, quem in ipairs(Players:GetPlayers()) do
					unico = unico or (#quem.Name > 2 and valor:find(quem.Name, 1, true) ~= nil)
						or (#quem.DisplayName > 2 and valor:find(quem.DisplayName, 1, true) ~= nil)
				end
				if not unico and (outros == 0 or iguais / outros <= 0.3) then
					table.insert(achados, { chave = chave, valor = valor, pontos = pontos })
				end
			end
		end
		table.sort(achados, function(a, b)
			return a.pontos > b.pontos
		end)
		return achados[1]
	end

	-- Botão "Morreu e não soltou?": solta, aprende o sinal deste jogo e copia o que mudou no alvo
	function tiro.ensinarMorte()
		if not caixa or not caixa.agora or os.clock() - caixa.em > 20 then
			return "Trave em alguém primeiro"
		end
		local ficha = fichas[caixa.modelo]
		if ficha then
			ficha.evento = { porque = "você avisou", em = os.clock() }
		end
		if seguindo and seguindo.modelo == caixa.modelo then
			pararDeSeguir()
		end
		local novo = aprender()
		if novo then
			local todos, meus = {}, {}
			for nome, valor in pairs(cfg.sinaisMorte) do
				todos[nome] = valor
			end
			for chave, valor in pairs(type(todos[jogo]) == "table" and todos[jogo] or {}) do
				meus[chave] = valor
			end
			meus[novo.chave], mentem[novo.chave] = novo.valor, nil
			todos[jogo] = meus
			cfg.sinaisMorte = todos
			salvarEm = os.clock() + 1
		end

		local function semNome(valor)
			for _, quem in ipairs(Players:GetPlayers()) do
				if #quem.Name > 2 then
					valor = valor:gsub(quem.Name:gsub("%p", "%%%0"), "<player>")
				end
			end
			return (valor:gsub("%s+", " "):sub(1, 60))
		end
		local linhas = { "CÍRCULO HUD v" .. VERSAO .. " - MORREU E NÃO SOLTOU", "jogo " .. jogo .. ", lugar " .. game.PlaceId
			.. ", " .. (caixa.player and "player" or "NPC") .. ", travado há " .. math.floor(os.clock() - caixa.desde) .. " s",
			"aprendi: " .. (novo and novo.chave .. " = " .. semNome(novo.valor) or "nada"), "", "MUDOU (segundos atrás):" }
		for i = #caixa.linhas, math.max(1, #caixa.linhas - 60), -1 do
			local linha = caixa.linhas[i]
			table.insert(linhas, string.format("%.1f %s: %s -> %s", os.clock() - linha.em, linha.chave, semNome(linha.antes), semNome(linha.depois)))
		end
		table.insert(linhas, "")
		table.insert(linhas, "AGORA:")
		local nomes = {}
		for chave in pairs(caixa.agora) do
			if not chave:find("^eu%.") then
				table.insert(nomes, chave)
			end
		end
		table.sort(nomes)
		for _, chave in ipairs(nomes) do
			table.insert(linhas, chave .. " = " .. semNome(caixa.agora[chave]))
		end
		local copiar = setclipboard or toclipboard
		local copiou = type(copiar) == "function" and pcall(copiar, table.concat(linhas, "\n"):sub(1, 9000))
		if not copiou then
			print(table.concat(linhas, "\n"))
		end
		return (novo and "Aprendi. " or "Soltei. ") .. (copiou and "Copiado: cole no chat do Claude" or "Texto no console (F9)")
	end

	function alvos.zerou(modelo, player)
		local agora = os.clock()
		if agora >= limparEm then
			limparEm = agora + 10
			for outro, ficha in pairs(fichas) do
				if agora - ficha.visto > 10 then
					fichas[outro] = nil
				end
			end
		end
		local ficha = fichas[modelo]
		if not ficha then
			ficha = { em = 0, lugares = {}, correu = 0, visto = agora }
			fichas[modelo] = ficha
		end
		local passou = agora - ficha.visto
		ficha.visto = agora
		if agora >= ficha.em then
			ficha.em = agora + 1.5 + math.random()
			procurar(modelo, player, ficha)
		end

		local humanoide = modelo:FindFirstChildOfClass("Humanoid")
		if humanoide and humanoide.MaxHealth > 0 then
			if humanoide.Health >= 1 then
				ficha.teve = true
			elseif ficha.teve then
				ficha.porque = "ficou com 0 de vida"
				return true -- menos de 1 de vida
			end
		end
		local zerado = nil
		for chave, lugar in pairs(ficha.lugares) do
			local valor = lugar.ler()
			if type(valor) == "number" then
				if valor >= 1 then
					lugar.teve = true
				elseif lugar.teve then
					zerado = chave
				end
			end
		end
		local raiz = modelo:FindFirstChild("HumanoidRootPart") or modelo.PrimaryPart
		local velocidade = raiz and raiz.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
		local correndo = velocidade ~= nil and velocidade.Magnitude > 8

		local travado = seguindo ~= nil and seguindo.modelo == modelo
		local porque = travado and acontecimento(ficha, player, raiz)
		if porque then
			ficha.evento = { porque = porque, em = agora }
		elseif ficha.evento then
			ficha.correuDesde = correndo and (ficha.correuDesde or agora) or nil
			if (ficha.correuDesde and agora - ficha.correuDesde > 1) or agora - ficha.evento.em > 12 then
				ficha.evento, ficha.correuDesde = nil, nil -- está vivo
			end
		end
		if not travado then
			ficha.onde, ficha.mortes, ficha.kills = nil, nil, nil
		end
		ficha.porque = ficha.evento and ficha.evento.porque or sinalDeMorte(modelo, player, ficha, travado)
		if ficha.chave and (ficha.porque == "sinal do jogo" or ficha.porque == "o jogo marcou a morte") and correndo then
			-- "morto" que corre: esse campo quer dizer outra coisa
			ficha.correuSinal = (ficha.correuSinal or 0) + math.min(passou, 0.3)
			if ficha.correuSinal > 2 then
				mentem[ficha.chave] = true
			end
		else
			ficha.correuSinal = 0
		end

		if not zerado then
			ficha.correu = 0
			return ficha.porque ~= nil
		end
		-- Zerou, mas ele continua correndo por aí: esse campo não é a vida dele
		ficha.porque = ficha.porque or "ficou com 0 de vida"
		if humanoide and humanoide.Health >= 1 and velocidade and velocidade.Magnitude > 10 then
			ficha.correu = ficha.correu + math.min(passou, 0.3)
			if ficha.correu > 2 then
				mentem[zerado], ficha.lugares[zerado], ficha.correu = true, nil, 0
				return false
			end
		end
		return true
	end

	-- A cada quadro, antes de a trava mexer na câmera
	function alvos.conferirVida()
		if not cfg.soltarZero then
			caixa = nil
			return
		elseif not seguindo then
			if caixa and caixa.modelo.Parent and os.clock() - caixa.solto < 10 then
				registrar(caixa) -- continua anotando: você pode ter soltado a trava com o dedo
			end
			return
		end
		registrar(seguindo)
		caixa.solto = os.clock()
		local sumiu = not seguindo.modelo:IsDescendantOf(workspace) or not seguindo.raiz:IsDescendantOf(seguindo.modelo)
		seguindo.semCorpo = sumiu and (seguindo.semCorpo or os.clock()) or nil
		if sumiu and os.clock() - seguindo.semCorpo > 0.1 then
			alvos.recado = { texto = seguindo.nome .. ": o corpo sumiu", ate = os.clock() + 2 }
			pararDeSeguir("alvo")
		elseif not sumiu and alvos.zerou(seguindo.modelo, seguindo.player or seguindo.dono) then
			local ficha = fichas[seguindo.modelo]
			alvos.recado = { texto = seguindo.nome .. ": " .. (ficha and ficha.porque or "morreu"), ate = os.clock() + 2 }
			pararDeSeguir("alvo")
		end
	end
end

-- O alvo saiu do servidor: solta na hora, antes que o corpo dele comece a sumir
table.insert(conexoes, Players.PlayerRemoving:Connect(function(player)
	alvos.esquecer(player)
	if seguindo and (seguindo.player == player or seguindo.dono == player) then
		pararDeSeguir()
	end
	if alvos.player == player then
		alvos.player = nil
	end
end))

-- Arma junto com a trava. Jogo com câmera própria guarda o ângulo dele em outro lugar e atira por ele: a
-- trava vira só a imagem, e o tiro vai para onde a arma apontava antes. Aqui o script compara o ângulo que
-- o jogo escreve na câmera com o da trava e gira o jogo do jeito normal (analógico direito, mouse ou dedo)
-- até os dois baterem. Jogo que já acompanha a trava nunca passa por aqui.
do
	local certo, entrada = pcall(function()
		return game:GetService("VirtualInputManager")
	end)
	entrada = certo and entrada or nil
	local GRAU = math.pi / 180
	local VELOCIDADE = { controle = 10, mouse = 7, dedo = 7 } -- quanto do erro corrige por segundo
	-- ganho = quanto o jogo gira para cada unidade mandada por segundo; é só um palpite, ele aprende o certo
	local MODOS = {
		controle = { ganhoX = -3, ganhoY = 2.5, maximo = 1 },
		mouse = { ganhoX = -0.006, ganhoY = -0.006, maximo = 4000 },
		dedo = { ganhoX = -0.006, ganhoY = -0.006, maximo = 3000 },
	}
	local giro = nil -- enquanto gira o jogo
	local aprendido = {} -- [modo] = { ganhoX, ganhoY, id }
	local falhou = {} -- [modo] = quando não teve efeito
	local desistiu = {} -- [modo] = quantas vezes seguidas não teve efeito
	do
		local sabe = cfg.giros[tostring(game.GameId)]
		if type(sabe) == "table" and sabe.versao == 2 and MODOS[sabe.modo] and type(sabe.ganhoX) == "number" and type(sabe.ganhoY) == "number" then
			aprendido[sabe.modo] = { ganhoX = sabe.ganhoX, ganhoY = sabe.ganhoY, antigo = true }
			if sabe.semControle and os.time() - (tonumber(sabe.em) or 0) < 3 * 86400 then
				falhou.controle = math.huge -- já viu há pouco que o analógico falso não funciona aqui
			end
		end
	end
	-- Guarda como este jogo gira, para a próxima trava já começar sabendo
	local function aprender(modo, dados)
		aprendido[modo], desistiu[modo] = dados, nil
		local jogo = tostring(game.GameId)
		local antes = cfg.giros[jogo]
		if modo == "controle" then
			return
		end
		local semControle = falhou.controle == math.huge or nil
		if type(antes) ~= "table" or antes.modo ~= modo or antes.versao ~= 2 or antes.semControle ~= semControle
			or os.time() - (tonumber(antes.em) or 0) > 60 then
			cfg.giros[jogo] = { modo = modo, ganhoX = dados.ganhoX, ganhoY = dados.ganhoY, semControle = semControle, em = os.time(), versao = 2,
				andando = type(antes) == "table" and antes.andando or nil, caminho = type(antes) == "table" and antes.caminho or nil }
			salvarEm = os.clock() + 1
		end
	end
	local foraDesde = nil
	local enviados = {} -- últimos valores mandados no analógico, para não achar que foi você
	local DEDO, DEDO_DE_ANDAR, CONTROLE_NOVO = 7341, 7342, 128
	local idDoControle = nil -- o número do seu controle, quando descobre
	local caminho = { qual = 1, cheio = 0, voltaEm = 0 } -- por onde o analógico falso vira a arma: ver conferirCaminho
	-- O número do controle muda de celular para celular. Um aviso fraquinho, com um valor diferente para cada
	-- número, diz qual é o certo sem girar nada.
	local function avisoDe(id)
		return 0.05 + id * 0.0015
	end

	local function angulos(direcao)
		return math.atan2(-direcao.X, -direcao.Z), math.asin(math.max(-1, math.min(1, direcao.Y)))
	end
	local function curto(angulo)
		return (angulo + math.pi) % (2 * math.pi) - math.pi
	end

	-- Foi o script que mandou este movimento de câmera?
	function miraDoJogo.foiMeuGiro(input)
		if not giro and os.clock() - (miraDoJogo.girouEm or -9) > 0.2 then
			return false
		elseif input.KeyCode == Enum.KeyCode.Thumbstick2 then
			if giro and giro.avisouEm and not giro.id and math.abs(input.Position.Y) < 0.001 then
				local id = math.floor((input.Position.X - 0.05) / 0.0015 + 0.5)
				if id >= 0 and id <= CONTROLE_NOVO and math.abs(avisoDe(id) - input.Position.X) < 0.0003 then
					giro.achou = id
					return true
				end
			end
			for _, valor in ipairs(enviados) do
				if math.abs(input.Position.X - valor.x) < 0.02 and math.abs(input.Position.Y - valor.y) < 0.02 then
					return true
				end
			end
			return false
		end
		local modo = giro and giro.modo or miraDoJogo.girouModo
		if input.UserInputType == Enum.UserInputType.Touch then
			local dedo = giro and giro.dedo or miraDoJogo.ultimoDedo
			local passo = miraDoJogo.passo
			if passo and math.abs(input.Position.X - passo.x) < 3 and math.abs(input.Position.Y - passo.y) < 3 then
				return true
			end
			if modo ~= "dedo" or not dedo or not (giro and giro.dedo) and os.clock() - (miraDoJogo.girouEm or -9) > 0.25 then
				return false
			end
			-- a posição que chega vem sem a altura da barra do topo, e a que o script manda vai com ela
			local raio, barra = 90 + (dedo.longo or 0), game:GetService("GuiService"):GetGuiInset().Y
			local y = input.Position.Y - dedo.y
			return math.abs(input.Position.X - dedo.x) < raio and y < raio and y > -raio - barra
		end
		return input.UserInputType == Enum.UserInputType.MouseMovement
			and (modo == "mouse" or os.clock() - (miraDoJogo.trancoEm or -9) < 0.25)
	end

	-- Ponto livre para o dedo, longe dos botões do jogo
	local LUGARES = { { 0.66, 0.38 }, { 0.6, 0.3 }, { 0.72, 0.5 }, { 0.58, 0.6 }, { 0.8, 0.35 } }
	local function lugarDoDedo(camera, pular)
		local tela, margem = camera.ViewportSize, game:GetService("GuiService"):GetGuiInset()
		for i = 1, #LUGARES do
			local ponto = LUGARES[(i - 1 + pular) % #LUGARES + 1]
			local x, y, livre = tela.X * ponto[1], tela.Y * ponto[2], true
			local leu, itens = pcall(function()
				return playerGui:GetGuiObjectsAtPosition(x - margem.X, y - margem.Y)
			end)
			for _, item in ipairs(leu and itens or {}) do
				livre = livre and not item:IsA("GuiButton")
			end
			if livre then
				return x, y
			end
		end
		return tela.X * 0.66, tela.Y * 0.38
	end

	local MANDAR = {}
	function MANDAR.controle(x, y)
		giro.ultimoX, giro.ultimoY = x, y
		table.insert(enviados, 1, { x = x, y = y })
		enviados[7] = nil
		entrada:HandleGamepadAxisInput(giro.id, Enum.KeyCode.Thumbstick2, x, y, 0)
	end
	function MANDAR.mouse(x, y, dt)
		if x == 0 and y == 0 then
			return
		end
		andar.simulei("MouseMovement")
		if idDoControle then
			miraDoJogo.continuarAndando()
		end
		entrada:SendMouseMoveDeltaEvent(x * dt, y * dt, game)
	end
	-- Depois de um dedo ou mouse do script, o jogo acha que você largou o controle e ignora o analógico de
	-- andar, até ele mudar de valor. Aqui o script repete o valor dele; se não souber o número do controle,
	-- põe um segundo dedo no analógico da tela e anda por ele.
	function miraDoJogo.continuarAndando()
		if #UserInputService:GetConnectedGamepads() > 0 and andar.analogico() then
			miraDoJogo.passo = miraDoJogo.passo or { desde = os.clock(), x = -99, y = -99 }
		end
	end

	local function largarPasso()
		local passo = miraDoJogo.passo
		miraDoJogo.passo = nil
		if passo and passo.dedo then
			pcall(function()
				entrada:SendTouchEvent(DEDO_DE_ANDAR, 2, passo.x, passo.y)
			end)
		end
	end

	-- A cada quadro, só enquanto precisa
	function miraDoJogo.conferirPasso(camera)
		local passo = miraDoJogo.passo
		if not passo then
			return
		end
		local lado = andar.analogico()
		local noControle = UserInputService:GetLastInputType().Name:find("Gamepad", 1, true)
		if not lado or noControle then
			local tinhaDedo = passo.dedo
			largarPasso() -- o jogo voltou a ouvir o controle
			if tinhaDedo and lado then
				miraDoJogo.continuarAndando() -- levantar o dedo conta como toque: confere se ele ouve mesmo
			end
			return
		end
		passo.semControle = passo.semControle or os.clock()
		if not idDoControle and os.clock() - passo.semControle < 0.15 then
			return -- o analógico quase sempre avisa de novo sozinho
		end
		local certo = pcall(function()
			if idDoControle then
				-- o mesmo valor de novo não avisa ninguém, então muda um tiquinho
				passo.vez = not passo.vez
				entrada:HandleGamepadAxisInput(idDoControle, Enum.KeyCode.Thumbstick1, lado.X, lado.Y + (passo.vez and 0.002 or -0.002), 0)
				return
			end
			local tela = camera.ViewportSize
			local meioX, meioY, raio = tela.X * 0.101, tela.Y * 0.795, tela.Y * 0.09
			if not passo.dedo then
				passo.dedo, passo.x, passo.y = true, meioX, meioY
				entrada:SendTouchEvent(DEDO_DE_ANDAR, 0, meioX, meioY)
				return
			end
			local x, y = meioX + lado.X * raio, meioY - lado.Y * raio
			if math.abs(x - passo.x) + math.abs(y - passo.y) > 1 then
				passo.x, passo.y = x, y
				entrada:SendTouchEvent(DEDO_DE_ANDAR, 1, x, y)
			end
		end)
		if not certo then
			largarPasso()
		end
	end
	table.insert(conexoes, { Disconnect = function()
		largarPasso()
		if miraDoJogo.controleNovo then
			miraDoJogo.soltarGiro()
			task.delay(0.15, function() -- dá tempo de o zero chegar: senão o analógico dele ficaria virado
				pcall(function()
					entrada:HandleGamepadDisconnect(CONTROLE_NOVO)
				end)
			end)
		end
	end })

	function miraDoJogo.soltarGiro(esperar)
		if not giro then
			foraDesde = nil
			return
		elseif esperar == true and giro.modo == "dedo" then
			giro.soltarEm = giro.soltarEm or os.clock() + 0.15
			return
		end
		foraDesde = nil
		pcall(function()
			if giro.modo == "controle" and giro.id then
				MANDAR.controle(0, 0)
				caminho.devolver = giro.id == CONTROLE_NOVO and idDoControle or nil
			elseif giro.modo == "dedo" and giro.dedo then
				miraDoJogo.continuarAndando()
				entrada:SendTouchEvent(DEDO, 2, giro.dedo.x, giro.dedo.y)
			end
		end)
		miraDoJogo.girouEm, miraDoJogo.girouModo = os.clock(), giro.modo
		giro = nil
	end

	-- A cada quadro: não veio outro alvo, então levanta o dedo
	function miraDoJogo.vigiarGiro()
		local numero = caminho.devolver
		if numero then
			-- o zero do controle a mais não pode valer por cima do seu analógico, se você estiver virando
			caminho.devolver = nil
			for _, botao in ipairs(giro and {} or UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)) do
				if botao.KeyCode == Enum.KeyCode.Thumbstick2 and botao.Position.Magnitude > 0.1 then
					pcall(entrada.HandleGamepadAxisInput, entrada, numero, botao.KeyCode, botao.Position.X * 0.997, botao.Position.Y * 0.997, 0)
				end
			end
		end
		if giro and giro.soltarEm and os.clock() > giro.soltarEm then
			miraDoJogo.soltarGiro()
		end
	end

	---------- Registro dos últimos segundos da trava, para o botão de diagnóstico. Sem nome de ninguém.
	local registro = {}
	miraDoJogo.dedosSeus = {} -- [toque] = true, só os seus
	function miraDoJogo.anotar(frase)
		table.insert(registro, { em = os.clock(), frase = frase })
		if #registro > 140 then
			table.remove(registro, 1)
		end
	end
	local function quantosDedos()
		local total = 0
		for _ in pairs(miraDoJogo.dedosSeus) do
			total = total + 1
		end
		return total
	end
	function miraDoJogo.diagnostico()
		local linhas = { "CÍRCULO HUD v" .. VERSAO .. " - MIRA", "jogo " .. tostring(game.GameId) .. ", lugar " .. game.PlaceId,
			"última entrada " .. UserInputService:GetLastInputType().Name .. ", controles " .. #UserInputService:GetConnectedGamepads()
				.. ", dedos seus " .. quantosDedos() .. ", dedo já funcionou " .. tostring(miraDoJogo.dedoFunciona) }
		local comoVira = miraDoJogo.comoVira and miraDoJogo.comoVira()
		if comoVira then
			table.insert(linhas, comoVira)
		end
		for modo, sabe in pairs(aprendido) do
			table.insert(linhas, string.format("aprendido %s: %.5f, %.5f", modo, sabe.ganhoX, sabe.ganhoY))
		end
		for modo in pairs(falhou) do
			table.insert(linhas, "falhou: " .. modo)
		end
		local agora = os.clock()
		for _, item in ipairs(registro) do
			table.insert(linhas, string.format("%.2f %s", item.em - agora, item.frase))
		end
		local copiar = setclipboard or toclipboard
		local relatorio = table.concat(linhas, "\n"):sub(1, 12000)
		if type(copiar) ~= "function" then
			print(relatorio)
			return "Não deixa copiar. Está no console (F9)."
		end
		copiar(relatorio)
		return "Copiado. Cole no chat do Claude."
	end

	-- O jeito de girar que combina com o que você está usando
	-- Andando, o seu controle avisa o jogo a cada instante, e cada aviso traz junto o analógico direito parado: isso
	-- apaga o que o script mandou, e a arma quase não vira. Caminhos, do mais simples ao último recurso:
	-- 1 = o próprio controle, mandando de novo no começo do quadro; 2 = um controle a mais, que os avisos do seu
	-- não apagam; 3 = trancos de mouse ou de toque (os JEITOS).
	do
		local sabe = cfg.giros[tostring(game.GameId)]
		if type(sabe) == "table" and (sabe.caminho == 2 or sabe.caminho == 3) then
			caminho.qual = sabe.caminho
		end
	end
	local REFORCO = "CirculoHUD_reforco_" .. os.clock()
	local reforcando = false
	local function pararReforco()
		if reforcando then
			reforcando = false
			RunService:UnbindFromRenderStep(REFORCO)
		end
	end
	local function reforcar()
		if not giro or giro.modo ~= "controle" or not giro.id then
			pararReforco()
		elseif math.abs(giro.ultimoX or 0) + math.abs(giro.ultimoY or 0) > 0 and not giro.soltarEm then
			pcall(entrada.HandleGamepadAxisInput, entrada, giro.id, Enum.KeyCode.Thumbstick2, giro.ultimoX, giro.ultimoY, 0)
		end
	end
	local function ligarReforco()
		if not reforcando then
			reforcando = true
			RunService:BindToRenderStep(REFORCO, Enum.RenderPriority.First.Value, reforcar)
		end
	end
	table.insert(conexoes, { Disconnect = pararReforco })

	function miraDoJogo.comoVira()
		return string.format("caminho %d, pressa %.2f%s", caminho.qual, miraDoJogo.pressa or 1, giro and giro.modo == "controle"
			and string.format(", controle %s, mandando %.2f,%.2f, ganho %.2f,%.2f", tostring(giro.id), giro.x.valor, giro.y.valor, giro.x.ganho, giro.y.ganho) or "")
	end

	local function guardarCaminho()
		local jogo = tostring(game.GameId)
		local sabe = type(cfg.giros[jogo]) == "table" and cfg.giros[jogo] or { versao = 2, em = os.time() }
		local novo = caminho.qual > 1 and caminho.qual or nil
		if sabe.caminho ~= novo then
			sabe.caminho, cfg.giros[jogo] = novo, sabe
			salvarEm = os.clock() + 1
		end
	end

	-- O número do controle que o script usa. O controle a mais só é ligado quando precisa.
	local function numeroDoControle(sabido)
		if caminho.qual ~= 2 or not idDoControle and not falhou.numero then
			return sabido -- primeiro descobre o número do seu, para devolver o analógico a ele depois
		end
		if not miraDoJogo.controleNovo then
			miraDoJogo.controleNovo = true
			if not pcall(entrada.HandleGamepadConnect, entrada, CONTROLE_NOVO) then
				caminho.qual = 3
				return sabido
			end
		end
		return CONTROLE_NOVO
	end

	-- A cada quadro no controle. O analógico está todo virado e a arma continua longe? Este caminho não dá conta.
	local function conferirCaminho(fora, dt)
		local andando = andar.analogico()
		if fora < 2 then
			caminho.cheio = 0
			caminho.ganhoX, caminho.ganhoY = giro.x.ganho, giro.y.ganho
			if andando and caminho.qual == 2 then
				guardarCaminho()
			end
			return false
		end
		local forca = math.max(math.abs(giro.x.valor), math.abs(giro.y.valor))
		if not andando or fora < 4 or forca < 0.85 and caminho.qual < 3 then
			caminho.cheio = math.max(0, caminho.cheio - dt)
			return false
		end
		caminho.cheio = caminho.cheio + dt
		if caminho.cheio < (caminho.qual == 3 and 0.05 or 0.25) or os.clock() < caminho.voltaEm then
			return false
		end
		caminho.cheio = 0
		if caminho.qual < 3 then
			caminho.qual = giro.id == CONTROLE_NOVO and 3 or caminho.qual + 1
			miraDoJogo.anotar(string.format("andando, a arma não chega (%.0f graus): tenta o caminho %d", fora, caminho.qual))
		end
		return true
	end

	local function escolherModo()
		local ultimo, agora = UserInputService:GetLastInputType().Name, os.clock()
		local controles = UserInputService:GetConnectedGamepads()
		local ordem = { "mouse" }
		if miraDoJogo.simulado and miraDoJogo.foiOScript(ultimo) then
			ultimo = #controles > 0 and "Gamepad" or UserInputService.TouchEnabled and "Touch" or ultimo
		end
		if #controles > 0 and (ultimo:find("Gamepad", 1, true) or ultimo == "Touch") then
			ordem = (ultimo == "Touch" or caminho.qual == 3 and andar.analogico()) and { "dedo", "controle" }
				or UserInputService.TouchEnabled and { "controle", "dedo", "mouse" } or { "controle", "mouse" }
		elseif UserInputService.TouchEnabled and (ultimo == "Touch" or not UserInputService.MouseEnabled) then
			ordem = { "dedo" } -- um mouse falso faria o jogo esconder os botões da tela
		end
		for _, modo in ipairs(ordem) do
			-- sem efeito: tenta de novo logo, e cada vez mais raro
			if not falhou[modo] or agora - falhou[modo] > math.min(30, 2 ^ (desistiu[modo] or 1)) then
				return modo
			end
		end
		return nil
	end

	-- Você está atirando? Aí a arma precisa ficar bem em cima do alvo.
	local function atirando()
		for _, controle in ipairs(UserInputService:GetConnectedGamepads()) do
			for _, botao in ipairs(UserInputService:GetGamepadState(controle)) do
				if botao.KeyCode == Enum.KeyCode.ButtonR2 and (botao.Position.Z > 0.15 or botao.UserInputState == Enum.UserInputState.Begin) then
					return true
				end
			end
		end
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or tiro.clicouEm ~= nil and os.clock() - tiro.clicouEm < 0.3
	end

	-- Contando também o coice: você pode estar atirando pelo botão da tela
	function miraDoJogo.atirando()
		return atirando() or giro ~= nil and math.abs(giro.coiceX) + math.abs(giro.coiceY) > 2 * GRAU
	end

	-- Girar com o dedo: encosta em um quadro, arrasta nos seguintes e só levanta depois de ver o jogo girar.
	-- Não dá para encostar e levantar no mesmo quadro: muitos jogos olham onde o dedo está uma vez por quadro e
	-- não veem nada. Na tela o dedo pode ficar encostado. No controle, com ele encostado o jogo ignora o
	-- analógico de andar, então levanta logo e só volta quando a arma está para sair do alvo.
	-- Pixels por quadro. Pulo grande demais alguns jogos ignoram, então começa no que já funcionou e vai
	-- aumentando enquanto o jogo gira tudo o que foi pedido.
	local POR_SEGUNDO = 3000
	local porQuadro, teto = 50, 1e9 -- teto = pulo que este jogo já recusou
	local function levantarDedo(maisX, maisY)
		local dedo = giro.dedo
		if dedo then
			giro.dedo, miraDoJogo.ultimoDedo, miraDoJogo.girouEm = nil, dedo, os.clock()
			miraDoJogo.continuarAndando() -- levantar também conta como toque
			entrada:SendTouchEvent(DEDO, 2, dedo.x + (maisX or 0), dedo.y + (maisY or 0))
		end
	end

	-- Andando no controle, as passadas estão parando o boneco? Compara a velocidade média com a maior já vista.
	-- Se estiver parando muito, espaça as passadas (aumenta a folga); se não, volta ao normal.
	local passo = { calma = 1, pico = 0, rapida = 0, media = nil, onde = nil }
	local function medirPasso(camera, dt, andando)
		local onde = camera.CFrame.Position * Vector3.new(1, 0, 1)
		local antes = passo.onde
		passo.onde = onde
		local agora = os.clock()
		if not andando or not antes then
			passo.media, passo.desde, passo.presa = nil, nil, 0
			return
		end
		passo.desde = passo.desde or agora
		local veloz = (onde - antes).Magnitude / dt
		if veloz > 100 then
			return -- teleporte
		end
		passo.rapida = passo.rapida + (veloz - passo.rapida) * (1 - math.exp(-dt / 0.03))
		passo.pico = math.max(passo.rapida, passo.pico * (1 - 0.03 * dt))
		if agora - passo.desde < 0.4 then
			passo.media = passo.pico -- começou a andar agora: ainda está pegando velocidade
			return
		end
		passo.media = passo.media + (veloz - passo.media) * (1 - math.exp(-dt / 0.5))
		local ritmo = passo.pico > 4 and passo.media / (passo.pico * math.max(0.3, math.min(1, andando.Magnitude))) or 1
		-- O dedo encostado segura o boneco neste jogo? Confere de novo de vez em quando: podia ser só uma parede.
		passo.presa = ritmo < 0.7 and giro and giro.dedo and (passo.presa or 0) + dt or ritmo > 0.85 and 0 or passo.presa or 0
		if passo.prende and agora > passo.prende then
			passo.prende, passo.presa = nil, 0
		elseif not passo.prende and passo.presa > 0.15 then
			passo.vezes = (passo.vezes or 0) + 1
			passo.prende = agora + math.min(300, 20 * 3 ^ (passo.vezes - 1))
		end
		if ritmo < 0.7 then
			passo.calma = math.min(2.2, passo.calma + 1.5 * dt)
		elseif ritmo > 0.85 then
			passo.calma = math.max(1, passo.calma - 0.3 * dt)
		end
	end

	function miraDoJogo.dedoSaiu()
		if giro and giro.modo == "dedo" and (giro.comVoce or giro.semEfeito > 0) then
			giro.comVoce, giro.semEfeito, giro.pausa, giro.passada = nil, 0, nil, nil
			levantarDedo()
			miraDoJogo.anotar("você tirou o dedo: o do script recomeça")
		end
	end

	-- O script vai clicar ou acabou de clicar. Com um clique de mouse, muitos jogos de celular acham que você
	-- trocou de aparelho e largam o toque que vira a arma: sem levantar e encostar de novo, ela para de virar.
	function miraDoJogo.clicou()
		if giro and giro.modo == "dedo" then
			local passada = giro.passada
			if passada and not passada.medida then
				passada.medida, passada.falta = true, 0 -- cortada no meio: não serve para aprender
			end
			if giro.dedo then
				levantarDedo()
			end
		end
	end

	-- Espera o arrasto terminar antes de clicar, no máximo 0,12 s
	local esperaDesde = nil
	function miraDoJogo.podeClicar()
		local passada = giro and giro.modo == "dedo" and giro.passada
		local ocupado = giro ~= nil and giro.modo == "dedo" and giro.dedo ~= nil and giro.semEfeito < 3
			and (passada and not passada.medida or not passada)
		if not ocupado then
			esperaDesde = nil
			return true
		end
		esperaDesde = esperaDesde or os.clock()
		if os.clock() - esperaDesde > 0.12 then
			esperaDesde = nil
			return true
		end
		return false
	end

	---------- Jeitos de virar a arma andando no controle
	-- O analógico de andar avisa o jogo sem parar, e muitos jogos largam o toque a cada aviso: o dedo do script só
	-- funciona com você parado. Andando, experimenta os outros jeitos e fica com o que virar a arma:
	-- "dedo" = o normal; "mouse" = um tranco de mouse, e "rapido" = encosta, arrasta e levanta: esses dois acabam no
	-- mesmo quadro, antes de o analógico avisar de novo.
	local JEITOS = { "dedo", "mouse", "rapido" }
	-- Cada jeito tem uma nota: sobe quando a arma vira, desce quando não vira. Usa sempre o de maior nota, e a dos
	-- outros volta devagar para o meio, para serem tentados de novo de vez em quando.
	local jeito = { qual = 1, acertos = 0, segura = true, notas = { 0.72, 0.71, 0.7 }, testou = {} }
	do
		local sabe = cfg.giros[tostring(game.GameId)]
		for i, nome in ipairs(JEITOS) do
			if type(sabe) == "table" and sabe.andando == nome then
				jeito.qual, jeito.notas[i] = i, 0.9
			end
		end
	end

	local function julgarJeito(funcionou)
		local notas = jeito.notas
		jeito.testou[jeito.qual] = true
		for i, nota in ipairs(notas) do
			notas[i] = i == jeito.qual and nota + ((funcionou and 1 or 0) - nota) * 0.3
				or jeito.testou[i] and nota + (0.4 - nota) * 0.01 or nota
		end
		if funcionou then
			jeito.acertos, jeito.nenhum = jeito.acertos + 1, nil
			if jeito.acertos == 5 and caminho.qual == 3 then
				guardarCaminho()
			end
			local jogo = tostring(game.GameId)
			local sabe = cfg.giros[jogo]
			if jeito.acertos == 5 and (type(sabe) ~= "table" or sabe.andando ~= JEITOS[jeito.qual]) then
				cfg.giros[jogo] = type(sabe) == "table" and sabe or { versao = 2, em = os.time() }
				cfg.giros[jogo].andando = JEITOS[jeito.qual]
				salvarEm = os.clock() + 1
			end
			return
		end
		local melhor = jeito.qual
		for i, nota in ipairs(notas) do
			if nota > notas[melhor] + 0.02 then
				melhor = i
			end
		end
		jeito.nenhum = notas[melhor] < 0.2 or nil
		if jeito.nenhum and caminho.qual == 3 then
			-- nem assim: volta para o controle, que pelo menos vira um pouco
			caminho.qual, caminho.voltaEm, caminho.sair, jeito.nenhum = 1, os.clock() + 8, true, nil
			jeito.notas = { 0.5, 0.72, 0.71 }
			guardarCaminho()
			return
		elseif jeito.nenhum then
			giro.pausa = os.clock() + 0.25 -- nenhum funciona andando: tenta mais devagar, para não atrapalhar os passos
		end
		if melhor ~= jeito.qual then
			miraDoJogo.anotar(string.format("andando, troca %s (%.2f) por %s (%.2f)", JEITOS[jeito.qual], notas[jeito.qual], JEITOS[melhor], notas[melhor]))
			jeito.qual, jeito.acertos = melhor, 0
			giro.semEfeito = 0
		end
	end

	local function girarComDedo(camera, erroX, erroY, girouX, girouY, dt, distancia, agora)
		local andando = miraDoJogo.usandoControle() and andar.analogico() or nil
		giro.andava = andando ~= nil
		medirPasso(camera, dt, andando)
		if agora < (giro.pausa or 0) then
			return
		end
		local passada, dedo, tela = giro.passada, giro.dedo, camera.ViewportSize
		if dedo then
			dedo.quadros = dedo.quadros + 1
		end
		if passada and passada.falta > 0 and (dedo or passada.solta) then
			-- ainda arrastando
			local porVez = math.min(teto, math.max(porQuadro, porQuadro * POR_SEGUNDO / 50 * dt)) * (passada.solta and 3 or 1)
			local anda = math.min(1, porVez / passada.falta)
			local passoX, passoY = passada.faltaX * anda, passada.faltaY * anda
			passada.maior = math.max(passada.maior or 0, passada.falta * anda)
			passada.faltaX, passada.faltaY = passada.faltaX - passoX, passada.faltaY - passoY
			passada.falta, passada.em = passada.falta * (1 - anda), agora
			if passada.mouse then
				andar.simulei("MouseMovement")
				miraDoJogo.trancoEm = agora
				entrada:SendMouseMoveDeltaEvent(passoX, passoY, game)
			elseif passada.rapido then
				local x, y = lugarDoDedo(camera, giro.pular)
				giro.dedo = { x = x, y = y, quadros = 0, longo = math.sqrt(passoX * passoX + passoY * passoY) / 2 }
				andar.simulei("Touch")
				miraDoJogo.continuarAndando()
				entrada:SendTouchEvent(DEDO, 0, x - passoX / 2, y - passoY / 2)
				entrada:SendTouchEvent(DEDO, 1, x, y)
				entrada:SendTouchEvent(DEDO, 1, x + passoX / 2, y + passoY / 2)
				levantarDedo(passoX / 2, passoY / 2)
			else
				dedo.x, dedo.y = dedo.x + passoX, dedo.y + passoY
				andar.simulei("Touch")
				miraDoJogo.continuarAndando()
				entrada:SendTouchEvent(DEDO, 1, dedo.x, dedo.y)
			end
			return
		elseif passada and not passada.medida then
			-- Espera o giro aparecer. Não dá para esperar a câmera parar: o coice da arma e o seu dedo também
			-- giram ela o tempo todo.
			local idade = agora - passada.em
			local desde = agora - passada.comecou
			local virouX = curto(giro.lado - passada.lado) - giro.coiceX * desde
			local virouY = giro.cima - passada.cima - giro.coiceY * desde
			local feito = (virouX * passada.querX + virouY * passada.querY) / passada.quer
			local eixoX, eixoY = passada.eixoX, passada.eixoY
			if math.abs(girouX) + math.abs(girouY) > 0.04 * GRAU then
				passada.mexeuEm = agora
			end
			local quieto = passada.mexeuEm and agora - passada.mexeuEm > 0.02 and idade > 0.02
			if not (feito > 0.85 and eixoX.medido or quieto) and idade < (passada.mexeuEm and 0.15 or passada.andando and jeito.acertos > 1 and math.max(0.05, 2 * giro.atraso + dt) or passada.andando and 0.08 or 0.1) then
				return
			end
			passada.medida = true
			local virou = math.sqrt(virouX * virouX + virouY * virouY)
			local parado = virou < 0.1 * GRAU or virou < 0.1 * math.sqrt(passada.quer) or giro.confirmado and feito < 0.1
			-- No controle o dedo só fica encostado enquanto isso não atrapalhar os seus passos
			if andando and not parado and not (jeito.segura and passo.pico > 4 and not passo.prende) then
				levantarDedo()
				if not giro then
					return
				end
			end
			miraDoJogo.anotar(string.format("%spediu %.1f,%.1f girou %.1f,%.1f coice %.0f,%.0f%s%s", passada.andando and "(" .. JEITOS[jeito.qual] .. ") " or "",
				passada.querX / GRAU, passada.querY / GRAU,
				virouX / GRAU, virouY / GRAU, giro.coiceX / GRAU, giro.coiceY / GRAU, parado and " SEM EFEITO" or "",
				quantosDedos() > 0 and ", dedos seus " .. quantosDedos() or ""))
			if not parado then
				-- quanto tempo leva entre pedir e ver girar
				giro.atraso = giro.atraso + (math.min(0.12, math.max(0, idade - dt)) - giro.atraso) * 0.2
			end
			if passada.andando then
				-- andando no controle: quem decide é o jeito, sem mexer no que já funciona parado
				local bateu = not parado and feito > 0.25 and feito < 4 or not parado and not eixoX.medido and not eixoY.medido
				if bateu or passada.solta or passada.novo then
					julgarJeito(bateu)
				else
					jeito.segura = false -- encostado há mais tempo o jogo larga: agora encosta a cada vez
				end
				if not bateu and not miraDoJogo.dedoFunciona and not passada.solta then
					-- o jogo pode ignorar o começo do toque; mas esperar demais dá tempo de o analógico atrapalhar
					jeito.repouso = ((jeito.repouso or 1) + 2) % 6
				end
				if not bateu then
					if giro.dedo then
						levantarDedo()
					end
					return
				end
				giro.semEfeito = 0
			elseif parado then
				-- Não girou. Se o pulo foi grande, o jogo pode ter recusado: tenta com um menor antes de desconfiar do dedo
				if (passada.maior or 0) > 55 and teto > 55 then
					teto, porQuadro = math.max(50, passada.maior * 0.5), 50
					return
				end
				-- O jogo não viu o dedo, ou o seu está ocupando a tela
				giro.semEfeito, giro.provas = giro.semEfeito + 1, 0
				if giro.comVoce and giro.semEfeito >= 3 then
					-- o seu dedo está na tela e deve ser ele que o jogo escuta: não é defeito do script
					giro.semEfeito, giro.pausa = 3, agora + 0.1
					levantarDedo()
					return
				elseif not miraDoJogo.dedoFunciona then
					giro.repouso = math.min(7, giro.repouso + 2) -- o jogo pode ignorar o começo do toque
				end
				if giro.semEfeito % 2 == 0 then
					giro.pular = giro.pular + 1 -- tenta em outro canto da tela
					levantarDedo()
				end
				if not giro then
					return
				elseif giro.semEfeito >= 3 and not miraDoJogo.dedoFunciona then
					-- o que aprendeu pode estar errado: volta ao palpite
					giro.x.ganho, giro.y.ganho, giro.x.medido, giro.y.medido = giro.padrao.ganhoX, giro.padrao.ganhoY, false, false
				end
				if giro.semEfeito >= 8 and miraDoJogo.dedoFunciona then
					giro.semEfeito, giro.pausa = 4, agora + 0.2 -- já funcionou neste jogo: descansa e insiste
					levantarDedo()
					return
				elseif giro.semEfeito >= 8 then
					falhou.dedo, desistiu.dedo, aprendido.dedo = agora, (desistiu.dedo or -1) + 1, nil
					miraDoJogo.soltarGiro()
					return
				end
			else
				-- Girou mesmo por causa do dedo? Só se girou perto do que foi pedido, três vezes seguidas. O coice
				-- da arma ou você mexendo também giram, mas não batem com o pedido.
				local bateu = giro.provas > 0 and feito > 0.3 and feito < 3
				giro.semEfeito, giro.provas = 0, bateu and giro.provas + 1 or 1
				if giro.confirmado and (passada.maior or 0) > porQuadro * 0.9 then
					-- girou tudo? Da próxima vez arrasta mais de uma vez. Girou de menos? Volta
					if feito < 0.6 and passada.maior > 55 then
						teto = math.max(50, passada.maior * 0.6)
					end
					porQuadro = feito > 0.75 and math.min(160, porQuadro * 1.35) or feito < 0.6 and math.max(50, porQuadro * 0.5) or porQuadro
				end
				if not bateu and not giro.confirmado then
					giro.x.medido, giro.y.medido = false, false
				end
			end
			if not parado then
				-- com a câmera tremendo, a medida vale menos
				local tremendo = math.abs(giro.coiceX) + math.abs(giro.coiceY) > 2 * GRAU
				for _, par in ipairs({ { eixoX, virouX, passada.dx, giro.padrao.ganhoX }, { eixoY, virouY, passada.dy, giro.padrao.ganhoY } }) do
					local eixoDele, girado, andou, palpite = par[1], par[2], par[3], math.abs(par[4])
					local grande = math.abs(andou * eixoDele.ganho) > (tremendo and 2 or 0.3) * GRAU
					local cortou = giro.confirmado and feito < 0.6 and (passada.maior or 0) > 60 -- o jogo cortou o pulo: não é a sensibilidade
					if not cortou and math.abs(andou) >= 4 and math.abs(girado) > 0.1 * GRAU and (grande or not eixoDele.medido) then
						local ganho = girado / andou
						ganho = (ganho < 0 and -1 or 1) * math.max(palpite / 15, math.min(palpite * 15, math.abs(ganho)))
						if not eixoDele.medido then
							eixoDele.ganho, eixoDele.medido = ganho, true
						elseif ganho * eixoDele.ganho > 0 then
							local razao = math.max(0.5, math.min(2, ganho / eixoDele.ganho))
							eixoDele.ganho = eixoDele.ganho * (1 + (razao - 1) * (tremendo and 0.2 or 0.4))
						end
					end
				end
				if giro.provas >= 3 and not passada.andando then
					giro.confirmado, miraDoJogo.dedoFunciona, miraDoJogo.repouso = true, true, giro.repouso
					aprender("dedo", { ganhoX = giro.x.ganho, ganhoY = giro.y.ganho })
				end
			end
		else
			-- o que gira sem o script mandar é o coice ou você
			local filtro = 1 - math.exp(-dt / 0.12)
			giro.coiceX = giro.coiceX + (math.max(-1, math.min(1, girouX / dt)) - giro.coiceX) * filtro
			giro.coiceY = giro.coiceY + (math.max(-1, math.min(1, girouY / dt)) - giro.coiceY) * filtro
		end

		-- Folga, em studs no alvo. Na tela não atrapalha andar, então fica justo. No controle começa justo também, e
		-- só afrouxa se o boneco estiver mesmo perdendo passo por causa do toque.
		local porMouse = andando and JEITOS[jeito.qual] == "mouse"
		local solta = andando and JEITOS[jeito.qual] ~= "dedo" -- acaba no mesmo quadro: não fica dedo encostado
		local lados, altura = 0.25, 0.2
		if andando and atirando() then
			local calma = math.min(2, passo.calma)
			lados, altura = 0.5 * calma, 0.25 * calma
		elseif andando then
			lados, altura = 0.5 * passo.calma, 0.27 * passo.calma
			if passo.prende then
				lados, altura = 0.7 * passo.calma, 0.3
			end
		end
		local longe = math.max(1, distancia)
		local folgaX = math.max(0.25 * GRAU, math.min(4 * GRAU, lados / longe))
		local folgaY = math.max(0.25 * GRAU, math.min(4 * GRAU, altura / longe))
		erroY = erroY - 0.1 / longe -- na dúvida, um tiquinho abaixo: passar por cima da cabeça erra o tiro
		local vaiX, vaiY = giro.alvoX - giro.coiceX, giro.alvoY - giro.coiceY
		local veloz = math.sqrt((vaiX / folgaX) ^ 2 + (vaiY / folgaY) ^ 2) -- folgas por segundo
		local adiante = math.sqrt(vaiX * vaiX + vaiY * vaiY) > 1 * GRAU
			and math.min(0.25, 0.8 / veloz) + 0.017 or 0
		local eixoX, eixoY = porMouse and giro.mouseX or giro.x, porMouse and giro.mouseY or giro.y
		local dx = (erroX + vaiX * adiante) / eixoX.ganho
		local dy = (erroY + vaiY * adiante) / eixoY.ganho
		local tamanho = math.sqrt(dx * dx + dy * dy)
		if (erroX / folgaX) ^ 2 + (erroY / folgaY) ^ 2 < 1 or tamanho < 1.5 then
			giro.paradoEm = giro.paradoEm or agora
			if dedo and (andando and (passo.prende or passo.pico <= 4) or agora - giro.paradoEm > 0.25) then
				levantarDedo()
			end
			return
		end
		giro.paradoEm = nil
		local maximo = tela.X * (solta and 0.4 or 0.25)
		if tamanho > maximo then
			dx, dy = dx * maximo / tamanho, dy * maximo / tamanho
		end

		dedo = giro.dedo
		if solta then
			if dedo then
				levantarDedo()
				return
			end
		else
			local minX, maxX, minY, maxY = tela.X * 0.45, tela.X * 0.95, tela.Y * 0.1, tela.Y * 0.9
			if dedo and (dedo.x + dx < minX or dedo.x + dx > maxX or dedo.y + dy < minY or dedo.y + dy > maxY) then
				levantarDedo() -- chegou na beira: põe de novo no próximo quadro
				return
			elseif dedo and dedo.quadros < (andando and not miraDoJogo.dedoFunciona and jeito.repouso or giro.repouso) then
				return -- acabou de encostar
			elseif not dedo then
				-- encosta já deixando espaço para arrastar; o arrasto começa no próximo quadro
				local x, y = lugarDoDedo(camera, giro.pular)
				x = math.max(minX + 2, math.min(maxX - 2, x - dx / 2))
				y = math.max(minY + 2, math.min(maxY - 2, y - dy / 2))
				giro.dedo, giro.passada = { x = x, y = y, quadros = 0 }, nil
				giro.comVoce = next(miraDoJogo.dedosSeus) ~= nil or nil
				andar.simulei("Touch")
				miraDoJogo.continuarAndando()
				entrada:SendTouchEvent(DEDO, 0, x, y)
				return
			end
		end
		local querX, querY = dx * eixoX.ganho, dy * eixoY.ganho
		giro.passada = { dx = dx, dy = dy, faltaX = dx, faltaY = dy, falta = math.sqrt(dx * dx + dy * dy), em = agora, comecou = agora,
			lado = giro.lado, cima = giro.cima, querX = querX, querY = querY, quer = math.max(1e-9, querX * querX + querY * querY),
			andando = andando and true or nil, mouse = porMouse or nil, rapido = solta and not porMouse or nil, solta = solta or nil, novo = dedo and not dedo.usado or nil, eixoX = eixoX, eixoY = eixoY }
		if dedo then
			dedo.usado = true
		end
		return girarComDedo(camera, erroX, erroY, 0, 0, dt, distancia, agora) -- já arrasta o primeiro pedaço
	end

	local function comecar()
		local modo = escolherModo()
		if not modo or not entrada then
			return false
		end
		local sabe, padrao = aprendido[modo] or {}, MODOS[modo]
		local ganhoX, ganhoY = sabe.ganhoX or padrao.ganhoX, sabe.ganhoY or padrao.ganhoY
		-- pouco peso no palpite: as primeiras medidas já mandam
		local peso = (padrao.maximo * 0.25) ^ 2 * 0.04
		if modo == "controle" and caminho.ganhoX then
			ganhoX, ganhoY = caminho.ganhoX, caminho.ganhoY -- de quando a arma estava acompanhando
		end
		giro = {
			modo = modo, desde = os.clock(), id = modo == "controle" and numeroDoControle(sabe.id) or sabe.id,
			maximo = padrao.maximo, padrao = padrao,
			x = { ganho = ganhoX, cima = ganhoX * peso, baixo = peso, mandou = 0, mediu = 0, valor = 0 },
			y = { ganho = ganhoY, cima = ganhoY * peso, baixo = peso, mandou = 0, mediu = 0, valor = 0 },
			andou = 0, pediu = 0, coiceX = 0, coiceY = 0, semEfeito = 0,
			atraso = 0.017,
			mouseX = miraDoJogo.ganhoMouseX or { ganho = MODOS.mouse.ganhoX }, mouseY = miraDoJogo.ganhoMouseY or { ganho = MODOS.mouse.ganhoY }, provas = 0, pular = 0, repouso = miraDoJogo.repouso or 1,
			confirmado = modo == "dedo" and sabe.ganhoX ~= nil and not sabe.antigo or nil,
		}
		-- o que veio de outro dia é só um palpite melhor: a sensibilidade pode ter mudado
		giro.x.medido = sabe.ganhoX ~= nil and not sabe.antigo
		giro.y.medido = giro.x.medido
		miraDoJogo.ganhoMouseX, miraDoJogo.ganhoMouseY = giro.mouseX, giro.mouseY
		return true
	end

	-- Mede quanto o jogo girou com o que foi mandado e decide o próximo valor
	local function eixo(dados, erro, girou, querendo, dt, minimo, maximoGanho)
		local filtro = 1 - math.exp(-dt / 0.05)
		dados.mandou = dados.mandou + (dados.valor - dados.mandou) * filtro
		dados.mediu = dados.mediu + (girou / dt - dados.mediu) * filtro
		local esquece = math.exp(-dt / 0.5)
		if math.abs(dados.mandou) > giro.maximo * 0.004 then
			dados.cima = dados.cima * esquece + dados.mediu * dados.mandou * dt
			dados.baixo = dados.baixo * esquece + dados.mandou * dados.mandou * dt
			dados.giros = (dados.giros or 0) * esquece + dados.mediu * dados.mediu * dt
			local ganho = dados.baixo > 0 and dados.cima / dados.baixo or dados.ganho
			local sinal = ganho < 0 and -1 or 1
			if (dados.pressa or 1) < 0.85 and dados.baixo > 0 then
				-- indo e voltando com atraso, a conta de cima sai pequena demais e faz passar ainda mais do alvo
				sinal = dados.sinal or sinal
				ganho = math.max(math.abs(ganho), math.sqrt(dados.giros / dados.baixo))
			else
				dados.sinal = sinal
			end
			dados.ganho = sinal * math.max(minimo, math.min(maximoGanho, math.abs(ganho)))
		end
		-- Passou do alvo para um lado e para o outro? O jogo demora a responder: corrige mais devagar.
		local agora = os.clock()
		dados.pressa = math.min(1, (dados.pressa or miraDoJogo.pressa or 1) + 0.03 * dt)
		if erro * (dados.ladoDoErro or 0) < 0 and math.abs(erro) > 0.1 * GRAU then
			if dados.pico > 1.5 * GRAU and dados.picoAntes > 1.5 * GRAU and agora - dados.virouEm < 0.7 then
				dados.pressa = math.max(0.45, dados.pressa * 0.75)
				miraDoJogo.pressa = dados.pressa
			end
			dados.picoAntes, dados.pico, dados.virouEm = dados.pico, 0, agora
		end
		if math.abs(erro) > 0.1 * GRAU then
			dados.ladoDoErro = erro
			dados.pico = math.max(dados.pico or 0, math.abs(erro))
			dados.picoAntes, dados.virouEm = dados.picoAntes or 0, dados.virouEm or agora
		end
		if math.abs(erro) < 0.15 * GRAU and math.abs(querendo) < 1 * GRAU then
			dados.valor = 0
		else
			dados.valor = math.max(-giro.maximo, math.min(giro.maximo, (erro * VELOCIDADE[giro.modo] * dados.pressa + querendo) / dados.ganho))
		end
		return dados.valor
	end

	-- A cada quadro da trava. doJogo = câmera que o jogo escreveu neste quadro; querendo = direção da trava.
	-- Devolve o quanto a arma está fora, em graus, ou nil se não dá para saber.
	function miraDoJogo.girarJogo(camera, doJogo, querendo, dt, distancia)
		dt = math.max(dt, 1 / 240)
		local agora = os.clock()
		local fora = math.acos(math.max(-1, math.min(1, doJogo:Dot(querendo)))) / GRAU
		if giro and giro.soltarEm then
			-- veio outro alvo: o mesmo dedo e o que já sabe do coice continuam valendo
			giro.soltarEm, giro.desde, giro.querLado, giro.querCima, giro.paradoEm = nil, agora, nil, nil, nil
			giro.alvoX, giro.alvoY = 0, 0
			if giro.passada then
				giro.passada.medida, giro.passada.falta = true, 0
			end
			miraDoJogo.anotar(string.format("alvo novo, arma a %.1f graus", fora))
		end
		if not giro then
			-- neste jogo a arma já precisou de ajuda? Então começa na hora
			local sabe = next(aprendido) ~= nil
			foraDesde = fora > (sabe and 0.5 or 2) and (foraDesde or agora) or nil
			if not foraDesde or not sabe and agora - foraDesde < 0.1 or not comecar() then
				return fora
			end
			miraDoJogo.anotar(string.format("começou a virar pelo %s, arma a %.1f graus", giro.modo, fora))
		end

		if giro.modo == "controle" and not giro.id then
			if giro.achou then
				idDoControle = giro.achou < CONTROLE_NOVO and giro.achou or nil
				giro.id = idDoControle and numeroDoControle(idDoControle) or giro.achou
				MANDAR.controle(0, 0)
			elseif not giro.avisouEm then
				giro.avisouEm = agora
				local mandou = pcall(function()
					for id = 0, CONTROLE_NOVO - 1 do
						entrada:HandleGamepadAxisInput(id, Enum.KeyCode.Thumbstick2, avisoDe(id), 0, 0)
					end
				end)
				if not mandou then
					falhou.controle = math.huge
					miraDoJogo.soltarGiro()
				end
			elseif agora - giro.avisouEm > 0.15 then
				if giro.conectou then
					falhou.controle = math.huge -- este executor não aceita: não adianta repetir
					miraDoJogo.soltarGiro()
				else
					-- nenhum respondeu: cria um controle a mais, só para o giro
					giro.conectou, giro.avisouEm = true, agora
					pcall(function()
						miraDoJogo.controleNovo = true
						entrada:HandleGamepadConnect(CONTROLE_NOVO)
						entrada:HandleGamepadAxisInput(CONTROLE_NOVO, Enum.KeyCode.Thumbstick2, avisoDe(CONTROLE_NOVO), 0, 0)
					end)
				end
			end
			return fora
		end

		local lado, cima = angulos(doJogo)
		local querLado, querCima = angulos(querendo)
		local girouX = giro.lado and curto(lado - giro.lado) or 0
		local girouY = giro.cima and cima - giro.cima or 0
		local alvoX = giro.querLado and curto(querLado - giro.querLado) / dt or 0
		local alvoY = giro.querCima and (querCima - giro.querCima) / dt or 0
		local filtro = 1 - math.exp(-dt / 0.08)
		giro.alvoX = (giro.alvoX or 0) + (math.max(-4, math.min(4, alvoX)) - (giro.alvoX or 0)) * filtro
		giro.alvoY = (giro.alvoY or 0) + (math.max(-4, math.min(4, alvoY)) - (giro.alvoY or 0)) * filtro
		giro.lado, giro.cima, giro.querLado, giro.querCima = lado, cima, querLado, querCima

		giro.distancia = distancia
		if giro.modo == "dedo" then
			if caminho.qual == 3 and not caminho.arrumou then
				-- no controle, o dedo encostado atrapalha andar: começa pelos trancos
				caminho.arrumou = true
				if not next(jeito.testou) and jeito.notas[1] < 0.8 then
					jeito.qual, jeito.notas[1] = 2, 0.5
				end
			end
			local mandou, erro = pcall(girarComDedo, camera, curto(querLado - lado), querCima - cima, girouX, girouY, dt, distancia, agora)
			if not mandou then
				warn("Círculo HUD: girar o jogo: " .. tostring(erro))
				falhou.dedo = math.huge
				miraDoJogo.soltarGiro()
			elseif caminho.sair then
				caminho.sair = nil
				miraDoJogo.soltarGiro()
			end
			return fora
		end

		-- sem efeito nenhum: tenta outro jeito
		local pediu = math.abs(giro.x.valor) + math.abs(giro.y.valor)
		if pediu > giro.maximo * 0.02 then
			giro.pediu = giro.pediu + dt
			if giro.modo == "mouse" then
				-- só conta o que girou para o lado pedido: o coice da arma também gira
				if girouX * giro.x.valor * giro.padrao.ganhoX > 0 then
					giro.andou = giro.andou + math.abs(girouX)
				end
			else
				giro.andou = giro.andou + math.abs(girouX) + math.abs(girouY)
			end
		end
		if giro.modo == "controle" and giro.pediu > 0.25 and giro.andou < 0.5 * GRAU and caminho.qual < 3 and andar.analogico() then
			-- não virou nada, mas você está andando: pode ser só o seu controle apagando
			caminho.qual, caminho.cheio = giro.id == CONTROLE_NOVO and 3 or caminho.qual + 1, 0
			miraDoJogo.anotar("andando, o analógico não vira nada: tenta o caminho " .. caminho.qual)
			miraDoJogo.soltarGiro()
			return fora
		elseif giro.pediu > (giro.modo == "controle" and 0.8 or 0.25) and giro.andou < 0.5 * GRAU then
			falhou[giro.modo] = agora
			desistiu[giro.modo] = (desistiu[giro.modo] or 0) + 1
			miraDoJogo.soltarGiro()
			return fora
		elseif giro.andou >= 0.5 * GRAU then
			giro.confirmado = true
			aprender(giro.modo, { ganhoX = giro.x.ganho, ganhoY = giro.y.ganho,
				id = giro.id ~= CONTROLE_NOVO and giro.id or aprendido[giro.modo] and aprendido[giro.modo].id or nil })
		end

		local padrao = giro.padrao
		local x = eixo(giro.x, curto(querLado - lado), girouX, giro.alvoX, dt, math.abs(padrao.ganhoX) / 15, math.abs(padrao.ganhoX) * 15)
		local y = eixo(giro.y, querCima - cima, girouY, giro.alvoY, dt, math.abs(padrao.ganhoY) / 15, math.abs(padrao.ganhoY) * 15)
		-- o jogo ignora o analógico pouco inclinado: até ele responder, empurra cada vez mais forte
		local maior = math.max(math.abs(x), math.abs(y))
		local minimo = giro.modo == "controle" and not giro.confirmado and math.min(1, 0.3 + giro.pediu) or 0
		if maior > 0 and maior < minimo then
			x, y = x * minimo / maior, y * minimo / maior
			giro.x.valor, giro.y.valor = x, y
		end
		if giro.modo == "controle" and giro.confirmado and conferirCaminho(fora, dt) then
			miraDoJogo.soltarGiro() -- recomeça no próximo quadro, pelo outro caminho
			return fora
		end
		if giro.modo == "controle" then
			ligarReforco()
		end
		local mandou, erro = pcall(MANDAR[giro.modo], x, y, dt, camera)
		if not mandou then
			warn("Círculo HUD: girar o jogo: " .. tostring(erro))
			falhou[giro.modo] = math.huge
			miraDoJogo.soltarGiro()
		end
		return fora
	end

	-- O coice tirou a arma de cima do alvo? O tiro automático espera ela voltar, no máximo 0,4 s por vez.
	local foraEm = nil
	function miraDoJogo.foraDoCorpo(visao)
		local longe = giro and giro.modo == "dedo" and giro.confirmado and giro.semEfeito < 3 and visao.fora and giro.distancia
		if not longe or math.tan(math.rad(math.min(60, visao.fora))) * longe < 1 or visao.fora < 0.4 then
			foraEm = nil
			return false
		end
		foraEm = foraEm or os.clock()
		if os.clock() - foraEm > 0.4 then
			foraEm = nil
			return false
		end
		return true
	end

	-- A arma ainda está chegando no alvo? O tiro automático espera, no máximo 2 segundos.
	function miraDoJogo.virandoArma(fora)
		return giro ~= nil and fora ~= nil and fora > 3 and os.clock() - giro.desde < 2 and not desistiu[giro.modo]
	end

	-- Texto para o status da trava
	function miraDoJogo.textoDoGiro(fora)
		if giro and fora then
			local por = giro.modo == "controle" and (giro.id == CONTROLE_NOVO and "controle extra" or "controle")
				or giro.modo == "dedo" and (giro.andava and JEITOS[jeito.qual] ~= "dedo" and "tranco" or "toque") or "mouse"
			if giro.modo == "dedo" and giro.andava and jeito.nenhum then
				return " (neste jogo a arma só vira com você parado)"
			elseif giro.semEfeito >= 3 then
				return " (a arma não responde ao " .. por .. (quantosDedos() > 0 and ": tire o dedo da câmera)" or ")")
			end
			return (fora < 2.5 and " (arma junto, pelo " or " (virando a arma, pelo ") .. por .. ")"
		elseif not fora or fora < 2.5 then
			return ""
		end
		return next(falhou) and " (a arma deste jogo não acompanha)" or ""
	end
	table.insert(conexoes, { Disconnect = miraDoJogo.soltarGiro })
end

-- Enquanto você mexe na câmera, a trava fica solta
local function mexeuNaCamera()
	ultimoManual = os.clock()
	if seguindo then
		pararDeSeguir("você mexeu na câmera")
	elseif miraDoJogo.soltarGiro and not giroTela.virandoOJogo() then
		miraDoJogo.soltarGiro()
	end
end

-- O dedo que anda com o personagem não conta como mexer na câmera
local function noAnalogico(posicao)
	local toque = playerGui:FindFirstChild("TouchGui")
	local controles = toque and toque:FindFirstChild("TouchControlFrame")
	for _, nome in ipairs({ "DynamicThumbstickFrame", "ThumbstickFrame" }) do
		local area = controles and controles:FindFirstChild(nome)
		if area and area.Visible then
			local canto, tamanho = area.AbsolutePosition, area.AbsoluteSize
			if posicao.X >= canto.X and posicao.X <= canto.X + tamanho.X
				and posicao.Y >= canto.Y and posicao.Y <= canto.Y + tamanho.Y then
				return true
			end
		end
	end
	return false
end

do
	-- Muitos jogos põem o analógico da tela onde o dedo encostar, até quase o meio. Esse dedo não gira a câmera: se
	-- contasse, a trava só pegaria com você parado. É ele quando está na metade esquerda, é o mais à esquerda dos
	-- seus dedos e o boneco anda junto.
	local function lugar()
		local corpo, camera = jogador.Character, workspace.CurrentCamera
		local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
		local olho = camera.CFrame.Position
		return (raiz and (raiz.Position - olho).Magnitude < 80 and raiz.Position or olho) * Vector3.new(1, 0, 1)
	end

	-- Guarda onde o boneco estava, para saber se ele anda enquanto o dedo mexe
	function miraDoJogo.marcarLugar(toque)
		toque.lugar, toque.lugarEm = lugar(), os.clock()
	end

	function miraDoJogo.dedoDeAndar(input, toque)
		local agora = os.clock()
		if toque.inicio.X > workspace.CurrentCamera.ViewportSize.X * 0.55 or andar.analogico() then
			return false
		end
		for outro in pairs(miraDoJogo.dedosSeus) do
			if outro ~= input and outro.Position.X < toque.inicio.X then
				return false -- quem anda é o outro
			end
		end
		local passou = agora - toque.lugarEm
		if passou > 0.05 and (lugar() - toque.lugar).Magnitude > 3 * passou then
			toquesCamera[input] = nil -- até você levantar este dedo
			return true
		end
		toque.duvidaEm = toque.duvidaEm or agora
		return agora - toque.duvidaEm < 0.2 -- o boneco leva um instante para começar a andar
	end
end

table.insert(conexoes, UserInputService.InputBegan:Connect(function(input, usadoPorBotao)
	local meu = miraDoJogo.foiMeuGiro(input)
	if input.UserInputType == Enum.UserInputType.Touch and not meu then
		miraDoJogo.dedosSeus[input] = true
	end
	if usadoPorBotao or meu then
		return
	end
	if input.UserInputType == Enum.UserInputType.Touch then
		-- o lado esquerdo da tela é para andar, mesmo em jogo com controle próprio
		local camera = workspace.CurrentCamera
		local ladoDaCamera = not camera or input.Position.X > camera.ViewportSize.X * 0.35
		if ladoDaCamera and not noAnalogico(input.Position) then
			toquesCamera[input] = {
				inicio = input.Position, base = input.Position, baseEm = os.clock(), atual = input.Position,
			}
			miraDoJogo.marcarLugar(toquesCamera[input])
		end
	elseif input.KeyCode == Enum.KeyCode.Left or input.KeyCode == Enum.KeyCode.Right then
		mexeuNaCamera() -- setas do teclado giram a câmera
	end
end))

table.insert(conexoes, UserInputService.InputChanged:Connect(function(input)
	local tipo = input.UserInputType
	if miraDoJogo.foiMeuGiro(input) then
		return
	elseif tipo == Enum.UserInputType.Touch then
		local toque = toquesCamera[input]
		if toque then
			if os.clock() - toque.baseEm > 0.15 then
				toque.base, toque.baseEm = toque.atual, os.clock()
				if os.clock() - toque.lugarEm > 0.3 then
					miraDoJogo.marcarLugar(toque)
				end
			end
			toque.atual = input.Position
			if (toque.atual - toque.base).Magnitude > (seguindo and TREMIDA.travado or TREMIDA.solto)
				and not miraDoJogo.dedoDeAndar(input, toque) then
				mexeuNaCamera()
			end
		end
	elseif tipo == Enum.UserInputType.MouseMovement then
		-- o mouse só gira a câmera quando está preso (botão direito ou 1ª pessoa)
		if UserInputService.MouseEnabled and UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default
			and input.Delta.Magnitude > (seguindo and 5 or 2) then
			mexeuNaCamera()
		end
	elseif input.KeyCode == Enum.KeyCode.Thumbstick2 and input.Position.Magnitude > (seguindo and ZONA_MORTA.travado or ZONA_MORTA.solto) then
		mexeuNaCamera()
	end
end))

table.insert(conexoes, UserInputService.InputEnded:Connect(function(input)
	local seu = miraDoJogo.dedosSeus[input]
	toquesCamera[input], miraDoJogo.dedosSeus[input] = nil, nil
	if seu then
		miraDoJogo.dedoSaiu()
	end
end))

-- Analógico ou seta segurados parados não avisam nada, então pergunta direto
local function segurandoCamera()
	if UserInputService:IsKeyDown(Enum.KeyCode.Left) or UserInputService:IsKeyDown(Enum.KeyCode.Right) then
		return true
	end
	local folga = seguindo and ZONA_MORTA.travado or ZONA_MORTA.solto
	for _, controle in ipairs(UserInputService:GetConnectedGamepads()) do
		for _, botao in ipairs(UserInputService:GetGamepadState(controle)) do
			if botao.KeyCode == Enum.KeyCode.Thumbstick2 and botao.Position.Magnitude > folga and not miraDoJogo.foiMeuGiro(botao) then
				return true
			end
		end
	end
	return false
end

-- Verdadeiro se tem algo entre a câmera e o ponto
local function tampado(camera, modelo, ponto)
	local ignorar = { modelo }
	if jogador.Character then
		table.insert(ignorar, jogador.Character)
	end
	filtroRaio.FilterDescendantsInstances = ignorar
	local olho = camera.CFrame.Position
	return workspace:Raycast(olho, ponto - olho, filtroRaio) ~= nil
end

-- Sem limite, vale qualquer NPC que o jogo tenha carregado no aparelho
local function alcanceDaTrava()
	return cfg.cameraSemLimite and math.huge or cfg.espAlcance
end

-- Guarda onde a câmera está em relação a você (zoom e ombro)
local function assumirCamera(camera)
	local atual = camera.CFrame
	local visao = {
		giro = atual.Rotation, raiz = nil, foco = nil, recuo = nil, fator = pessoa.fator,
		cabeca = nil, -- da raiz do NPC até a cabeça, sem o balanço da animação
		ponto = nil, -- último lugar da cabeça no mapa
		tempo = 0, -- segundos desde que travou
		firme = false, -- true depois que a mira chegou na cabeça: daí em diante não atrasa mais
		final = nil, -- última posição e direção que o script colocou
	}

	local corpo = jogador.Character
	local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
	if raiz then
		local foco = camera.Focus.Position
		if (foco - raiz.Position).Magnitude > 8 then
			foco = raiz.Position + Vector3.new(0, 1.5, 0) -- foco estranho: usa a altura do pescoço
		end
		local recuo = atual.Rotation:Inverse() * (atual.Position - foco)
		if pessoa.zoom then -- estava espremida numa parede: guarda a distância que ela teria sem a parede
			recuo = Vector3.new(recuo.X, recuo.Y, recuo.Z / math.max(0.2, pessoa.folga))
		end
		if recuo.Magnitude <= 60 then -- mais longe que isso, a câmera não está seguindo o seu corpo
			visao.raiz, visao.foco, visao.recuo = raiz, foco - raiz.Position, recuo
		end
	end

	return visao
end

-- Em alguns jogos quem morre não some: o corpo fica invisível, ou é guardado longe até ele renascer.
do
	local vistos = setmetatable({}, { __mode = "k" }) -- [modelo] = { em, pecas, sumido }

	function alvos.invisivel(modelo)
		local agora, info = os.clock(), vistos[modelo]
		if not info or agora > info.refazerEm then
			info = { refazerEm = agora + 3, em = 0, pecas = {}, sumido = false }
			for _, item in ipairs(modelo:GetDescendants()) do
				if item:IsA("BasePart") and #info.pecas < 150 then
					table.insert(info.pecas, item)
				end
			end
			vistos[modelo] = info
		end
		if agora >= info.em then
			info.em, info.sumido = agora + 0.05, #info.pecas > 0
			for _, item in ipairs(info.pecas) do
				if item.Parent and item.Transparency < 0.95 then
					info.sumido = false
					break
				end
			end
		end
		return info.sumido
	end

	-- A cada quadro, antes de a trava mexer na câmera. Player com o corpo normal do Roblox não entra aqui.
	function alvos.conferirCorpo()
		if not seguindo or seguindo.player or not seguindo.raiz:IsDescendantOf(workspace) then
			return
		end
		local onde, antes = seguindo.raiz.Position, seguindo.ondeEstava
		seguindo.ondeEstava = onde
		seguindo.apareceu = seguindo.apareceu or not alvos.invisivel(seguindo.modelo)
		if antes and (onde - antes).Magnitude > 25 then
			pararDeSeguir("alvo") -- pulou para outro canto do mapa em um quadro
		elseif seguindo.apareceu and alvos.invisivel(seguindo.modelo) then
			pararDeSeguir("alvo")
		end
	end
end

-- Continua valendo? Travado, só solta se você mexer na câmera, se um dos dois morrer ou se o NPC
-- sair do jogo. Parede e distância só contam na hora de travar.
local function aindaSegue()
	local minha, corpoMeu = seguindo.visao.raiz, jogador.Character
	if minha and not (corpoMeu and minha:IsDescendantOf(corpoMeu) and minha:IsDescendantOf(workspace)) then
		local estado = alvos.trocaDeCorpo()
		if estado == "esperando" then
			return true -- o corpo sumiu agora há pouco: pode ser uma transformação
		elseif estado ~= "transformou" or pessoa.saiuDaPrimeira() then
			return false -- você renasceu, ou o jogo tirou a câmera da 1ª pessoa: não prender nela
		end
		seguindo.visao = assumirCamera(workspace.CurrentCamera) -- mesmo lugar, corpo novo: continua
	end

	local modelo, info = seguindo.modelo, seguindo.info
	local raiz = seguindo.raiz
	local player = seguindo.player
	if player then
		if player.Character ~= modelo or not alvos.partes(player) or not raiz:IsDescendantOf(workspace)
			or alvos.caiu(player, raiz, seguindo.mira) then
			return false -- saiu do jogo, renasceu, morreu ou o corpo sumiu
		end
	end
	if not raiz.Parent and modelo:IsDescendantOf(workspace) then
		raiz = acharRaiz(modelo) -- o jogo trocou as partes dele: procura de novo
		if raiz then
			seguindo.raiz, seguindo.mira = raiz, acharMira(modelo, raiz)
			seguindo.visao.cabeca = nil
			info.raiz = raiz
		end
	end
	if not raiz or not raiz:IsDescendantOf(workspace) then
		-- o Roblox pode ter descarregado ele por um instante: espera um pouco antes de desistir
		seguindo.sumiuEm = seguindo.sumiuEm or os.clock()
		-- perto de você o Roblox não descarrega nada: sumiu, morreu
		local onde = seguindo.visao.ponto
		local perto = onde and (onde - workspace.CurrentCamera.CFrame.Position).Magnitude < 60
		return os.clock() - seguindo.sumiuEm < ((seguindo.gente or perto) and 0.1 or 1.5)
	end
	seguindo.sumiuEm = nil

	-- a cabeça sumiu, mas o corpo ficou: procura se o jogo colocou outra
	local ponta = seguindo.mira.cabeca or seguindo.mira.osso
	if ponta and not ponta:IsDescendantOf(workspace) then
		local nova = acharMira(modelo, raiz)
		if nova.cabeca or nova.osso then
			seguindo.mira = nova
		end
	end
	if player then
		return true
	end

	if seguindo.gente then
		if seguindo.dono and not seguindo.dono.Parent then
			return false -- saiu do jogo
		end
	else
		corpoDePlayer(modelo, info)
		if info.vinculo then
			return false -- era o corpo de um player
		end
	end
	local vida = vidaDoNpc(modelo, info.humanoide or seguindo.humanoide, info)
	if (vida and vida <= 0) or morte.sinal(modelo, info, true) or morte.caiu(modelo, info, seguindo.mira) then
		vivosEm = 0 -- refaz a lista já, para não escolher ele de novo
		return false
	end
	return true
end

-- Não deixa a câmera entrar na parede: aproxima ela de você
local function semParede(foco, posicao)
	local caminho = posicao - foco
	if caminho.Magnitude < 0.5 then
		return posicao
	end
	local ignorar = {}
	if seguindo then
		table.insert(ignorar, seguindo.modelo)
	end
	if jogador.Character then
		table.insert(ignorar, jogador.Character)
	end
	for _ = 1, 4 do
		filtroRaio.FilterDescendantsInstances = ignorar
		-- uma bolinha em vez de uma linha: a câmera não encosta nem corta a quina da parede
		local batida = workspace:Spherecast(foco, 0.35, caminho, filtroRaio)
		if not batida then
			return posicao
		end
		local parte = batida.Instance
		local modelo = parte:FindFirstAncestorOfClass("Model")
		local corpoDeAlguem = modelo and modelo:FindFirstChildOfClass("Humanoid")
		if parte.CanCollide and parte.Transparency < 0.3 and not corpoDeAlguem then
			return foco + caminho.Unit * math.max(0, batida.Distance - 0.1)
		end
		table.insert(ignorar, parte) -- vidro, folha ou personagem: olha através
	end
	return posicao
end

-- Parede na frente: aproxima na hora. Parede saiu: afasta aos poucos, sem tranco.
-- Devolve quanto do caminho dá para usar, de 0 a 1.
function pessoa.medirFolga(foco, destino, dt)
	local inteiro = (destino - foco).Magnitude
	if inteiro < 0.5 then
		return 1
	end
	local livre = (semParede(foco, destino) - foco).Magnitude / inteiro
	if livre < pessoa.folga then
		pessoa.folga = livre
	else
		pessoa.folga = pessoa.folga + (livre - pessoa.folga) * (1 - math.exp(-6 * dt))
	end
	return pessoa.folga
end

function pessoa.semTranco(foco, destino, dt)
	return foco + (destino - foco) * pessoa.medirFolga(foco, destino, dt)
end

-- Conta exata: a direção em que a câmera, deslocada de "recuo" (ombro, altura e distância),
-- aponta bem no alvo. "ate" é o vetor do seu pescoço até o alvo; "mira" é a direção da mira vista da
-- câmera (nil = meio da tela). Devolve a direção e o recuo usado.
function pessoa.apontar(ate, recuo, mira)
	local distancia = ate.Magnitude
	local x, y = recuo.X, recuo.Y
	local lado = math.sqrt(x * x + y * y)
	if lado > distancia * 0.6 then -- NPC colado em você: diminui o ombro para a conta existir
		local menos = distancia * 0.6 / lado
		x, y = x * menos, y * menos
	end
	local usado = Vector3.new(x, y, recuo.Z)

	-- lugar do alvo visto da câmera, com o pescoço na origem: em cima da linha da mira, na distância certa
	local frente = nil
	if mira and (math.abs(mira.X) > 0.001 or math.abs(mira.Y) > 0.001) then
		local a, b = mira:Dot(mira), 2 * usado:Dot(mira)
		local dentro = b * b - 4 * a * (usado:Dot(usado) - distancia * distancia)
		local passo = dentro >= 0 and (-b + math.sqrt(dentro)) / (2 * a) or 0
		if passo > 0.5 then
			local lugar = usado + mira * passo
			x, y, frente = lugar.X, lugar.Y, -lugar.Z
		end
	end
	frente = frente or math.sqrt(distancia * distancia - x * x - y * y) -- meio da tela, ou alvo perto demais

	local raio = math.sqrt(y * y + frente * frente)
	local cima = math.asin(math.max(-1, math.min(1, ate.Y / raio))) - math.atan2(y, frente)
	local z = y * math.sin(cima) - frente * math.cos(cima)
	local volta = math.atan2(ate.X, ate.Z) - math.atan2(x, z)
	return CFrame.Angles(0, volta, 0) * CFrame.Angles(cima, 0, 0), usado
end

-- Descobre se você está mirando: gatilho esquerdo do controle, ou o jogo fechou o campo de visão
function pessoa.atualizarMira(camera, dt)
	local mirando = false
	if pessoa.modo == "terceira" and cfg.ombro and cfg.ombroMira then
		local fov = camera.FieldOfView
		pessoa.fovNormal = pessoa.fovNormal or fov
		mirando = fov < pessoa.fovNormal * 0.8
		if not mirando then
			pessoa.fovNormal = pessoa.fovNormal + (fov - pessoa.fovNormal) * math.min(1, dt)
			for _, controle in ipairs(UserInputService:GetConnectedGamepads()) do
				mirando = mirando or UserInputService:IsGamepadButtonDown(controle, Enum.KeyCode.ButtonL2)
			end
		end
	end
	pessoa.mirando = mirando
	pessoa.fator = pessoa.fator + ((mirando and 0.5 or 1) - pessoa.fator) * (1 - math.exp(-12 * dt))
end

-- Com a trava em um NPC, o corpo fica virado para ele e você anda de lado.
-- Vale sempre que a câmera estiver atrás de você, com a 3ª pessoa do script ou a do próprio jogo.
function pessoa.soltarCorpo()
	local preso = pessoa.preso
	if preso then
		pessoa.preso = nil
		preso.humanoide.AutoRotate = preso.auto
	end
end

function pessoa.olharParaAlvo(dt)
	local raiz = seguindo and seguindo.visao.raiz
	local humanoide = raiz and raiz.Parent and raiz.Parent:FindFirstChildOfClass("Humanoid")
	if not humanoide or seguindo.visao.recuo.Magnitude <= 2.5 -- 1ª pessoa: o corpo já segue a câmera
		or humanoide.Sit or humanoide.PlatformStand or raiz.Anchored
		or humanoide:GetState() == Enum.HumanoidStateType.Climbing then
		pessoa.soltarCorpo()
		return
	end
	if not pessoa.preso or pessoa.preso.humanoide ~= humanoide then
		pessoa.soltarCorpo()
		pessoa.preso = { humanoide = humanoide, auto = humanoide.AutoRotate }
	end
	if humanoide.AutoRotate then
		humanoide.AutoRotate = false -- senão o Roblox vira o corpo para onde você anda
	end

	local rumo = ((seguindo.visao.ponto or pontoDaMira(seguindo.mira)) - raiz.Position) * Vector3.new(1, 0, 1) -- só para os lados, sem inclinar
	if rumo.Magnitude > 1 then
		-- já de frente (menos de 2 graus): não mexe, para não atrapalhar o andar
		if raiz.CFrame.LookVector:Dot(rumo.Unit) < 0.9994 then
			local virado = CFrame.lookAt(raiz.Position, raiz.Position + rumo)
			raiz.CFrame = raiz.CFrame:Lerp(virado, 1 - math.exp(-18 * dt))
		end
	end
end

-- Mirando sem trava, o corpo olha para onde a câmera olha
function pessoa.virarCorpo()
	local virar = pessoa.modo == "terceira" and cfg.ombroMira and pessoa.mirando and not seguindo
	if virar or pessoa.virou then
		pessoa.virou = virar
		pcall(function()
			UserSettings():GetService("UserGameSettings").RotationType =
				virar and Enum.RotationType.CameraRelative or Enum.RotationType.MovementRelative
		end)
	end
end

-- Jogo com câmera própria em 1ª pessoa não liga para o zoom do Roblox. Nele, depois que o jogo
-- coloca a câmera na sua cabeça, o script leva ela para trás. Devolve true se levou.
function pessoa.afastar(camera)
	local corpo = jogador.Character
	if pessoa.modo ~= "terceira" or not corpo or seguindo or camera.CameraType ~= Enum.CameraType.Scriptable then
		return false
	end
	local cabeca = corpo:FindFirstChild("Head") or corpo:FindFirstChild("HumanoidRootPart")
	local atual = camera.CFrame
	-- longe da cabeça, ou já está em 3ª pessoa ou é uma cena do jogo
	if cabeca and (atual.Position - cabeca.Position).Magnitude < 4 then
		local destino = atual.Position - atual.LookVector * cfg.visaoDistancia + Vector3.new(0, 1, 0)
		camera.CFrame = CFrame.new(semParede(atual.Position, destino)) * atual.Rotation
		return true
	end
	return false
end

-- Câmera no ombro: desloca para o lado e para cima, para o seu corpo não ficar na frente da mira.
-- A direção não muda, então a mira continua no centro da tela.
function pessoa.noOmbro(camera, dt, levada)
	local corpo = jogador.Character
	local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
	-- só mexe quando a posição acabou de ser refeita neste quadro; senão o deslocamento somaria sem parar
	local refeita = levada or camera.CameraType == Enum.CameraType.Custom or camera.CameraType == Enum.CameraType.Follow
	if pessoa.modo ~= "terceira" or not cfg.ombro or seguindo or not raiz or not refeita then
		pessoa.focoSuave = nil
		if not seguindo then
			pessoa.zoom = nil
		end
		return
	end

	local atual = camera.CFrame
	local foco = camera.Focus.Position
	if (foco - raiz.Position).Magnitude > 8 then
		foco = raiz.Position + Vector3.new(0, 1.5, 0) -- foco estranho: usa a altura do pescoço
	end

	-- o zoom muda aos poucos; aproximar é mais rápido que afastar
	local zoom = (atual.Position - foco).Magnitude
	local antes = pessoa.zoom or zoom
	pessoa.zoom = antes + (zoom - antes) * (1 - math.exp(-(zoom < antes and 20 or 6) * dt))
	local peso = math.max(0, math.min(1, (pessoa.zoom - 2) / 5)) -- bem de perto, volta ao centro

	if cfg.ombroSuave then
		local suave = pessoa.focoSuave or raiz.Position
		if (suave - raiz.Position).Magnitude > 15 then
			suave = raiz.Position -- teleporte
		end
		-- mirando, o atraso quase some, para não atrapalhar a pontaria
		suave = suave:Lerp(raiz.Position, 1 - math.exp(-(pessoa.mirando and 30 or 10) * dt))
		pessoa.focoSuave = suave
		local atraso = suave - raiz.Position
		if atraso.Magnitude > 2.5 then
			atraso = atraso.Unit * 2.5
		end
		foco = foco + atraso * peso
	else
		pessoa.focoSuave = nil
	end

	-- do pescoço para o ombro, e do ombro para trás; cada trecho desvia da parede
	local desvio = (atual.RightVector * cfg.ombroLado + Vector3.new(0, cfg.ombroAltura, 0)) * peso
	local ombro = semParede(foco, foco + desvio)
	local distancia = math.max(math.min(pessoa.zoom, 3), pessoa.zoom * pessoa.fator)
	local destino = ombro - atual.LookVector * distancia
	camera.CFrame = CFrame.new(pessoa.semTranco(ombro, destino, dt)) * atual.Rotation
end

-- Em 3ª pessoa: esconde os braços e a arma que o jogo prende na câmera e mostra o seu corpo inteiro.
-- Só muda o que aparece no seu aparelho.
do
	local NOMES_DE_BRACO = { "viewmodel", "firstperson", "fparms", "fpsarms", "viewarms", "armsmodel", "cameraarms" }
	local PARTES_DO_CORPO = {}
	for _, nome in ipairs({
		"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "UpperTorso", "LowerTorso",
		"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
	}) do
		PARTES_DO_CORPO[nome] = true
	end
	-- posição normal dos ombros no corpo R6
	local OMBROS_R6 = {
		["Right Shoulder"] = {
			CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0), CFrame.new(-0.5, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
		},
		["Left Shoulder"] = {
			CFrame.new(-1, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0), CFrame.new(0.5, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
		},
	}

	local escondidas = {} -- [parte ou imagem] = true
	local grudadas = {} -- [parte] = true: descobertas por andarem junto com a câmera
	local suspeitas = {} -- [parte] = { relativa, camera, pontos }
	local visiveis = {} -- partes e imagens do seu corpo
	local originais = {} -- [objeto] = transparência que o jogo usava
	local ombros = {} -- { junta, tronco, c0, c1 }
	local mexidos = {} -- [junta] = { c0, c1 } que o jogo usava
	local proximaBusca, corpoAntigo = 0, nil
	local perto = OverlapParams.new()
	perto.FilterType = Enum.RaycastFilterType.Exclude

	local function ehBraco(nome)
		nome = soLetras(nome)
		for _, palavra in ipairs(NOMES_DE_BRACO) do
			if nome:find(palavra, 1, true) then
				return true
			end
		end
		return false
	end

	-- Junta as partes e imagens de um objeto que estão até "limite" studs do ponto
	local function juntar(lista, objeto, ponto, limite)
		local itens = objeto:GetDescendants()
		table.insert(itens, objeto)
		for _, item in ipairs(itens) do
			if item:IsA("BasePart") then
				if (item.Position - ponto).Magnitude < limite then
					lista[item] = true
				end
			elseif item:IsA("Decal") then
				local dona = item.Parent
				if dona and dona:IsA("BasePart") and (dona.Position - ponto).Magnitude < limite then
					lista[item] = true
				end
			end
		end
	end

	-- Braço sem nome conhecido: é o que fica sempre no mesmo lugar em relação à câmera, mesmo ela andando
	local function procurarGrudadas(camera, corpo)
		perto.FilterDescendantsInstances = { corpo }
		local quadro = camera.CFrame
		local vistas = {}
		for _, parte in ipairs(workspace:GetPartBoundsInRadius(quadro.Position, 5, perto)) do
			local relativa = quadro:PointToObjectSpace(parte.Position)
			local antes = suspeitas[parte]
			if not antes then
				vistas[parte] = { relativa = relativa, camera = quadro.Position, pontos = 0 }
			elseif (quadro.Position - antes.camera).Magnitude < 1.5 then
				vistas[parte] = antes -- a câmera ainda não andou o bastante para saber
			elseif (relativa - antes.relativa).Magnitude < 1 then
				vistas[parte] = { relativa = relativa, camera = quadro.Position, pontos = antes.pontos + 1 }
				if antes.pontos + 1 >= 2 then
					local modelo = parte:FindFirstAncestorOfClass("Model")
					local dePlayer = modelo and Players:GetPlayerFromCharacter(modelo)
					if not dePlayer and not (modelo and npcs[modelo]) then
						grudadas[parte] = true
						if modelo and modelo:GetExtentsSize().Magnitude < 20 then
							juntar(grudadas, modelo, quadro.Position, 12)
						end
					end
				end
			end
		end
		suspeitas = vistas
	end

	local function guardarOmbros(corpo)
		ombros = {}
		local tronco = corpo:FindFirstChild("Torso") or corpo:FindFirstChild("UpperTorso")
		if not tronco then
			return nil
		end
		for _, junta in ipairs(corpo:GetDescendants()) do
			if junta:IsA("Motor6D") and junta.Part0 == tronco then
				local normal = OMBROS_R6[junta.Name]
				if normal then
					table.insert(ombros, { junta = junta, tronco = tronco, c0 = normal[1], c1 = normal[2] })
				elseif junta.Name == "RightShoulder" or junta.Name == "LeftShoulder" then -- corpo R15
					local nome = junta.Name .. "RigAttachment"
					local noTronco = tronco:FindFirstChild(nome)
					local noBraco = junta.Part1 and junta.Part1:FindFirstChild(nome)
					if noTronco and noBraco then
						table.insert(ombros, { junta = junta, tronco = tronco, c0 = noTronco.CFrame, c1 = noBraco.CFrame })
					end
				end
			end
		end
		return tronco
	end

	local function procurar(camera, corpo)
		local ponto = camera.CFrame.Position
		local novas = {}
		for _, item in ipairs(camera:GetChildren()) do
			juntar(novas, item, ponto, 12)
		end
		for _, item in ipairs(workspace:GetChildren()) do
			if item ~= corpo and item ~= camera and ehBraco(item.Name) then
				juntar(novas, item, ponto, 25)
			end
		end
		local humanoide = corpo:FindFirstChildOfClass("Humanoid")
		if not (humanoide and humanoide.Sit) then -- dentro de carro, o carro também anda junto com a câmera
			procurarGrudadas(camera, corpo)
		end
		for parte in pairs(grudadas) do
			if parte:IsDescendantOf(workspace) then
				novas[parte] = true
			else
				grudadas[parte] = nil
			end
		end

		-- dentro do corpo: braços extras, ou os seus próprios braços soltos do tronco sem como voltar
		local tronco = guardarOmbros(corpo)
		for _, item in ipairs(corpo:GetChildren()) do
			if ehBraco(item.Name) then
				juntar(novas, item, ponto, 1e6)
			elseif tronco and #ombros == 0 and item:IsA("BasePart") and PARTES_DO_CORPO[item.Name]
				and (item.Position - tronco.Position).Magnitude > 5 then
				novas[item] = true
			end
		end

		for item in pairs(escondidas) do
			if not novas[item] then
				item.LocalTransparencyModifier = 0
			end
		end
		escondidas = novas

		visiveis = {}
		for _, item in ipairs(corpo:GetDescendants()) do
			if (item:IsA("BasePart") or item:IsA("Decal")) and not novas[item] then
				table.insert(visiveis, item)
			end
		end
	end

	function pessoa.mostrarCorpo(camera)
		local corpo = jogador.Character
		local cabeca = corpo and (corpo:FindFirstChild("Head") or corpo:FindFirstChild("HumanoidRootPart"))
		if pessoa.modo ~= "terceira" or not cabeca then
			return
		end
		-- câmera quase encostada em você (parede atrás): o corpo vai ficando transparente para não tampar a tela
		local distancia = (camera.CFrame.Position - cabeca.Position).Magnitude
		local sumir = math.floor(math.max(0, math.min(1, (3 - distancia) / 1.5)) * 10 + 0.5) / 10
		if corpo ~= corpoAntigo then
			corpoAntigo, proximaBusca = corpo, 0
			originais, mexidos = {}, {} -- eram do corpo antigo
		end
		if os.clock() >= proximaBusca then
			proximaBusca = os.clock() + 0.4
			procurar(camera, corpo)
		end

		for item in pairs(escondidas) do
			if item.LocalTransparencyModifier ~= 1 then
				item.LocalTransparencyModifier = 1
			end
		end
		for _, item in ipairs(visiveis) do
			if math.abs(item.LocalTransparencyModifier - sumir) > 0.01 then
				item.LocalTransparencyModifier = sumir
			end
			-- só o corpo e o rosto; o resto pode ser invisível de propósito
			if item.Transparency > 0 and (PARTES_DO_CORPO[item.Name] or item.Name == "face") then
				if originais[item] == nil then
					originais[item] = item.Transparency
				end
				item.Transparency = 0
			end
		end

		-- jogo que leva os seus braços de verdade para a câmera: põe eles de volta nos ombros
		for _, ombro in ipairs(ombros) do
			local junta = ombro.junta
			local braco = junta.Part1
			if braco and (braco.Position - ombro.tronco.Position).Magnitude > 3.5 * math.max(1, ombro.tronco.Size.Y / 2) then
				mexidos[junta] = mexidos[junta] or { junta.C0, junta.C1 }
				junta.C0, junta.C1 = ombro.c0, ombro.c1
			end
		end
	end

	-- Devolve tudo como o jogo tinha deixado
	function pessoa.limparVisual()
		for item in pairs(escondidas) do
			item.LocalTransparencyModifier = 0
		end
		for item, transparencia in pairs(originais) do
			item.Transparency = transparencia
		end
		for junta, antes in pairs(mexidos) do
			junta.C0, junta.C1 = antes[1], antes[2]
		end
		for _, item in ipairs(visiveis) do
			item.LocalTransparencyModifier = 0
		end
		escondidas, grudadas, suspeitas, visiveis, originais, ombros, mexidos = {}, {}, {}, {}, {}, {}, {}
		proximaBusca = 0
	end
end

-- Em que parte do corpo a trava mira: a escolhida, ou uma de cada vez
do
	local function primeira(modelo, nomes)
		for _, nome in ipairs(nomes) do
			local item = modelo:FindFirstChild(nome)
			if item and item:IsA("BasePart") then
				return item
			end
		end
		return nil
	end

	local function tipoDe(nome)
		nome = soLetras(nome):gsub("armature", ""):gsub("armor", ""):gsub("handle", "")
		if nome:find("arm", 1, true) or nome:find("hand", 1, true) then
			return "braco"
		elseif nome:find("leg", 1, true) or nome:find("foot", 1, true) or nome:find("thigh", 1, true) then
			return "perna"
		elseif nome:find("torso", 1, true) or nome:find("chest", 1, true) or nome:find("spine", 1, true) then
			return "tronco"
		end
		return nil
	end

	local function acharPartes(modelo)
		local partes = { braco = {}, perna = {} }
		partes.peito = primeira(modelo, { "UpperTorso", "Torso", "Chest" })
		partes.barriga = primeira(modelo, { "LowerTorso", "Torso", "Pelvis", "Hips" })
		for _, lado in ipairs({ { "LeftLowerArm", "Left Arm", "LeftUpperArm", "LeftArm" }, { "RightLowerArm", "Right Arm", "RightUpperArm", "RightArm" } }) do
			table.insert(partes.braco, primeira(modelo, lado))
		end
		for _, lado in ipairs({ { "LeftUpperLeg", "Left Leg", "LeftLowerLeg", "LeftLeg" }, { "RightUpperLeg", "Right Leg", "RightLowerLeg", "RightLeg" } }) do
			table.insert(partes.perna, primeira(modelo, lado))
		end
		if not partes.peito or #partes.braco == 0 or #partes.perna == 0 then
			-- corpo de ossos, ou com as peças mais para dentro
			for _, item in ipairs(modelo:GetDescendants()) do
				local tipo = (item:IsA("Bone") or item:IsA("BasePart")) and not item:FindFirstAncestorOfClass("Tool") and not item:FindFirstAncestorOfClass("Accessory")
					and tipoDe(item.Name)
				if tipo == "tronco" then
					partes.peito = partes.peito or item
				elseif (tipo == "braco" or tipo == "perna") and #partes[tipo] < 2 then
					table.insert(partes[tipo], item)
				end
			end
		end
		return partes
	end

	local function lugarDe(item)
		return item:IsA("Bone") and item.TransformedWorldCFrame.Position or item.Position
	end

	-- Sem a peça, estima pela altura do corpo
	local function estimar(mira, quanto)
		return mira.raiz.Position + Vector3.new(0, math.max(1, mira.alto) * quanto, 0)
	end

	local ACHAR = {
		function(mira)
			return pontoDaMira(mira) + Vector3.new(0, (mira.meiaCabeca or 0.5) * cfg.miraAltura / 100, 0)
		end,
		function(mira, partes)
			local peca = partes.peito
			if peca and peca == partes.barriga then
				return (peca.CFrame * CFrame.new(0, peca.Size.Y * 0.25, 0)).Position -- o tronco é uma peça só
			end
			return peca and lugarDe(peca) or estimar(mira, 0.35)
		end,
		function(mira, partes)
			local peca = partes.barriga
			if peca and peca == partes.peito then
				return (peca.CFrame * CFrame.new(0, peca.Size.Y * -0.3, 0)).Position
			end
			return peca and lugarDe(peca) or estimar(mira, -0.1)
		end,
	}
	-- escolhido = 1 ou 2; sem ele, o que está mais perto da câmera
	local function membro(tipo, quanto)
		return function(mira, partes, camera, visao, escolhido)
			local lista = partes[tipo]
			local a, b = lista[1], lista[2]
			if a and b and not escolhido then
				local olho = camera.CFrame.Position
				local longeA, longeB = (lugarDe(a) - olho).Magnitude, (lugarDe(b) - olho).Magnitude
				-- só muda de lado com diferença clara, para não ficar indo e voltando
				visao.ladoDoCorpo = visao.ladoDoCorpo == 2 and (longeA < longeB - 0.5 and 1 or 2) or (longeB < longeA - 0.5 and 2 or 1)
				escolhido = visao.ladoDoCorpo
			end
			local peca = lista[escolhido or 1] or a
			return peca and lugarDe(peca) or estimar(mira, quanto)
		end
	end
	ACHAR[4], ACHAR[5] = membro("braco", 0.25), membro("perna", -0.9)

	-- cabeça, peito, braço, perna...: vizinhas longe uma da outra, para a troca aparecer
	local VEZES = { { 1 }, { 2 }, { 4, 1 }, { 5, 1 }, { 3 }, { 4, 2 }, { 5, 2 } }
	function miraDoJogo.ondeMirar(camera, modelo, mira, visao)
		if not cfg.miraTroca and cfg.miraParte == 1 then
			return ACHAR[1](mira)
		end
		local partes = mira.partes
		if not partes then
			partes = acharPartes(modelo)
			mira.partes = partes
		end
		local vez = cfg.miraTroca and VEZES[math.floor(visao.tempo * 1000 / cfg.miraTrocaTempo) % #VEZES + 1]
		local certo, ponto = pcall(ACHAR[vez and vez[1] or cfg.miraParte] or ACHAR[1], mira, partes, camera, visao, vez and vez[2])
		return certo and ponto or ACHAR[1](mira)
	end
end

-- A cada quadro enquanto trava: põe a câmera atrás de você, virada para o ponto da mira no alvo
local function conduzirCamera(camera, dt)
	if not seguindo then
		return
	end
	-- Ponto da cabeça: segue o corpo do NPC na hora, mas filtra o balanço da animação
	local visao, mira = seguindo.visao, seguindo.mira
	-- O que o jogo escreveu na câmera desde a última vez. Igual ao da trava = ele não escreveu nada.
	local lida, doJogo = camera.CFrame, visao.lidaDepois
	visao.lidaDepois = nil
	if not visao.final or (lida.Position - visao.final.Position).Magnitude > 0.001 or lida.LookVector:Dot(visao.final.LookVector) < 0.9999995 then
		doJogo = lida.LookVector
	end
	-- Se o corpo ou a cabeça sumir do mapa, mantém o último lugar certo. Sem isso, a mira passaria
	-- para uma altura estimada e a câmera subiria.
	if not visao.ponto or seguindo.raiz:IsDescendantOf(workspace) then
		local base, ponta = seguindo.raiz.Position, mira.cabeca or mira.osso
		if not visao.cabeca or not ponta or ponta:IsDescendantOf(workspace) then
			local ate = miraDoJogo.ondeMirar(camera, seguindo.modelo, mira, visao) - base
			visao.cabeca = visao.cabeca and visao.cabeca:Lerp(ate, 1 - math.exp(-14 * dt)) or ate
		end
		visao.ponto = base + visao.cabeca
	end
	local cabeca = visao.ponto

	-- Vira suave até chegar nele, cada vez mais rápido. Depois que chega, fica firme, sem atraso.
	visao.tempo = visao.tempo + dt
	local function virar(certo)
		visao.certo = certo
		if visao.giro.LookVector:Dot(certo.LookVector) > 0.9994 then -- a menos de 2 graus
			visao.firme = true
		end
		if visao.firme then
			visao.giro = certo
		else
			visao.giro = visao.giro:Lerp(certo, 1 - math.exp(-cfg.cameraVelocidade * (2.5 + 15 * visao.tempo) * dt))
		end
	end

	if not visao.raiz then -- sem o seu corpo como referência: só gira, a posição fica com o jogo
		local posicao = camera.CFrame.Position
		if (cabeca - posicao).Magnitude > 1 then
			virar((pessoa.apontar(cabeca - posicao, Vector3.new(0, 0, 0), miraDoJogo.direcao(camera))))
		end
		visao.final = CFrame.new(posicao) * visao.giro
		camera.CFrame = visao.final
		visao.fora = doJogo and miraDoJogo.girarJogo(camera, doJogo, (visao.certo or visao.giro).LookVector, dt, (cabeca - posicao).Magnitude) or nil
		return
	end

	local foco = visao.raiz.Position + visao.foco
	local caminho = cabeca - foco
	local recuo = visao.recuo
	recuo = Vector3.new(recuo.X, recuo.Y, recuo.Z * pessoa.fator / visao.fator) -- mirar também aproxima com a trava
	if caminho.Magnitude > 1 then
		-- primeiro vê quanto a parede deixa usar, depois aponta já contando com isso
		local paraOnde = miraDoJogo.direcao(camera)
		local giro, usado = pessoa.apontar(caminho, recuo, paraOnde)
		local folga = pessoa.medirFolga(foco, foco + giro * usado, dt)
		giro, recuo = pessoa.apontar(caminho, recuo * folga, paraOnde)
		virar(giro)
	else
		recuo = recuo * pessoa.folga -- em cima de você: mantém a direção
	end
	visao.final = CFrame.new(foco + visao.giro * recuo) * visao.giro
	camera.CFrame = visao.final
	camera.Focus = CFrame.new(foco)
	visao.fora = doJogo and miraDoJogo.girarJogo(camera, doJogo, (visao.certo or visao.giro).LookVector, dt, caminho.Magnitude) or nil
end

-- Alguns jogos mexem na câmera por este outro caminho, então repete a posição já decidida
table.insert(conexoes, RunService.RenderStepped:Connect(function()
	local camera = workspace.CurrentCamera
	if seguindo and seguindo.visao.final and camera then
		local visao, lida = seguindo.visao, camera.CFrame
		if (lida.Position - visao.final.Position).Magnitude > 0.001 or lida.LookVector:Dot(visao.final.LookVector) < 0.9999995 then
			visao.lidaDepois = lida.LookVector
		end
		camera.CFrame = visao.final
	end
end))

-- Descobre o modelo que está no centro do círculo. Devolve ele (ou nil) e a parte que a mira tocou.
function listaBranca.acharNoCirculo()
	local camera = workspace.CurrentCamera
	local centroX, centroY = miraDoJogo.centro(camera)

	-- primeiro, o que a mira toca
	local reta = camera:ViewportPointToRay(centroX, centroY)
	filtroRaio.FilterDescendantsInstances = { jogador.Character }
	local batida = workspace:Raycast(reta.Origin, reta.Direction * 3000, filtroRaio)
	local modelo = batida and batida.Instance ~= workspace.Terrain and modeloAcima(batida.Instance)
	modelo = modelo and donoDoCorpo(modelo)
	if modelo and modelo:GetExtentsSize().Magnitude > 80 then
		modelo = nil -- casa, chão, árvore grande
	end

	-- o jogo pode deixar o corpo do NPC "intocável": então procura o modelo mais perto do centro na tela
	if not modelo then
		local menor = cfg.tamanho / 2 + 30
		for _, item in ipairs(workspace:GetDescendants()) do
			if item:IsA("Model") and item ~= workspace and item ~= jogador.Character
				and not item:IsDescendantOf(camera) and not Players:GetPlayerFromCharacter(item) then
				local ponto = camera:WorldToViewportPoint(item:GetPivot().Position)
				local longe = math.sqrt((ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2)
				if ponto.Z > 0 and longe < menor then
					local tamanho = item:GetExtentsSize().Magnitude
					if tamanho > 2 and tamanho < 80 then
						modelo, menor = item, longe
					end
				end
			end
		end
	end
	return modelo, batida
end

-- Botão "Marcar como NPC". Devolve o que aconteceu.
function listaBranca.marcar()
	local modelo = listaBranca.acharNoCirculo()
	if not modelo then
		return "Não achei nenhum modelo no centro do círculo. Chegue mais perto e tente de novo."
	end

	local raiz = acharRaiz(modelo)
	if not raiz then
		return modelo.Name .. " não tem nenhuma parte para mirar."
	end
	local humanoide = modelo:FindFirstChildWhichIsA("Humanoid", true)
	local info = { humanoide = humanoide, raiz = raiz }
	corpoDePlayer(modelo, info)
	if info.vinculo then
		return modelo.Name .. " está ligado a um player, então não posso marcar."
	end

	-- o que ele tem ajuda a descobrir por que não foi reconhecido
	local ossos = 0
	for _, item in ipairs(modelo:GetDescendants()) do
		ossos = ossos + (item:IsA("Bone") and 1 or 0)
	end
	local antes = npcs[modelo] and "já era NPC" or "não era reconhecido"
	info.manual = true
	npcs[modelo] = info
	vivosEm = 0

	-- nome genérico pegaria metade do mapa: marca só este
	local generico = ({ model = true, rig = true, body = true, mesh = true, part = true, character = true, group = true })
	if generico[soLetras(modelo.Name)] or soLetras(modelo.Name) == "" then
		info.soEste = true
		return string.format('Marcado só este, porque o nome "%s" é comum demais (%s; Humanoid: %s; ossos: %d).',
			modelo.Name, antes, humanoide and "sim" or "não", ossos)
	end
	listaBranca.adicionar(modelo.Name)

	-- os outros com o mesmo nome
	task.spawn(function()
		for i, item in ipairs(workspace:GetDescendants()) do
			if i % 1500 == 0 then
				task.wait()
			end
			if item:IsA("Model") and item ~= workspace and item.Parent and listaBranca.tem(item.Name) then
				candidatos[item] = candidatos[item] or { quando = 0, tentativa = 1 }
			end
		end
	end)
	return string.format("Marcado: %s (%s; Humanoid: %s; ossos: %d; em %s)", modelo.Name, antes,
		humanoide and "sim" or "não", ossos, modelo.Parent and modelo.Parent.Name or "?")
end

-- Botão "Copiar diagnóstico": copia tudo que dá para saber sobre o NPC travado ou no círculo.
-- No segundo toque no mesmo NPC, mostra no começo o que mudou (vivo e depois morto, por exemplo).
do
	local anterior = { modelo = nil, dados = nil }

	local function curto(valor)
		if typeof(valor) == "Instance" then
			valor = valor:GetFullName()
		elseif type(valor) == "number" then
			valor = string.format("%.2f", valor)
		end
		return tostring(valor):gsub("[\r\n]", " "):sub(1, 80)
	end

	-- Junta os dados em ordem: { chave, valor }
	local function descrever(modelo)
		local dados = {}
		local function por(chave, valor)
			table.insert(dados, { chave, (curto(valor)) })
		end

		local info = npcs[modelo] or (seguindo and seguindo.modelo == modelo and seguindo.info) or nil
		por("caminho", modelo)
		por("reconhecido", info ~= nil)
		por("regra diz que é NPC", (reconhecerNpc(modelo)))
		if info then
			for _, campo in ipairs({ "manual", "recipiente", "fora", "vinculo", "grudado", "sinal", "caiuEm", "teveVida", "teveHumanoide" }) do
				por("hud." .. campo, info[campo])
			end
			por("hud.vida", (vidaDoNpc(modelo, info.humanoide, info)))
		end

		local humanoide = modelo:FindFirstChildWhichIsA("Humanoid", true)
		por("humanoid", humanoide ~= nil)
		if humanoide then
			por("humanoid.vida", curto(humanoide.Health) .. "/" .. curto(humanoide.MaxHealth))
			por("humanoid.estado", humanoide:GetState())
			por("humanoid.nome", "[" .. humanoide.DisplayName .. "]")
			por("humanoid.caido", humanoide.PlatformStand)
		end

		local raiz = acharRaiz(modelo)
		if raiz then
			local mira = acharMira(modelo, raiz)
			local cabeca = pontoDaMira(mira)
			filtroRaio.FilterDescendantsInstances = { modelo, jogador.Character }
			local chao = workspace:Raycast(cabeca, Vector3.new(0, -30, 0), filtroRaio)
			por("raiz", raiz.Name .. " " .. raiz.ClassName .. (raiz.Anchored and " ancorada" or ""))
			por("cabeca", mira.cabeca and "parte" or mira.osso and "osso " .. mira.osso.Name or "estimada")
			por("cabeca.altura do chao", chao and chao.Distance or "mais de 30")
			por("velocidade", raiz.AssemblyLinearVelocity.Magnitude)
			por("tamanho", modelo:GetExtentsSize())
		end

		local quantos, valores, tocando = {}, 0, {}
		for _, item in ipairs(modelo:GetDescendants()) do
			local classe = item.ClassName
			quantos[classe] = (quantos[classe] or 0) + 1
			if item:IsA("ValueBase") and valores < 15 and item.Name ~= "Particles" and item.Name ~= "OriginalSize" and item.Name ~= "OriginalPosition" then
				valores = valores + 1
				por("valor " .. item.Name .. " em " .. item.Parent.Name, item.Value)
			elseif item:IsA("Animator") then
				for _, faixa in ipairs(item:GetPlayingAnimationTracks()) do
					table.insert(tocando, faixa.Name .. "=" .. (faixa.Animation and faixa.Animation.AnimationId or "?"))
				end
			elseif item:IsA("Highlight") then
				por("contorno", curto(item.OutlineColor) .. " / " .. curto(item.FillColor))
			end
			-- atributos de dentro (pastas, partes): só os que parecem úteis
			if item.Parent == modelo then
				for nome, valor in pairs(item:GetAttributes()) do
					por("atributo " .. item.Name .. "." .. nome, valor)
				end
			end
		end
		for nome, valor in pairs(modelo:GetAttributes()) do
			por("atributo " .. nome, valor)
		end
		por("tags", table.concat(CollectionService:GetTags(modelo), ", "))
		table.sort(tocando)
		for i, nome in ipairs(tocando) do
			por("animacao " .. i, nome)
		end
		local classes = {}
		for classe, quantidade in pairs(quantos) do
			table.insert(classes, classe .. "=" .. quantidade)
		end
		table.sort(classes)
		dados.classes = table.concat(classes, ", ")
		local filhos = {}
		for i, item in ipairs(modelo:GetChildren()) do
			if i <= 40 then
				table.insert(filhos, item.Name .. ":" .. item.ClassName)
			end
		end
		dados.filhos = table.concat(filhos, ", ")
		return dados
	end

	-- Botão da aba ESP: aprende o corpo do círculo e copia como este jogo monta os players
	function alvos.ensinarCorpo()
		local modelo, batida = listaBranca.acharNoCirculo()
		while modelo and modelo.Parent ~= workspace and modelo.Parent:IsA("Model") and modelo.Parent:GetExtentsSize().Magnitude < 25 do
			modelo = modelo.Parent -- pegou só uma peça: sobe até o corpo inteiro
		end

		-- o que se mexe sozinho em 1 segundo: acha os corpos mesmo sem nenhum nome conhecido
		local antes, quantas = {}, 0
		for _, item in ipairs(workspace:GetDescendants()) do
			if item:IsA("BasePart") and item.Size.Magnitude < 15 and quantas < 15000 then
				antes[item], quantas = item.Position, quantas + 1
			end
		end
		task.wait(1)
		local grupos, ordem = {}, {}
		for item, onde in pairs(antes) do
			if item.Parent and (item.Position - onde).Magnitude > 0.5 then
				local dono = item.Parent
				while dono.Parent and dono.Parent ~= workspace and dono.Parent:IsA("Model") do
					dono = dono.Parent
				end
				if not grupos[dono] then
					grupos[dono] = 0
					table.insert(ordem, dono)
				end
				grupos[dono] = grupos[dono] + 1
			end
		end
		table.sort(ordem, function(a, b)
			return grupos[a] > grupos[b]
		end)

		local linhas = { "CORPOS Círculo HUD v" .. VERSAO .. " | jogo " .. game.GameId .. " | lugar " .. game.PlaceId, "\n== PLAYERS ==",
			"eu: " .. alvos.estadoDoPlayer(jogador) }
		for i, outro in ipairs(Players:GetPlayers()) do
			if outro ~= jogador and i <= 13 then
				table.insert(linhas, i .. ": " .. alvos.estadoDoPlayer(outro))
			end
		end
		local camera, minhaRaiz = workspace.CurrentCamera, jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		table.insert(linhas, string.format("câmera a %s studs do meu corpo, %s", minhaRaiz and math.floor((camera.CFrame.Position - minhaRaiz.Position).Magnitude) or "?",
			camera.CameraType.Name))
		table.insert(linhas, alvos.comoEstao())
		table.insert(linhas, "minha braçadeira: " .. (jogador.Character and lados.verFaixa(jogador.Character) or "?") .. ", time " .. (jogador.Team and jogador.Team.Name or "nenhum"))

		-- o que o script acha que é gente ou bicho, do mais perto para o mais longe
		table.insert(linhas, "\n== CORPOS ==")
		local corpos = {}
		for item, info in pairs(npcs) do
			if item.Parent and info.raiz and info.raiz.Parent and item ~= jogador.Character then
				table.insert(corpos, { item = item, info = info, longe = (info.raiz.Position - camera.CFrame.Position).Magnitude })
			end
		end
		table.sort(corpos, function(a, b)
			return a.longe < b.longe
		end)
		table.insert(linhas, #corpos .. " no total")
		for i = 1, math.min(14, #corpos) do
			local item, info = corpos[i].item, corpos[i].info
			local ponto, naTela = camera:WorldToViewportPoint(info.raiz.Position)
			local atributos = {}
			for nome in pairs(item:GetAttributes()) do
				table.insert(atributos, nome)
			end
			table.sort(atributos)
			table.insert(linhas, string.format("%s, %d studs, %s, %s%s%s%s, votos %s, %d filhos%s", item:GetFullName(), corpos[i].longe,
				naTela and string.format("tela %d,%d", ponto.X, ponto.Y) or "fora da tela", info.dados and "player" or "npc",
				info.humanoide and string.format(", vida %.0f/%.0f", info.humanoide.Health, info.humanoide.MaxHealth) or ", sem Humanoid",
				info.avatar and ", avatar" or "", (info.raiz.Anchored and ", ancorado" or "") .. (info.sinal and ", sinal de morte" or ""), tostring(info.votos), #item:GetChildren(),
				(#atributos > 0 and i <= 2 and ", atributos " .. table.concat(atributos, " "):sub(1, 120) or "")
					.. (lados.verFaixa(item) ~= "não tem" and ", braçadeira " .. lados.verFaixa(item) or "")))
		end
		table.insert(linhas, "\n== SE MEXEU ==")
		for i = 1, math.min(15, #ordem) do
			local dono = ordem[i]
			table.insert(linhas, string.format("%s (%s, %d peças, %s)", dono:GetFullName(), dono.ClassName, grupos[dono],
				npcs[dono] and "reconhecido" or "não reconhecido"))
		end
		if batida then
			table.insert(linhas, "\na mira tocou: " .. curto(batida.Instance) .. " (" .. batida.Instance.ClassName .. ")")
		end
		local frase = "Não achei um corpo no círculo."
		if modelo then
			table.insert(linhas, "\n== NO CÍRCULO ==")
			local dados = descrever(modelo)
			for _, par in ipairs(dados) do
				table.insert(linhas, par[1] .. ": " .. par[2])
			end
			table.insert(linhas, "peças: " .. dados.classes)
			table.insert(linhas, "filhos: " .. dados.filhos)
			if Players:GetPlayerFromCharacter(modelo) then
				frase = "Esse já é o corpo normal de um player."
			elseif alvos.nomeDeVitrine(modelo:GetFullName()) then
				frase = "Esse é um boneco do menu, não é um player. Entre na partida, mire em um player e toque de novo."
			elseif modelo:IsDescendantOf(pastaEsp) or modelo:GetExtentsSize().Magnitude > 25 then
				frase = "O que está no círculo é grande demais para ser um player."
			else
				frase = alvos.aprenderCorpo(modelo)
				if frase then
					alvos.esquecerCorpos()
				else
					frase = "Esse não deu para aprender."
				end
			end
		end
		table.insert(linhas, "\n== MAPA ==")
		local iguais, mapa = {}, {}
		for _, item in ipairs(workspace:GetChildren()) do
			local linha = item.Name .. " (" .. item.ClassName .. ", " .. #item:GetChildren() .. ")"
			if not iguais[linha] then
				table.insert(mapa, linha)
			end
			iguais[linha] = (iguais[linha] or 0) + 1
		end
		for i = 1, math.min(50, #mapa) do
			table.insert(linhas, mapa[i] .. (iguais[mapa[i]] > 1 and " x" .. iguais[mapa[i]] or ""))
		end

		local relatorio = table.concat(linhas, "\n")
		for i, outro in ipairs(Players:GetPlayers()) do -- sem o nome de ninguém
			for _, nome in ipairs({ outro.Name, outro.DisplayName, tostring(outro.UserId) }) do
				if #nome > 2 then
					relatorio = relatorio:gsub(nome:gsub("%p", "%%%0"), "<player" .. i .. ">")
				end
			end
		end
		relatorio = relatorio:sub(1, 9000)
		local copiar = setclipboard or toclipboard
		local copiou = type(copiar) == "function" and pcall(copiar, relatorio)
		if not copiou then
			print(relatorio)
		end
		return frase .. (copiou and " Copiei o diagnóstico: cole no chat do Claude." or " O diagnóstico está no console (F9).")
	end

	function listaBranca.diagnosticar()
		local modelo, batida = nil, nil
		if seguindo then
			modelo = seguindo.modelo
		else
			modelo, batida = listaBranca.acharNoCirculo()
		end

		local linhas = {
			"DIAGNÓSTICO Círculo HUD v" .. VERSAO .. " | jogo " .. game.PlaceId .. " | travado: " .. (seguindo and "sim" or "não"),
		}
		if batida then
			table.insert(linhas, "a mira tocou: " .. curto(batida.Instance) .. " (" .. batida.Instance.ClassName .. ")")
		end
		if modelo then
			local dono = Players:GetPlayerFromCharacter(modelo)
			if dono and not (seguindo and seguindo.player == dono) then
				return "Isso é um player. Trave nele primeiro ou coloque o NPC no centro do círculo."
			end
			local dados = descrever(modelo)
			if dono then -- alguns jogos guardam a morte no Player, não no corpo
				for nome, valor in pairs(dono:GetAttributes()) do
					table.insert(dados, { "player." .. nome, (curto(valor)) })
				end
				for _, item in ipairs(dono:GetChildren()) do
					if item:IsA("ValueBase") then
						table.insert(dados, { "player.valor " .. item.Name, (curto(item.Value)) })
					end
				end
			end

			-- compara com o toque anterior no mesmo NPC
			if anterior.modelo == modelo then
				table.insert(linhas, "\n== MUDOU DESDE O ÚLTIMO TOQUE ==")
				local antes, agora = {}, {}
				for _, par in ipairs(anterior.dados) do
					antes[par[1]] = par[2]
				end
				for _, par in ipairs(dados) do
					agora[par[1]] = par[2]
					if antes[par[1]] ~= par[2] then
						table.insert(linhas, par[1] .. ": " .. (antes[par[1]] or "(não tinha)") .. " -> " .. par[2])
					end
				end
				for _, par in ipairs(anterior.dados) do
					if agora[par[1]] == nil then
						table.insert(linhas, par[1] .. ": " .. par[2] .. " -> (sumiu)")
					end
				end
				if anterior.dados.classes ~= dados.classes then
					table.insert(linhas, "peças antes: " .. anterior.dados.classes)
				end
			end
			anterior.modelo, anterior.dados = modelo, dados

			table.insert(linhas, "\n== AGORA ==")
			for _, par in ipairs(dados) do
				table.insert(linhas, par[1] .. ": " .. par[2])
			end
			table.insert(linhas, "peças: " .. dados.classes)
			table.insert(linhas, "filhos: " .. dados.filhos)
		else
			table.insert(linhas, "nenhum modelo no centro do círculo")
		end

		-- o que tem em volta, para achar NPC montado de um jeito diferente
		local centro = batida and batida.Position or modelo and modelo:GetPivot().Position
		if centro then
			local vistos, perto = {}, 0
			table.insert(linhas, "\n== EM VOLTA ==")
			for _, parte in ipairs(workspace:GetPartBoundsInRadius(centro, 8)) do
				local dono = modeloAcima(parte) or parte
				if perto < 12 and not vistos[dono] and dono ~= modelo and not dono:IsDescendantOf(jogador.Character or parte) then
					vistos[dono] = true
					perto = perto + 1
					table.insert(linhas, curto(dono) .. " (" .. dono.ClassName .. ")")
				end
			end
		end

		local relatorio = table.concat(linhas, "\n"):sub(1, 9000)
		local copiar = setclipboard or toclipboard
		if type(copiar) ~= "function" then
			print(relatorio)
			return "Seu executor não deixa copiar. O diagnóstico está no console (F9)."
		end
		copiar(relatorio)
		return modelo and ("Copiado: " .. modelo.Name .. ". Cole no chat do Claude.")
			or "Copiado, mas não achei um modelo no círculo. Cole no chat mesmo assim."
	end
end

-- Tirou um nome da lista: esquece todos os marcados e avalia de novo pelo jeito normal
function listaBranca.aoTirar()
	for modelo, info in pairs(npcs) do
		if info.manual and not info.soEste and not listaBranca.tem(modelo.Name) then
			npcs[modelo] = nil
			candidatos[modelo] = { quando = 0, tentativa = 1 }
		end
	end
	vivosEm = 0
end

-- O seu corpo: saber quando você morreu (a trava solta) e quando só se transformou (a trava e a
-- direção da câmera continuam). Ao ganhar um corpo novo, o Roblox vira a câmera para a frente dele, e
-- alguns jogos ainda giram a câmera junto com a transformação.
do
	local SEGURAR = 1.5 -- segundos sem deixar a câmera girar sozinha depois da transformação
	local PERTO = 15 -- studs; corpo novo mais longe que isso é renascimento
	local corpoVisto, humanoideVisto, raizVista = nil, nil, nil
	local corpoComHumanoide = nil
	local posicao, vistoEm = Vector3.new(0, 0, 0), 0
	local vidaZerou = false -- o corpo visto morreu pela vida do Roblox
	local transformouEm, segurarAte = -10, 0
	local olhar, sujeito = nil, nil -- direção da câmera no quadro anterior e quem ela segue
	local caidoDesde, avisoDesde, avisoOnde, ignorarAviso = nil, nil, nil, nil
	local mudancas, mudancasEm = 0, 0

	-- Muitas partes trocadas de uma vez no mesmo corpo também é transformação. Ferramenta não conta.
	local ligadas = {}
	local function contar(item)
		if item:IsA("BasePart") and not item:FindFirstAncestorOfClass("Tool") then
			local agora = os.clock()
			if agora - mudancasEm > 0.5 then
				mudancas, mudancasEm = 0, agora
			end
			mudancas = mudancas + 1
			if mudancas >= 4 and not vidaZerou then
				segurarAte = agora + SEGURAR
			end
		end
	end
	local function vigiar(corpo)
		for _, ligada in ipairs(ligadas) do
			ligada:Disconnect()
		end
		ligadas = corpo and { corpo.DescendantAdded:Connect(contar), corpo.DescendantRemoving:Connect(contar) } or {}
	end
	table.insert(conexoes, { Disconnect = function()
		vigiar(nil)
	end })

	local function acompanhar(camera, agora)
		local corpo = jogador.Character
		local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
		local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
		if raiz and not raiz:IsDescendantOf(workspace) then
			raiz = nil
		end
		if raiz and raizVista and raiz ~= raizVista then
			local vivo = not vidaZerou and agora - vistoEm < 3
			if vivo then
				segurarAte = agora + SEGURAR
			end
			if vivo and not avisoDesde and (raiz.Position - posicao).Magnitude < PERTO then
				transformouEm = agora
			else
				transformouEm = -10
				pararDeSeguir()
			end
			vidaZerou, caidoDesde, avisoDesde, ignorarAviso = false, nil, nil, nil
		elseif raiz and humanoide and humanoideVisto and humanoide ~= humanoideVisto and not vidaZerou then
			segurarAte = agora + SEGURAR -- mesmo corpo, outro Humanoid
		end
		if corpo ~= corpoVisto then
			corpoVisto = corpo or corpoVisto
			vigiar(corpo)
		end
		if raiz then
			raizVista, posicao, vistoEm = raiz, raiz.Position, agora
		end
		if humanoide then
			humanoideVisto, corpoComHumanoide = humanoide, corpo
			vidaZerou = humanoide.Health <= 0 or humanoide:GetState() == Enum.HumanoidStateType.Dead
			if vidaZerou then
				segurarAte = 0
				pararDeSeguir()
			end
		end
		if camera.CameraSubject ~= sujeito then
			sujeito = camera.CameraSubject
			if sujeito and corpo and sujeito:IsDescendantOf(corpo) and not vidaZerou then
				segurarAte = math.max(segurarAte, agora + SEGURAR)
			end
		end
	end

	-- Chamada antes de a trava mexer na câmera
	function alvos.antesDaCamera(camera)
		local agora = os.clock()
		acompanhar(camera, agora)
		if not olhar or agora >= segurarAte or camera.CameraType == Enum.CameraType.Scriptable then
			return -- cena do próprio jogo não é tocada
		end
		local atual = camera.CFrame.LookVector
		local giro = math.deg(math.acos(math.clamp(atual:Dot(olhar), -1, 1)))
		local comDedo = next(toquesCamera) ~= nil or segurandoCamera() or agora - ultimoManual < 0.15
			or UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default
		if giro < 0.5 or (comDedo and giro <= 15) then
			return -- parada, ou é você girando; mais de 15 graus em um quadro não é dedo
		end
		local lugar, foco = camera.CFrame.Position, camera.Focus.Position
		local zoom = (lugar - foco).Magnitude
		if raizVista and (foco - raizVista.Position).Magnitude < 12 and zoom > 0.1 and zoom < 60 then
			lugar = foco - olhar * zoom -- 3ª pessoa: continua atrás de você, na mesma direção
		end
		camera.CFrame = CFrame.lookAt(lugar, lugar + olhar)
	end

	-- Chamada no fim do quadro, com a câmera pronta
	function alvos.depoisDaCamera(camera)
		olhar = camera.CFrame.LookVector
	end

	-- O corpo usado pela trava não é mais o seu: "transformou", "esperando" ou "renasceu"
	function alvos.trocaDeCorpo()
		if vidaZerou or avisoDesde then
			return "renasceu"
		elseif os.clock() - transformouEm < SEGURAR then
			return "transformou"
		end
		return os.clock() - vistoEm < 0.5 and "esperando" or "renasceu"
	end

	-- Você está morto? Além da vida do Roblox: sem corpo, sem Humanoid, vida ou aviso do próprio jogo,
	-- corpo caído, ou a câmera assistindo outro player. O terceiro valor só vem quando foi morte mesmo:
	-- "vida" (zerou) ou "aviso" (o jogo diz que você morreu).
	function alvos.euMorri()
		local agora, camera = os.clock(), workspace.CurrentCamera
		local corpo = jogador.Character
		if not corpo or not corpo:IsDescendantOf(workspace) then
			-- jogo que nunca usa o personagem do Roblox não conta como morte; meio segundo de folga
			-- porque na transformação o corpo some e volta
			return raizVista ~= nil and agora - vistoEm > 0.5, "esperando você renascer"
		end
		local humanoide = corpo:FindFirstChildOfClass("Humanoid")
		if not humanoide then
			return corpoComHumanoide == corpo, "esperando você renascer" -- este corpo tinha e perdeu
		elseif humanoide.Health <= 0 then
			return true, "esperando você renascer", "vida"
		end

		local dono = camera and camera.CameraSubject and modeloAcima(camera.CameraSubject)
		if dono and dono ~= corpo and Players:GetPlayerFromCharacter(dono) then
			return true, "você está assistindo outro player"
		end

		local estado = humanoide:GetState()
		if estado == Enum.HumanoidStateType.Ragdoll or estado == Enum.HumanoidStateType.FallingDown then
			caidoDesde = caidoDesde or agora
			if agora - caidoDesde > 1.5 then
				return true, "você está caído"
			end
		else
			caidoDesde = nil
		end

		local raiz = corpo:FindFirstChild("HumanoidRootPart") or corpo.PrimaryPart
		if not raiz or not alvos.morreu(jogador, corpo, humanoide, raiz) then
			avisoDesde, ignorarAviso = nil, nil
			return false
		elseif ignorarAviso == corpo then
			return false
		end
		-- O jogo diz que você morreu, mas a vida do Roblox está cheia. Se você continua andando, não é
		-- morte: alguns jogos usam o mesmo aviso para quem virou zumbi.
		if not avisoDesde then
			avisoDesde, avisoOnde = agora, raiz.Position
		end
		local andou = (raiz.Position - avisoOnde) * Vector3.new(1, 0, 1)
		if humanoide.MoveDirection.Magnitude > 0.1 and andou.Magnitude > 4 then
			avisoDesde, avisoOnde, ignorarAviso = nil, nil, corpo
			return false
		end
		return true, "esperando você renascer", "aviso"
	end
end

-- Manter 1ª pessoa: alguns jogos deixam a câmera em 3ª quando você morre, se transforma ou equipa a arma.
-- Regra: se você estava em 1ª pessoa, o script volta para ela sempre, até você mesmo afastar a câmera.
-- Cena do jogo, carro e câmera assistindo outro player só pausam; depois ele continua.
do
	local TRAVADA = Enum.CameraMode.LockFirstPerson
	local jogo = tostring(game.GameId)
	local estava, mudouDesde = false, nil -- você joga em 1ª pessoa?
	local normal, candidato = nil, nil -- { modo, minimo, desde }: a câmera do jogo quando ele não puxa
	local corpoDaVez, novoEm = nil, -100
	local foraDesde = nil
	local doJogo = nil -- CameraMode que o jogo queria, enquanto o script segura a 1ª pessoa com você morto

	local function longeDaCabeca(camera)
		local corpo = jogador.Character
		local cabeca = corpo and (corpo:FindFirstChild("Head") or corpo:FindFirstChild("HumanoidRootPart"))
		return cabeca and (camera.CFrame.Position - cabeca.Position).Magnitude > 2, cabeca
	end

	local function soltarModo()
		if doJogo then
			if jogador.CameraMode == TRAVADA then
				jogador.CameraMode = doJogo
			end
			doJogo = nil
		end
		foraDesde = nil
		pessoa.voltando = false
	end

	local frase = nil
	local function dizer(nova)
		if nova ~= frase and pessoa.rotulo.Parent then
			frase = nova
			pessoa.rotulo.Text = nova
		end
	end

	---------- Com você vivo: o jogo puxa a câmera para trás, quase sempre ao equipar a arma
	-- presa = 1ª pessoa segurada agora: { modo, minimo, item, semItem, desde, foraEm, foraDesde, bruto, sinal,
	-- camera, parouEm, sempre, insiste }
	local presa = nil
	local altura = 1.5 -- do meio do corpo até os seus olhos
	local puxouDesde, soltouEm = nil, -100
	local pincaEm, zoomEm = -100, -100 -- última vez que você mexeu no zoom: com os dedos; com botão ou roda
	local item, equipouEm, olharItemEm, corpoDesde = nil, -100, 0, 0 -- item = a arma na mão
	local deSempre = {} -- [modelo] = true se já veio com o corpo, false se é arma
	local nomesDeArma = {} -- [nome] = true: modelos que entram e saem do corpo neste jogo
	local passo, segue = nil, false -- a câmera do jogo anda junto com você?
	local escondido, listaEm = {}, 0 -- [parte do seu corpo] = transparência que tinha
	local escrevendo = false

	-- Tool é o normal; alguns jogos põem a arma no corpo como um modelo solto
	local function procurarItem(corpo, agora)
		if agora < olharItemEm then
			return
		end
		olharItemEm = agora + 0.05
		for modelo, veio in pairs(deSempre) do
			if modelo.Parent ~= corpo then
				if veio then
					nomesDeArma[modelo.Name] = true -- saiu do corpo: não é roupa
				end
				deSempre[modelo] = nil
			end
		end
		local achado = corpo:FindFirstChildOfClass("Tool")
		for _, filho in ipairs(corpo:GetChildren()) do
			if filho:IsA("Model") and not filho:IsA("Tool") then
				if deSempre[filho] == nil then
					deSempre[filho] = agora - corpoDesde < 3 and not nomesDeArma[filho.Name]
				end
				if not achado and not deSempre[filho] then
					achado = filho
					nomesDeArma[filho.Name] = true
				end
			end
		end
		if achado and achado ~= item then
			equipouEm = agora
		end
		item = achado
	end

	-- Câmera de 3ª pessoa anda com você; a de uma cena fica no lugar dela
	local function andaJunto(onde, cabeca)
		if (onde - cabeca).Magnitude > 40 then
			passo, segue = nil, false
		elseif not passo then
			passo = { onde = onde, cabeca = cabeca }
		elseif (cabeca - passo.cabeca).Magnitude > 4 then
			segue = (onde - passo.onde).Magnitude > 2
			passo = { onde = onde, cabeca = cabeca }
		end
		return segue
	end

	-- Dois dedos se afastando ou juntando. Atirar com um e mirar com o outro não conta.
	local function fezPinca()
		local toques = {}
		for _, toque in pairs(toquesCamera) do
			if (toque.atual - toque.inicio).Magnitude > 25 then
				table.insert(toques, toque)
			end
		end
		return #toques == 2 and math.abs((toques[1].atual - toques[2].atual).Magnitude
			- (toques[1].inicio - toques[2].inicio).Magnitude) > 60
	end

	local function olhos(corpo)
		local raiz = corpo:FindFirstChild("HumanoidRootPart")
		local humanoide = corpo:FindFirstChildOfClass("Humanoid")
		local desvio = humanoide and humanoide.CameraOffset
		return raiz and raiz.Position + Vector3.new(0, altura + (desvio and math.min(0, desvio.Y) or 0), 0) -- abaixado
	end

	-- De perto, o seu próprio corpo taparia a tela. A arma continua aparecendo.
	local function esconderCorpo(corpo, agora)
		if agora >= listaEm then
			listaEm = agora + 0.5
			for _, parte in ipairs(corpo:GetDescendants()) do
				if escondido[parte] == nil and (parte:IsA("BasePart") or parte:IsA("Decal"))
					and not parte:FindFirstAncestorOfClass("Tool") and not (item and parte:IsDescendantOf(item)) then
					escondido[parte] = parte.LocalTransparencyModifier
				end
			end
		end
		for parte in pairs(escondido) do
			if parte.LocalTransparencyModifier ~= 1 then
				parte.LocalTransparencyModifier = 1
			end
		end
	end

	local function devolverCorpo(longe)
		local camera = workspace.CurrentCamera
		local doRoblox = camera and camera.CameraType ~= Enum.CameraType.Scriptable
		for parte, antes in pairs(escondido) do
			-- a câmera do Roblox esconde o corpo em 1ª pessoa e só mexe nele de novo quando o zoom muda
			parte.LocalTransparencyModifier = doRoblox and (longe and 0 or 1) or antes
		end
		escondido, listaEm = {}, 0
	end

	-- Leva a câmera até os seus olhos, sem mudar a direção
	local function encostar(camera)
		local corpo = jogador.Character
		local olho = corpo and olhos(corpo)
		local distancia = olho and not escrevendo and (camera.CFrame.Position - olho).Magnitude or 0
		if distancia > 2 then
			presa.foraEm, presa.bruto = os.clock(), camera.CFrame.Position -- o jogo ainda está puxando a câmera
		end
		if distancia <= 0.8 then
			return
		end
		escrevendo = true
		if seguindo and seguindo.visao.final and (seguindo.visao.final.Position - olho).Magnitude <= 2 then
			camera.CFrame = seguindo.visao.final
		else
			local giro = camera.CFrame.Rotation
			camera.CFrame = CFrame.new(olho) * giro
			camera.Focus = CFrame.new(olho + giro.LookVector * 0.5)
		end
		escrevendo = false
	end

	local function pararDeEncostar()
		if presa.sinal then
			presa.sinal:Disconnect()
			presa.sinal, presa.parouEm = nil, os.clock()
			devolverCorpo(os.clock() - presa.foraEm < 0.1)
		end
	end

	-- voltar = deixa a câmera como era antes de o jogo puxar. Senão, fica como o jogo quer agora.
	local function largar(voltar)
		if not presa then
			return
		end
		local antes = presa
		local modo = antes.modo and (voltar and normal and normal.modo or antes.modo)
		if modo and jogador.CameraMode == TRAVADA then
			jogador.CameraMode = modo
		end
		if antes.minimo and jogador.CameraMinZoomDistance < antes.minimo then
			local minimo = voltar and (normal and normal.minimo or 0.5) or antes.minimo
			jogador.CameraMinZoomDistance = math.min(minimo, jogador.CameraMaxZoomDistance)
		end
		pararDeEncostar()
		presa, puxouDesde = nil, nil
	end

	-- Devolve true se cuidou da câmera ou se está em pausa; false se é hora de aprender como você joga
	local function segurarVivo(camera, cabeca, corpo, humanoide, longe, deOutro, cena)
		local agora = os.clock()
		pessoa.voltando = false
		if not cfg.primeiras[jogo] or pessoa.modo then
			largar()
			dizer("Fique em 1ª pessoa e ligue. Vale ao equipar a arma, ao morrer e ao se transformar.")
			return false
		elseif deOutro or humanoide.Sit then
			largar()
			dizer(deOutro and "Em pausa: a câmera está em outro lugar." or "Em pausa: você está sentado.")
			return true
		end

		local pinca = fezPinca()
		if pinca then
			pincaEm = agora
		end
		local junto = cena and andaJunto(presa and presa.sinal and presa.bruto or camera.CFrame.Position, cabeca.Position)
		if not cena then
			passo, segue = nil, false
		end

		if not presa then
			if not estava then
				dizer("Esperando: fique 1 segundo em 1ª pessoa para começar.")
				return false
			elseif not longe then
				puxouDesde = nil
				dizer("Pronta: se o jogo tirar a câmera, ela volta.")
				return false
			elseif not (normal and normal.modo == TRAVADA) and (agora - pincaEm < 0.6
				or (agora - zoomEm < 0.6 and agora - equipouEm > 1 and agora - novoEm > 3)) then
				estava, puxouDesde = false, nil -- foi você que afastou a câmera
				return false
			elseif cena and not item and not junto then
				puxouDesde = nil
				dizer("Em pausa: cena do jogo.")
				return true
			end
			puxouDesde = puxouDesde or agora
			local insiste = agora - soltouEm < 3 -- acabou de soltar e o jogo puxou de novo
			-- acabou de equipar: já se sabe o motivo. Senão, confirma que não foi só um tranco.
			if not insiste and agora - puxouDesde < 0.1 and agora - equipouEm > 1 then
				pessoa.voltando = not seguindo -- travar em alguém agora prenderia a câmera em 3ª
				return true
			end
			presa = { item = item, desde = agora, foraEm = agora, insiste = insiste }
		elseif pinca then
			largar() -- pinça: você quer sair da 1ª pessoa
			estava = false
			return false
		end
		dizer("Segurando a 1ª pessoa. Pinça com dois dedos solta.")

		if item then
			presa.item, presa.semItem, presa.insiste = item, nil, false
		elseif presa.item then
			presa.semItem = presa.semItem or agora
		end
		if cena and not item and not junto and not (presa.item and agora - presa.semItem < 3) then
			largar(true) -- sem arma e a câmera não anda com você: é uma cena
			return true
		elseif cena and presa.bruto and agora - presa.foraEm < 0.1 and (presa.bruto - cabeca.Position).Magnitude > 40 then
			largar()
			dizer("Em pausa: cena do jogo.")
			return true
		end

		-- Sem arma e sem o jogo puxar, devolve a câmera. Espera 1 segundo, pois pode ser só a troca de arma.
		if not item and agora - presa.foraEm > 0.1 then
			local guardou = presa.item and agora - presa.semItem > 1
			local calma = not presa.item and not presa.insiste and agora - math.max(presa.foraEm, presa.desde) > 1
				and not (normal and normal.modo == TRAVADA)
			if guardou or calma then
				largar(true)
				soltouEm = agora
				return true
			end
		end

		-- primeiro, o jeito do próprio Roblox
		if not cena and jogador.CameraMode ~= TRAVADA then
			presa.modo = jogador.CameraMode
			jogador.CameraMode = TRAVADA
		end
		local fora = longe or (presa.sinal ~= nil and agora - presa.foraEm < 0.05)
		presa.foraDesde = fora and (presa.foraDesde or agora) or nil
		if not cena and fora and agora - presa.foraDesde > 0.3 and jogador.CameraMinZoomDistance > 0.5 then
			presa.minimo = jogador.CameraMinZoomDistance
			jogador.CameraMinZoomDistance = 0.5
		end

		-- enquanto isso não resolve, ou se a câmera é do jogo, o script põe ela nos seus olhos
		if presa.sinal and presa.camera ~= camera then
			presa.sinal:Disconnect()
			presa.sinal = nil
		end
		if longe and not presa.sinal then
			presa.camera, presa.foraEm = camera, agora
			presa.sempre = presa.parouEm ~= nil and agora - presa.parouEm < 2 -- o jogo leva ela aos poucos: não para mais
			-- o jogo pode mexer na câmera depois deste script, no mesmo quadro
			presa.sinal = camera:GetPropertyChangedSignal("CFrame"):Connect(function()
				if presa and presa.sinal and not pessoa.desenhando then
					encostar(camera)
				end
			end)
		end
		if presa.sinal then
			encostar(camera)
			esconderCorpo(corpo, agora)
			if agora - presa.foraEm > 0.5 and not presa.sempre then
				pararDeEncostar() -- o jogo já deixa a câmera no lugar
			end
		end
		-- arma que é um modelo solto some junto com o corpo em 1ª pessoa
		if item and not item:IsA("Tool") then
			for _, parte in ipairs(item:GetDescendants()) do
				if parte:IsA("BasePart") and parte.LocalTransparencyModifier ~= 0 then
					parte.LocalTransparencyModifier = 0
				end
			end
		end
		return true
	end

	-- Aprende como você joga e qual é a câmera normal do jogo. Só vale o que fica igual por 1 segundo:
	-- quando o jogo puxa a câmera, ela leva alguns quadros para sair de perto.
	local function aprender(camera, corpo, humanoide, longe)
		local agora = os.clock()
		if longe == not estava or (longe and cfg.primeiras[jogo]) then
			mudouDesde = nil -- com a opção ligada, só você tira da 1ª pessoa (pinça ou zoom)
		else
			mudouDesde = mudouDesde or agora
			if agora - mudouDesde > 1 then
				estava, mudouDesde = not longe, nil
			end
		end
		local modo, minimo = jogador.CameraMode, jogador.CameraMinZoomDistance
		if longe then
			candidato = nil
		elseif not candidato or candidato.modo ~= modo or candidato.minimo ~= minimo then
			candidato = { modo = modo, minimo = minimo, desde = agora }
		elseif agora - candidato.desde > 1 then
			normal = candidato
			local raiz = corpo:FindFirstChild("HumanoidRootPart")
			local alto = raiz and camera.CFrame.Position.Y - raiz.Position.Y - math.min(0, humanoide.CameraOffset.Y)
			if alto and alto > 0.5 and alto < 4 then
				altura = altura + (alto - altura) * 0.05 -- aos poucos, para ignorar balanço e pulo
			end
		end
	end

	-- Você jogava em 1ª pessoa e a câmera está longe da cabeça?
	function pessoa.saiuDaPrimeira()
		return estava and longeDaCabeca(workspace.CurrentCamera) == true
	end

	-- A cada quadro
	function pessoa.manterPrimeira(camera)
		local agora = os.clock()
		local corpo = jogador.Character
		local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
		local longe, cabeca = longeDaCabeca(camera)
		if corpo ~= corpoDaVez then
			largar(true)
			novoEm = corpoDaVez and agora or -100
			corpoDaVez = corpo or corpoDaVez
			item, corpoDesde, altura, deSempre, candidato = nil, agora, 1.5, {}, nil
		end
		if not cabeca then
			return
		end
		local sujeito = camera.CameraSubject
		local deOutro = sujeito and not sujeito:IsDescendantOf(corpo)
		local cena = camera.CameraType == Enum.CameraType.Scriptable

		if humanoide and humanoide.Health > 0 then
			if doJogo then -- renasceu: continua segurando, agora com as regras de quem está vivo
				presa = { modo = doJogo, desde = agora, foraEm = agora }
				doJogo, foraDesde = nil, nil
			end
			if longe and estava and not presa then
				olharItemEm = 0 -- a câmera acabou de sair: confere a arma já
			end
			procurarItem(corpo, agora)
			if not segurarVivo(camera, cabeca, corpo, humanoide, longe, deOutro, cena) then
				aprender(camera, corpo, humanoide, longe)
			end
			return
		end

		-- Morto: a arma foi embora, então volta ao normal do jogo antes de tudo
		largar(true)
		if not cfg.primeiras[jogo] or pessoa.modo or not estava or deOutro or cena or jogador.CameraMinZoomDistance > 1.5 then
			soltarModo()
		elseif longe then
			foraDesde = foraDesde or agora
			if agora - foraDesde > 0.1 and jogador.CameraMode ~= TRAVADA then
				doJogo = jogador.CameraMode -- guarda sempre o último que o jogo pôs
				jogador.CameraMode = TRAVADA
			end
			pessoa.voltando = agora - foraDesde < 1.5 -- se não conseguir, não segura a trava para sempre
		else
			foraDesde = nil
			pessoa.voltando = false
		end
	end

	table.insert(conexoes, UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			zoomEm = os.clock()
		end
	end))
	table.insert(conexoes, UserInputService.InputBegan:Connect(function(input)
		local tecla = input.KeyCode
		if tecla == Enum.KeyCode.ButtonR3 or tecla == Enum.KeyCode.I or tecla == Enum.KeyCode.O then
			zoomEm = os.clock() -- zoom do Roblox no controle e no teclado
		end
	end))
	table.insert(conexoes, { Disconnect = function() -- ao fechar ou atualizar, devolve o do jogo
		soltarModo()
		largar()
	end })
end

-- "Olhar para o player": usa a mesma trava dos NPCs. Devolve o texto de status, ou nil e o motivo.
function alvos.travar(camera, origem)
	local motivo = nil
	local function serve(outro, raiz)
		local caido, duvida = false, false
		if raiz.CFrame.UpVector.Y <= 0.6 then
			caido, duvida = alvos.caiu(outro, raiz, acharMira(outro.Character, raiz))
		end
		if caido or duvida then
			motivo = outro.DisplayName .. (caido and " está morto" or " está caído")
			return false
		end
		if (raiz.Position - origem).Magnitude > alcanceDaTrava() then
			motivo = outro.DisplayName .. " está longe demais"
			return false
		end
		if not cfg.cameraParede and tampado(camera, outro.Character, pontoDaMira(acharMira(outro.Character, raiz))) then
			motivo = outro.DisplayName .. " está atrás de algo"
			return false
		end
		return true
	end
	local aliado = nil
	local player = alvos.noCirculo(function(outro, raiz)
		if lados.aliado(outro) then
			aliado = outro.DisplayName .. " é seu aliado"
			return false
		end
		return serve(outro, raiz)
	end)
	if not player then
		return nil, motivo or aliado
	end
	local humanoide, raiz = alvos.partes(player)
	alvos.player = player
	seguindo = {
		player = player,
		modelo = player.Character,
		humanoide = humanoide,
		raiz = raiz,
		mira = acharMira(player.Character, raiz),
		nome = player.DisplayName,
		visao = assumirCamera(camera),
		travouEm = miraDoJogo.anotar("TRAVOU em player"),
		info = {},
		sumiuEm = nil,
	}
	seguindo.desde = os.clock()
	return "seguindo " .. seguindo.nome
end

-- Escolhe quem seguir e devolve o texto de status
local function atualizarAlvoDaCamera()
	local camera = workspace.CurrentCamera
	if not (cfg.cameraSegue or cfg.olharPlayer) or not camera then
		pararDeSeguir()
		return "desligada"
	end
	if seguindo and not cfg[(seguindo.player or seguindo.gente) and "olharPlayer" or "cameraSegue"] then
		pararDeSeguir() -- a opção deste tipo de alvo foi desligada
	end
	if segurandoCamera() then
		mexeuNaCamera()
	end
	if os.clock() - ultimoManual < PAUSA_PARA_TRAVAR then
		return "solta enquanto você mexe"
	end

	local corpo = jogador.Character
	local minhaRaiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
	local origem = minhaRaiz and minhaRaiz.Position or camera.CFrame.Position
	local outroCorpo = minhaRaiz == nil -- este jogo usa outro corpo para você
	if (origem - camera.CFrame.Position).Magnitude > 80 and (origem - camera.Focus.Position).Magnitude > 80 then
		origem, outroCorpo = camera.CFrame.Position, true -- o seu corpo normal está guardado longe daqui
	end
	local morto, porque = alvos.euMorri()
	if not morto and pessoa.voltando then
		morto, porque = true, "voltando para a 1ª pessoa" -- travar agora prenderia a câmera em 3ª
	end
	if morto then
		pararDeSeguir() -- morto, a câmera precisa voltar para o jogo
		return porque
	end
	if seguindo and not aindaSegue() then
		pararDeSeguir("alvo")
	end
	if seguindo and (seguindo.info.comigo or 0) >= 3 and seguindo.visao.tempo < 3 then
		pararDeSeguir() -- era o seu próprio corpo, colado na câmera
	end
	if seguindo and seguindo.player and lados.aliado(seguindo.player) then
		pararDeSeguir() -- você marcou como aliado, ou ele trocou de time
	end
	if seguindo and not seguindo.player and not seguindo.gente and seguindo.info.alvo and seguindo.info.alvo.aliado then
		seguindo.naoConta = true
		pararDeSeguir("alvo") -- deu para ver agora que é do seu time
	end
	if seguindo and not seguindo.player and cfg.olharPlayer then
		for _, outro in ipairs(alvos.gentes(camera)) do
			if outro.personagem == seguindo.modelo then
				-- travou antes de dar para ver que era um player, ou de que lado ele está
				seguindo.gente, seguindo.dono, seguindo.nome = true, outro.player, outro.nome
				if outro.aliado then
					pararDeSeguir()
				end
				break
			end
		end
	end
	if seguindo then
		if not seguindo.player and not seguindo.gente then
			seguindo.nome = seguindo.info.alvo and seguindo.info.alvo.nome or seguindo.nome -- o nome pode carregar depois
			listaNegra.ultimo.nome, listaNegra.ultimo.em = seguindo.nome, os.clock()
		end
		return "seguindo " .. seguindo.nome
	end

	local centroX, centroY = miraDoJogo.centro(camera)
	local melhor, menor, motivo = nil, math.huge, nil
	local conferindo = false -- tem um NPC no círculo, mas ainda não dá para saber se ele vale
	local lista = cfg.cameraSegue and npcsVivos(camera) or {}
	local gentes = cfg.olharPlayer and alvos.gentes(camera) or {}
	if cfg.olharPlayer then
		local npcsDaVez = lista
		lista = table.clone(gentes)
		for _, alvo in ipairs(npcsDaVez) do
			if not alvo.gente then
				table.insert(lista, alvo)
			end
		end
	end
	local alcance, raio = alcanceDaTrava(), cfg.tamanho / 2
	for _, alvo in ipairs(lista) do
		-- teste barato primeiro: a maioria está longe do círculo
		local meio = alvo.raiz.Parent and camera:WorldToViewportPoint(alvo.raiz.Position)
		local noCirculo = meio and meio.Z > 0 and math.abs(meio.X - centroX) < raio + 250
			-- colado na câmera, deve ser você mesmo
			and not (outroCorpo and math.min((alvo.raiz.Position - camera.CFrame.Position).Magnitude,
				(alvo.raiz.Position - camera.Focus.Position).Magnitude) < 4)
			and npcNoCirculo(camera, alvo, centroX, centroY, raio)
		-- guarda por que não travou, para mostrar na linha de status
		if noCirculo and alvo.aliado then
			motivo = alvo.nome .. (alvo.player and " é seu aliado" or ": não trava em aliado")
		elseif noCirculo and alvo.conferir then
			motivo, conferindo = "vendo se é aliado", true
		elseif noCirculo and not alvo.gente and listaNegra.ignorado(alvo) then
			motivo = alvo.nome .. " está na lista negra"
		elseif noCirculo and alvo.duvida then
			motivo, conferindo = "conferindo se " .. alvo.nome .. " é player", true
		elseif noCirculo and (alvo.raiz.Position - origem).Magnitude > alcance then
			motivo = alvo.nome .. " está longe demais"
		elseif noCirculo and alvos.invisivel(alvo.personagem) then
			motivo = alvo.nome .. " está invisível"
		elseif noCirculo and cfg.soltarZero and alvos.zerou(alvo.personagem) then
			motivo = alvo.nome .. " está morto"
		elseif noCirculo then
			local mira = acharMira(alvo.personagem, alvo.raiz)
			local cabeca = pontoDaMira(mira)
			local escondido = tampado(camera, alvo.personagem, cabeca)
			local caido, duvida = morte.caiu(alvo.personagem, npcs[alvo.personagem] or alvo, mira)
			if caido then
				motivo = alvo.nome .. " está morto"
			elseif duvida then
				motivo, conferindo = "conferindo se " .. alvo.nome .. " está vivo", true
			elseif escondido and not cfg.cameraParede then
				motivo = alvo.nome .. " está atrás de algo"
			else
				-- quem está à vista vem antes de quem está atrás da parede; depois, o mais perto do centro
				local ponto = camera:WorldToViewportPoint(cabeca)
				local pontos = (ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2 + (escondido and 1e9 or 0)
				if pontos < menor then
					melhor, menor = alvo, pontos
					alvo.mira = mira
				end
			end
		end
	end

	if not melhor then
		-- NPC no círculo tem a vez; sem nenhum, tenta o player
		if cfg.olharPlayer and not conferindo then
			local estado, porque = alvos.travar(camera, origem)
			if estado then
				return estado
			end
			motivo = porque or motivo
			if not motivo and #gentes == 0 and alvos.todosEscondidos() then
				motivo = "o jogo esconde os players: veja ESP > Não marcou alguém?"
			end
			motivo = motivo or not cfg.cameraSegue and "nenhum player no círculo" or nil
		end
		if motivo then
			return motivo
		elseif #lista == 0 then
			return "não reconheci nenhum NPC aqui"
		end
		return "nenhum NPC no círculo (" .. #lista .. " no mapa)"
	end

	seguindo = {
		modelo = melhor.personagem,
		humanoide = melhor.humanoide,
		raiz = melhor.raiz,
		mira = melhor.mira,
		nome = melhor.nome,
		visao = assumirCamera(camera),
		desde = os.clock(),
		travouEm = miraDoJogo.anotar(melhor.gente and "TRAVOU em player com outro corpo" or "TRAVOU em NPC"),
		info = npcs[melhor.personagem] or {},
		gente = melhor.gente and cfg.olharPlayer or nil, -- player que o jogo mostra com outro corpo
		dono = melhor.player,
		sumiuEm = nil,
	}
	if seguindo.gente then
		return "seguindo " .. seguindo.nome
	end
	listaNegra.ultimo = { modelo = melhor.personagem, nome = melhor.nome, em = os.clock() }
	return "seguindo " .. seguindo.nome
end

-- A cada quadro, depois que a câmera do jogo já se mexeu
local NOME_RENDER = "CirculoHUD_" .. os.clock() -- nome diferente a cada execução
RunService:BindToRenderStep(NOME_RENDER, Enum.RenderPriority.Last.Value, function(dt)
	local camera = workspace.CurrentCamera
	if not camera then
		return
	end
	miraDoJogo.atualizar(camera, tiro.clicouEm)
	if alvos.lendoNomes and lados.verNascer then
		lados.verNascer(camera)
	end
	pessoa.desenhando = false
	pessoa.manterPrimeira(camera)
	pessoa.desenhando = true -- daqui até o fim, quem mexe na câmera é este script
	alvos.antesDaCamera(camera)
	pessoa.atualizarMira(camera, dt)
	alvos.conferirVida()
	alvos.conferirCorpo()
	miraDoJogo.vigiarGiro()
	if giroTela.girando then
		if seguindo then
			pararDeSeguir("você girou")
		end
		ultimoManual = os.clock() -- a trava espera o giro acabar
	end
	conduzirCamera(camera, dt)
	miraDoJogo.conferirPasso(camera)
	pessoa.noOmbro(camera, dt, pessoa.afastar(camera))
	tiro.mirarMina(camera, dt)
	pessoa.virarCorpo()
	pessoa.mostrarCorpo(camera)
	giroTela.aplicar(camera, dt)
	alvos.depoisDaCamera(camera)
	pessoa.desenhando = false
	desenharTextos(camera, dt)

	-- As skins copiam a pose dos personagens e usam a mesma câmera do jogo
	fps.quadros, fps.total = fps.quadros + 1, fps.total + 1
	if telaSkin.Visible then
		if telaSkin.CurrentCamera ~= camera then
			telaSkin.CurrentCamera = camera
		end
		local vez = fps.total
		for _, marcador in pairs(marcadores) do
			if marcador.skin and marcador.skin.modelo.Parent then
				-- de perto, a pose muda quadro sim, quadro não; de longe, a cada 4 quadros
				vez = vez + 1
				if vez % ((marcador.distancia or 0) > 100 and 4 or 2) == 0 then
					sincronizarSkin(marcador.skin)
				end
			end
		end
	end
end)

---------------------------------------------------------------- VIDA (aparece com o menu minimizado)

-- Junta todos os lugares onde o jogo pode guardar a sua vida, vê quais mudam e usa o mais confiável:
-- Humanoid, atributos, valores (NumberValue etc.), textos e barras de vida da tela.
do
	local TweenService = game:GetService("TweenService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")

	local function conjunto(nomes)
		local tabela = {}
		for _, nome in ipairs(nomes) do
			tabela[nome] = true
		end
		return tabela
	end

	-- comparados sem maiúsculas, números e símbolos: "Current_HP" vira "currenthp"
	local NOMES_ATUAL = conjunto({
		"health", "hp", "vida", "life", "saude", "hitpoints", "currenthealth", "currenthp", "curhealth", "curhp",
		"healthvalue", "hpvalue", "playerhealth", "playerhp", "characterhealth", "charhealth", "vidaatual",
	})
	local NOMES_MAXIMO = conjunto({
		"maxhealth", "maxhp", "maxvida", "maxlife", "maxhitpoints", "maximumhealth", "maximumhp", "healthmax",
		"hpmax", "vidamax", "vidamaxima", "playermaxhealth", "maxplayerhealth", "maxhealthvalue",
	})
	local NOMES_BARRA = conjunto({
		"fill", "bar", "progress", "inner", "amount", "current", "foreground", "front", "main", "value",
		"health", "hp", "vida", "healthbar", "hpbar", "healthfill", "hpfill", "barfill",
	})
	local OUTRAS_COISAS = { -- barras e textos parecidos que não são a sua vida
		"mana", "stamina", "energy", "shield", "armor", "hunger", "food", "thirst", "ammo", "boss", "enemy",
		"mob", "target", "npc", "shop", "upgrade", "regen", "level", "revive", "team", "party",
	}
	local MAXIMO_NA_TELA = 12

	local fontes = {} -- [chave] = { nome, base, ler, ultimo, mudou, maior }
	local escolhida = nil -- chave escolhida no botão; nil = automático
	local procurando, proximaBusca, buscas = false, 0, 0

	local function numero(valor)
		if type(valor) == "string" then
			valor = tonumber(valor)
		end
		if type(valor) == "number" and valor >= 0 and valor < math.huge then
			return valor
		end
		return nil
	end

	local function anotar(novas, chave, nome, base, ler)
		local fonte = fontes[chave] or { mudou = false, maior = 0 } -- guarda o histórico ao renascer
		fonte.chave, fonte.nome, fonte.base, fonte.ler = chave, nome, base, ler
		novas[chave] = fonte
	end

	---------- Dados do jogo

	local function procurarDados(novas, item)
		local campoMaximo = nil
		local atributos = item:GetAttributes()
		for nome, valor in pairs(atributos) do
			if NOMES_MAXIMO[soLetras(nome)] and numero(valor) then
				campoMaximo = nome
			end
		end
		for nome, valor in pairs(atributos) do
			if NOMES_ATUAL[soLetras(nome)] and numero(valor) then
				anotar(novas, item:GetFullName() .. "@" .. nome, "atributo " .. nome, campoMaximo and 45 or 20, function()
					if not item:IsDescendantOf(game) then
						return nil -- era do corpo antigo
					end
					return numero(item:GetAttribute(nome)), campoMaximo and numero(item:GetAttribute(campoMaximo))
				end)
			end
		end

		if item:IsA("ValueBase") and NOMES_ATUAL[soLetras(item.Name)] and numero(item.Value) then
			local maximo = nil
			for _, irmao in ipairs(item.Parent and item.Parent:GetChildren() or {}) do
				if irmao:IsA("ValueBase") and NOMES_MAXIMO[soLetras(irmao.Name)] and numero(irmao.Value) then
					maximo = irmao
				end
			end
			anotar(novas, item:GetFullName(), "valor " .. item.Name, maximo and 42 or 18, function()
				if not item:IsDescendantOf(game) then
					return nil
				end
				return numero(item.Value), maximo and numero(maximo.Value)
			end)
		end
	end

	---------- Tela do jogo

	local function falaDeVida(nome)
		nome = soLetras(nome)
		return nome:find("health", 1, true) or nome:find("vida", 1, true) or nome:find("saude", 1, true)
			or nome:find("hitpoint", 1, true) or nome:find("^hp") or nome:find("hp$")
	end

	-- Olha o nome dele e de até 3 pais. Devolve se fala de vida e se fala de outra coisa (chefe, mana...)
	local function ehDeVida(item, tela)
		local achou = false
		local atual, passos = item, 0
		while atual and atual ~= tela and passos < 4 do
			local nome = soLetras(atual.Name):gsub("mobile", "") -- "mobile" não é "mob"
			for _, outra in ipairs(OUTRAS_COISAS) do
				if nome:find(outra, 1, true) then
					return false, true
				end
			end
			achou = achou or falaDeVida(nome)
			atual, passos = atual.Parent, passos + 1
		end
		return achou, false
	end

	local function visivel(item, tela)
		if not tela.Enabled then
			return false
		end
		local atual = item
		while atual and atual ~= tela do
			if atual:IsA("GuiObject") and not atual.Visible then
				return false
			end
			atual = atual.Parent
		end
		return atual == tela
	end

	-- "85/100", "HP: 85", "85%" ou "1,250 / 2,000"; devolve atual, máximo e se é porcentagem
	local function lerTexto(conteudo)
		conteudo = conteudo:gsub("<[^>]->", ""):gsub("(%d),(%d%d%d)", "%1%2")
		local atual, maximo = conteudo:match("(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
		if atual then
			return tonumber(atual), tonumber(maximo), false
		end
		local porcento = conteudo:match("(%d+%.?%d*)%s*%%")
		if porcento then
			return tonumber(porcento), 100, true
		end
		return tonumber(conteudo:match("%d+%.?%d*")), nil, false
	end

	local function procurarNaTela(novas, item, tela)
		if item:IsA("TextLabel") or item:IsA("TextButton") then
			local atual, maximo = lerTexto(item.Text)
			local deVida, deOutra = false, false
			if atual then
				deVida, deOutra = ehDeVida(item, tela)
				deVida = deVida or (item.Text:find("HP", 1, true) ~= nil and #item.Text < 20)
			end
			if deVida and not deOutra then
				anotar(novas, item:GetFullName(), "texto da tela (" .. item.Name .. ")", maximo and 30 or 8, function()
					if visivel(item, tela) then
						return lerTexto(item.Text)
					end
					return nil
				end)
				return true
			end
		elseif (item:IsA("Frame") or item:IsA("ImageLabel")) and NOMES_BARRA[soLetras(item.Name)] then
			local trilho = item.Parent
			if trilho and trilho:IsA("GuiObject") and ehDeVida(item, tela) then
				anotar(novas, item:GetFullName() .. "#barra", "barra da tela (" .. item.Name .. ")", 3, function()
					if not visivel(item, tela) or trilho.AbsoluteSize.X < 1 or trilho.AbsoluteSize.Y < 1 then
						return nil
					end
					-- barra deitada encolhe na largura; em pé, na altura
					local largura = item.AbsoluteSize.X / trilho.AbsoluteSize.X
					local altura = item.AbsoluteSize.Y / trilho.AbsoluteSize.Y
					local deitada = trilho.AbsoluteSize.X >= trilho.AbsoluteSize.Y
					return math.min(1, deitada and largura or altura) * 100, 100, true
				end)
				return true
			end
		end
		return false
	end

	---------- Busca (aos poucos, para não travar)

	local function procurar()
		local novas, vistos = {}, 0
		local function respirar()
			vistos = vistos + 1
			if vistos % 150 == 0 then
				task.wait()
			end
		end
		local function varrer(raiz)
			procurarDados(novas, raiz)
			for _, item in ipairs(raiz:GetDescendants()) do
				procurarDados(novas, item)
				respirar()
			end
		end

		local personagem = jogador.Character
		if personagem then
			procurarDados(novas, personagem)
			for _, item in ipairs(personagem:GetChildren()) do
				if not (item:IsA("Tool") or item:IsA("Accoutrement")) then -- arma e acessório têm vida própria
					varrer(item)
				end
			end
		end
		procurarDados(novas, jogador)
		for _, item in ipairs(jogador:GetChildren()) do
			if not (item:IsA("PlayerGui") or item:IsA("Backpack") or item.Name == "PlayerScripts" or item.Name == "StarterGear") then
				varrer(item)
			end
		end
		for _, nome in ipairs({ jogador.Name, tostring(jogador.UserId) }) do
			local ficha = ReplicatedStorage:FindFirstChild(nome, true) -- pasta com os dados do player
			if ficha then
				varrer(ficha)
			end
		end

		local naTela = 0
		for _, tela in ipairs(playerGui:GetChildren()) do
			local nossa = tela == gui or tela == guiEsp or tela.Name:find("^CirculoHUD") or tela.Name:find("^Gyat")
			if tela:IsA("ScreenGui") and not nossa then
				for _, item in ipairs(tela:GetDescendants()) do
					if naTela < MAXIMO_NA_TELA and procurarNaTela(novas, item, tela) then
						naTela = naTela + 1
					end
					respirar()
				end
			end
		end
		fontes = novas
	end

	---------- Escolha

	local function lerHumanoid()
		local personagem = jogador.Character
		local humanoide = personagem and personagem:FindFirstChildOfClass("Humanoid")
		if humanoide and humanoide.MaxHealth > 0 then
			return numero(humanoide.Health), numero(humanoide.MaxHealth)
		end
		return nil
	end
	local fonteHumanoid = { chave = "Humanoid", nome = "Humanoid", base = 40, ler = lerHumanoid, mudou = false, maior = 0 }

	-- Lê todas as fontes e devolve as que têm valor agora, da mais confiável para a menos
	local function lerFontes()
		local validas = {}
		local function ler(fonte)
			local certo, atual, maximo, porcento = pcall(fonte.ler)
			if not certo or not atual then
				return
			end
			if fonte.ultimo and math.abs(fonte.ultimo - atual) > 0.01 then
				fonte.mudou = true -- mudou de verdade: vale muito mais que uma parada em 100
			end
			fonte.ultimo = atual
			fonte.maior = math.max(fonte.maior, atual)
			fonte.atual, fonte.porcento = atual, porcento
			fonte.maximo = maximo and maximo > 0 and maximo or nil
			table.insert(validas, fonte)
		end
		ler(fonteHumanoid)
		for _, fonte in pairs(fontes) do
			ler(fonte)
		end
		table.sort(validas, function(a, b)
			local pontosA, pontosB = a.base + (a.mudou and 100 or 0), b.base + (b.mudou and 100 or 0)
			if pontosA ~= pontosB then
				return pontosA > pontosB
			end
			return a.chave < b.chave
		end)
		return validas
	end

	---------- Desenho

	local faixa = criar("Frame", {
		Name = "VidaMinimizada",
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -92, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
	}, topo)
	local rotuloVida = texto(faixa, "", {
		Position = UDim2.fromOffset(0, 5),
		Size = UDim2.new(1, 0, 0, 18),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextWrapped = false,
	})
	local trilhoVida = criar("Frame", {
		Position = UDim2.fromOffset(0, 25),
		Size = UDim2.new(1, 0, 0, 5),
		BackgroundColor3 = COR_ITEM,
		BorderSizePixel = 0,
	}, faixa)
	arredondar(trilhoVida, UDim.new(1, 0))
	local barraVida = criar("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = COR_TEXTO,
		BorderSizePixel = 0,
	}, trilhoVida)
	arredondar(barraVida, UDim.new(1, 0))

	local ultimaFracao, ultimoCorpo = nil, nil

	function vidaHud.atualizar()
		local mostrar = cfg.vidaMinimizado and vidaHud.minimizado
		faixa.Visible = mostrar
		titulo.Visible = not mostrar
		if not cfg.vidaMinimizado then
			vidaHud.status.Text = "Vida: desligada"
			return
		end

		if jogador.Character ~= ultimoCorpo then
			ultimoCorpo = jogador.Character
			proximaBusca, buscas = os.clock() + 0.5, 0 -- renasceu: procura de novo assim que o corpo carregar
		end
		if not procurando and os.clock() >= proximaBusca then
			procurando = true
			task.spawn(function()
				local certo, erro = pcall(procurar)
				if not certo then
					warn("Círculo HUD: busca da vida: " .. tostring(erro))
				end
				procurando = false
				buscas = buscas + 1
				proximaBusca = os.clock() + (buscas < 3 and 4 or 20) -- depois de achar as fontes, quase não precisa
			end)
		end

		local validas = lerFontes()
		local fonte = validas[1]
		for _, opcao in ipairs(validas) do
			if opcao.chave == escolhida then
				fonte = opcao
			end
		end
		if not fonte then
			rotuloVida.Text = "❤ --"
			vidaHud.status.Text = "Vida: não achei ainda"
			return
		end

		local conteudo = tostring(math.ceil(fonte.atual))
		if fonte.porcento then
			conteudo = conteudo .. "%"
		elseif fonte.maximo then
			conteudo = conteudo .. " / " .. math.ceil(fonte.maximo)
		end
		rotuloVida.Text = "❤ " .. conteudo
		vidaHud.status.Text = "Vida: " .. conteudo .. "\nLendo de: " .. fonte.nome
			.. (fonte.chave == escolhida and " (escolhida)" or " (automático)")

		-- sem máximo conhecido, compara com a maior vida já vista
		local fracao = math.max(0, math.min(1, fonte.atual / math.max(1, fonte.maximo or fonte.maior)))
		if fracao ~= ultimaFracao then
			ultimaFracao = fracao
			local cor = Color3.fromRGB(
				math.floor(255 * math.min(1, 2 - 2 * fracao)), math.floor(255 * math.min(1, 2 * fracao)), 70)
			rotuloVida.TextColor3 = cor
			TweenService:Create(barraVida, TweenInfo.new(0.2), {
				Size = UDim2.fromScale(fracao, 1),
				BackgroundColor3 = cor,
			}):Play()
		end
	end

	-- Automático → cada fonte encontrada → automático
	function vidaHud.trocarFonte()
		local validas = lerFontes()
		local proxima = 1
		for i, fonte in ipairs(validas) do
			if fonte.chave == escolhida then
				proxima = i + 1
			end
		end
		escolhida = validas[proxima] and validas[proxima].chave or nil
		vidaHud.atualizar()
	end
end

---------------------------------------------------------------- ÍCONE DO DELTA

-- Dois jeitos: some de vez, com o toque junto, ou só fica transparente e o toque continua abrindo o Delta.
-- Só muda o que aparece na sua tela. Desligar a opção ou fechar o menu devolve o original.
do
	local PONTOS_MINIMOS = 70 -- só esconde sozinho se tiver nome de Delta ou estiver no lugar de costume
	local DO_ROBLOX = { -- telas do próprio Roblox
		"roblox", "topbar", "playerlist", "chat", "purchase", "devconsole", "headset", "inspect", "emote",
		"controller", "chrome", "selfie", "capture", "call", "contact", "toast", "teleport", "ingamemenu",
		"screenshot", "foundation", "intervention", "touch",
	}

	local alvo = nil
	local sumiu = nil -- o jeito usado no alvo: cfg.deltaSumir na hora
	local guardados = {} -- [objeto] = { [propriedade] = valor original }
	local vigias = {} -- conexões que desfazem na hora quando o Delta mostra de novo
	local opcoes = {} -- { item, pontos }, da mais provável para a menos
	local recusadas = {} -- [item] = true
	local procurando, proximaBusca, tentativas = false, 0, 0

	local function propriedadesDe(objeto)
		local lista = {}
		if objeto:IsA("GuiObject") then
			table.insert(lista, "BackgroundTransparency")
		end
		if objeto:IsA("ImageLabel") or objeto:IsA("ImageButton") or objeto:IsA("ViewportFrame") then
			table.insert(lista, "ImageTransparency")
		elseif objeto:IsA("TextLabel") or objeto:IsA("TextButton") or objeto:IsA("TextBox") then
			table.insert(lista, "TextTransparency")
			table.insert(lista, "TextStrokeTransparency")
		elseif objeto:IsA("UIStroke") then
			table.insert(lista, "Transparency")
		end
		return lista
	end

	-- Muda e vigia: o Delta anima o ícone, e sem isto ele piscaria
	local function mudar(objeto, propriedade, valor)
		local originais = guardados[objeto] or {}
		guardados[objeto] = originais
		if originais[propriedade] == nil then
			originais[propriedade] = objeto[propriedade]
			table.insert(vigias, objeto:GetPropertyChangedSignal(propriedade):Connect(function()
				if guardados[objeto] == originais and objeto[propriedade] ~= valor then
					objeto[propriedade] = valor
				end
			end))
		end
		if objeto[propriedade] ~= valor then
			objeto[propriedade] = valor
		end
	end

	-- A janela do Delta, com o editor: nela nada é o ícone
	local function ehJanela(tela)
		return tela:FindFirstChild("Console") ~= nil and tela:FindFirstChild("Executor") ~= nil
	end

	-- O arquivo da imagem diz com certeza que é o ícone dele
	local function ehLogo(item)
		if not item:IsA("ImageButton") and not item:IsA("ImageLabel") then
			return false
		end
		local imagem = tostring(item.Image):lower()
		return imagem:find("new_logo", 1, true) ~= nil
			or imagem:find("delta", 1, true) ~= nil and (imagem:find("logo", 1, true) or imagem:find("icon", 1, true)) ~= nil
	end

	local function temLogo(tela)
		for _, item in ipairs(tela:GetDescendants()) do
			if ehLogo(item) then
				return true
			end
		end
		return false
	end

	local function esconder()
		if sumiu == nil then
			sumiu = cfg.deltaSumir
		end
		if sumiu then
			local tela = alvo:FindFirstAncestorWhichIsA("LayerCollector")
			if tela and tela:IsA("ScreenGui") and not ehJanela(tela) and temLogo(tela) then
				mudar(tela, "Enabled", false) -- a tela é só do ícone: some tudo que ele tiver em volta
			else
				mudar(alvo, "Visible", false)
			end
			return
		end
		local objetos = alvo:GetDescendants()
		table.insert(objetos, alvo)
		for _, objeto in ipairs(objetos) do
			for _, propriedade in ipairs(propriedadesDe(objeto)) do
				mudar(objeto, propriedade, 1)
			end
		end
	end

	function bolinhaDelta.restaurar()
		for _, vigia in ipairs(vigias) do
			vigia:Disconnect()
		end
		vigias = {}
		for objeto, originais in pairs(guardados) do
			for propriedade, valor in pairs(originais) do
				pcall(function()
					objeto[propriedade] = valor
				end)
			end
		end
		guardados = {}
		alvo, sumiu = nil, nil
	end

	local function quadrado(tamanho)
		return tamanho.X >= 24 and tamanho.X <= 130 and tamanho.Y >= tamanho.X * 0.8 and tamanho.Y <= tamanho.X * 1.25
	end

	local function redondo(item)
		local canto = item:FindFirstChildOfClass("UICorner")
		if not canto then
			return false
		end
		local raio = canto.CornerRadius
		return raio.Scale * item.AbsoluteSize.X + raio.Offset >= item.AbsoluteSize.X * 0.4
	end

	local function visivel(item, tela)
		if not tela.Enabled then
			return false
		end
		local atual = item
		while atual and atual ~= tela do
			if atual:IsA("GuiObject") and not atual.Visible then
				return false
			end
			atual = atual.Parent
		end
		return true
	end

	-- Devolve o desenho inteiro do ícone e quantos pontos ele tem, ou nil
	local function avaliar(item, raiz, areaDoExecutor)
		if not (item:IsA("ImageButton") or item:IsA("ImageLabel") or item:IsA("TextButton")) or not quadrado(item.AbsoluteSize) then
			return nil
		end
		local tela = item:FindFirstAncestorWhichIsA("LayerCollector")
		local logo = ehLogo(item)
		if not tela or not tela:IsA("ScreenGui") or not visivel(item, tela) or ehJanela(tela) and not logo then
			return nil
		end

		-- a imagem pode estar dentro de uma moldura redonda um pouco maior
		local inteiro = item
		while inteiro.Parent and inteiro.Parent:IsA("GuiObject") and quadrado(inteiro.Parent.AbsoluteSize)
			and inteiro.Parent.AbsoluteSize.X <= item.AbsoluteSize.X * 1.6 do
			inteiro = inteiro.Parent
		end

		local pontos = areaDoExecutor and 30 or 0
		local temDelta, temRoblox = false, false
		local atual, dentro = item, true
		while atual and atual ~= game do
			local nome = soLetras(atual.Name)
			temDelta = temDelta or nome:find("delta", 1, true) ~= nil
			-- a área do executor pode ficar guardada dentro de uma tela do Roblox: daí para cima não conta
			dentro = dentro and not (areaDoExecutor and atual == raiz)
			if dentro then
				for _, palavra in ipairs(DO_ROBLOX) do
					temRoblox = temRoblox or nome:find(palavra, 1, true) ~= nil
				end
			end
			atual = atual.Parent
		end
		if logo then
			pontos = pontos + 200
		end
		if temDelta then
			pontos = pontos + 100
		end
		if temRoblox then
			pontos = pontos - 60
		end
		if redondo(item) or redondo(inteiro) then
			pontos = pontos + 20
		end
		if not item:IsA("TextButton") and item.Image ~= "" then
			pontos = pontos + 10
		end

		-- lugar onde ela costuma começar: em cima, no meio
		local camera = workspace.CurrentCamera
		if camera then
			local meio = inteiro.AbsolutePosition + inteiro.AbsoluteSize / 2
			local medidas = camera.ViewportSize
			if math.abs(meio.X - medidas.X / 2) < medidas.X * 0.08 and meio.Y < medidas.Y * 0.35 then
				pontos = pontos + 40
			end
		end
		return inteiro, pontos
	end

	local function areas()
		local core = game:GetService("CoreGui")
		local raizes = { core }
		if type(gethui) == "function" then
			local certo, area = pcall(gethui)
			if certo and typeof(area) == "Instance" and area ~= core then
				table.insert(raizes, 1, area)
			end
		end
		return raizes, core
	end

	-- Direto pela imagem, só nas telas soltas: é rápido, então pode repetir sempre
	local function acharLogo()
		for _, raiz in ipairs((areas())) do
			for _, tela in ipairs(raiz:GetChildren()) do
				if tela:IsA("ScreenGui") and not ehJanela(tela) then
					local perto = tela:GetChildren()
					for _, filho in ipairs(tela:GetChildren()) do
						for _, neto in ipairs(filho:GetChildren()) do
							table.insert(perto, neto)
						end
					end
					for _, item in ipairs(perto) do
						if ehLogo(item) and not recusadas[item] then
							return item
						end
					end
				end
			end
		end
		return nil
	end

	local function procurar()
		local raizes, core = areas()

		local melhores, vistos = {}, 0
		for _, raiz in ipairs(raizes) do
			for _, item in ipairs(raiz:GetDescendants()) do
				local inteiro, pontos = avaliar(item, raiz, raiz ~= core)
				if inteiro and pontos > (melhores[inteiro] or -math.huge) then
					melhores[inteiro] = pontos
				end
				vistos = vistos + 1
				if vistos % 150 == 0 then
					task.wait() -- aos poucos, para não travar
				end
			end
		end

		local lista = {}
		for item, pontos in pairs(melhores) do
			if pontos >= 10 then
				table.insert(lista, { item = item, pontos = pontos })
			end
		end
		table.sort(lista, function(a, b)
			return a.pontos > b.pontos
		end)
		opcoes = lista
	end

	local function proximaOpcao(minimo)
		for _, opcao in ipairs(opcoes) do
			if opcao.pontos >= minimo and not recusadas[opcao.item] and opcao.item:IsDescendantOf(game) then
				return opcao.item
			end
		end
		return nil
	end

	local proximoLogo, apressar = 0, 0
	local pediuOutra, procurouDeNovo = false, false -- você disse que escondeu a errada: aceita qualquer parecida
	local conhecido = false -- já achou pela imagem: daí em diante não precisa adivinhar
	function bolinhaDelta.atualizar()
		if not cfg.esconderDelta then
			if alvo then
				bolinhaDelta.restaurar()
			end
			tentativas, proximaBusca, proximoLogo, pediuOutra = 0, 0, 0, false
			bolinhaDelta.status.Text = "Ícone: aparecendo"
			return
		end
		if alvo and not alvo:IsDescendantOf(game) then
			bolinhaDelta.restaurar() -- o Delta recriou o ícone
			tentativas, proximaBusca, proximoLogo = 0, 0, 0
		elseif alvo and sumiu ~= cfg.deltaSumir then
			local mesmo = alvo -- trocou o jeito: devolve e esconde do outro
			bolinhaDelta.restaurar()
			alvo = mesmo
		end
		if not alvo and os.clock() >= proximoLogo then
			proximoLogo = os.clock() + (os.clock() < apressar and 0.2 or 1.5)
			alvo = acharLogo()
			conhecido = conhecido or alvo ~= nil
		end
		alvo = alvo or proximaOpcao(pediuOutra and 10 or conhecido and 200 or PONTOS_MINIMOS)
		if alvo then
			esconder()
			bolinhaDelta.status.Text = sumiu and "Ícone: sumiu. Para abrir o Delta, desligue aqui ou feche o HUD no X."
				or "Ícone: invisível. Toque no lugar dele para abrir o Delta."
			return
		end

		bolinhaDelta.status.Text = tentativas < 3 and "Ícone: procurando..." or "Ícone: não achei nesta tela"
		if not procurando and os.clock() >= proximaBusca then
			procurando = true
			task.spawn(function()
				local certo, erro = pcall(procurar)
				if not certo then
					warn("Círculo HUD: busca do ícone: " .. tostring(erro))
				end
				procurando = false
				tentativas = tentativas + 1
				-- a busca completa para depois de 5 vezes; a da imagem continua, porque o ícone pode aparecer depois
				proximaBusca = tentativas < 5 and os.clock() + 3 or math.huge
			end)
		end
	end

	function bolinhaDelta.tentarOutra()
		if not cfg.esconderDelta then
			return
		end
		if alvo then
			recusadas[alvo] = true
			bolinhaDelta.restaurar()
		end
		pediuOutra = true
		alvo = proximaOpcao(10)
		if not alvo then
			if procurouDeNovo then
				recusadas = {} -- acabaram mesmo: começa de novo
			end
			procurouDeNovo = not procurouDeNovo -- antes, olha se apareceu alguma que não estava na lista
			tentativas, proximaBusca = 0, 0
		end
		bolinhaDelta.atualizar()
	end

	-- Logo ao abrir, e assim que o Delta criar uma tela nova: não espera a próxima volta
	pcall(bolinhaDelta.atualizar)
	pcall(function() -- são telas fora do jogo: se o executor não deixar, fica só a busca normal
		for _, raiz in ipairs((areas())) do
			table.insert(conexoes, raiz.ChildAdded:Connect(function()
				if cfg.esconderDelta and not alvo then
					proximoLogo, apressar = 0, os.clock() + 3 -- a tela pode chegar antes do desenho
					task.defer(function()
						pcall(bolinhaDelta.atualizar)
					end)
				end
			end))
		end
	end)
end

---------------------------------------------------------------- ANTI FLING

-- Fling: outro player gira muito rápido, encosta em você e a física te arremessa.
-- Duas defesas, que só mudam o que acontece no seu aparelho:
-- 1) o corpo dos players perto de você fica sem colisão, então não tem no que bater;
-- 2) se mesmo assim a sua velocidade disparar de um quadro para o outro, você volta para onde estava.
do
	local ALCANCE = 150 -- studs
	local DISPARO = 300 -- studs/s ganhos em um quadro; andar, pular e cair ficam muito abaixo
	local GIRO = 100 -- radianos/s
	local corpos = {} -- [player] = { modelo, partes, em, mudou = { [parte] = true } }
	local bom = nil -- último instante normal: { raiz, cframe, velocidade }
	local disparoDesde, ultimoEm = nil, 0

	local function devolver(player)
		for parte in pairs(corpos[player].mudou) do
			if parte.Parent then
				parte.CanCollide = true
			end
		end
		corpos[player] = nil
	end

	function antiFling.desligar()
		for player in pairs(corpos) do
			devolver(player)
		end
		bom, disparoDesde = nil, nil
	end

	local function minhaRaiz()
		local corpo = jogador.Character
		return corpo and corpo:FindFirstChild("HumanoidRootPart"), corpo and corpo:FindFirstChildOfClass("Humanoid")
	end

	-- Logo antes da física, a cada quadro, porque o Roblox liga a colisão do corpo de novo
	function antiFling.antes()
		if not cfg.antiFling then
			if next(corpos) or bom then
				antiFling.desligar()
			end
			return
		end
		local raiz = minhaRaiz()
		local perto = {}
		for _, outro in ipairs(raiz and Players:GetPlayers() or {}) do
			local modelo = outro ~= jogador and outro.Character
			local raizDele = modelo and (modelo:FindFirstChild("HumanoidRootPart") or modelo.PrimaryPart)
			if raizDele and (raizDele.Position - raiz.Position).Magnitude <= ALCANCE then
				perto[outro] = true
				local corpo = corpos[outro]
				if corpo and corpo.modelo ~= modelo then
					devolver(outro)
					corpo = nil
				end
				if not corpo then
					corpo = { modelo = modelo, partes = {}, em = 0, mudou = {} }
					corpos[outro] = corpo
				end
				if os.clock() >= corpo.em then -- procura de novo, por causa de ferramentas e acessórios
					corpo.em = os.clock() + 0.5
					corpo.partes = {}
					for _, item in ipairs(modelo:GetDescendants()) do
						if item:IsA("BasePart") then
							table.insert(corpo.partes, item)
						end
					end
				end
				for _, parte in ipairs(corpo.partes) do
					if parte.CanCollide then
						parte.CanCollide = false
						corpo.mudou[parte] = true
					end
				end
			end
		end
		for player in pairs(corpos) do
			if not perto[player] then
				devolver(player)
			end
		end
	end

	-- Logo depois da física: confere se você foi arremessado
	table.insert(conexoes, RunService.PostSimulation:Connect(function()
		if not cfg.antiFling then
			return
		end
		local raiz, humanoide = minhaRaiz()
		if not raiz or not humanoide or humanoide.Health <= 0 or humanoide.Sit or raiz.Anchored then
			bom, disparoDesde = nil, nil -- em veículo, a velocidade pode mudar muito
			return
		end
		local velocidade = raiz.AssemblyLinearVelocity
		-- só conta velocidade ganha: bater no chão depois de uma queda é perder
		local disparou = bom and bom.raiz == raiz and (velocidade.Magnitude - bom.velocidade.Magnitude > DISPARO
			or raiz.AssemblyAngularVelocity.Magnitude > GIRO)
		if disparou then
			disparoDesde = disparoDesde or os.clock()
			if os.clock() - disparoDesde < 1 then
				raiz.CFrame = bom.cframe
				raiz.AssemblyLinearVelocity = bom.velocidade
				raiz.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				if os.clock() - ultimoEm > 1 then
					antiFling.barrados = antiFling.barrados + 1
				end
				ultimoEm = os.clock()
				return
			end
			-- 1 segundo sem parar: é o próprio jogo te movendo, então deixa
		else
			disparoDesde = nil
		end
		bom = { raiz = raiz, cframe = raiz.CFrame, velocidade = velocidade }
	end))
end

---------------------------------------------------------------- FULL BRIGHT

-- Clareia o jogo só na sua tela: luz ambiente alta, sem sombra, sem neblina e sem filtro escuro.
-- O horário do jogo não muda, porque alguns jogos somam em cima dele e ficariam com a hora errada.
do
	local Lighting = game:GetService("Lighting")
	local guardados = {} -- [objeto] = { [propriedade] = { antes, pedido, posto } }
	local efeitos, efeitosEm = {}, 0
	local forca, cor = nil, nil
	local BRANCO = Color3.new(1, 1, 1)

	-- Põe o valor e lembra o do jogo. Se o jogo mudar no meio (dia e noite, trocar de sala), o valor
	-- novo dele passa a ser o que volta ao desligar. "basta" diz quando o valor do jogo já é claro.
	local function forcar(objeto, nome, valor, basta)
		local doObjeto = guardados[objeto] or {}
		guardados[objeto] = doObjeto
		local item, agora = doObjeto[nome], objeto[nome]
		if not item or agora ~= item.posto then
			if basta and basta(agora) then
				doObjeto[nome] = nil
				return
			end
			item = { antes = agora }
			doObjeto[nome] = item
		elseif item.pedido == valor then
			return
		end
		item.pedido = valor
		objeto[nome] = valor
		item.posto = objeto[nome] -- o Roblox arredonda; compara com o que ficou de verdade
	end

	local function desligar()
		for objeto, doObjeto in pairs(guardados) do
			for nome, item in pairs(doObjeto) do
				if objeto[nome] == item.posto then
					objeto[nome] = item.antes
				end
			end
		end
		guardados, efeitos, efeitosEm = {}, {}, 0
	end

	local function brilhoClaro(valor)
		return valor >= 0
	end

	local function tintaClara(valor)
		return (valor.R + valor.G + valor.B) / 3 >= 0.6
	end

	-- Antes de desenhar cada quadro, para não piscar quando o jogo mexe na luz
	table.insert(conexoes, RunService.RenderStepped:Connect(function()
		if not cfg.fullBright then
			if next(guardados) then
				desligar()
			end
			return
		end
		if forca ~= cfg.fullBrightForca then
			forca = cfg.fullBrightForca
			cor = Color3.new(forca / 100, forca / 100, forca / 100)
		end
		forcar(Lighting, "Ambient", cor)
		forcar(Lighting, "OutdoorAmbient", cor)
		forcar(Lighting, "Brightness", 1)
		forcar(Lighting, "ExposureCompensation", 0)
		forcar(Lighting, "GlobalShadows", false)
		forcar(Lighting, "FogEnd", 100000)

		if os.clock() >= efeitosEm then
			efeitosEm, efeitos = os.clock() + 1, {}
			for objeto in pairs(guardados) do
				if objeto ~= Lighting and not objeto.Parent then
					guardados[objeto] = nil
				end
			end
			for _, lugar in ipairs({ Lighting, workspace.CurrentCamera }) do
				for _, item in ipairs(lugar:GetChildren()) do
					if item:IsA("Atmosphere") or item:IsA("ColorCorrectionEffect") then
						table.insert(efeitos, item)
					end
				end
			end
		end
		for _, efeito in ipairs(efeitos) do
			if efeito:IsA("Atmosphere") then
				forcar(efeito, "Density", 0)
				forcar(efeito, "Haze", 0)
			else
				forcar(efeito, "Brightness", 0, brilhoClaro)
				forcar(efeito, "TintColor", BRANCO, tintaClara)
			end
		end
	end))
	table.insert(conexoes, { Disconnect = desligar }) -- ao fechar ou atualizar, devolve a luz do jogo
end

---------------------------------------------------------------- ALIADOS E INIMIGOS

-- De que lado está cada player. Cada jogo guarda isso em um lugar, então o script lê várias pistas e só
-- usa a que separa os players em lados de verdade: um time só, ou um valor diferente para cada um, não
-- serve. Sem pista nenhuma, todo mundo é inimigo. Suas correções mudam a nota da pista, sem apagar ela.
do
	lados.COR_ALIADO, lados.COR_INIMIGO = Color3.fromRGB(70, 220, 110), Color3.fromRGB(255, 70, 70)
	local Teams = game:GetService("Teams")
	-- Nomes só com letras minúsculas, na ordem de confiança. Depois destes, vale outro que fale de time.
	local CONHECIDAS = { "teamid", "teamname", "currentteam", "myteam", "team", "side", "faction", "equipe", "lado", "teamcolor" }
	local FALA_DE_TIME = { "team", "faction", "equipe" }
	local OUTRA_COISA = { "kill", "score", "damage", "win", "loss", "point", "count", "chang", "last", "size", "chat", "spawn",
		"lock", "cooldown", "swap", "vote", "level", "xp", "money", "cash", "bonus", "death", "request", "mate" }
	-- Só provam que é aliado: um time pode ter vários grupos
	local DE_GRUPO = { "squadid", "squad", "partyid", "party", "esquadrao" }
	local VAZIO = { [""] = true, ["nil"] = true, none = true, neutral = true, ffa = true, ["false"] = true, ["-1"] = true }
	-- Times que não são um lado: espera, ou todo mundo junto numa partida de cada um por si
	local ESPERA = { "lobby", "spectat", "spectad", "espectad", "waiting", "esperando", "intermission", "choos", "menu" }
	local JUNTOS = { playing = true, players = true, player = true, ingame = true, alive = true, game = true,
		fighters = true, fighting = true, freeforall = true, ffa = true, jogando = true, jogadores = true, vivos = true,
		dead = true, mortos = true, eliminated = true, eliminados = true, characters = true }
	local MARCAS = { "teammate", "friendlytag", "friendlyicon", "friendlymarker", "allytag", "allyicon", "allymarker", "aliado" }

	local ordem = { Team = 1, placar = 20, marca = 30, pasta = 90, roupa = 91 } -- menor = mais confiança; as outras ficam em 50
	for i, nome in ipairs(CONHECIDAS) do
		ordem[nome] = 1 + i
	end
	local grupo = {}
	for _, nome in ipairs(DE_GRUPO) do
		grupo[nome] = true
	end

	local jogo = tostring(game.GameId)
	local notas = {} -- [pista] = número
	for pista, nota in pairs(type(cfg.ladosNotas[jogo]) == "table" and cfg.ladosNotas[jogo] or {}) do
		notas[pista] = tonumber(nota)
	end
	local marcados = {} -- [player] = { lado, efeito, assinatura }: corrigido por você nesta sessão
	local atacou = {} -- [player] = assinatura de quando ele te causou dano
	local dados, rotulos = {}, {} -- [player] = { [pista] = valor }; [pista .. valor] = nome para mostrar
	local pistas, usada, atualizarEm = {}, nil, 0 -- pistas que servem agora, da melhor para a pior
	local comMarca = {} -- [player] = { corpo, em, tem }
	local numeros, proximo = {}, 0 -- objetos com o mesmo nome não são o mesmo time

	local function contem(nome, lista)
		for _, palavra in ipairs(lista) do
			if nome:find(palavra, 1, true) then
				return true
			end
		end
		return false
	end

	local servem = {} -- [nome original] = pista, ou false
	local function pistaDe(original, valor)
		local nome = servem[original]
		if nome == nil then
			nome = soLetras(original)
			if not (ordem[nome] or grupo[nome] or nome == "time" or (contem(nome, FALA_DE_TIME) and not contem(nome, OUTRA_COISA)))
				or nome == "marca" or nome == "pasta" or nome == "roupa" or nome == "placar" then
				nome = false
			end
			servem[original] = nome
		end
		if nome == "time" and (type(valor) ~= "string" or tonumber(valor)) then
			return false -- em português é time; em inglês, tempo
		end
		return nome
	end

	-- "Playing", "Lobby" e parecidos não dizem de que lado o player está
	local function ehLado(valor)
		local nome = soLetras(valor)
		return not (VAZIO[valor] or JUNTOS[nome] or contem(nome, ESPERA))
	end

	local function lerValor(valor)
		local tipo = typeof(valor)
		if tipo == "Instance" then
			return valor.Name:lower()
		elseif tipo == "string" or tipo == "number" or tipo == "BrickColor" or tipo == "Color3" then
			return tostring(valor):lower()
		end
		return nil
	end

	local function guardar(campos, nome, valor)
		local pista = pistaDe(nome, valor)
		local lido = pista and campos[pista] == nil and lerValor(valor)
		if lido and #lido <= 60 and ehLado(lido) then
			campos[pista] = lido
		end
	end

	local function lerCampos(item, campos, fundo)
		for nome, valor in pairs(item:GetAttributes()) do
			guardar(campos, nome, valor)
		end
		for _, filho in ipairs(item:GetChildren()) do
			if filho:IsA("ValueBase") then
				guardar(campos, filho.Name, filho.Value)
			elseif fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) then
				lerCampos(filho, campos, fundo - 1)
			end
		end
	end

	local function numeroDe(objeto)
		if not numeros[objeto] then
			if proximo % 200 == 199 then
				numeros = {} -- jogo que cria times ou pastas o tempo todo
			end
			proximo = proximo + 1
			numeros[objeto] = proximo
		end
		return "#" .. numeros[objeto]
	end

	-- O jogo pôs no corpo dele uma etiqueta de companheiro?
	local function temMarca(player)
		local corpo = player.Character
		local guardado = comMarca[player]
		if guardado and guardado.corpo == corpo and os.clock() < guardado.em then
			return guardado.tem
		end
		guardado = { corpo = corpo, em = os.clock() + 1, tem = false }
		comMarca[player] = guardado
		for _, item in ipairs(corpo and corpo:GetDescendants() or {}) do
			if contem(soLetras(item.Name), MARCAS)
				and not ((item:IsA("BillboardGui") or item:IsA("Highlight")) and not item.Enabled)
				and not (item:IsA("GuiObject") and not item.Visible) then
				guardado.tem = true
				break
			end
		end
		return guardado.tem
	end

	local function lerPlayer(player, todosNeutros)
		local campos, corpo = {}, player.Character
		lerCampos(player, campos, 2)
		if corpo then
			lerCampos(corpo, campos, 1)
			local pasta = corpo.Parent
			if pasta and pasta ~= workspace and ehLado(pasta.Name:lower()) then
				campos.pasta = numeroDe(pasta)
				rotulos["pasta" .. campos.pasta] = pasta.Name
			end
			local camisa, calca = corpo:FindFirstChildOfClass("Shirt"), corpo:FindFirstChildOfClass("Pants")
			if camisa or calca then
				campos.roupa = (camisa and camisa.ShirtTemplate or "") .. "|" .. (calca and calca.PantsTemplate or "")
			end
		end
		local time = player.Team
		if time and time:IsA("Team") and (todosNeutros or not player.Neutral) and ehLado(time.Name:lower()) then
			campos.Team = numeroDe(time)
			rotulos["Team" .. campos.Team] = time.Name
		end
		campos.placar = alvos.corNoPlacar and alvos.corNoPlacar[player] or nil
		if player == jogador then
			campos.marca = "sim"
		elseif corpo then
			campos.marca = temMarca(player) and "sim" or "nao"
		end
		return campos
	end

	-- A pista separa os players em lados de verdade?
	local function serve(pista, timesReais)
		local meu = dados[jogador] and dados[jogador][pista]
		if not meu then
			return false
		end
		local total, com, distintos, quantos = 0, 0, 0, {}
		for _, campos in pairs(dados) do
			total = total + 1
			local valor = campos[pista]
			if valor then
				com = com + 1
				distintos = distintos + (quantos[valor] and 0 or 1)
				quantos[valor] = (quantos[valor] or 0) + 1
			end
		end
		if pista == "Team" then
			-- só o seu time tem gente, mas o jogo tem outro: os de fora são inimigos
			return com >= 2 and (distintos >= 2 or timesReais >= 2)
		elseif pista == "marca" then
			return quantos.sim >= 2 and quantos.nao ~= nil -- em todos, ou em ninguém, não diz nada
		elseif com < 2 or com < total / 2 or distintos < 2 then
			return false
		elseif pista == "pasta" or pista == "roupa" then
			-- pistas fracas: precisa de dois lados com gente
			local cheios = 0
			for _, n in pairs(quantos) do
				cheios = cheios + (n >= 2 and 1 or 0)
			end
			return cheios >= 2 and distintos <= 4 and com >= total * 0.8 and quantos[meu] >= 2
		end
		return com == 2 or distintos <= math.ceil(com * 0.7) -- um valor para cada player é número dele, não time
	end

	-- Tudo que diz o lado entre você e ele. Se mudar, as correções e os ataques de antes não valem mais.
	local function assinatura(player)
		local partes = {}
		for _, campos in ipairs({ dados[jogador] or {}, dados[player] or {} }) do
			table.insert(partes, campos.Team or "")
			for _, nome in ipairs(CONHECIDAS) do
				table.insert(partes, campos[nome] or "")
			end
		end
		return table.concat(partes, "/")
	end

	local function igual(player, pista)
		local meu, dele = dados[jogador] and dados[jogador][pista], dados[player] and dados[player][pista]
		return meu ~= nil and meu == dele
	end

	local function escolher()
		local melhor = nil
		for _, pista in ipairs(pistas) do
			-- pista fraca só ganha de uma boa com a sua ajuda
			local nota = (notas[pista.nome] or 0) - (pista.ordem >= 90 and 1.5 or pista.ordem >= 50 and 1 or 0)
			for player in pairs(atacou) do
				if igual(player, pista.nome) then
					nota = nota - 1 -- quem te atacou não é do seu time
					break
				end
			end
			pista.nota = nota
			if nota > -2 and (not melhor or nota > melhor.nota or (nota == melhor.nota and pista.ordem < melhor.ordem)) then
				melhor = pista
			end
		end
		usada = melhor and melhor.nome or nil
	end

	---------- Você disse a sua cor: procura vermelho ou azul no player e no corpo
	local CORES = { red = "vermelho", redteam = "vermelho", teamred = "vermelho", vermelho = "vermelho", timevermelho = "vermelho",
		blue = "azul", blueteam = "azul", teamblue = "azul", azul = "azul", timeazul = "azul" }

	local function corDoValor(nome, valor)
		local tipo = typeof(valor)
		if tipo == "string" then
			return CORES[soLetras(valor)]
		elseif tipo == "Instance" then
			return CORES[soLetras(valor.Name)]
		elseif tipo == "BrickColor" or tipo == "Color3" then
			local campo = soLetras(nome)
			if campo:find("team", 1, true) or campo:find("side", 1, true) or campo:find("time", 1, true) then
				return alvos.corDe(tipo == "BrickColor" and valor.Color or valor)
			end
		end
		return nil
	end

	local function corEscrita(item, fundo)
		for nome, valor in pairs(item:GetAttributes()) do
			local cor = corDoValor(nome, valor)
			if cor then
				return cor
			end
		end
		for _, filho in ipairs(item:GetChildren()) do
			local cor = filho:IsA("ValueBase") and corDoValor(filho.Name, filho.Value)
				or fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) and corEscrita(filho, fundo - 1)
			if cor then
				return cor
			end
		end
		return nil
	end

	local lidas = setmetatable({}, { __mode = "k" }) -- [player ou modelo] = { em, cor }
	local function corDoPlayer(player)
		local lida = lidas[player]
		if not lida or os.clock() > lida.em then
			local time = player.Team
			local cor = time and (CORES[soLetras(time.Name)] or alvos.corDe(time.TeamColor.Color)) or corEscrita(player, 2)
			lida = { em = os.clock() + 1, cor = cor or alvos.corNoPlacar and alvos.corNoPlacar[player] or nil }
			lidas[player] = lida
		end
		return lida.cor
	end

	local coresEscritas = {} -- [cor] = quando viu alguém com ela
	local function corDoCorpo(modelo)
		local lida = lidas[modelo]
		if not lida or os.clock() > lida.em then
			local cor, acima = corEscrita(modelo, 1), modelo.Parent
			while not cor and acima and acima ~= workspace and acima ~= game do
				cor, acima = CORES[soLetras(acima.Name)], acima.Parent -- pasta "Red", "BlueTeam"
			end
			local contorno = not cor and modelo:FindFirstChildWhichIsA("Highlight", true)
			if contorno and contorno.Enabled and not contorno:IsDescendantOf(pastaEsp) then
				cor = alvos.corDe(contorno.OutlineColor) or alvos.corDe(contorno.FillColor)
			end
			lida = { em = os.clock() + 1, cor = cor }
			lidas[modelo] = lida
		end
		return lida.cor
	end

	---------- Corpo que o jogo usa no lugar do normal: o lado pode estar escrito nele
	local doisLados, meuValor, camposDoCorpo = nil, nil, {} -- pista que separa os corpos, o seu valor nela e o de cada um
	local marcadosCorpo = setmetatable({}, { __mode = "k" }) -- [modelo] = lado: corrigido por você

	local function lerCorpos()
		doisLados, meuValor, camposDoCorpo = nil, nil, {}
		local quantos = 0
		for _, lote in ipairs({ alvos.trocados, alvos.semDono }) do
			for _, item in pairs(lote) do
				if os.clock() - item.em < 2 and item.personagem.Parent then
					local campos = {}
					lerCampos(item.personagem, campos, 1)
					camposDoCorpo[item.personagem], quantos = campos, quantos + 1
				end
			end
		end
		if quantos < 2 then
			return
		end
		local meu = {}
		if alvos.meuCorpo and alvos.meuCorpo.Parent then
			lerCampos(alvos.meuCorpo, meu, 1)
		end
		for _, nome in ipairs(CONHECIDAS) do
			local valor = meu[nome] or dados[jogador] and dados[jogador][nome]
			local com, outro = 0, false
			for _, campos in pairs(camposDoCorpo) do
				com = com + (campos[nome] and 1 or 0)
				outro = outro or campos[nome] ~= nil and campos[nome] ~= valor
			end
			if valor and outro and com >= 2 and com >= quantos * 0.6 then
				doisLados, meuValor = nome, valor
				return
			end
		end
	end

	local function atualizar()
		if os.clock() < atualizarEm then
			return
		end
		atualizarEm = os.clock() + 1
		local todos, todosNeutros = Players:GetPlayers(), true
		for _, player in ipairs(todos) do
			todosNeutros = todosNeutros and player.Neutral
		end
		local nomes = {}
		dados = {}
		for _, player in ipairs(todos) do
			dados[player] = lerPlayer(player, todosNeutros)
			for nome in pairs(dados[player]) do
				nomes[nome] = true
			end
		end
		local timesReais = 0
		for _, time in ipairs(Teams:GetChildren()) do
			if time:IsA("Team") and ehLado(time.Name:lower()) then
				timesReais = timesReais + 1
			end
		end
		pistas = {}
		for nome in pairs(nomes) do
			if not grupo[nome] and serve(nome, timesReais) then
				table.insert(pistas, { nome = nome, ordem = ordem[nome] or 50 })
			end
		end
		table.sort(pistas, function(a, b)
			return a.ordem < b.ordem or (a.ordem == b.ordem and a.nome < b.nome)
		end)

		-- Muitos jogos deixam no Humanoid quem causou o último dano
		local humanoide = jogador.Character and jogador.Character:FindFirstChildOfClass("Humanoid")
		local autor = humanoide and humanoide:FindFirstChild("creator")
		autor = autor and autor:IsA("ObjectValue") and autor.Value
		if autor and autor ~= jogador and dados[autor] then
			atacou[autor] = assinatura(autor)
		end
		for player, antes in pairs(atacou) do
			if not dados[player] or assinatura(player) ~= antes then
				atacou[player] = nil -- trocou de time
			end
		end
		lerCorpos()
		for player, marca in pairs(marcados) do
			if not dados[player] or assinatura(player) ~= marca.assinatura then
				marcados[player] = nil
			end
		end
		escolher()
	end

	-- Devolve o lado e uma explicação curta
	local function ladoDe(player)
		atualizar()
		if marcados[player] then
			return marcados[player].lado, "você marcou"
		elseif lados.temRegra() and player.Character and lados.pelasProvas(player.Character) ~= nil then
			return lados.pelasProvas(player.Character) and "aliado" or "inimigo", "aprendi jogando"
		elseif lados.corFixa() and corDoPlayer(player) then
			local cor = corDoPlayer(player)
			return cor == lados.corFixa() and "aliado" or "inimigo", "time " .. cor
		elseif cfg.ladosModo == 2 then
			return "inimigo", "todo mundo"
		elseif cfg.ladosModo == 3 then
			local mesmo = player.Team ~= nil and player.Team == jogador.Team
			return mesmo and "aliado" or "inimigo", mesmo and "mesmo time" or "outro time"
		elseif usada then
			local mesmo = igual(player, usada)
			local valor = dados[player] and dados[player][usada]
			local nome = valor and (rotulos[usada .. valor] or valor)
			if usada == "marca" then
				return mesmo and "aliado" or "inimigo", mesmo and "com etiqueta" or "sem etiqueta"
			elseif usada == "roupa" then
				return mesmo and "aliado" or "inimigo", mesmo and "mesmo uniforme" or "outro uniforme"
			end
			return mesmo and "aliado" or "inimigo", nome and "time " .. nome or "sem time"
		end
		for _, nome in ipairs(DE_GRUPO) do
			if igual(player, nome) then
				local outroGrupo = false
				for _, campos in pairs(dados) do
					outroGrupo = outroGrupo or (campos[nome] ~= nil and campos[nome] ~= dados[jogador][nome])
				end
				if outroGrupo then
					return "aliado", "mesmo grupo"
				end
			end
		end
		return "inimigo", "jogo sem times"
	end

	function lados.aliado(player)
		return (ladoDe(player)) == "aliado"
	end

	function alvos.inimigo(player)
		return not lados.aliado(player)
	end

	-- Jogo que esconde os times: vale o que o script aprendeu sozinho
	function lados.temRegra()
		return alvos.lendoNomes == true and cfg.ladosModo == 1
	end

	-- Neste jogo só o aliado tem o nome em cima?
	function lados.porNome()
		return cfg.ladosModo == 1 and (notas.nome or 0) > -2 and cfg.ladosPorNome[jogo] == true
	end

	function lados.aprendeuNome()
		if (notas.nome or 0) > -2 and not cfg.ladosPorNome[jogo] then
			cfg.ladosPorNome[jogo] = true
			salvarEm = os.clock() + 1
		end
	end

	---------- Braçadeira: peça do corpo que o próprio jogo pinta com a cor do time ("TeamArmband")
	local pelaFaixa
	do
		local faixas = setmetatable({}, { __mode = "k" }) -- [modelo] = { em, cor, textura }
		local function faixaDe(modelo)
			local lida = faixas[modelo]
			if not lida or os.clock() > lida.em then
				lida = { em = os.clock() + 2 }
				faixas[modelo] = lida
				for _, item in ipairs(modelo:GetChildren()) do
					local nome = soLetras(item.Name)
					if nome:find("armband", 1, true) or nome:find("teamband", 1, true) or nome:find("teampatch", 1, true)
						or nome:find("teammarker", 1, true) or nome:find("teamindicator", 1, true) then
						local peca = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
						if peca then
							pcall(function() -- propriedade que o executor não lê não pode parar a lista de corpos
								local malha = peca:FindFirstChildOfClass("SpecialMesh")
								local tinta = malha and malha.VertexColor
								lida.cor = tinta and (tinta - Vector3.new(1, 1, 1)).Magnitude > 0.05 and Color3.new(tinta.X, tinta.Y, tinta.Z) or peca.Color
								lida.textura = malha and malha.TextureId or peca:IsA("MeshPart") and peca.TextureID or ""
								local pele = peca:FindFirstChildOfClass("SurfaceAppearance")
								lida.textura = lida.textura .. (pele and pele.ColorMap or "")
							end)
							break
						end
					end
				end
			end
			return lida.cor and lida or nil
		end

		local function mesmaFaixa(a, b)
			return a.textura == b.textura and math.abs(a.cor.R - b.cor.R) + math.abs(a.cor.G - b.cor.G) + math.abs(a.cor.B - b.cor.B) < 0.25
		end

		-- true = mesma braçadeira que a sua, false = outra, nil = não dá para saber
		local faixaServe, faixaEm = true, 0
		function pelaFaixa(modelo)
			local corpo = jogador.Character and faixaDe(jogador.Character) and jogador.Character or alvos.meuCorpo
			local minha = corpo and corpo.Parent and faixaDe(corpo)
			local dele = minha and faixaDe(modelo)
			if not dele then
				return nil
			end
			if os.clock() > faixaEm then
				-- a sua em bem mais da metade dos players: o jogo dá a mesma para todo mundo
				faixaEm = os.clock() + 1
				local iguais = 1
				for _, lote in ipairs({ alvos.trocados, alvos.semDono }) do
					for _, item in pairs(lote) do
						local faixa = os.clock() - item.em < 1 and item.personagem.Parent and faixaDe(item.personagem)
						iguais = iguais + (faixa and mesmaFaixa(faixa, minha) and 1 or 0)
					end
				end
				faixaServe = iguais <= math.ceil(#Players:GetPlayers() / 2) + (#Players:GetPlayers() >= 8 and 1 or 0)
			end
			if not faixaServe then
				return nil
			end
			return mesmaFaixa(dele, minha)
		end

		function lados.verFaixa(modelo)
			local faixa = faixaDe(modelo)
			return faixa and string.format("%d,%d,%d %s", faixa.cor.R * 255, faixa.cor.G * 255, faixa.cor.B * 255, faixa.textura) or "não tem"
		end
	end

	-- O lado de um corpo que não é o normal. Devolve: é aliado, dá para saber, por onde soube
	function lados.doCorpo(item, player)
		atualizar()
		local marca = player and marcados[player] and marcados[player].lado or marcadosCorpo[item.personagem]
		local fixa = lados.corFixa()
		local pela = nil
		local faixa = nil
		if not marca and cfg.ladosModo == 1 then
			faixa = pelaFaixa(item.personagem)
		end
		if not marca and faixa == nil and lados.temRegra() then
			pela = lados.pelasProvas(item.personagem)
		end
		if marca then
			return marca == "aliado", true, "marca"
		elseif faixa ~= nil then
			return faixa, true, "faixa"
		elseif pela ~= nil then
			return pela, true, "provas"
		elseif fixa then
			local cor = player and corDoPlayer(player) or corDoCorpo(item.personagem)
			coresEscritas[cor or "nada"] = os.clock()
			if cor and os.clock() - math.min(coresEscritas.azul or -99, coresEscritas.vermelho or -99) < 20 then
				return cor == fixa, true, "escrita"
			elseif item.cor and os.clock() - (alvos.duasCoresEm or -99) < 30 then
				return item.cor == fixa, true, "cor"
			elseif (alvos.quantosComNome or 0) >= 8 and not alvos.temSemNome then
				return false, false, nil -- todo mundo tem nome: isso não diz o lado
			end
			return item.placa == true and (notas.nome or 0) > -2, true, "nome"
		elseif cfg.ladosModo == 2 then
			return false, true, "todos"
		elseif player and lados.sabe() then
			return lados.aliado(player), true, "player"
		elseif cfg.ladosModo == 3 then
			return false, false, nil
		end
		local valor = doisLados and camposDoCorpo[item.personagem] and camposDoCorpo[item.personagem][doisLados]
		if valor then
			return valor == meuValor, true, "corpo"
		elseif os.clock() - (alvos.duasCoresEm or -99) < 30 then
			local minha = lados.minhaCor or alvos.corNoPlacar and alvos.corNoPlacar[jogador]
			return minha ~= nil and item.cor == minha, minha ~= nil and item.cor ~= nil, "cor"
		elseif lados.porNome() or (notas.nome or 0) > -2 and alvos.soUnsTemNome() then
			return item.placa == true, true, "nome"
		end
		return false, false, nil
	end

	-- Dá para separar aliado de inimigo agora?
	function lados.sabe()
		atualizar()
		return cfg.ladosModo ~= 2 and (usada ~= nil or cfg.ladosModo == 3 or next(marcados) ~= nil)
	end

	local PELO = { marca = "você marcou", faixa = "braçadeira do time", escrita = "cor do time", provas = "aprendi jogando", todos = "todo mundo", corpo = "time escrito no corpo" }
	local function textoDoCorpo(alvo)
		local aliado, sabe, pelo = lados.doCorpo(alvo.dados, alvo.player)
		local explicacao = pelo == "cor" and (alvo.dados.cor and "nome " .. alvo.dados.cor or "sem nome em cima") .. (sabe and "" or ", não sei a sua cor")
			or pelo == "nome" and (aliado and "tem nome em cima" or "sem nome em cima")
			or pelo == "player" and select(2, ladoDe(alvo.player)) or PELO[pelo] or "não achei times"
		return alvo.nome .. ": " .. (aliado and "aliado" or "inimigo") .. " (" .. explicacao .. ")"
	end

	function lados.texto()
		if lados.ultimoCorpo and lados.ultimoCorpo.raiz.Parent then
			return textoDoCorpo(lados.ultimoCorpo)
		end
		local player = lados.ultimo
		if not player or not player.Parent then
			return "Ponha um player no círculo"
		end
		local lado, explicacao = ladoDe(player)
		return player.DisplayName .. ": " .. lado .. " (" .. explicacao .. ")"
	end

	local COMO = { Team = "time do Roblox", placar = "cor no placar", marca = "etiqueta que o jogo põe no aliado", pasta = "pasta do corpo", roupa = "uniforme" }
	function lados.resumir()
		atualizar()
		local aliados, inimigos = 0, 0
		local camera = workspace.CurrentCamera
		local gentes = camera and alvos.gentes(camera) or {}
		local codigo = ""
		if alvos.lendoNomes then
			-- números para o print: nomes vistos, corpos vistos, quantos já tiveram nome, e se já viu alguém sem
			codigo = string.format(" [n%d c%d t%d s%s]", alvos.nomesNaTela or 0, alvos.corposNaTela or 0, alvos.quantosComNome or 0, alvos.temSemNome and "1" or "0")
		end
		if (lados.corFixa() or lados.temRegra()) and camera then
			gentes = table.clone(gentes)
			for _, npc in ipairs(npcsVivos(camera)) do
				if not npc.gente and npc.dados then
					table.insert(gentes, npc)
				end
			end
		end
		if #gentes > 0 then
			local usando = nil
			for _, alvo in ipairs(gentes) do
				local aliado, _, pelo = lados.doCorpo(alvo.dados, alvo.player)
				aliados, inimigos = aliados + (aliado and 1 or 0), inimigos + (aliado and 0 or 1)
				usando = pelo ~= "marca" and pelo or usando
			end
			local conta = aliados .. (aliados == 1 and " aliado, " or " aliados, ") .. inimigos .. (inimigos == 1 and " inimigo" or " inimigos")
			return conta .. " à vista. " .. (usando == "nome" and "Usando: nome em cima do aliado." or usando == "corpo" and "Usando: time escrito no corpo."
				or usando == "cor" and "Usando: cor do nome."
				or usando == "player" and "Usando: " .. (COMO[usada] or tostring(usada)) .. "." or usando == "todos" and "Todo mundo é inimigo."
				or usando == "escrita" and "Usando: cor do time." or usando == "provas" and "Usando: o que aprendi jogando." or "Ainda não achei os times. Olhe para um aliado.") .. codigo
		end
		for player in pairs(dados) do
			if player ~= jogador and player.Parent then
				if lados.aliado(player) then
					aliados = aliados + 1
				else
					inimigos = inimigos + 1
				end
			end
		end
		local conta = aliados .. (aliados == 1 and " aliado, " or " aliados, ") .. inimigos .. (inimigos == 1 and " inimigo" or " inimigos")
		if cfg.ladosModo == 2 then
			return "Todo mundo conta como inimigo."
		elseif cfg.ladosModo == 3 then
			return conta .. ". Usando: time do Roblox."
		elseif not usada then
			return conta .. ". Não achei times neste jogo. Se ele tem, copie o diagnóstico abaixo." .. codigo
		end
		return conta .. ". Usando: " .. (COMO[usada] or "\"" .. usada .. "\" do jogo") .. "."
	end

	local function salvar()
		local todos = {}
		for nome, valor in pairs(cfg.ladosNotas) do
			todos[nome] = valor
		end
		local minhas = {}
		for pista, nota in pairs(notas) do
			if nota ~= 0 then
				minhas[pista] = nota
			end
		end
		todos[jogo] = next(minhas) and minhas or nil
		cfg.ladosNotas = todos
		escolher()
		redesenhar()
		aplicar()
	end

	local function somar(efeito, sinal)
		for pista, valor in pairs(efeito) do
			notas[pista] = math.clamp((notas[pista] or 0) + valor * sinal, -3, 3)
		end
	end

	-- Toque no botão: ele está do lado errado. Marca ele, e dá nota a cada pista conforme ela acertou ou
	-- errou. Uma pista só sai com duas correções contra ela, para um toque sem querer não estragar tudo.
	function lados.trocar()
		local corpo = lados.ultimoCorpo
		if corpo and corpo.raiz.Parent and not (corpo.player and dados[corpo.player] and lados.sabe()) then
			local aliado, _, pelo = lados.doCorpo(corpo.dados, corpo.player)
			local modelo = corpo.personagem
			if marcadosCorpo[modelo] then
				marcadosCorpo[modelo] = nil -- tocou de novo: desfaz
				return
			end
			marcadosCorpo[modelo] = aliado and "inimigo" or "aliado"
			if pelo == "cor" and corpo.dados.cor then
				-- disse de que lado é uma cor: agora sabe a sua
				local outra = corpo.dados.cor == "azul" and "vermelho" or "azul"
				lados.minhaCor = aliado and outra or corpo.dados.cor
				marcadosCorpo[modelo] = nil
				return
			end
			if pelo == "nome" then
				notas.nome = math.max(-3, (notas.nome or 0) - 1) -- duas correções e o nome deixa de valer neste jogo
				salvar()
			end
			return
		end
		local player = corpo and corpo.player or lados.ultimo
		if not player or not player.Parent or not dados[player] then
			return
		end
		local novo = lados.aliado(player) and "inimigo" or "aliado"
		local marca = marcados[player]
		if marca then
			somar(marca.efeito, -1) -- tocou de novo: desfaz
			marcados[player] = nil
			escolher()
			if (ladoDe(player)) == novo then
				salvar()
				return
			end
		end
		local efeito = {}
		if cfg.ladosModo == 1 then
			for _, pista in ipairs(pistas) do
				efeito[pista.nome] = (igual(player, pista.nome) and "aliado" or "inimigo") == novo and 1 or -1
			end
		end
		somar(efeito, 1)
		marcados[player] = { lado = novo, efeito = efeito, assinatura = assinatura(player) }
		salvar()
	end

	function lados.corrigiu()
		if next(marcados) or next(marcadosCorpo) or cfg.ladosRegra[jogo] then
			return true
		end
		for _, nota in pairs(notas) do
			if nota ~= 0 then
				return true
			end
		end
		return false
	end

	-- Trocar o modo também limpa as correções deste jogo
	function lados.recomecar()
		marcadosCorpo = setmetatable({}, { __mode = "k" })
		lados.minhaCor = nil
		cfg.ladosPorNome[jogo], cfg.ladosRegra[jogo] = nil, nil
		lados.limparProvas()
		marcados, atacou, notas, atualizarEm = {}, {}, {}, 0
		salvar()
	end

	-- Mostra o que o jogo deixa ver, para descobrir onde ele guarda os times. Sem o nome dos outros players.
	function lados.diagnostico()
		atualizarEm = 0
		atualizar()
		local linhas = { "CÍRCULO HUD v" .. VERSAO .. " - TIMES", "jogo " .. jogo .. ", lugar " .. game.PlaceId
			.. ", modo " .. cfg.ladosModo .. ", usando " .. tostring(usada) }
		local function curto(valor, limite)
			local lido = typeof(valor) == "Instance" and valor.Name or tostring(valor)
			for player in pairs(dados) do
				for _, nome in ipairs({ player.Name, player.DisplayName }) do
					if #nome > 2 then
						lido = lido:gsub(nome:gsub("%p", "%%%0"), "<player>")
					end
				end
			end
			return lido:gsub("%s+", " "):sub(1, limite or 50)
		end
		for _, pista in ipairs(pistas) do
			table.insert(linhas, "serve: " .. pista.nome .. " nota " .. tostring(pista.nota))
		end
		for pista, nota in pairs(notas) do
			table.insert(linhas, "nota: " .. pista .. " " .. nota)
		end
		for _, time in ipairs(Teams:GetChildren()) do
			table.insert(linhas, "Team: " .. time.Name)
		end
		local function campos(item, caminho, fundo, limite)
			local achados = {}
			for nome, valor in pairs(item:GetAttributes()) do
				table.insert(achados, "@" .. caminho .. nome .. "=" .. curto(valor))
			end
			for _, filho in ipairs(item:GetChildren()) do
				if filho:IsA("ValueBase") then
					table.insert(achados, caminho .. filho.Name .. "=" .. curto(filho.Value))
				elseif fundo > 0 and (filho:IsA("Folder") or filho:IsA("Configuration")) then
					for _, dentro in ipairs(campos(filho, caminho .. filho.Name .. ".", fundo - 1, limite)) do
						table.insert(achados, dentro)
					end
				end
			end
			while #achados > limite do
				table.remove(achados)
			end
			return achados
		end
		local numero = 0
		for player in pairs(dados) do
			if player == jogador or numero < 6 then
				numero = numero + (player == jogador and 0 or 1)
				local corpo = player.Character
				table.insert(linhas, "")
				table.insert(linhas, (player == jogador and "EU" or "P" .. numero .. " " .. table.concat({ ladoDe(player) }, ", "))
					.. " | Team " .. (player.Team and player.Team.Name or "-") .. (player.Neutral and " (neutral)" or "")
					.. " | corpo em " .. (corpo and corpo.Parent and curto(corpo.Parent) or "-")
					.. " | roupa " .. tostring(dados[player].roupa):sub(-40))
				table.insert(linhas, "player: " .. table.concat(campos(player, "", 2, 30), "; "))
				if corpo then
					table.insert(linhas, "corpo: " .. table.concat(campos(corpo, "", 1, 30), "; "))
				end
			end
		end
		-- jogo que troca os corpos: o que tem em cada um, e onde estão os textos com nome de player
		local leu, vistosNaTela = pcall(alvos.verCorpos, workspace.CurrentCamera, curto)
		local viu, ensinado = pcall(lados.verProvas)
		table.insert(linhas, "\n== PROVAS ==")
		for _, linha in ipairs(viu and ensinado or { tostring(ensinado) }) do
			table.insert(linhas, curto(linha, 150))
		end
		table.insert(linhas, "\n== JOGO ==")
		for _, linha in ipairs(leu and vistosNaTela or { tostring(vistosNaTela) }) do
			table.insert(linhas, linha)
		end
		local textos, vistos = alvos.verNomes()
		local contagem = 0
		for modelo, info in pairs(vistos) do
			if info.dados and info.raiz and info.raiz.Parent and contagem < 8 then
				contagem = contagem + 1
				if contagem == 1 then
					table.insert(linhas, "\n== CORPOS ==")
				end
				local item = info.dados
				local aliado, sabe, pelo = lados.doCorpo(item, info.peloNome)
				table.insert(linhas, "C" .. contagem .. " " .. (aliado and "aliado" or "inimigo") .. " por " .. tostring(pelo) .. " | votos " .. tostring(info.votos)
					.. " | dono " .. (info.de and "sim" or info.peloNome and "pelo nome" or "não") .. " | " .. curto(modelo) .. " em " .. curto(modelo.Parent or "-")
					.. (modelo:FindFirstChildWhichIsA("Highlight") and " | tem contorno" or "") .. " | " .. table.concat(campos(modelo, "", 1, 20), "; "))
			end
		end
		contagem = 0
		for item in pairs(textos) do
			if contagem < 14 and item.Parent then
				contagem = contagem + 1
				if contagem == 1 then
					table.insert(linhas, "\n== TEXTOS COM NOME ==")
				end
				local cor = item.TextColor3
				table.insert(linhas, curto(item:GetFullName():sub(-90)):sub(1, 90) .. string.format(" | cor %d,%d,%d", cor.R * 255, cor.G * 255, cor.B * 255)
					.. (miraDoJogo.visivel(item) and " | aparece" or " | escondido"))
			end
		end
		local relatorio = table.concat(linhas, "\n"):sub(1, 12000)
		local copiar = setclipboard or toclipboard
		if type(copiar) ~= "function" then
			print(relatorio)
			return "Não deixa copiar. Está no console (F9)."
		end
		copiar(relatorio)
		return "Copiado. Cole no chat do Claude."
	end

	table.insert(conexoes, Players.PlayerRemoving:Connect(function(player)
		marcados[player], atacou[player], comMarca[player], dados[player] = nil, nil, nil, nil
		if lados.ultimo == player then
			lados.ultimo = nil
		end
	end))
end

---------------------------------------------------------------- TIMES SOZINHO

-- Para jogo que esconde os times: junta provas enquanto você joga e vê o que os corpos de cada lado têm em
-- comum. Prova de inimigo: morreu, ou perdeu vida, com a sua arma em cima. Prova de aliado: levou tiro por
-- segundos e nada aconteceu, nasceu do seu lado, tem nome em cima, ou é da sua cor no placar. Depois procura
-- o atributo, valor, pasta, etiqueta, grupo de colisão ou contorno que separa os dois, e vale para todos.
;(function() -- função só para ter o seu próprio limite de variáveis locais
	local jogo = tostring(game.GameId)
	local NADA = "(não tem)"
	-- muda de pessoa para pessoa, ou o tempo todo
	local PESSOAL = { "health", "vida", "ammo", "kill", "death", "score", "ping", "position", "name", "level", "streak", "damage", "armor",
		"speed", "shield", "last", "userid", "playerid", "uuid", "guid", "money", "xp", "points", "clock", "tick", "angle", "pitch", "yaw" }
	local DE_TIME = { "team", "side", "faction", "ally", "allies", "friend", "enemy", "enemies", "hostile", "red", "blue", "vermelho", "azul", "aliado", "inimigo", "equipe" }

	local function fala(texto, lista)
		local letras = soLetras(texto)
		for _, palavra in ipairs(lista) do
			if letras:find(palavra, 1, true) then
				return true
			end
		end
		return false
	end

	local function emTexto(valor)
		local tipo = typeof(valor)
		if tipo == "Instance" then
			return valor.Name
		elseif tipo == "Color3" then
			return string.format("cor %d,%d,%d", math.floor(valor.R * 8 + 0.5), math.floor(valor.G * 8 + 0.5), math.floor(valor.B * 8 + 0.5))
		elseif tipo == "string" and #valor <= 80 or tipo == "boolean" or tipo == "BrickColor" then
			return tostring(valor)
		elseif tipo == "number" and valor == math.floor(valor) and math.abs(valor) < 1000 then
			return tostring(valor)
		end
		return nil
	end

	local function tracos(modelo)
		local achados = {}
		local function por(chave, valor)
			if valor ~= nil and achados[chave] == nil then
				achados[chave] = valor
			end
		end
		local function campos(item, caminho)
			for nome, valor in pairs(item:GetAttributes()) do
				if not fala(nome, PESSOAL) then
					por("atributo " .. caminho .. nome, emTexto(valor))
				end
			end
		end
		campos(modelo, "")
		local humanoide = modelo:FindFirstChildOfClass("Humanoid")
		por("nome mostrado", humanoide and humanoide.DisplayName ~= "" and humanoide.DisplayName or nil)
		por("pasta", modelo.Parent and modelo.Parent ~= workspace and modelo.Parent.Name or nil)
		por("pasta de cima", modelo.Parent and modelo.Parent ~= workspace and modelo.Parent.Parent and modelo.Parent.Parent.Name or nil)
		for _, etiqueta in ipairs(CollectionService:GetTags(modelo)) do
			por("etiqueta " .. etiqueta, "sim")
		end
		for i, item in ipairs(modelo:GetDescendants()) do
			if i > 250 then
				break
			end
			local nome = item.Name
			if item:IsA("ValueBase") then
				if not fala(nome, PESSOAL) then
					por("valor " .. nome, emTexto(item.Value))
				end
			elseif item:IsA("Folder") or item:IsA("Configuration") then
				campos(item, nome .. ".")
			elseif item:IsA("Highlight") then
				if not item:IsDescendantOf(pastaEsp) then
					por("contorno", item.Enabled and emTexto(item.OutlineColor) or nil)
				end
			elseif item:IsA("BasePart") then
				pcall(function()
					por("colisão " .. nome, item.CollisionGroup)
				end)
				pcall(function()
					por("toque " .. nome, tostring(item.CanQuery) .. " " .. tostring(item.CanTouch))
				end)
				por("cor " .. nome, item.Color and emTexto(item.Color) or nil)
				pcall(function()
					por("textura " .. nome, item:IsA("MeshPart") and item.TextureID ~= "" and item.TextureID or nil)
				end)
				campos(item, nome .. ".")
				for _, etiqueta in ipairs(CollectionService:GetTags(item)) do
					por("etiqueta " .. nome .. "." .. etiqueta, "sim")
				end
			end
			if item.Parent == modelo and not item:IsA("BasePart") then
				por("tem " .. item.ClassName .. " " .. nome, "sim")
			end
		end
		local info = npcs[modelo]
		if info and info.votos and info.votos ~= 0 then
			por("nome em cima", info.votos > 0 and "sim" or nil)
		end
		return achados
	end

	local guardados = setmetatable({}, { __mode = "k" }) -- [modelo] = { em, tracos }
	function lados.tracosDe(modelo)
		local guardado = guardados[modelo]
		if not guardado or os.clock() > guardado.em then
			guardado = { em = os.clock() + 0.7 + math.random() * 0.3, tracos = tracos(modelo) }
			guardados[modelo] = guardado
		end
		return guardado.tracos
	end

	function lados.tracosGuardados(modelo)
		return guardados[modelo] and guardados[modelo].tracos
	end
	function lados.falaDeTime(texto)
		return fala(texto, DE_TIME)
	end

	local provas = setmetatable({}, { __mode = "k" }) -- [modelo] = { soma, tempo, vida, cor }
	local antigos = {} -- { tracos, soma }: quem já morreu também ensina
	local function provaDe(modelo)
		provas[modelo] = provas[modelo] or { soma = 0, tempo = 0 }
		return provas[modelo]
	end
	local function somar(modelo, valor)
		local prova = provaDe(modelo)
		prova.soma = math.max(-9, math.min(9, prova.soma + valor))
	end

	local function corposDoMapa()
		local lista, normais = {}, {}
		for modelo, info in pairs(npcs) do
			if info.raiz and info.raiz.Parent and modelo ~= alvos.meuCorpo and (info.comigo or 0) < 3 and not info.recipiente and #lista < 30 then
				table.insert(info.normal and normais or lista, modelo)
			end
		end
		return #lista >= 2 and lista or normais -- com corpos separados, os normais estão só guardados
	end

	---------- Placar: nome de cada um -> cor do time
	local noPlacar, placarEm, minhaCor = {}, 0, nil
	local function lerPlacar()
		if os.clock() < placarEm then
			return
		end
		placarEm = os.clock() + 2
		noPlacar = {}
		for _, item in ipairs(playerGui:GetDescendants()) do
			if item:IsA("TextLabel") and #item.Text >= 3 and #item.Text <= 30 and not item:IsDescendantOf(gui) and not item:IsDescendantOf(guiEsp) then
				local nome = item.Text:gsub("<[^>]->", ""):match("^%s*(.-)%s*$"):lower()
				if noPlacar[nome] == nil and not tonumber(nome) then
					noPlacar[nome] = alvos.corDaEtiqueta(item) or false
				end
			end
		end
		minhaCor = noPlacar[jogador.Name:lower()] or noPlacar[jogador.DisplayName:lower()] or minhaCor
	end
	-- Algum texto do corpo (nome dele, atributo ou valor) está no placar com cor?
	local function corPeloPlacar(modelo, tem)
		local cor = noPlacar[modelo.Name:lower()]
		if cor then
			return cor
		end
		return tem["nome mostrado"] and noPlacar[tem["nome mostrado"]:lower()] or nil
	end

	---------- Provas
	local mortesNaMira, paraMatar = 0, nil -- quantos já morreram com a arma em cima, e quantos segundos isso leva
	-- A trava soltou porque o alvo morreu, com a arma em cima dele
	function lados.morreuNaMira(alvo)
		if alvo.naoConta or alvo.player or not alvo.desde or os.clock() - alvo.desde < 0.25 or (alvo.visao.fora or 0) > 4 then
			return
		end
		somar(alvo.modelo, -4)
		mortesNaMira = mortesNaMira + 1
		local levou = math.max(0.3, provaDe(alvo.modelo).tempo)
		paraMatar = paraMatar and paraMatar + (levou - paraMatar) * 0.3 or levou
		local guardado = lados.tracosGuardados(alvo.modelo)
		if guardado then
			table.insert(antigos, 1, { tracos = guardado, soma = -4 })
			antigos[41] = nil
		end
	end

	local nasciEm, lugarAntes, jaContou = -99, nil, {}
	-- A cada quadro, barato: você nasceu de novo quando a câmera pula para longe sem ninguém travado
	function lados.verNascer(camera)
		local onde = camera.CFrame.Position
		if lugarAntes and (onde - lugarAntes).Magnitude > 50 then
			nasciEm, jaContou = os.clock(), {}
		end
		lugarAntes = onde
	end

	local function juntar(camera, lista)
		local agora = os.clock()
		if agora - nasciEm > 0.3 and agora - nasciEm < 2 then
			for _, modelo in ipairs(lista) do
				if not jaContou[modelo] and (npcs[modelo].raiz.Position - camera.CFrame.Position).Magnitude < 25 then
					jaContou[modelo] = true
					somar(modelo, 1.5)
				end
			end
		end
		local alvo = alvos.travado()
		if not alvo or alvo.player or not npcs[alvo.modelo] then
			return
		end
		local prova, info = provaDe(alvo.modelo), npcs[alvo.modelo]
		local vida = vidaDoNpc(alvo.modelo, info.humanoide, info)
		local atirando = miraDoJogo.atirando()
		if atirando and vida and prova.vida and vida < prova.vida then
			somar(alvo.modelo, -3)
			prova.tempo = 0
		end
		prova.vida = vida
		if atirando and (alvo.visao.fora or 0) < 2 and alvos.aVista(camera, alvo.modelo, alvo.visao.ponto or alvo.raiz.Position) then
			prova.tempo = prova.tempo + 0.5
			-- levou bem mais tiro do que os outros aguentam, e nada. Só vale se os seus tiros matam alguém: boneco
			-- de treino e arma sem bala também não matam
			if mortesNaMira >= 2 and prova.tempo >= math.max(3, paraMatar * 4) then
				prova.tempo = 0
				somar(alvo.modelo, 2)
			end
		end
	end

	---------- O que separa os lados
	local PESO = { etiqueta = 9, atributo = 7, valor = 7, pasta = 7, colisao = 6, toque = 6, contorno = 7, tem = 4 }
	local porque = "ainda sem provas"
	local function decidir(lista)
		local todos, minha = {}, minhaCor or lados.corFixa()
		local vermelhos, azuis = 0, 0
		for _, modelo in ipairs(lista) do
			local tem, info = lados.tracosDe(modelo), npcs[modelo]
			local cor = corPeloPlacar(modelo, tem)
			provaDe(modelo).cor = cor
			vermelhos, azuis = vermelhos + (cor == "vermelho" and 1 or 0), azuis + (cor == "azul" and 1 or 0)
			table.insert(todos, { tracos = tem, soma = provaDe(modelo).soma + ((info.votos or 0) >= 3 and lados.nomeSepara() and 4 or 0), agora = true, modelo = modelo })
		end
		if not minha and vermelhos > 0 and azuis > 0 then
			minha = "vermelho" -- o time que você disse que sempre escolhe
		end
		if vermelhos == 0 or azuis == 0 then
			minha = nil -- uma cor só não separa ninguém: pode ser a cor do fundo de um botão
		end
		lados.corNasProvas = minha
		for _, item in ipairs(todos) do
			local cor = provas[item.modelo].cor
			if cor and minha then
				item.soma = item.soma + (cor == minha and 5 or -5)
			end
		end
		for _, item in ipairs(antigos) do
			table.insert(todos, item)
		end
		local meu = alvos.meuCorpo and alvos.meuCorpo.Parent and lados.tracosDe(alvos.meuCorpo) or nil

		local chaves = {}
		for _, item in ipairs(todos) do
			for chave in pairs(item.tracos) do
				local tipo = chave:match("^(%S+)"):gsub("ã", "a")
				if PESO[tipo] then
					chaves[chave] = PESO[tipo]
				end
			end
		end
		local melhor = nil
		for chave, peso in pairs(chaves) do
			local grupos, quantos = {}, 0
			for _, item in ipairs(todos) do
				local valor = item.tracos[chave] or NADA
				local grupo = grupos[valor]
				if not grupo then
					grupo = { valor = valor, n = 0, soma = 0, contra = 0, favor = 0 }
					grupos[valor], quantos = grupo, quantos + 1
				end
				grupo.n = grupo.n + (item.agora and 1 or 0)
				grupo.favor, grupo.contra = grupo.favor + math.max(0, item.soma), grupo.contra + math.max(0, -item.soma)
			end
			if quantos == 2 or quantos == 3 then
				local deTime = lados.falaDeTime(chave)
				for valor in pairs(grupos) do
					deTime = deTime or lados.falaDeTime(valor)
				end
				-- o seu corpo está em um dos grupos? Só diz algo se a pista fala de time
				if deTime and meu and meu[chave] and grupos[meu[chave]] then
					grupos[meu[chave]].favor = grupos[meu[chave]].favor + 5
				end
				local aliado, inimigo = nil, nil
				for _, grupo in pairs(grupos) do
					grupo.saldo = grupo.favor - grupo.contra
					aliado = (not aliado or grupo.saldo > aliado.saldo) and grupo or aliado
					inimigo = (not inimigo or grupo.saldo < inimigo.saldo) and grupo or inimigo
				end
				local diferenca = aliado.saldo - inimigo.saldo
				local erradas = aliado.contra + inimigo.favor
				local certas = aliado.favor + inimigo.contra
				-- precisa de prova dos dois lados, ou de uma pista que fale de time
				local provado = aliado.favor >= 2 and inimigo.contra >= 3 or deTime and (aliado.favor >= 4 or inimigo.contra >= 4)
				if provado and aliado ~= inimigo and aliado.saldo > -2 and inimigo.saldo < 2 and diferenca >= 4 and erradas <= certas * 0.3 then
					local nota = peso + (deTime and 6 or 0) + math.min(12, diferenca) + (quantos == 2 and 3 or 0) - erradas * 2
						- (#lista >= 4 and (aliado.n == 0 or inimigo.n == 0) and 4 or 0)
					if not melhor or nota > melhor.nota or nota == melhor.nota and chave < melhor.chave then
						melhor = { chave = chave, aliado = aliado.valor, inimigo = inimigo.valor, nota = nota }
					end
				end
			end
		end
		if melhor and melhor.nota >= 13 then
			local antes = cfg.ladosRegra[jogo]
			if not antes or antes.versao ~= 2 or antes.chave ~= melhor.chave or antes.aliado ~= melhor.aliado then
				cfg.ladosRegra[jogo] = { chave = melhor.chave, aliado = melhor.aliado, inimigo = melhor.inimigo, versao = 2 }
				salvarEm = os.clock() + 1
			end
			porque = melhor.chave
		end
	end

	-- Devolve true (aliado), false (inimigo) ou nil (não sabe)
	function lados.pelasProvas(modelo)
		if not modelo or not modelo.Parent then
			return nil
		end
		local prova, regra = provas[modelo], cfg.ladosRegra[jogo]
		regra = regra and regra.versao == 2 and regra or nil
		local cor = prova and prova.cor
		if cor and lados.corNasProvas then
			return cor == lados.corNasProvas
		elseif regra then
			local valor = lados.tracosDe(modelo)[regra.chave] or NADA
			return valor == regra.aliado
		elseif prova and prova.soma >= 6 then
			return true
		elseif prova and prova.soma <= -3 then
			return false
		end
		return nil
	end

	local proximo = 0
	local erros, todosDesde = 0, nil
	local function aprender(camera)
		lerPlacar()
		local lista = corposDoMapa()
		juntar(camera, lista)
		if #lista >= 2 then
			decidir(lista)
		end
		-- Todo mundo aliado por muito tempo, sem nunca ter visto um inimigo: aprendeu errado. Esquece.
		local aliados, inimigos = 0, 0
		for _, modelo in ipairs(lista) do
			local lado = lados.pelasProvas(modelo)
			aliados, inimigos = aliados + (lado == true and 1 or 0), inimigos + (lado == false and 1 or 0)
		end
		if inimigos > 0 or aliados < 3 then
			todosDesde = nil
		else
			todosDesde = todosDesde or os.clock()
			if os.clock() - todosDesde > 6 then
				todosDesde, cfg.ladosRegra[jogo] = nil, nil
				lados.limparProvas()
				porque = "esqueci: dizia que todos eram aliados"
			end
		end
	end

	function lados.aprenderSozinho(camera)
		if os.clock() < proximo or erros >= 3 then
			return
		end
		local comeco = os.clock()
		local certo, erro = pcall(aprender, camera)
		if not certo then
			erros = erros + 1
			lados.erro = tostring(erro)
			warn("Círculo HUD: times: " .. lados.erro)
		end
		-- pesou no celular? Faz menos vezes
		proximo = os.clock() + math.max(0.5, math.min(4, (os.clock() - comeco) * 60))
	end

	function lados.limparProvas()
		provas, antigos = setmetatable({}, { __mode = "k" }), {}
	end

	-- Ter nome em cima só prova algo se já apareceu alguém sem nome
	function lados.nomeSepara()
		return alvos.temSemNome == true
	end

	function lados.verProvas()
		local linhas = { "erro " .. tostring(lados.erro), "minha cor " .. tostring(lados.corNasProvas) .. ", aprendi por " .. porque .. ", mortos guardados " .. #antigos }
		local regra = cfg.ladosRegra[jogo]
		if regra then
			table.insert(linhas, "regra: " .. regra.chave .. " = " .. regra.aliado .. " (inimigo " .. tostring(regra.inimigo) .. ")")
		end
		-- o que divide os corpos do mapa em poucos grupos, mesmo sem prova
		local quantos = {}
		local lista = corposDoMapa()
		for i, modelo in ipairs(lista) do
			if i <= 10 then
				local prova = provaDe(modelo)
				table.insert(linhas, "corpo " .. i .. ": provas " .. prova.soma .. ", cor " .. tostring(prova.cor))
			end
			for chave, valor in pairs(lados.tracosDe(modelo)) do
				quantos[chave] = quantos[chave] or {}
				quantos[chave][valor] = (quantos[chave][valor] or 0) + 1
			end
		end
		local escritas = 0
		for chave, valores in pairs(quantos) do
			local partes, total, grupos = {}, 0, 0
			for valor, n in pairs(valores) do
				grupos, total = grupos + 1, total + n
				table.insert(partes, valor:sub(1, 24) .. " x" .. n)
			end
			if (grupos > 1 and grupos <= 3 or grupos == 1 and total < #lista) and escritas < 30 then
				escritas = escritas + 1
				table.insert(linhas, chave .. ": " .. table.concat(partes, ", ") .. (total < #lista and ", sem x" .. #lista - total or ""))
			end
		end
		return linhas
	end
end)()

---------------------------------------------------------------- MINERAR SOZINHO

-- Cava e anda sozinho em parede que o jogo deixa quebrar. A pedra certa é a que estava no círculo quando
-- você ligou: só cava igual a ela. Abre um túnel do tamanho do seu corpo; rocha que não quebra faz ele virar.
do
	local GuiService = game:GetService("GuiService")
	local ALCANCE, MENOR_ALCANCE = 5.5, 3.1 -- studs: até onde a picareta chega. Sem quebrar nada, ele chega mais perto
	local BUSCA = 45 -- até onde procura mais pedra
	local LONGE = 130 -- não se afasta mais que isto de onde você ligou
	local ALTURAS = { 2.6, 4.3, 1 } -- do chão: peito, cabeça e canela
	local PREFERE = { 0.2, 0, 0.7 } -- com tudo à mesma distância, bate reto, na altura da cabeça
	local GIROS = { 0, 18, -18 } -- graus: a largura do corpo
	-- Cada jogo bate de um jeito. Ele troca sozinho até uma pedra quebrar e fica no que funcionou.
	-- "outro": mira e clica no outro lugar onde o jogo pode ter a mira (meio da tela ou 1/3 da altura)
	local JEITOS = {
		{ bater = 0.25, solto = 0.1 }, -- vários cliques seguidos
		{ bater = 1.3, solto = 0.15 }, -- segurando
		{ bater = 0.25, solto = 0.1, outro = true },
		{ bater = 1.3, solto = 0.15, outro = true },
		{ bater = 0.1, solto = 1.1 }, -- um clique de cada vez, esperando a picareta descer
	}
	local NOME_ANDAR = "CirculoHUD_mina_" .. os.clock()

	local raio = RaycastParams.new()
	raio.FilterType = Enum.RaycastFilterType.Exclude
	raio.IgnoreWater = true
	local certo, entrada = pcall(function()
		return game:GetService("VirtualInputManager")
	end)
	entrada = certo and entrada or nil

	local mina = nil -- ligado: { pedra, inicio, rumo, alvo, mira, andar, ... }
	local apertado, soltarEm, baterEm = nil, 0, 0
	local dedos = {} -- toques no analógico da tela

	local function dizer(frase)
		if gui.Parent and tiro.statusMina.Text ~= frase then
			tiro.statusMina.Text = frase
		end
	end

	local function soltarPicareta()
		if apertado then
			local x, y = apertado.x, apertado.y
			apertado = nil
			andar.simulei("MouseButton1")
			pcall(function()
				entrada:SendMouseButtonEvent(x, y, 0, false, game, 0)
			end)
		end
	end

	local tarefa = nil -- só existe enquanto minera
	local function desligar()
		soltarPicareta()
		if mina then
			mina = nil
			tarefa:Disconnect()
			RunService:UnbindFromRenderStep(NOME_ANDAR)
		end
	end

	local function parar(frase)
		desligar()
		dizer(frase)
		redesenhar()
	end

	local function amostra(achado)
		local item = achado.Instance
		if item:IsA("Terrain") then
			return { terreno = true, material = achado.Material }
		end
		return { material = item.Material, variante = item.MaterialVariant, cor = item.Color, nome = item.Name, pai = item.Parent }
	end

	local function ehPedra(achado)
		local pedra, item = mina.pedra, achado.Instance
		if pedra.terreno then
			return item:IsA("Terrain") and achado.Material == pedra.material
		elseif item:IsA("Terrain") or item.Material ~= pedra.material or item.MaterialVariant ~= pedra.variante then
			return false
		end
		local a, b = item.Color, pedra.cor
		local mesmaCor = math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) < 0.15
		return mesmaCor and (item.Name == pedra.nome or item.Parent == pedra.pai)
	end

	-- Passa por dentro do que não segura o corpo (efeitos, poeira)
	local function lancar(origem, direcao, qualquer)
		local de, resto = origem, direcao
		for _ = 1, 4 do
			local achado = workspace:Raycast(de, resto, raio)
			if not achado then
				return nil
			end
			local item = achado.Instance
			if qualquer or item:IsA("Terrain") or item.CanCollide or ehPedra(achado) then
				return achado, (achado.Position - origem).Magnitude
			end
			de = achado.Position + direcao.Unit * 0.05
			resto = origem + direcao - de
			if resto.Magnitude < 0.1 or resto:Dot(direcao) <= 0 then
				return nil
			end
		end
		return nil
	end

	-- Ponto da tela por onde a batida sai
	local function ondeClicar(camera)
		local tela = camera.ViewportSize
		local desenho = mina.desenho
		local x = miraDoJogo.x or desenho and desenho.x or tela.X / 2
		local y = miraDoJogo.y or desenho and desenho.y or tela.Y / 2
		if JEITOS[mina.jeito].outro then
			return tela.X / 2, math.abs(y - tela.Y / 2) < tela.Y * 0.05 and tela.Y / 3 or tela.Y / 2
		end
		return x, y
	end

	-- A mira está mesmo em uma pedra que a picareta alcança?
	local function miraNaPedra(camera, raiz, x, y)
		local linha = camera.CFrame.Rotation * miraDoJogo.direcao(camera, x, y).Unit
		local achado = lancar(camera.CFrame.Position, linha * 60)
		return achado and ehPedra(achado) and (achado.Position - raiz.Position - Vector3.new(0, 1.5, 0)).Magnitude <= mina.alcance + 1.2
	end

	-- Jogo que não deixa virar a câmera: serve a pedra que estiver na mira
	local function pelaMira(camera, posicao)
		local x, y = ondeClicar(camera)
		local achado = lancar(camera.CFrame.Position, camera.CFrame.Rotation * miraDoJogo.direcao(camera, x, y).Unit * 60)
		if achado and ehPedra(achado) then
			return { onde = achado.Position, distancia = (achado.Position - posicao - Vector3.new(0, 1.5, 0)).Magnitude, qual = 0 }
		end
		return nil
	end

	-- Números que costumam mudar quando a pedra leva uma batida: tamanho, transparência, vida
	local function sinalDe(item)
		if item:IsA("Terrain") then
			return 0
		end
		local soma = item.Size.Magnitude + item.Transparency
		local modelo = item.Parent
		for _, lugar in ipairs({ item, modelo ~= workspace and modelo:IsA("Model") and modelo or nil }) do
			for _, valor in pairs(lugar:GetAttributes()) do
				soma = soma + (type(valor) == "number" and valor or 0)
			end
			local filhos = lugar:GetChildren()
			for _, dentro in ipairs(#filhos <= 30 and filhos or {}) do -- muitos = é a mina inteira, não a pedra
				if dentro:IsA("NumberValue") or dentro:IsA("IntValue") then
					soma = soma + dentro.Value
				end
			end
		end
		return soma
	end

	-- Repete o último raio que achou pedra, do mesmo lugar: se agora passa, ela quebrou
	local function conferirPedra(agora)
		local prova = mina.prova
		if not prova then
			return
		end
		local achado, distancia = lancar(prova.de, prova.linha * (prova.distancia + 1.5))
		if not achado or distancia > prova.distancia + 0.4 then
			mina.prova, mina.marca = nil, nil
			mina.quebradas = mina.quebradas + 1
			-- quanto uma pedra demora aqui: só desiste de um ponto depois de bem mais que isso
			mina.demora = math.min(20, mina.demora and (mina.demora + mina.gasto) / 2 or mina.gasto)
			mina.certo, mina.tentando, mina.falhas, mina.gasto = true, 0, 0, 0
			mina.trocarEm = math.max(4, mina.demora * 1.5)
		elseif achado.Instance == prova.item then
			local sinal = sinalDe(achado.Instance)
			if math.abs(sinal - prova.sinal) > 0.001 then
				prova.sinal, mina.reagiu, mina.tentando = sinal, agora, 0
			end
		end
	end

	local function trocarJeito()
		soltarPicareta()
		mina.tentando, mina.certo = 0, false
		mina.jeito = mina.jeito + 1
		if mina.jeito > #JEITOS then
			mina.jeito, mina.voltas = 1, mina.voltas + 1
		end
	end

	local function girado(rumo, graus)
		return CFrame.Angles(0, math.rad(graus), 0) * rumo
	end

	local function evitado(ponto, agora)
		for i = #mina.evitar, 1, -1 do
			local lugar = mina.evitar[i]
			if agora > lugar.ate then
				table.remove(mina.evitar, i)
			elseif (lugar.onde - ponto).Magnitude < lugar.tamanho then
				return true
			end
		end
		return false
	end

	local function evitar(ponto, agora, tamanho, tempo)
		table.insert(mina.evitar, { onde = ponto, tamanho = tamanho or 3, ate = agora + (tempo or 40) })
		mina.rumo, mina.raioAtual, mina.marca = nil, nil, nil
	end

	-- Tem chão para pisar nessa direção?
	local function temChao(posicao, pes, direcao)
		-- também um pouco para os lados: encostado na parede, o corpo escorrega
		for _, passo in ipairs({ { 1.3, 0 }, { 2.6, 0 }, { 2, 45 }, { 2, -45 } }) do
			local onde = posicao + girado(direcao, passo[2]) * passo[1]
			if not lancar(Vector3.new(onde.X, pes + 2.6, onde.Z), Vector3.new(0, -10, 0)) then
				return false
			end
		end
		return true
	end

	-- A pedra mais perto em volta. Virar custa, para ele seguir reto enquanto der.
	local function escolherRumo(posicao, pes, agora)
		local melhor, menor, meta = nil, math.huge, nil
		local antes = mina.ultimoRumo or mina.rumoInicial
		for _, subida in ipairs({ 0, 25, -20 }) do
			for i = 0, 23 do
				local direcao = girado(antes, i * 15)
				for _, altura in ipairs({ 2.6, 4.3 }) do
					local inclinada = (direcao + Vector3.new(0, math.tan(math.rad(subida)), 0)).Unit
					local achado, distancia = lancar(Vector3.new(posicao.X, pes + altura, posicao.Z), inclinada * BUSCA)
					if achado and ehPedra(achado) and (achado.Position - mina.inicio).Magnitude < LONGE
						and not evitado(achado.Position, agora) then
						local nota = distancia + math.min(i, 24 - i) * 15 / 30
						if nota < menor and (distancia <= mina.alcance or temChao(posicao, pes, direcao)) then
							melhor, menor, meta = direcao, nota, achado.Position
						end
					end
				end
			end
			if melhor then
				break
			end
		end
		return melhor, meta
	end

	-- Firme = tem pedra em volta do ponto, então uma tremida na mira não erra. Devolve quantos dos quatro
	-- lados são pedra, e para onde puxar a mira se ela estiver em uma quina.
	local function firmeza(olho, onde)
		local linha = (onde - olho).Unit
		local lado = linha:Cross(Vector3.new(0, 1, 0))
		lado = lado.Magnitude > 0.1 and lado.Unit or Vector3.new(1, 0, 0)
		local cima = lado:Cross(linha)
		local firmes, puxar = 0, Vector3.zero
		for _, desvio in ipairs({ lado * 0.35, lado * -0.35, cima * 0.35, cima * -0.35 }) do
			local caminho = onde + desvio - olho
			local perto = lancar(olho, caminho.Unit * (caminho.Magnitude + 1))
			if perto and ehPedra(perto) then
				firmes, puxar = firmes + 1, puxar + desvio
			end
		end
		return firmes, puxar
	end

	-- Nove raios para a frente. Devolve a pedra para cavar e o que impede de andar.
	local function olharFrente(posicao, pes, rumo, agora)
		local pontos, soma, parede, degrau = {}, 0, false, false
		for a, altura in ipairs(ALTURAS) do
			for g, giro in ipairs(GIROS) do
				local direcao = girado(rumo, giro)
				local achado, distancia = lancar(Vector3.new(posicao.X, pes + altura, posicao.Z), direcao * 8)
				local qual = (a - 1) * 3 + g
				soma = soma + (distancia or 8)
				if achado and ehPedra(achado) and not evitado(achado.Position, agora) then
					-- termina um ponto antes de ir para outro
					local nota = qual == mina.raioAtual and distancia <= mina.alcance and -1 or distancia + (giro == 0 and 0 or 0.3) + PREFERE[a]
					table.insert(pontos, { onde = achado.Position + direcao * 0.4, distancia = distancia, qual = qual, nota = nota })
				elseif achado and giro == 0 and distancia < 2.4 then
					parede, degrau = parede or a ~= 3, degrau or a == 3
				end
			end
		end
		table.sort(pontos, function(a, b)
			return a.nota < b.nota
		end)
		local olho = posicao + Vector3.new(0, 1.5, 0)
		-- nada na altura do corpo: quebra a pedra do teto
		if not pontos[1] or pontos[1].distancia > mina.alcance then
			for i, subida in ipairs({ 35, 60, 85 }) do
				local linha = (rumo * math.cos(math.rad(subida)) + Vector3.new(0, math.sin(math.rad(subida)), 0)).Unit
				local achado, distancia = lancar(olho, linha * (mina.alcance + 0.5))
				soma = soma + (distancia or mina.alcance + 0.5)
				if achado and ehPedra(achado) and not evitado(achado.Position, agora) then
					table.insert(pontos, 1, { onde = achado.Position + linha * 0.2, distancia = math.min(distancia, mina.alcance), qual = 9 + i, teto = true })
					break
				end
			end
		end
		-- a batida sai da cabeça: confere se dali ela acerta mesmo a pedra, e não uma quina ou o vazio
		local reserva = nil
		for _, ponto in ipairs(pontos) do
			local linha = ponto.onde - olho
			local achado = lancar(olho, linha.Unit * (linha.Magnitude + 1))
			if achado and ehPedra(achado) and not evitado(achado.Position, agora) then
				-- pela quina, a batida pode cair em uma pedra mais longe do que o raio do corpo viu
				local real = (achado.Position - olho) * Vector3.new(1, ponto.teto and 1 or 0, 1)
				local daCabeca = (achado.Position - olho).Magnitude - 0.7
				ponto.distancia = math.max(ponto.distancia, ponto.teto and math.min(real.Magnitude, mina.alcance) or math.max(real.Magnitude, daCabeca))
				ponto.onde = achado.Position + linha.Unit * 0.2
				local firmes, puxar = firmeza(olho, ponto.onde)
				if firmes < 4 and puxar.Magnitude > 0.1 then
					local dentro = ponto.onde + puxar
					local outro = lancar(olho, (dentro - olho).Unit * ((dentro - olho).Magnitude + 1))
					if outro and ehPedra(outro) and not evitado(outro.Position, agora) then
						achado, ponto.onde, firmes = outro, dentro, (firmeza(olho, dentro))
					end
				end
				if firmes == 4 and ponto.distancia <= mina.alcance then
					ponto.item = achado.Instance
					return ponto, soma, parede, degrau and not parede
				end
				ponto.item = achado.Instance
				reserva = reserva or ponto
			end
		end
		if reserva then
			return reserva, soma, parede, degrau and not parede
		end
		return nil, soma, parede, degrau and not parede
	end

	-- O jogo avisou que não cabe mais nada?
	local function inventarioCheio()
		for _, item in ipairs(playerGui:GetDescendants()) do
			if item:IsA("TextLabel") and item.Visible and #item.Text > 3 and #item.Text < 90 and not item:IsDescendantOf(gui) then
				local frase = item.Text:lower()
				local cheio = frase:find("full", 1, true) or frase:find("no space", 1, true) or frase:find("no room", 1, true)
					or frase:find("not enough space", 1, true) or frase:find("cheio", 1, true) or frase:find("cheia", 1, true)
				local lugar = cheio and (frase:find("invent", 1, true) or frase:find("bag", 1, true) or frase:find("backpack", 1, true)
					or frase:find("space", 1, true) or frase:find("room", 1, true) or frase:find("storage", 1, true)
					or frase:find("satchel", 1, true) or frase:find("mochila", 1, true))
				local atual = frase:find("invent", 1, true) and frase:match("(%d+)%s*/%s*%d+")
				local maximo = atual and frase:match("%d+%s*/%s*(%d+)")
				if lugar or (atual and tonumber(maximo) > 0 and tonumber(atual) >= tonumber(maximo)) then
					local acima = item.Parent
					while acima and acima ~= playerGui and not (acima:IsA("GuiObject") and not acima.Visible)
						and not (acima:IsA("ScreenGui") and not acima.Enabled) do
						acima = acima.Parent
					end
					if acima == playerGui then
						return true
					end
				end
			end
		end
		return false
	end

	-- Você mexeu? O controle é seu até 1,5 segundo depois.
	local function voceMexe(agora)
		if andar.analogico() or next(dedos) or agora - ultimoManual < 0.3 then
			return true
		end
		for _, tecla in ipairs({ "W", "A", "S", "D", "Up", "Down" }) do
			if UserInputService:IsKeyDown(Enum.KeyCode[tecla]) then
				return true
			end
		end
		return false
	end

	local function pensar(agora, camera, corpo, humanoide, raiz)
		local cavava = mina.cavar
		mina.andar, mina.mira, mina.cavar = nil, nil, false
		raio.FilterDescendantsInstances = { corpo, camera }
		conferirPedra(agora)

		-- aprende qual é a pedra
		if not mina.pedra then
			if tiro.menuNoMeio(camera) then
				mina.vendoDesde = nil
				return "Minimize o menu e ponha no círculo a pedra que quebra."
			end
			local achado, distancia = lancar(camera.CFrame.Position, camera.CFrame.Rotation * miraDoJogo.direcao(camera).Unit * 60, true)
			if not achado or distancia > 35 or achado.Instance:FindFirstAncestorOfClass("Model") and achado.Instance
				:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") then
				mina.vendoDesde = nil
				return "Ponha no círculo a pedra que quebra. Chegue mais perto dela."
			end
			mina.vendoDesde = mina.vendoDesde or agora
			if agora - mina.vendoDesde < 1 then
				return "Segure o círculo nessa pedra..."
			end
			mina.pedra = amostra(achado)
			local olhar = camera.CFrame.LookVector * Vector3.new(1, 0, 1)
			mina.rumoInicial = olhar.Magnitude > 0.1 and olhar.Unit or Vector3.new(0, 0, -1)
			mina.rumo, mina.rumoEm, mina.inicio = mina.rumoInicial, agora, raiz.Position
		end

		if agora >= mina.cheioEm then
			mina.cheioEm = agora + 1.5
			if inventarioCheio() then
				return nil, "Parei: o inventário está cheio. Venda e ligue de novo."
			end
		end

		if mina.teimosa then
			local olhar = camera.CFrame.LookVector * Vector3.new(1, 0, 1)
			mina.rumo, mina.meta = olhar.Magnitude > 0.1 and olhar.Unit or mina.rumoInicial, nil
		end
		local posicao = raiz.Position
		local chao = lancar(posicao, Vector3.new(0, -7, 0))
		local pes = chao and chao.Position.Y or posicao.Y - 3
		if not mina.rumo then
			if agora < (mina.procurarEm or 0) then
				return mina.acabou and "Não achei mais pedra por perto. Esperando a mina voltar." or "Procurando mais pedra..."
			end
			mina.procurarEm = agora + 0.5
			local meta
			mina.rumo, meta = escolherRumo(posicao, pes, agora)
			mina.acabou = mina.rumo == nil
			if not mina.rumo then
				if mina.falhas >= 2 then
					return nil, "Parei: esta pedra não está quebrando. Confira a picareta e a pedra."
				end
				mina.procurarEm = agora + 2
				return "Não achei mais pedra por perto. Esperando a mina voltar."
			end
			mina.rumoEm, mina.meta = agora, meta
		end
		mina.ultimoRumo = mina.rumo

		local perto, soma, parede, degrau = olharFrente(posicao, pes, mina.rumo, agora)
		if mina.teimosa then
			perto = pelaMira(camera, posicao)
			if not perto or perto.distancia > ALCANCE then
				mina.marca = nil
				mina.andar = perto and not parede and temChao(posicao, pes, mina.rumo) and mina.rumo or nil
				return "Este jogo não deixa virar a câmera. Vire você para uma pedra perto."
			end
		end
		-- parado no mesmo lugar e a pedra não diminui: aqui não quebra, ou está preso
		local marca = mina.marca
		-- sem saber ainda como este jogo bate, espera todos os jeitos serem tentados
		local espera = not perto and 5 or mina.certo and math.max(14, mina.demora * 3.5) or mina.falhas == 0 and 27 or mina.quebradas > 0 and 20 or 40
		if not marca or (posicao - marca.onde).Magnitude > 1 or soma - marca.soma > 0.5 then
			mina.marca = { onde = posicao, soma = soma, em = agora, desde = agora }
		elseif perto and mina.reagiu and mina.reagiu > marca.em and agora - marca.desde < 90 then
			marca.em = mina.reagiu -- a pedra está sentindo as batidas
		elseif perto and perto.distancia > mina.alcance and agora - marca.em > 1 and perto.distancia <= ALCANCE + 1 then
			mina.alcance = perto.distancia + 0.1 -- não dá para chegar mais perto: bate daqui mesmo
		elseif agora - marca.em > espera then
			evitar(perto and perto.onde or mina.meta or posicao + mina.rumo * 3, agora)
			humanoide.Jump = true
			mina.falhas = mina.falhas + 1 -- volta a zero quando alguma pedra quebra
			mina.alcance = math.max(MENOR_ALCANCE, mina.alcance - 1.2)
			if mina.falhas >= (mina.quebradas > 0 and 4 or 2) then
				return nil, "Parei: esta pedra não está quebrando. Confira a picareta e a pedra."
			end
			return "Aqui não quebra. Procurando outro lugar..."
		elseif agora - marca.em > 1.5 and not perto then
			humanoide.Jump = true -- preso em alguma coisa baixa
		end

		if perto and perto.distancia <= mina.alcance then
			local prova, olho = mina.prova, posicao + Vector3.new(0, 1.5, 0)
			if not prova or (prova.onde - perto.onde).Magnitude > 0.5 then
				local linha = perto.onde - olho
				local achado, distancia = lancar(olho, linha.Unit * (linha.Magnitude + 1))
				mina.prova = achado and { de = olho, linha = linha.Unit, distancia = distancia, onde = perto.onde,
					item = achado.Instance, sinal = sinalDe(achado.Instance) }
			end
			if cavava then
				mina.tentando = mina.tentando + 0.1
				mina.gasto = mina.gasto + 0.1
				if mina.tentando > (mina.certo and math.max(12, mina.demora * 3) or mina.voltas == 0 and 5 or 10) then
					trocarJeito()
				elseif mina.certo and mina.tentando > mina.trocarEm then
					-- o jeito funciona, então o problema é este ponto: chega mais perto ou bate em outro
					mina.trocarEm = mina.tentando + math.max(4, mina.demora * 1.5)
					if perto.distancia > MENOR_ALCANCE then
						mina.alcance = math.max(MENOR_ALCANCE, perto.distancia - 0.7)
					else
						table.insert(mina.evitar, { onde = perto.onde, tamanho = 0.8, ate = agora + 12 })
					end
				end
			else
				mina.cavaEm = agora
			end
			mina.raioAtual, mina.mira, mina.cavar = perto.qual, perto.onde, true
			-- vai entrando enquanto cava
			mina.andar = perto.distancia > 1.8 and not perto.teto and not parede and temChao(posicao, pes, mina.rumo) and mina.rumo or nil
			return string.format("Minerando. Cliques: %d, pedras quebradas: %d, jeito %d.", mina.cliques, mina.quebradas, mina.jeito)
		end
		mina.raioAtual = nil
		if parede then
			-- rocha que não quebra no caminho: esquece esse ponto por um tempo, para não escolher ele de novo
			evitar(mina.meta or posicao + mina.rumo * 3, agora, 1.5, 15)
			mina.procurarEm = 0
			return "Procurando mais pedra..."
		end
		if not temChao(posicao, pes, mina.rumo) then
			evitar(mina.meta or posicao + mina.rumo * 3, agora)
			return "Tem um buraco na frente. Virando..."
		end
		local falta = mina.meta and ((mina.meta - posicao) * Vector3.new(1, 0, 1)).Magnitude
		if not perto and falta and (falta < 1.5 or agora - mina.rumoEm > 10 or (posicao - mina.inicio).Magnitude > LONGE) then
			evitar(mina.meta, agora, 2.5, 30) -- chegou, e daqui não dá para bater nela; ou não consegue chegar
			return "Procurando mais pedra..."
		elseif not perto and not falta and agora - mina.rumoEm > 1 then
			mina.rumo = nil
			return "Procurando mais pedra..."
		end
		if degrau then
			humanoide.Jump = true
		end
		if not perto and falta then
			mina.rumo = ((mina.meta - posicao) * Vector3.new(1, 0, 1)).Unit -- escorregou em algo: corrige a direção
			mina.ultimoRumo = mina.rumo
			if not temChao(posicao, pes, mina.rumo) then
				evitar(mina.meta, agora)
				return "Tem um buraco na frente. Virando..."
			end
		end
		mina.andar = mina.rumo
		mina.mira = perto and perto.onde or posicao + Vector3.new(0, 1, 0) + mina.rumo * 10
		return "Indo até a pedra."
	end

	local function aCadaQuadro()
		local agora = os.clock()
		if apertado and (agora >= soltarEm or not mina or not mina.cavar or mina.pausa) then
			soltarPicareta()
			baterEm = agora + (mina and JEITOS[mina.jeito].solto or 0.1)
		end
		if not mina then
			return
		end
		local camera, corpo = workspace.CurrentCamera, jogador.Character
		local humanoide = corpo and corpo:FindFirstChildOfClass("Humanoid")
		local raiz = corpo and corpo:FindFirstChild("HumanoidRootPart")
		if not camera or not humanoide or not raiz or humanoide.Health <= 0 then
			parar("Parei: você morreu. Ligue de novo na mina.")
			return
		end
		local ferramenta = corpo:FindFirstChildOfClass("Tool")
		if mina.pedra and mina.ferramenta == nil then
			mina.ferramenta = ferramenta and ferramenta.Name or false
		end

		local pausa = nil
		if mina.pedra and voceMexe(agora) then
			mina.pausaAte = agora + 1.5
			mina.rumo, mina.marca = nil, nil
		end
		if GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() then
			pausa = "Em pausa: menu aberto."
		elseif seguindo then
			pausa = "Em pausa: a trava está em alguém."
		elseif humanoide.Sit then
			pausa = "Em pausa: você está sentado."
		elseif agora < mina.pausaAte then
			pausa = "Em pausa: você está no controle. Solte e ele continua."
		elseif mina.pedra and tiro.menuNoMeio(camera, ondeClicar(camera)) then
			pausa = "Em pausa: tire o menu do meio da tela."
		elseif mina.ferramenta and not (ferramenta and ferramenta.Name == mina.ferramenta) then
			pausa = "Em pausa: pegue a picareta (" .. mina.ferramenta .. ")."
		end
		mina.pausa = pausa
		if pausa then
			if mina.marca then
				mina.marca.em = agora
			end
			dizer(pausa)
			return
		end

		if agora >= mina.pensarEm then
			mina.pensarEm = agora + 0.1
			local frase, fim = pensar(agora, camera, corpo, humanoide, raiz)
			if fim then
				parar(fim)
				return
			end
			dizer(frase)
		end
		-- o jogo desfaz o giro da câmera? então quem aponta é você
		if mina.final and mina.mira and not mina.teimosa then
			if camera.CFrame.LookVector:Dot(mina.final.LookVector) > 0.97 then
				mina.desfezEm = nil
			else
				mina.desfezEm = mina.desfezEm or agora
				mina.teimosa = agora - mina.desfezEm > 2
			end
		end
		if mina.cavar and agora >= mina.desenhoEm then
			mina.desenhoEm = agora + 1.5 -- em alguns jogos a mira só aparece depois do primeiro clique
			local x, y = miraDoJogo.desenho(camera)
			mina.desenho = x and { x = x, y = y } or mina.desenho
		end
		if mina.cavar and not apertado and agora >= baterEm then
			local x, y = ondeClicar(camera)
			if miraNaPedra(camera, raiz, x, y) then
				mina.miraEm = agora
			elseif agora - math.max(mina.cavaEm, mina.miraEm) < 0.5 then
				return -- a câmera ainda está virando; se o jogo não deixa virar, bate assim mesmo
			end
			andar.simulei("MouseButton1")
			if pcall(function()
				entrada:SendMouseButtonEvent(x, y, 0, true, game, 0)
			end) then
				apertado, soltarEm = { x = x, y = y }, agora + JEITOS[mina.jeito].bater
				mina.cliques = mina.cliques + 1
			else
				parar("O executor não deixa o script clicar. Não dá para minerar.")
			end
		end
	end

	function tiro.minerando()
		return mina ~= nil
	end

	function tiro.minerar()
		if mina then
			parar("Parei de minerar.")
			return
		elseif not entrada then
			dizer("O executor não deixa o script clicar. Não dá para minerar.")
			return
		end
		mina = {
			evitar = {}, cheioEm = 0, pensarEm = 0, pausaAte = 0, desenhoEm = 0, cavaEm = 0, miraEm = 0, falhas = 0,
			alcance = ALCANCE, trocarEm = 4, gasto = 0, demora = nil, jeito = 1, voltas = 0, tentando = 0, certo = false, -- certo = este jeito já quebrou pedra
			cliques = 0, quebradas = 0,
		}
		tarefa = RunService.PreSimulation:Connect(aCadaQuadro)
		-- logo depois do controle do Roblox, que mandaria o boneco parar
		RunService:BindToRenderStep(NOME_ANDAR, Enum.RenderPriority.Input.Value + 1, function()
			if mina and mina.andar and not mina.pausa then
				jogador:Move(mina.andar, false)
			end
		end)
	end

	-- A cada quadro: vira a câmera aos poucos para o ponto que vai cavar. O giro fica guardado aqui, porque
	-- jogo com câmera própria põe ela de volta no lugar a cada quadro. A câmera fica na linha que vai da
	-- pedra até a sua cabeça: assim a mira acerta o mesmo ponto, conte o jogo da câmera ou do boneco.
	function tiro.mirarMina(camera, dt)
		local ponto = mina and not mina.pausa and mina.mira
		local raiz = ponto and jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		if not raiz or mina.teimosa then
			if mina then
				mina.giro, mina.final = nil, nil
			end
			return
		end
		local atual, foco = camera.CFrame, camera.Focus.Position
		if (foco - raiz.Position).Magnitude > 4 then
			foco = raiz.Position + Vector3.new(0, 1.5, 0)
		end
		local zoom = (atual.Position - foco).Magnitude
		if not mina.giro then
			mina.giro, mina.desvio = atual.Rotation, atual.Rotation:Inverse() * (atual.Position - foco)
			mina.zoom, mina.livre = zoom, zoom
		end
		local peso = 1 - math.exp(-12 * dt)
		-- o jogo mexeu na câmera depois do script? então esta é a distância que ele quer
		if not mina.final or (atual.Position - mina.final.Position).Magnitude > 0.05 then
			mina.zoom = mina.zoom + (math.min(zoom, 30) - mina.zoom) * peso
		end
		local mira = miraDoJogo.direcao(camera, ondeClicar(camera))
		if (ponto - foco).Magnitude > 0.5 then
			local destino = CFrame.lookAt(Vector3.zero, ponto - foco) * CFrame.lookAt(Vector3.zero, mira):Inverse()
			mina.giro = mina.giro:Lerp(destino, peso)
		end
		mina.desvio = mina.desvio:Lerp(mira.Unit * -mina.zoom, peso)
		-- parede atrás: aproxima na hora e afasta aos poucos
		local caminho = mina.giro * mina.desvio
		local livre = (semParede(foco, foco + caminho) - foco).Magnitude
		mina.livre = math.min(livre, mina.livre + (livre - mina.livre) * peso)
		if caminho.Magnitude > 0.5 then
			caminho = caminho.Unit * math.min(caminho.Magnitude, mina.livre)
		end
		mina.final = CFrame.new(foco + caminho) * mina.giro
		camera.CFrame = mina.final
	end

	-- Jogo que mexe na câmera por este outro caminho: repete a posição já decidida
	table.insert(conexoes, RunService.RenderStepped:Connect(function()
		local camera = workspace.CurrentCamera
		if mina and mina.final and mina.mira and not mina.pausa and camera then
			camera.CFrame = mina.final
		end
	end))

	table.insert(conexoes, UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch and noAnalogico(input.Position) then
			dedos[input] = true
		end
	end))
	table.insert(conexoes, UserInputService.InputEnded:Connect(function(input)
		dedos[input] = nil
	end))
	table.insert(conexoes, { Disconnect = desligar })
end

---------------------------------------------------------------- ATIRAR SOZINHO

-- Clica no meio da tela quando um player ou NPC vivo entra no círculo (ou fica na mira), sem parede
-- na frente. Com a trava ligada em alguém, só vale o alvo travado.
do
	local GuiService = game:GetService("GuiService")
	local ALCANCE = 2000 -- studs
	local TIROS = 2 -- no modo "2 tiros em vida cheia", todos no mesmo instante
	local CHEIA = 0.995 -- a partir de 99,5% conta como 100%, por causa de arredondamento
	local PERTO = 4 -- a arma de 1ª pessoa fica colada na câmera e não conta como parede
	local APERTADO = 0.12 -- segundos segurando o clique; muito curto, alguns jogos não percebem
	local raio = RaycastParams.new()
	raio.FilterType = Enum.RaycastFilterType.Exclude
	local certo, entrada = pcall(function()
		return game:GetService("VirtualInputManager")
	end)
	entrada = certo and entrada or nil

	-- Modo de 2 tiros: só atira em quem está com 100% da vida, os dois juntos, e confere se acertou.
	-- Acertou: para, até a vida dele encher de novo ou ele voltar com corpo novo. Errou: tenta de novo.
	local fichas = {} -- [modelo] = { nome, tiroEm, esperaAte, vidaAntes, tag, acertou, baixou, sumiuEm }
	local vidas = {} -- [modelo] = { info, maior }
	local limparEm = 0
	local recado, recadoAte = "", 0

	-- Vida e vida máxima, também em jogo com vida própria. nil quando o jogo não mostra.
	local function lerVida(modelo)
		local guardado = vidas[modelo] or { info = {}, maior = 0 }
		vidas[modelo] = guardado
		local humanoide = modelo:FindFirstChildOfClass("Humanoid")
		guardado.info.humanoide = humanoide
		local vida, maxima = vidaDoNpc(modelo, humanoide, guardado.info)
		if not vida then
			return nil, nil
		end
		guardado.maior = math.max(guardado.maior, vida)
		return vida, maxima and maxima > 0 and maxima or guardado.maior
	end

	-- Outros sinais de acerto: a marca de acerto do jogo (imagem ou som) e a etiqueta de autor do dano
	local marcas, marcasEm, acesas = {}, 0, {}
	local acertoEm = 0
	local esperando = false

	local function ehMarca(item)
		local nome = soLetras(item.Name)
		return (nome:find("hitmark", 1, true) or nome:find("hitsound", 1, true)) ~= nil
			and (item:IsA("GuiObject") or item:IsA("Sound"))
	end

	local function estaAcesa(marca)
		if marca:IsA("Sound") then
			return marca.Playing
		end
		return marca.Visible and not (marca:IsA("ImageLabel") and marca.ImageTransparency >= 0.9)
	end

	local function olharMarcas(agora)
		for _, marca in ipairs(marcas) do
			local acesa = estaAcesa(marca)
			if acesa and not acesas[marca] then
				acertoEm = agora
			end
			acesas[marca] = acesa
		end
	end

	local function prepararMarcas(agora)
		if agora >= marcasEm then
			marcasEm, marcas, acesas = agora + 5, {}, {}
			for _, lugar in ipairs({ playerGui, game:GetService("SoundService"), workspace.CurrentCamera }) do
				for _, item in ipairs(lugar:GetDescendants()) do
					if ehMarca(item) then
						table.insert(marcas, item)
					end
				end
			end
		end
		for _, marca in ipairs(marcas) do
			acesas[marca] = estaAcesa(marca) -- como estava antes do tiro
		end
	end
	table.insert(conexoes, playerGui.DescendantAdded:Connect(function(item)
		if esperando and ehMarca(item) then
			acertoEm = os.clock() -- alguns jogos criam a marca na hora
		end
	end))

	local function etiqueta(modelo)
		local humanoide = modelo:FindFirstChildOfClass("Humanoid")
		local autor = humanoide and humanoide:FindFirstChild("creator")
		return autor and autor:IsA("ObjectValue") and autor.Value == jogador and autor or nil
	end

	-- Tempo para o dano aparecer aqui, conforme a internet
	local function tempoDeResposta()
		local certoPing, ping = pcall(function()
			return jogador:GetNetworkPing()
		end)
		return math.max(0.4, math.min(1.2, 0.35 + 2 * (certoPing and tonumber(ping) or 0.1)))
	end

	local function conferir(agora)
		olharMarcas(agora)
		esperando = false
		for modelo, ficha in pairs(fichas) do
			local noMapa = modelo:IsDescendantOf(workspace)
			local vida, maxima = lerVida(modelo)
			if ficha.esperaAte then
				local tag = etiqueta(modelo)
				if vida and ficha.vidaAntes and vida < ficha.vidaAntes - 0.01
					or acertoEm > ficha.tiroEm or tag and tag ~= ficha.tag then
					ficha.esperaAte, ficha.acertou = nil, true
					recado = "acertou " .. ficha.nome
						.. (vida and vida < maxima * CHEIA
							and string.format(" (%d%% da vida)", math.floor(100 * vida / maxima)) or "")
					recadoAte = agora + 1.5
				elseif agora >= ficha.esperaAte then
					ficha.esperaAte = nil
					recado, recadoAte = "errou " .. ficha.nome .. ", tentando de novo", agora + 1.5
				else
					esperando = true
				end
			end
			if ficha.acertou and vida then
				if vida < maxima * CHEIA then
					ficha.baixou = true
				elseif ficha.baixou then
					fichas[modelo] = nil -- 100% de novo
				end
			end
			ficha.sumiuEm = not noMapa and (ficha.sumiuEm or agora) or nil
			if ficha.sumiuEm and agora - ficha.sumiuEm > 15 then
				fichas[modelo] = nil
			end
		end
		if agora >= limparEm then
			limparEm = agora + 5
			for modelo in pairs(vidas) do
				if not modelo:IsDescendantOf(workspace) and not fichas[modelo] then
					vidas[modelo] = nil
				end
			end
		end
	end

	-- Por que este alvo não pode levar tiro agora, ou nil se pode
	local function bloqueio(nome, modelo)
		if cfg.soltarZero and alvos.zerou(modelo, Players:GetPlayerFromCharacter(modelo)) then
			return nome .. " está morto"
		end
		if not cfg.atirarDuplo then
			return nil
		end
		local ficha = fichas[modelo]
		if ficha and ficha.esperaAte then
			return "vendo se acertou " .. nome
		end
		local vida, maxima = lerVida(modelo)
		if vida and vida < maxima * CHEIA then
			return string.format("%s está com %d%% da vida", nome, math.floor(100 * vida / maxima))
		elseif ficha and ficha.acertou then
			return nome .. " já foi acertado"
		end
		return nil
	end

	-- Bala costuma passar por parte quase invisível ou sem colisão (efeito, folha, área do mapa)
	local function deixaPassar(toque, olho)
		local parte = toque.Instance
		return cfg.atirarParede or parte.Transparency >= 0.5 or not parte.CanCollide
			or (toque.Position - olho).Magnitude <= PERTO
	end

	-- Atira agora em { nome, modelo }? Devolve o alvo, ou nil e o motivo.
	local function alvoNaMira(camera)
		local travado = alvos.travado()
		local ignorar = { camera, jogador.Character }
		local olho = camera.CFrame.Position
		local direcao = (camera.CFrame.Rotation * miraDoJogo.direcao(camera)).Unit * ALCANCE
		for _ = 1, 25 do
			raio.FilterDescendantsInstances = ignorar
			local toque = workspace:Raycast(olho, direcao, raio)
			if not toque then
				return nil, "nada na mira"
			end
			local parte = toque.Instance

			local modelo, player = modeloAcima(parte), nil
			while modelo and not player do
				player = Players:GetPlayerFromCharacter(modelo)
				modelo = modeloAcima(modelo.Parent)
			end
			for _, outro in ipairs(not player and alvos.gentes(camera) or {}) do
				if parte:IsDescendantOf(outro.personagem) then
					local porque = outro.aliado and outro.nome .. " é aliado" or outro.conferir and "vendo se é aliado"
						or travado and travado.modelo ~= outro.personagem and "esperando o alvo travado"
						or bloqueio(outro.nome, outro.personagem)
					if porque then
						return nil, porque
					end
					return { nome = outro.nome, modelo = outro.personagem }
				end
			end
			if player then
				lados.ultimo = player
				if lados.aliado(player) then
					return nil, player.DisplayName .. " é aliado"
				elseif travado and travado.player ~= player then
					return nil, "esperando o alvo travado"
				elseif not alvos.partes(player) then
					return nil, player.DisplayName .. " está morto"
				end
				local porque = bloqueio(player.DisplayName, player.Character)
				if porque then
					return nil, porque
				end
				return { nome = player.DisplayName, modelo = player.Character }
			end

			if cfg.atirarNpc then
				for _, npc in ipairs(npcsVivos(camera)) do
					if parte:IsDescendantOf(npc.personagem) then
						if npc.aliado then
							return nil, npc.nome .. " é aliado"
						elseif npc.duvida or npc.conferir or listaNegra.ignorado(npc) then
							return nil, npc.nome .. " não vale como alvo"
						elseif travado and travado.modelo ~= npc.personagem then
							return nil, "esperando o alvo travado"
						end
						local porque = bloqueio(npc.nome, npc.personagem)
						if porque then
							return nil, porque
						end
						return { nome = npc.nome, modelo = npc.personagem }
					end
				end
			end

			if not deixaPassar(toque, olho) then
				return nil, "nada na mira (" .. parte.Name .. ")"
			end
			table.insert(ignorar, parte) -- olha o que tem atrás
		end
		return nil, "nada na mira"
	end

	-- Nome do que está na frente, ou nil se der para ver a cabeça ou o tronco
	local function naFrente(camera, modelo, raiz)
		local olho, nome = camera.CFrame.Position, nil
		for _, ponto in ipairs({ pontoDaMira(acharMira(modelo, raiz)), raiz.Position }) do
			local ignorar = { modelo, camera, jogador.Character }
			for _ = 1, 25 do
				raio.FilterDescendantsInstances = ignorar
				local toque = workspace:Raycast(olho, ponto - olho, raio)
				if not toque then
					return nil
				elseif not deixaPassar(toque, olho) then
					nome = nome or toque.Instance.Name
					break
				end
				table.insert(ignorar, toque.Instance)
			end
		end
		return nome
	end

	-- O alvo do círculo mais perto do centro que ainda pode levar tiro
	local function alvoNoCirculo(camera)
		local travado = alvos.travado()
		local olho = camera.CFrame.Position
		local centroX, centroY = miraDoJogo.centro(camera)
		local tamanho = cfg.tamanho / 2
		local melhor, menor, motivo = nil, math.huge, "ninguém no círculo"

		local function avaliar(nome, modelo, raiz)
			local ponto = camera:WorldToViewportPoint(raiz.Position)
			local longe = (ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2
			if longe >= menor or (raiz.Position - olho).Magnitude > ALCANCE then
				return
			end
			local porque = bloqueio(nome, modelo)
			if porque then
				motivo = porque
				return
			end
			local frente = not cfg.atirarParede and naFrente(camera, modelo, raiz)
			if frente then
				motivo = nome .. " está atrás de " .. frente
			else
				melhor, menor = { nome = nome, modelo = modelo }, longe
			end
		end

		local maisPertoDoCentro = math.huge
		for _, outro in ipairs(Players:GetPlayers()) do
			local corpoDele = outro ~= jogador and (not travado or travado.player == outro) and outro.Character
			local raizDele = corpoDele and (corpoDele:FindFirstChild("HumanoidRootPart") or corpoDele.PrimaryPart)
			if raizDele and corpoNoCirculo(camera, raizDele, centroX, centroY, tamanho)
				and not alvos.trocado(outro) and not alvos.guardado(outro) then
				local ponto = camera:WorldToViewportPoint(raizDele.Position)
				local longe = (ponto.X - centroX) ^ 2 + (ponto.Y - centroY) ^ 2
				if longe < maisPertoDoCentro then
					maisPertoDoCentro, lados.ultimo = longe, outro
				end
				if lados.aliado(outro) then
					motivo = outro.DisplayName .. " é aliado"
				elseif not alvos.partes(outro) then
					motivo = outro.DisplayName .. " está morto"
				else
					avaliar(outro.DisplayName, corpoDele, raizDele)
				end
			end
		end
		for _, outro in ipairs(alvos.gentes(camera)) do
			if outro.raiz.Parent and (not travado or travado.modelo == outro.personagem)
				and npcNoCirculo(camera, outro, centroX, centroY, tamanho) then
				if outro.aliado or outro.conferir then
					motivo = outro.aliado and outro.nome .. " é aliado" or "vendo se é aliado"
				else
					avaliar(outro.nome, outro.personagem, outro.raiz)
				end
			end
		end
		for _, npc in ipairs(cfg.atirarNpc and npcsVivos(camera) or {}) do
			if npc.raiz.Parent and not npc.gente and (not travado or travado.modelo == npc.personagem) then
				-- teste barato primeiro: a maioria está longe do círculo
				local meio = camera:WorldToViewportPoint(npc.raiz.Position)
				if meio.Z > 0 and math.abs(meio.X - centroX) < tamanho + 250
					and npcNoCirculo(camera, npc, centroX, centroY, tamanho) then
					if npc.aliado or npc.conferir then
						motivo = npc.aliado and npc.nome .. " é aliado" or "vendo se é aliado"
					elseif listaNegra.ignorado(npc) then
						motivo = npc.nome .. " está na lista negra"
					elseif npc.duvida then
						motivo = "conferindo se " .. npc.nome .. " é player"
					else
						avaliar(npc.nome, npc.personagem, npc.raiz)
					end
				end
			end
		end
		return melhor, motivo
	end

	-- O clique cairia em cima do menu?
	local function menuNoMeio(camera, x, y)
		local margem = GuiService:GetGuiInset()
		if not x then
			x, y = miraDoJogo.ponto(camera)
		end
		x, y = x - margem.X, y - margem.Y
		local canto, tamanho = painel.AbsolutePosition, painel.AbsoluteSize
		return x >= canto.X and y >= canto.Y and x <= canto.X + tamanho.X and y <= canto.Y + tamanho.Y
	end

	local apertado, soltarEm, proximo = nil, 0, 0 -- apertado = { x, y } do clique
	local function soltarTiro()
		if apertado then
			local x, y = apertado.x, apertado.y
			apertado = nil
			andar.simulei("MouseButton1")
			pcall(function()
				entrada:SendMouseButtonEvent(x, y, 0, false, game, 0)
			end)
			miraDoJogo.clicou()
		end
	end

	tiro.soltar, tiro.menuNoMeio = soltarTiro, menuNoMeio

	local atual, motivo, proximaBusca = nil, "", 0
	local falhou = false

	-- Clique no meio da tela. O último fica segurado como um dedo de verdade; os de antes saem juntos.
	local function clicar(camera, agora)
		soltarTiro()
		local x, y = miraDoJogo.ponto(camera)
		tiro.clicouEm = agora
		andar.simulei("MouseButton1")
		falhou = not pcall(function()
			for i = 1, cfg.atirarDuplo and TIROS or 1 do
				if i > 1 then
					entrada:SendMouseButtonEvent(x, y, 0, false, game, 0)
				end
				entrada:SendMouseButtonEvent(x, y, 0, true, game, 0)
			end
		end)
		miraDoJogo.clicou()
		if not falhou then
			apertado = { x = x, y = y }
		end
		proximo = agora + cfg.tiroIntervalo / 1000
		soltarEm = agora + math.min(APERTADO, cfg.tiroIntervalo / 1000 * 0.7)
		return not falhou
	end

	local euMorto, porqueMorto, olharCorpoEm = false, nil, 0
	local function atualizarTiro(agora)
		local camera, corpoMeu = workspace.CurrentCamera, jogador.Character
		local humanoide = corpoMeu and corpoMeu:FindFirstChildOfClass("Humanoid")
		if agora >= olharCorpoEm then
			olharCorpoEm = agora + 0.1
			euMorto, porqueMorto = alvos.euMorri()
		end
		if not camera or not humanoide or humanoide.Health <= 0 or euMorto then
			return porqueMorto or "esperando seu personagem"
		elseif GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() then
			return "pausado"
		elseif menuNoMeio(camera) then
			return "tire o menu do meio da tela"
		elseif agora < (tiro.pausarAte or 0) then
			return "trocando de arma"
		elseif giroTela.girando then
			return "dando a volta"
		elseif seguindo and miraDoJogo.virandoArma(seguindo.visao.fora) then
			return "virando a arma para o alvo"
		end

		if agora >= proximaBusca then
			proximaBusca = agora + 0.05
			if cfg.atirarDuplo then
				conferir(agora)
			end
			atual, motivo = nil, ""
			if cfg.atirar then
				atual, motivo = alvoNaMira(camera)
			end
			if cfg.atirarCirculo and not atual then
				atual, motivo = alvoNoCirculo(camera)
			end
		end
		if not atual then
			return agora < recadoAte and recado or motivo
		end

		local nome = atual.nome
		if agora >= proximo and not apertado and miraDoJogo.podeClicar() then
			if seguindo and miraDoJogo.foraDoCorpo(seguindo.visao) then
				return "trazendo a arma de volta para o alvo" -- o coice tirou ela do lugar
			end
			if cfg.atirarDuplo then
				prepararMarcas(agora)
			end
			if clicar(camera, agora) and cfg.atirarDuplo then
				fichas[atual.modelo] = {
					nome = nome,
					tiroEm = agora,
					esperaAte = agora + tempoDeResposta(),
					vidaAntes = lerVida(atual.modelo),
					tag = etiqueta(atual.modelo),
				}
				esperando = true
				atual, motivo, proximaBusca = nil, "vendo se acertou " .. nome, 0 -- já procura outro
			end
		end
		return falhou and "o executor não deixa clicar" or "atirando em " .. nome
	end

	-- Depois que a câmera do quadro já está pronta
	table.insert(conexoes, RunService.PreSimulation:Connect(function()
		local agora = os.clock()
		if apertado and (agora >= soltarEm or not tiro.ligado()) then
			soltarTiro()
		end
		if tiro.testarEm and agora >= tiro.testarEm then
			tiro.testarEm, tiro.testouEm = nil, agora
			local camera = workspace.CurrentCamera
			tiro.teste = menuNoMeio(camera) and "teste: tire o menu do meio da tela"
				or clicar(camera, agora) and "teste: clique enviado. A arma atirou?"
				or "teste: o executor não deixa clicar"
		end
		if tiro.testouEm and agora - tiro.testouEm < 4 then
			tiro.estado = tiro.teste -- 4 segundos parado, para não misturar com o tiro automático
		elseif tiro.ligado() then
			tiro.estado = atualizarTiro(agora)
		end
		if next(fichas) and not (tiro.ligado() and cfg.atirarDuplo) then
			fichas, vidas, recadoAte = {}, {}, 0 -- desligar e ligar recomeça
		end
	end))
	table.insert(conexoes, { Disconnect = soltarTiro }) -- não deixa o clique apertado ao fechar
end

---------------------------------------------------------------- SETA DE INIMIGO ATRÁS

-- Seta em volta do círculo, apontando para cada inimigo vivo atrás de você. Regra do usuário: não
-- mostrar quem está atrás de parede, em cima ou embaixo (outro andar).
do
	local MAXIMO = 4 -- setas ao mesmo tempo, dos mais perto
	local ANDAR = 7 -- studs de altura; quem só pulou ainda conta
	local JUNTO = math.rad(12) -- dois na mesma direção usam uma seta só
	local COR_PERTO, COR_MEIO, COR_LONGE = Color3.fromRGB(255, 60, 60), Color3.fromRGB(255, 150, 40), Color3.fromRGB(255, 220, 70)
	local raio = RaycastParams.new()
	raio.FilterType = Enum.RaycastFilterType.Exclude
	local perigos, proximaBusca = {}, 0 -- perigos = { raiz de cada inimigo }

	local setas = {}
	for i = 1, MAXIMO do
		local seta = criar("TextLabel", {
			Name = "Seta" .. i,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Size = UDim2.fromOffset(44, 44),
			Text = "▲",
			TextSize = 38,
			TextStrokeTransparency = 0.3,
			Visible = false,
		}, gui)
		local distancia = criar("TextLabel", {
			Name = "Distancia",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Size = UDim2.fromOffset(40, 18),
			TextSize = 14,
			TextStrokeTransparency = 0.3,
			Visible = false,
		}, gui)
		setas[i] = { seta = seta, distancia = distancia }
	end

	-- Ângulo em relação à frente da câmera: 0 = frente, positivo = direita, meia volta = atrás
	local function anguloDe(camera, minhaRaiz, posicao)
		local frente = camera.CFrame.LookVector * Vector3.new(1, 0, 1)
		if frente.Magnitude < 0.1 then
			frente = minhaRaiz.CFrame.LookVector * Vector3.new(1, 0, 1) -- olhando reto para cima ou para baixo
		end
		local rumo = (posicao - minhaRaiz.Position) * Vector3.new(1, 0, 1)
		if frente.Magnitude < 0.1 or rumo.Magnitude < 0.1 then
			return nil
		end
		local lado = frente.X * rumo.Z - frente.Z * rumo.X
		return math.atan2(lado, frente:Dot(rumo)), rumo.Magnitude
	end

	-- Dá para ver a cabeça ou o corpo dele a partir da sua cabeça?
	local function semParede(corpoMeu, minhaRaiz, raizDele, modelo)
		local cabecaMinha = corpoMeu:FindFirstChild("Head") or minhaRaiz
		local cabecaDele = modelo:FindFirstChild("Head")
		local olho = cabecaMinha.Position
		for _, parteDele in ipairs({ raizDele, cabecaDele }) do
			local ignorar = { corpoMeu, modelo, workspace.CurrentCamera }
			for _ = 1, 15 do
				raio.FilterDescendantsInstances = ignorar
				local toque = workspace:Raycast(olho, parteDele.Position - olho, raio)
				if not toque then
					return true
				end
				local parte = toque.Instance
				local dono = modeloAcima(parte)
				while dono and not dono:FindFirstChildOfClass("Humanoid") do
					dono = modeloAcima(dono.Parent) -- arma e acessório ficam em modelos dentro do corpo
				end
				if dono then
					table.insert(ignorar, dono) -- outra pessoa na frente não é parede
				elseif parte.Transparency >= 0.95 or not parte.CanCollide then
					table.insert(ignorar, parte)
				else
					break
				end
			end
		end
		return false
	end

	local function procurar(camera, corpoMeu, minhaRaiz)
		local achados = {}
		local function avaliar(raiz, modelo)
			local diferenca = raiz.Position - minhaRaiz.Position
			if diferenca.Magnitude > cfg.setaDistancia or math.abs(diferenca.Y) > ANDAR then
				return
			end
			local angulo = anguloDe(camera, minhaRaiz, raiz.Position)
			if angulo and math.abs(angulo) > math.pi / 2 and semParede(corpoMeu, minhaRaiz, raiz, modelo) then
				table.insert(achados, { raiz = raiz, angulo = angulo, distancia = diferenca.Magnitude })
			end
		end
		for _, outro in ipairs(Players:GetPlayers()) do
			if outro ~= jogador then
				local _, raiz = alvos.partes(outro)
				if raiz and not lados.aliado(outro) then
					avaliar(raiz, outro.Character)
				end
			end
		end
		for _, npc in ipairs(cfg.setaNpc and npcsVivos(camera) or {}) do
			if npc.raiz.Parent and not npc.duvida and not npc.aliado and not listaNegra.ignorado(npc) then
				avaliar(npc.raiz, npc.personagem)
			end
		end
		table.sort(achados, function(a, b)
			return a.distancia < b.distancia
		end)
		local escolhidos = {}
		for _, achado in ipairs(achados) do
			local repetido = false
			for _, outro in ipairs(escolhidos) do
				local entre = math.abs(achado.angulo - outro.angulo)
				repetido = repetido or math.min(entre, 2 * math.pi - entre) < JUNTO
			end
			if not repetido and #escolhidos < MAXIMO then
				table.insert(escolhidos, achado)
			end
		end
		return escolhidos
	end

	local function esconder(aPartirDe)
		for i = aPartirDe, MAXIMO do
			setas[i].seta.Visible, setas[i].distancia.Visible = false, false
		end
	end

	-- Procura 10 vezes por segundo e gira a seta em todos os quadros
	table.insert(conexoes, RunService.RenderStepped:Connect(function()
		local camera, corpoMeu = workspace.CurrentCamera, jogador.Character
		local minhaRaiz = corpoMeu and (corpoMeu:FindFirstChild("HumanoidRootPart") or corpoMeu.PrimaryPart)
		local humanoide = corpoMeu and corpoMeu:FindFirstChildOfClass("Humanoid")
		if not cfg.setaAtras or not camera or not minhaRaiz or humanoide and humanoide.Health <= 0 then
			if #perigos > 0 then
				perigos = {}
				esconder(1)
			end
			proximaBusca = 0
			return
		end
		if os.clock() >= proximaBusca then
			proximaBusca = os.clock() + 0.1
			perigos = alvos.euMorri() and {} or procurar(camera, corpoMeu, minhaRaiz)
			esconder(#perigos + 1)
		end

		local tela = camera.ViewportSize
		local centroX, centroY = miraDoJogo.centro(camera)
		-- fora do círculo, mas sem sair da tela
		local volta = math.min(math.max(cfg.tamanho / 2 + 30, 80), math.min(tela.X, tela.Y) / 2 - 45)
		for i, perigo in ipairs(perigos) do
			local angulo, distancia = anguloDe(camera, minhaRaiz, perigo.raiz.Position)
			local item = setas[i]
			item.seta.Visible, item.distancia.Visible = angulo ~= nil, angulo ~= nil
			if angulo then
				local cor = distancia <= cfg.setaDistancia * 0.4 and COR_PERTO
					or distancia <= cfg.setaDistancia * 0.7 and COR_MEIO or COR_LONGE
				local x, y = math.sin(angulo), -math.cos(angulo)
				item.seta.Position = UDim2.fromOffset(centroX + x * volta, centroY + y * volta)
				item.seta.Rotation = math.deg(angulo)
				item.seta.TextColor3 = cor
				item.distancia.Position = UDim2.fromOffset(centroX + x * (volta - 28), centroY + y * (volta - 28))
				item.distancia.Text = tostring(math.floor(distancia + 0.5))
				item.distancia.TextColor3 = cor
			end
		end
	end))
end

---------------------------------------------------------------- LOOP

-- Quando cada tarefa roda de novo. As pequenas se revezam, uma por quadro.
local relogio = { pulo = 0, esp = 0, camera = 0, vida = 0, bolinha = 0, fps = 0 }

local function abaAberta(aba)
	return corpo.Visible and aba.lista.Visible
end

-- PreSimulation roda depois dos controles do Roblox, então o pulo não é cancelado por eles
table.insert(conexoes, RunService.PreSimulation:Connect(function(dt)
	local agora = os.clock()
	andar.aplicar()
	antiFling.antes()
	pessoa.olharParaAlvo(dt)
	if cfg.arcoIris then
		linha.Color = Color3.fromHSV((agora * cfg.velocidade / 20) % 1, 1, 1)
	end
	if agora >= relogio.pulo then
		relogio.pulo = agora + 0.05
		local estado = atualizarPulo()
		if abaAberta(abaInicio) then
			statusTexto.Text = "Pulo: " .. estado
		end
	end

	if agora >= relogio.esp then
		relogio.esp = agora + (cfg.modoLeve and 0.25 or 0.15)
		if cfg.cameraSegue or cfg.olharPlayer or cfg.espAtivo or tiro.ligado()
			or (cfg.setaAtras and cfg.setaNpc) then
			avaliarCandidatos()
		end
		atualizarEsp()
	end
	if agora >= relogio.camera then
		relogio.camera = agora + (seguindo and 0.1 or 0.03)
		pessoa.aplicar()
		if alvos.lendoNomes and workspace.CurrentCamera then
			lados.aprenderSozinho(workspace.CurrentCamera)
		end
		local estado = atualizarAlvoDaCamera()
		listaNegra.atualizarBotao()
		if abaAberta(abaInicio) then
			if alvos.recado and agora < alvos.recado.ate and not alvos.travado() then
				estado = alvos.recado.texto
			end
			statusCamera.Text = "Olhar: " .. estado .. (seguindo and miraDoJogo.textoDoGiro(seguindo.visao.fora) or "")
			tiro.status.Text = "Tiro: " .. tiro.estado
			local noCirculo = alvos.noCirculo()
			lados.ultimo = noCirculo or lados.ultimo
			if noCirculo or lados.ultimoCorpo and not lados.ultimoCorpo.raiz.Parent then
				lados.ultimoCorpo = nil
			end
			lados.ultimoCorpo = not noCirculo and alvos.genteNoCirculo(workspace.CurrentCamera) or lados.ultimoCorpo
			lados.botao.Text = lados.texto()
			lados.resumo.Text = lados.resumir()
			antiFling.status.Text = "Protegido. Arremessos barrados: " .. antiFling.barrados
		end
	end

	if agora >= relogio.vida then
		relogio.vida = agora + (vidaHud.minimizado and 0.15 or abaAberta(abaExtra) and 0.3 or 1)
		vidaHud.atualizar()
	elseif agora >= relogio.bolinha then
		relogio.bolinha = agora + 0.3
		pcall(bolinhaDelta.atualizar) -- mexe em telas fora do jogo, então um erro aqui não pode parar o resto
	elseif agora >= relogio.fps then
		relogio.fps = agora + 1
		if abaAberta(abaExtra) then
			fps.status.Text = "FPS agora: " .. math.floor(fps.quadros / math.max(0.01, agora - fps.desde) + 0.5)
		end
		fps.quadros, fps.desde = 0, agora
	end

	if salvarEm and agora >= salvarEm then
		salvarAgora()
	end
end))

---------------------------------------------------------------- BOTÕES DO TOPO

local minimizado = false
minimizar.Activated:Connect(function()
	minimizado = not minimizado
	corpo.Visible = not minimizado
	painel.Size = UDim2.fromOffset(LARGURA, minimizado and ALTURA_TOPO or ALTURA)
	minimizar.Text = minimizado and "+" or "-"
	vidaHud.minimizado = minimizado
	vidaHud.atualizar()
end)

-- Limpeza: roda quando a interface é destruída (pelo X ou ao executar de novo)
gui.Destroying:Connect(function()
	for _, conexao in ipairs(conexoes) do
		conexao:Disconnect()
	end
	RunService:UnbindFromRenderStep(NOME_RENDER)
	if salvarEm then
		salvarAgora() -- não perde a última mudança
	end
	for _, marcador in pairs(marcadores) do
		apagarMarcador(marcador) -- também devolve os nomes do Roblox
	end
	andar.devolver()
	antiFling.desligar()
	pararDeSeguir() -- devolve a câmera do jogo
	pessoa.modo = nil
	pessoa.virarCorpo()
	pessoa.soltarCorpo()
	pessoa.devolver()
	bolinhaDelta.restaurar()
	pastaEsp:Destroy()
	guiEsp:Destroy()
end)

-- X: apaga tudo
fechar.Activated:Connect(function()
	cfg.fechado = true
	salvarAgora()
	gui:Destroy()
end)

mostrarAba("Início")
atualizarTudo()
gui.Parent = playerGui
