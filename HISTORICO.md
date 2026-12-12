# Tetris Wave — histórico de pedidos e mudanças

Sessão de 12/12/2026 com o Claude Code, depois do primeiro teste no hardware real.
Os pedidos estão como foram escritos. As sessões anteriores (commits "nao testada" e
"3 musicas") não estão registradas aqui.

---

## 1. Correções depois do teste no hardware real

> O jogo aqui já foi testado no hardware real e está funcionando bem. localizei poucos bugs. Quando o jogador perde, a palavra fim é escrita em cima do título TETRIS, gerando a palavra FIMRIS. Fica escrito WAVE embaixo do TETRIS, creio que podemos escrever como TETRIS WAVE.  Um outro bug é que o recorde parece exibir um número muito grande, sem sentido. A tela acionada por esc "TESTE DE SOM", creio não ser mais necessária, porque tudo deve ser feito na tela do jogo.  "STOP" para sair para o basic, não faz muito sentido, então pode tirar, assim, a área do jogo pode descer uma linha (acho que até mais).  Seria bom uma fonte melhor para jogo, "mais grossa" que é bem comum em jogos de MSX. A area do jogo centralizada vai ficar melhor. As cores, incluindo dos blocos e texto e a moldura da área de jogo estão muito boas, realmente uma boa combinação.

- **Recorde gigante:** o crt0 do MSXgl não zera a RAM, e no MSX real as globais começavam com lixo. O `main` passou a zerar recorde, placar, nível, linhas e estados.
- **"FIMRIS":** "FIM DE JOGO" passou para uma caixa sobre o poço, com "NOVO RECORDE" quando for o caso.
- **Título:** passou a ser "TETRIS WAVE" numa linha, centralizado.
- **Removidos:** a tela "TESTE DE SOM" e o STOP para o BASIC.
- **Layout:** o poço ficou centralizado, com painéis dos dois lados, a música no rodapé e a pausa como caixa sobre o poço.
- **Fonte:** trocada pela Carwar do MSXgl, mais grossa.
- **Cores:** mantidas.

## 2. Letras cortadas

> Essa fonte é do msxgl ? O efeito ficou um pouco estranho porque ela é bem larga, então se os caracteres nao são posicionados corretamente, eles ficam horizontalmente truncados, que é o que está acontecendo. Parece ser uma boa fonte, mas para ter certeza precisa acertar a posição. Entre Tetris e wave deixe o espaço de somente uma letra.

- **Causa:** com `CompileSkipOld = true`, o `print.rel` não foi recompilado depois da mudança para `PRINT_WIDTH_8`, e cada letra era desenhada com só 6 dos 8 pixels.
- **Correção:** os módulos foram recompilados.
- **Efeito colateral:** os `.rel` antigos vinham de outra instalação do MSXgl. A chamada `PSG_Initialize()`, que não existe no 1.5.0, foi removida.

## 3. Aviso do PSG no openMSX

> Tive um warning do openmsx sobre direções de porta inseguras do psg

- **Causa:** o `PSG_SetMixer` do MSXgl 1.5.0 inverte o valor, e isso trocava as direções das portas A e B.
- **Correção:** o registrador 7 passou a ser gravado direto, com porta B como saída e porta A como entrada.
- **Teste:** no openMSX, o registrador ficou em 0xBF em silêncio e em 0xBE durante o bipe.

## 4. Bargraph (feito e desfeito)

> Acho que pode tirar o "joystick porta 1". Sobraria processamento para termos um bargraph simples na lateral direita embaixo ?

- **Como ficou:** a porta 92h só recebe comandos, então o MSX não consegue ler o volume da música. O bargraph usou níveis calculados dos WAV no PC e guardados na ROM (11 KB).

> Não. Deixa pra lá. Vamos desfazer isso.  Vamos só tirar o texto do joystick.

- **Resultado:** o bargraph foi removido por inteiro. Ficou só a retirada de "JOYSTICK PORTA 1".

## 5. M e W, painel da abertura

> Algumas letras mais largas como M e W ainda estão truncadas. Porque está escrito "GIRA" e "CIMA" ?

- **Fonte:** voltou à Carwar original. O redesenho de M, N e W tinha sido feito enquanto as letras ainda saíam cortadas.
- **Painel:** a abertura passou a mostrar tecla e ação na mesma linha.

> Algumas fontes as vezes exigem espaçamento maior. Agora, o M e o W são os originais da fonte do msxgl?

- **Resposta:** sim. No SCREEN 5, o próximo avanço possível seria de 10 px, mas isso não coube no layout, e o espaçamento ficou como estava.

> Está ok. Tire essas palavras "CIMA" e "GIRA", que ficaram sem função.  Provavelmente eram para indicar para usar o espaço ou o trigger para girar a peça, mas sem dúvida não podem ficar ali

- **Resultado:** "CIMA GIRA" removido.

> Quantos pixels tem entre a lateral e a area do jogo ?

- **Resposta:** 84 px de cada lado. O poço fica em x 88 a 167, com moldura de 4 px.

## 6. Nível inicial

> Testado. Está perfeito. Vamos colocar uma opção para o jogador escolher o nivel inicial.

- **Resultado:** na abertura, esquerda e direita escolhem o nível de 1 a 10, mostrado como "< 1 >". A partida começa nele.

## 7. Comparação com versões de campeonato

> Como o nosso tetris se compara as versões que são usadas em campeonatos oficiais ?

- **Resposta:** está muito perto do NES (CTWC) em poço, sorteio, pontos, velocidade e regra de nível. As diferenças eram o giro só horário, a repetição mais rápida, o empurrão na parede e a velocidade máxima mais cedo. As versões modernas (Tetris Guideline) são outro jogo.

## 8. Giro nos dois sentidos

> Seria até fácil implementar rodar nos dois sentidos. O joystick do msx tem dois triggers. No teclado teria que escolher uma tecla além do espaço. A minha tendência é escolher entre B, rgra e lgra (por ergonomia). Há alguma vantagem entre elas sobre o ponto de vista técnico de hardware de msx ?

- **Resposta:** LGRA (GRAPH, linha 6, bit 2). Existe em todo MSX na mesma posição e não gera caractere. RGRA ocupa a posição de CODE/KANA, que nas máquinas japonesas liga o modo kana. B está na mesma coluna da seta direita e pode formar tecla fantasma.

> Sim, vamos experimentar isso.

- **Resultado:** GRAPH e o gatilho 2 giram no sentido anti-horário. Espaço, cima e o gatilho 1 continuam no sentido horário.

> O jogador já pode escolher o nivel de inicio também ?
>
> Isso é igual a versãl do nes ?
>
> mas como o jogador alter o nivel no inicio ?

- **Respostas:** sim. Velocidade, pontos e o primeiro aumento de nível são iguais ao NES com níveis 0 a 9; a numeração aqui vai de 1 a 10, e não há o atalho de +10 do NES. Para escolher, use as setas na abertura.

## 9. Estatística das peças

> O jogo do nes exibe estatistica dos blocos. Achei legal.  Gostaria de fazer isso no canto esquerdo embaixo. Podemos subir os testos do F1, m musica e esc sai. Porém não há muito espaço, então seria possível escrever com uma fonte menor. O desenho dos blocos, também nao sei se cabem. É preciso avaliar antes. A contagem deve ser três digitos.

- **Avaliação:** cabe com a fonte normal e com as peças desenhadas em quadradinhos de 4 px. Duas opções foram apresentadas.

> ah, eu escrevi errado, eu quis mesmo dizer na direita, subindo os textos desse lado e não tem problema ficar diferente do NES, isso é até melhor.

- **Resultado:** F1, M e ESC subiram para logo abaixo da peça seguinte. Embaixo deles ficaram as 7 peças em miniatura, com contagem de 3 dígitos (y 124 a 186). A contagem soma ao entrar no poço, zera a cada partida e para em 999.

## 10. Documentação

> ok, vamos finalizar documentando tudo, inclusive os prompts.

- **Resultado:** `LEIA-ME.txt` reescrito (compilar, música, controles, telas, jogabilidade, comparação com o NES e notas técnicas) e este `HISTORICO.md` criado.
