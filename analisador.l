%{
#include <stdio.h>

/* Evita erro no Windows */
int yywrap(void) { return 1; }
%}

DIGITO      [0-9]
LETRA       [a-zA-Z]
ID          {LETRA}({LETRA}|{DIGITO})*

%%

"int"           { printf("PALAVRA_RESERVADA: int\n"); }
"float"         { printf("PALAVRA_RESERVADA: float\n"); }
"if"            { printf("PALAVRA_RESERVADA: if\n"); }
"return"        { printf("PALAVRA_RESERVADA: return\n"); }

">="            { printf("OPERADOR_RELACIONAL: >=\n"); }
"<="            { printf("OPERADOR_RELACIONAL: <=\n"); }
"=="            { printf("OPERADOR_RELACIONAL: ==\n"); }
"!="            { printf("OPERADOR_RELACIONAL: !=\n"); }

"+"             { printf("OPERADOR_ARITMETICO: +\n"); }
"-"             { printf("OPERADOR_ARITMETICO: -\n"); }
"*"             { printf("OPERADOR_ARITMETICO: *\n"); }
"/"             { printf("OPERADOR_ARITMETICO: /\n"); }
"="             { printf("OPERADOR_ATRIBUICAO: =\n"); }

"("             { printf("DELIMITADOR: (\n"); }
")"             { printf("DELIMITADOR: )\n"); }
"{"             { printf("DELIMITADOR: {\n"); }
"}"             { printf("DELIMITADOR: }\n"); }
";"             { printf("DELIMITADOR: ;\n"); }

{DIGITO}+       { printf("NUMERO_INTEIRO: %s\n", yytext); }

{DIGITO}+"."{DIGITO}+ {
                    printf("NUMERO_REAL: %s\n", yytext);
                  }

{ID}            { printf("IDENTIFICADOR: %s\n", yytext); }

\".*\"          { printf("STRING: %s\n", yytext); }

[ \t\r\n]+      ;   /* IMPORTANTE: inclui \r para Windows */

.               { printf("TOKEN_DESCONHECIDO: %s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}