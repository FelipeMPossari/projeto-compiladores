/* = = = = = = = = = = = = = = = = = = = = = = = =
 * ARQUIVO C: src/main.c (SUBSTITUIR O ANTIGO)
 * = = = = = = = = = = = = = = = = = = = = = = = = */

#include <stdio.h>

/* Funções geradas pelo Flex e Bison */
extern int yyparse(void);
extern FILE *yyin; /* O arquivo de entrada que o Flex usa */

int main(int argc, char **argv) {
    
    if (argc > 1) {
        /* Se o usuário passou um arquivo (ex: ./parser examples/teste.txt) */
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            fprintf(stderr, "Erro: não foi possível abrir o arquivo '%s'\n", argv[1]);
            return 1;
        }
    } else {
        /* Se nenhum arquivo foi passado, lê da entrada padrão (teclado) */
        printf("Lendo da entrada padrão (stdin)...\n");
        printf("Use Ctrl+D (Linux) ou Ctrl+Z (Windows) para finalizar.\n");
    }

    /*
     * Chama o analisador sintático (yyparse).
     * O yyparse() automaticamente chama o yylex() (seu lexer)
     * sempre que precisar de um novo token.
     */
    if (yyparse() == 0) {
        printf("\nAnálise Sintática CONCLUÍDA SEM ERROS.\n");
    } else {
        printf("\nAnálise Sintática FALHOU.\n");
    }

    /* Fecha o arquivo se ele foi aberto */
    if (yyin && yyin != stdin) {
        fclose(yyin);
    }
    
    return 0;
}