# Descrição da Linguagem Regular

Este documento descreve as **regras léxicas** (expressões regulares) da linguagem em estágio inicial, conforme implementado no analisador léxico em Flex (`lexer.l`).

---

## 1. Identificadores

### Variáveis
- **Definição:** devem começar com `v` seguido de letras, dígitos ou `_`.
- **Expressão regular:** v[a-zA-Z0-9_]*
- **Exemplos válidos:** `v1`, `vnome`, `vABC_123`
- **Exemplo inválido:** `nome`, `_v123`

### Funções
- **Definição:** devem começar com `f` seguido de letras, dígitos ou `_`.
- **Expressão regular:** f[a-zA-Z0-9_]*
- **Exemplos válidos:** `fsoma`, `f1teste`
- **Exemplo inválido:** `funcao`, `soma`

---

## 2. Palavras-chave (reservadas)

### Tipos
- `full` → inteiro  
- `broken` → ponto flutuante  
- `symbol` → caractere  
- `text` → string  
- `switch` → booleano (tipo)

### Laços
- `repeat` → laço `for`  
- `during` → laço `while`

### Fluxo
- `in case` → if  
- `else` → else

### Lógicos
- `and`  
- `or`  
- `not`

### Funções
- `func` → declaração de função  
- `return` → retorno de função

> **Obs.:** palavras-chave são reconhecidas **antes** de identificadores no analisador léxico.

---

## 3. Literais

### Números
- **Inteiros:** [0-9]+
- Ex.: `0`, `123`, `42`

- **Reais (floats):**  [0-9]+"."[0-9]+
- Ex.: `3.14`, `0.5`, `42.0`  
(não aceita `3.` nem `.5` na versão atual)

### Caracteres
- **Definição:** um caractere entre aspas simples `' '` ou um escape válido.  
- **Expressão regular:** '([^\'\n]|\["\ntr'])'
- **Exemplos válidos:** `'a'`, `'\n'`, `'\\'`, `'\"'`  
- **Exemplos inválidos:** `'ab'`, `''`, `'x`  

- **Erro específico:** se houver **quebra de linha** antes de fechar a aspa: [linha N] ERRO LEX: CHAR NAO FECHADO

### Strings
- **Definição:** sequência entre aspas duplas `" "`, permitindo escapes.  
- **Expressões regulares:**
- String válida:
  ```
  \"([^\\\"\n]|\\.)*\"
  ```
- Erro (não fechada, quebra de linha):
  ```
  \"([^\\\"\n]|\\.)*\n
  ```
- Erro (não fechada, fim de arquivo):
  ```
  \"([^\\\"\n]|\\.)*$
  ```
- **Exemplos válidos:** `"abc"`, `"linha\nnova"`, `"\"aspas\" dentro"`  
- **Exemplo inválido:** `"sem fim`  

- **Erros reportados:**
- `[linha N] ERRO LEX: STRING NAO FECHADA`
- `[linha N] ERRO LEX: STRING NAO FECHADA NO EOF`

### Booleanos (literais)
- `on` → verdadeiro  
- `off` → falso

---

## 4. Operadores

### Aritméticos
- `+` soma  
- `-` subtração  
- `x` multiplicação  
- `/` divisão  
- `%` resto  
- `xx` potência

### Relacionais
- `<`  
- `>`  
- `<=`  
- `>=`  
- `==`

### Atribuição
- `<-`

---

## 5. Pontuação e Separadores
- `(` `)`  
- `{` `}`  
- `[` `]`  
- `,`  
- `:`  
- `;`  
- `.` (fim de instrução)

---

## 6. Espaços e Comentários
- **Espaços em branco:** ignorados (`[ \t\r]+`)  
- **Quebra de linha:** conta linhas para mensagens (`\n`)  
- **Comentários:**
- de linha: `// ...`  
- de bloco: `/* ... */` (não aninhados)

---

## 7. Erros Léxicos

O analisador léxico gera mensagens específicas:
- Caractere inesperado:
[linha N] ERRO LEX: caractere inesperado 'X'
- Char não fechado:
[linha N] ERRO LEX: CHAR NAO FECHADO
- String não fechada:
[linha N] ERRO LEX: STRING NAO FECHADA
- String não fechada no fim do arquivo:
[linha N] ERRO LEX: STRING NAO FECHADA NO EOF
- Escape inválido dentro de string (não implementado ainda).

---





