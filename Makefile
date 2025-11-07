# = = = = = = = = = = = = = = = = = = = = = = = =
# ARQUIVO: Makefile (SUBSTITUIR O ANTIGO)
# = = = = = = = = = = = = = = = = = = = = = = = =

# Compilador, flags, e ferramentas
CC = gcc
CFLAGS = -Wall -Wextra -O2
LEX = flex
BISON = bison
# Flags do Bison:
# -d:               Gera o arquivo de header (.h)
# --defines=...:    Nomeia o arquivo de header
# -o ...:           Nomeia o arquivo C de saída
BISON_FLAGS = -d --defines=$(SRC_DIR)/tokens.h -o $(PARSER_C)

# Diretórios
SRC_DIR = src
BUILD_DIR = build

# Arquivos Fonte
LEXER_SRC = $(SRC_DIR)/lexer.l
PARSER_SRC = $(SRC_DIR)/parser.y
MAIN_SRC = $(SRC_DIR)/main.c

# Arquivos Gerados (colocados no SRC_DIR para #includes)
LEXER_C = $(SRC_DIR)/lexer.c
PARSER_C = $(SRC_DIR)/parser.c
PARSER_H = $(SRC_DIR)/tokens.h

# Binário final
BIN = $(BUILD_DIR)/analisador

# Alvo padrão
all: $(BIN)

# Compila o binário final
# O seu main.c  agora é o ponto de entrada, não precisa mais de -lfl
$(BIN): $(PARSER_C) $(LEXER_C) $(MAIN_SRC)
	mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) $(MAIN_SRC) $(PARSER_C) $(LEXER_C) -o $(BIN)

# 1. Gera o parser C (parser.c) E o header (tokens.h)
# (parser.c e tokens.h são criados juntos)
$(PARSER_C) $(PARSER_H): $(PARSER_SRC)
	@echo "Gerando Parser (Bison)..."
	$(BISON) $(BISON_FLAGS) $(PARSER_SRC)

# 2. Gera o lexer C (lexer.c)
# (Esta regra SÓ roda DEPOIS que tokens.h existir)
$(LEXER_C): $(LEXER_SRC) $(PARSER_H)
	@echo "Gerando Lexer (Flex)..."
	$(LEX) -o $(LEXER_C) $(LEXER_SRC)

# Executa com arquivo de exemplo (o seu Makefile  antigo usava esse caminho)
run: all
	./$(BIN) examples/input_correto.txt

# Limpa build
clean:
	@echo "Limpando arquivos gerados..."
	rm -rf $(BUILD_DIR) $(LEXER_C) $(PARSER_C) $(PARSER_H)

.PHONY: all run clean