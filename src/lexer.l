%option noyywrap
%option yylineno
%option nounput
%option noinput
%x STRING


%{
#include <stdio.h>
#include "tokens.h"

static void print_token(const char* name, const char* lexeme) {
  printf("[linha %d] %-12s '%s'\n", yylineno, name, lexeme);
}

/* Para erro de string não fechada */
static int str_start_line = 0;
%}

/* ===== Definições (macros de padrões) ===== */
WS        [ \t\r]+
DIG       [0-9]
INT       {DIG}+
FLOAT     {DIG}+"."{DIG}+              
ESCAPE    \\(["\\ntr'])
CHAR_OK   \'([^\\'\n]|{ESCAPE})\'
ID_VAR    v[a-zA-Z0-9_]*
ID_FUNCID f[a-zA-Z0-9_]*
STRING    \"([^\\\"\n]|\\.)*\"

%%

{WS}                   ;
\n                     ;

"//".*                 ;
"/*"([^*]|\*+[^*/])*"\*/" ;

"full"                 { print_token("K_FULL",   yytext); return K_FULL;   }
"broken"               { print_token("K_BROKEN", yytext); return K_BROKEN; }
"symbol"               { print_token("K_SYMBOL", yytext); return K_SYMBOL; }
"text"                 { print_token("K_TEXT",   yytext); return K_TEXT;   }
"switch"               { print_token("K_SWITCH", yytext); return K_SWITCH; }

"repeat"               { print_token("K_REPEAT", yytext); return K_REPEAT; }
"during"               { print_token("K_DURING", yytext); return K_DURING; }

"in"                   { print_token("K_IN",     yytext); return K_IN;     }
"case"                 { print_token("K_CASE",   yytext); return K_CASE;   }
"else"                 { print_token("K_ELSE",   yytext); return K_ELSE;   }

"and"                  { print_token("K_AND",    yytext); return K_AND; }
"or"                   { print_token("K_OR",     yytext); return K_OR; }
"not"                  { print_token("K_NOT",    yytext); return K_NOT; }

"func"                 { print_token("K_FUNC",   yytext); return K_FUNC; }
"return"               { print_token("K_RETURN", yytext); return K_RETURN; }

"on"                   { print_token("BOOL_TRUE",  yytext); return T_BOOL_TRUE;  }
"off"                  { print_token("BOOL_FALSE", yytext); return T_BOOL_FALSE; }

{ID_VAR}               { print_token("VAR",      yytext); return T_VAR;     }
{ID_FUNCID}            { print_token("FUNC_ID",  yytext); return T_FUNC_ID; }

{FLOAT}                { print_token("NUM_FLOAT", yytext); return T_NUM_FLOAT; }
{INT}                  { print_token("NUM_INT",   yytext); return T_NUM_INT;  }

{CHAR_OK}              { print_token("CHAR",      yytext); return T_CHAR;     }
\'([^\\'\n]|{ESCAPE})*\n  { fprintf(stderr, "[linha %d] ERRO LEX: CHAR NAO FECHADO\n", yylineno); }

{STRING}   { print_token("STRING", yytext); return T_STRING; }
\"([^\\\"\n]|\\.)*\n   { fprintf(stderr, "[linha %d] ERRO LEX: STRING NAO FECHADA\n", yylineno); }
\"([^\\\"\n]|\\.)*$    { fprintf(stderr, "[linha %d] ERRO LEX: STRING NAO FECHADA NO EOF\n", yylineno); }

"xx"                   { print_token("POW",    yytext); return T_POW; }
"<-"                   { print_token("ASSIGN", yytext); return T_ASSIGN; }

"<="                   { print_token("LE",     yytext); return T_LE; }
">="                   { print_token("GE",     yytext); return T_GE; }
"=="                   { print_token("EQ",     yytext); return T_EQ; }

"<"                    { print_token("LT",     yytext); return T_LT; }
">"                    { print_token("GT",     yytext); return T_GT; }

"x"                    { print_token("TIMES",  yytext); return T_TIMES; }
"+"                    { print_token("PLUS",   yytext); return T_PLUS; }
"-"                    { print_token("MINUS",  yytext); return T_MINUS; }
"/"                    { print_token("DIV",    yytext); return T_DIV; }
"%"                    { print_token("MOD",    yytext); return T_MOD; }

"("                    { print_token("LPAREN", yytext); return T_LPAREN; }
")"                    { print_token("RPAREN", yytext); return T_RPAREN; }
"{"                    { print_token("LBRACE", yytext); return T_LBRACE; }
"}"                    { print_token("RBRACE", yytext); return T_RBRACE; }
"["                    { print_token("LBRACK", yytext); return T_LBRACK; }
"]"                    { print_token("RBRACK", yytext); return T_RBRACK; }
","                    { print_token("COMMA",  yytext); return T_COMMA; }
":"                    { print_token("COLON",  yytext); return T_COLON; }
";"                    { print_token("SEMI",   yytext); return T_SEMI; }
"."                    { print_token("DOT",    yytext); return T_DOT; }

.                      {
                         fprintf(stderr, "[linha %d] ERRO LEX: caractere inesperado '%s'\n",
                                 yylineno, yytext);
                       }

%%