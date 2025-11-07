/* = = = = = = = = = = = = = = = = = = = = = = = =
 * ARQUIVO BISON: src/parser.y
 * = = = = = = = = = = = = = = = = = = = = = = = = */

%{
#include <stdio.h>
extern int yylex(void);       /* Pega o lexer do Flex */
extern int yylineno;          /* Pega o número da linha do Flex */
void yyerror(const char *s);  /* Nossa função de erro */
%}

/*
 * Esta diretiva é MUITO IMPORTANTE.
 * Ela diz ao Bison para criar o arquivo "tokens.h",
 * que o seu lexer.l  já está esperando.
 */
%defines "src/tokens.h"

/* ===== 1. DECLARAÇÃO DOS TERMINAIS (Tokens) ===== */
/* Todos estes vêm do seu lexer.l */

/* Palavras-chave de Tipo [cite: 7, 9-12] */
%token K_FULL K_BROKEN K_SYMBOL K_TEXT K_SWITCH

/* Palavras-chave de Controle [cite: 13, 14, 15, 16, 17] */
%token K_REPEAT K_DURING K_IN K_CASE K_ELSE

/* Palavras-chave Lógicas [cite: 18-20] */
%token K_AND K_OR K_NOT

/* Palavras-chave de Função [cite: 21, 22] */
%token K_FUNC K_RETURN

/* Literais [cite: 23, 24, 27-30] */
%token T_BOOL_TRUE T_BOOL_FALSE
%token T_NUM_FLOAT T_NUM_INT T_CHAR T_STRING

/* Identificadores [cite: 25, 26] */
%token T_VAR T_FUNC_ID

/* Operadores de Atribuição e Potência [cite: 33, 34] */
%token T_ASSIGN T_POW

/* Operadores Relacionais [cite: 35-39] */
%token T_LE T_GE T_EQ T_LT T_GT

/* Operadores Aritméticos [cite: 40-44] */
%token T_TIMES T_PLUS T_MINUS T_DIV T_MOD

/* Pontuação [cite: 45-51] */
%token T_LPAREN T_RPAREN T_LBRACE T_RBRACE T_LBRACK T_RBRACK
%token T_COMMA T_COLON T_SEMI T_DOT

/* ===== 2. PRECEDÊNCIA E ASSOCIATIVIDADE ===== */
/* (De menor para maior precedência) */
%left K_OR
%left K_AND
%right K_NOT
%nonassoc T_LE T_GE T_EQ T_LT T_GT  /* Relacionais não são associativos */
%left T_PLUS T_MINUS
%left T_TIMES T_DIV T_MOD
%right T_POW                        /* Potência "xx" [cite: 33] é à direita */
%right UMINUS                      /* Precedência para menos unário */

/* ===== 3. SÍMBOLO INICIAL ===== */
%start programa

%%
/* = = = = = = = = = = = = = = = = = = = = = = = =
 * 4. REGRAS DE PRODUÇÃO (A GLC)
 * = = = = = = = = = = = = = = = = = = = = = = = = */

/* Um programa é uma lista de comandos */
programa:
    lista_comandos
    ;

lista_comandos:
    /* vazio */
    | lista_comandos comando
    ;

/* Definição de um 'comando' (instrução) */
comando:
    declaracao_variavel
    | comando_atribuicao
    | comando_selecao
    | comando_repeticao
    | bloco_comandos
    /* | declaracao_funcao ... (você pode adicionar isso) */
    ;

/* (A) Declaração de Variável */
declaracao_variavel:
    tipo T_VAR T_DOT
    ;

/* Não-terminal auxiliar para os tipos */
tipo:
    K_FULL
    | K_BROKEN
    | K_SYMBOL
    | K_TEXT
    | K_SWITCH
    ;

/* (B) Comando de Atribuição */
comando_atribuicao:
    T_VAR T_ASSIGN expressao T_DOT
    ;

/* (C) Comando de Seleção (in case...else) */
comando_selecao:
    K_IN K_CASE T_LPAREN expressao T_RPAREN bloco_comandos
    | K_IN K_CASE T_LPAREN expressao T_RPAREN bloco_comandos K_ELSE bloco_comandos
    ;

/* Bloco de comandos (código entre { ... }) */
bloco_comandos:
    T_LBRACE lista_comandos T_RBRACE
    ;

/* (D) Comando de Repetição (during, repeat) */
comando_repeticao:
    /* 'during' (while) */
    K_DURING T_LPAREN expressao T_RPAREN bloco_comandos

    /* 'repeat' (for), usando T_SEMI [cite: 51] como separador */
    | K_REPEAT T_LPAREN atribuicao_simples T_SEMI expressao T_SEMI atribuicao_simples T_RPAREN bloco_comandos
    ;

/* Atribuição sem o T_DOT[cite: 51], para usar dentro do 'repeat' */
atribuicao_simples:
    T_VAR T_ASSIGN expressao
    ;

/* (E) Expressões Aritméticas/Lógicas */
expressao:
    expressao K_OR expressao
    | expressao K_AND expressao
    | K_NOT expressao
    | expressao T_LE expressao
    | expressao T_GE expressao
    | expressao T_EQ expressao
    | expressao T_LT expressao
    | expressao T_GT expressao
    | expressao T_PLUS expressao
    | expressao T_MINUS expressao
    | expressao T_TIMES expressao
    | expressao T_DIV expressao
    | expressao T_MOD expressao
    | expressao T_POW expressao
    | T_MINUS expressao %prec UMINUS  /* Menos unário (ex: x <- -5) */
    | T_LPAREN expressao T_RPAREN
    | atomo
    ;

/* Valores atômicos (o fim da recursão da expressão) */
atomo:
    T_VAR
    | T_NUM_INT
    | T_NUM_FLOAT
    | T_BOOL_TRUE
    | T_BOOL_FALSE
    | T_CHAR
    | T_STRING
    /* Você pode adicionar chamadas de função, acesso a array, etc. aqui */
    /* ex: T_FUNC_ID T_LPAREN T_RPAREN */
    ;

%%
/* = = = = = = = = = = = = = = = = = = = = = = = =
 * 5. CÓDIGO C AUXILIAR
 * = = = = = = = = = = = = = = = = = = = = = = = = */

/*
 * O seu 'lexer.l'  já inclui o 'tokens.h'
 * e o 'parser.y' (este arquivo) gera o 'parser.c'
 * que contém o 'main()'.
 *
 * No entanto, o seu Makefile antigo  aponta para um
 * 'main.c'  separado. Vamos substituir esse 'main.c' 
 * por um novo (veja o próximo passo).
 */

/* Função de erro que o Bison chama */
void yyerror(const char *s) {
    fprintf(stderr, "[linha %d] ERRO SINTÁTICO: %s\n", yylineno, s);
}

/*
 * NOTA: O 'main' FOI MOVIDO para 'src/main.c' para
 * manter o código C separado do código da gramática,
 * assim como seu Makefile original  sugere.
 */