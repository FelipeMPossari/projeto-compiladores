1. Relatório (Conteúdo para o PDF)
Você pode copiar este texto e colar em um editor (Word, Google Docs, etc.) para gerar o seu PDF.

1.A. Descrição Formal da Gramática (GLC)
Uma Gramática Livre de Contexto (GLC) é formalmente definida por uma 4-tupla G = {V, T, P, S}.

1. T: Conjunto de Terminais
Este é o alfabeto da gramática, composto pelos tokens definidos no analisador léxico (lexer.l).

T = { K_FULL , K_BROKEN , K_SYMBOL , K_TEXT , K_SWITCH , K_REPEAT , K_DURING , K_IN , K_CASE , K_ELSE , K_AND , K_OR , K_NOT , K_FUNC , K_RETURN , T_BOOL_TRUE , T_BOOL_FALSE , T_NUM_FLOAT , T_NUM_INT , T_CHAR , T_STRING , T_VAR , T_FUNC_ID , T_ASSIGN , T_POW , T_LE , T_GE , T_EQ , T_LT , T_GT , T_TIMES , T_PLUS , T_MINUS , T_DIV , T_MOD , T_LPAREN , T_RPAREN , T_LBRACE , T_RBRACE , T_LBRACK , T_RBRACK , T_COMMA , T_COLON, T_SEMI, T_DOT }

(Nota: Embora todos sejam terminais do léxico , a gramática atual foca em um subconjunto para as regras de declaração de variável, atribuição, seleção, repetição e expressões).

2. V: Conjunto de Não-Terminais
Estes são os símbolos que representam as estruturas sintáticas da linguagem.

V = { programa, lista_comandos, comando, declaracao_variavel, tipo, comando_atribuicao, comando_selecao, bloco_comandos, comando_repeticao, atribuicao_simples, expressao, atomo }

3. S: Símbolo Inicial
O símbolo inicial da gramática é programa.

S = programa

4. P: Regras de Produção
(Usamos ::= para "é definido como" e ε para "vazio").

programa ::= lista_comandos

lista_comandos ::= lista_comandos comando | ε

comando ::= declaracao_variavel | comando_atribuicao | comando_selecao | comando_repeticao | bloco_comandos

bloco_comandos ::= T_LBRACE lista_comandos T_RBRACE

declaracao_variavel ::= tipo T_VAR T_DOT

tipo ::= K_FULL | K_BROKEN | K_SYMBOL | K_TEXT | K_SWITCH

comando_atribuicao ::= T_VAR T_ASSIGN expressao T_DOT

comando_selecao ::= K_IN K_CASE T_LPAREN expressao T_RPAREN bloco_comandos

comando_selecao ::= K_IN K_CASE T_LPAREN expressao T_RPAREN bloco_comandos K_ELSE bloco_comandos

comando_repeticao ::= K_DURING T_LPAREN expressao T_RPAREN bloco_comandos

comando_repeticao ::= K_REPEAT T_LPAREN atribuicao_simples T_SEMI expressao T_SEMI atribuicao_simples T_RPAREN bloco_comandos

atribuicao_simples ::= T_VAR T_ASSIGN expressao

expressao ::= expressao K_OR expressao

expressao ::= expressao K_AND expressao

expressao ::= K_NOT expressao

expressao ::= expressao T_LE expressao

expressao ::= expressao T_GE expressao

expressao ::= expressao T_EQ expressao

expressao ::= expressao T_LT expressao

expressao ::= expressao T_GT expressao

expressao ::= expressao T_PLUS expressao

expressao ::= expressao T_MINUS expressao

expressao ::= expressao T_TIMES expressao

expressao ::= expressao T_DIV expressao

expressao ::= expressao T_MOD expressao

expressao ::= expressao T_POW expressao

expressao ::= T_MINUS expressao (Menos Unário)

expressao ::= T_LPAREN expressao T_RPAREN

expressao ::= atomo

atomo ::= T_VAR | T_NUM_INT | T_NUM_FLOAT | T_BOOL_TRUE | T_BOOL_FALSE | T_CHAR | T_STRING

1.B. Manual do Usuário
Este manual descreve a sintaxe da linguagem reconhecida pelo analisador.

1. Comentários
Qualquer texto em uma linha após // é ignorado. Qualquer texto entre /* e */ é ignorado.

2. Declaração de Variáveis
Variáveis devem começar com v. A declaração segue o formato: tipo nome_da_variavel. (terminando com ponto).

Tipos Válidos:


full: Para números inteiros.


broken: Para números de ponto flutuante.


switch: Para valores booleanos (on/off).


symbol: Para caracteres únicos.


text: Para strings.

Exemplo:

full vidade.
switch vativo.
3. Atribuição
A atribuição usa o operador <- e também deve terminar com um ponto.

Exemplo:

vidade <- 25.
vativo <- on.
4. Expressões
A linguagem suporta expressões aritméticas e lógicas complexas.


Aritméticas: + (soma), - (subtração), x (multiplicação), / (divisão), % (resto) , xx (potência).



Lógicas: and, or, not .


Relacionais: >, <, >=, <=, == .

Literais: 10 (Inteiro), 3.14 (Real), on/off (Booleano), 'c' (Char), "texto" (String).

Exemplo de Expressão:

vresultado <- (vidade + 10) x 2.
vcondicao <- vidade > 18 and vativo == on.
5. Estruturas de Controle
Comando de Seleção (if/else)
Usa-se in case (para 'if') e else . O corpo do comando deve estar entre chaves { }.

Exemplo:

in case (vidade > 18) {
    vmaior <- on.
} else {
    vmaior <- off.
}
Comando de Repetição (while)
Usa-se during (para 'while').

Exemplo:

full vcontador.
vcontador <- 10.
during (vcontador > 0) {
    vcontador <- vcontador - 1.
}
Comando de Repetição (for)
Usa-se repeat (para 'for'). A sintaxe exige uma inicialização, uma condição e um incremento, separados por ponto e vírgula (;).

Exemplo:

full vi.
repeat (vi <- 0; vi < 10; vi <- vi + 1) {
    // Código do loop
}