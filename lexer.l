%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>


int lexicErrorCount = 0;
%}


LETRA   [a-zA-Z_]
DIGITO  [0-9]
ID      {LETRA}({LETRA}|{DIGITO})*

%%


"inicia_foquita"      { return INICIA_FOQUITA; }
"termina_foquita"     { return TERMINA_FOQUITA; }
"foquita"             { return FOQUITA; }            /* Declaración de variables */
"si_lafoquita"        { return SI; }
"mientras_lafoquita"  { return MIENTRAS; }
"leer_foquita"        { return LEER; }
"escribir_foquita"    { return ESCRIBIR; }


{ID}                  { yylval.str = strdup(yytext); return ID; }
{DIGITO}+             { yylval.num = atoi(yytext); return NUM; }


"="                   { return ASSIGN; }
"+"                   { return PLUS; }
"-"                   { return MINUS; }
"*"                   { return MUL; }
"/"                   { return DIV; }
">"                   { return GT; }   /* Mayor que */
"<"                   { return LT; }   /* Menor que */
"=="                  { return EQ; }   /* Igual a */


";"                   { return SEMI; }
"("                   { return LPAREN; }
")"                   { return RPAREN; }
"{"                   { return LBRACE; }
"}"                   { return RBRACE; }


[ \t\r\n]+            { /* Ignorar */ }


.                     { fprintf(stderr, "Error Léxico: carácter desconocido '%s'\n", yytext);
                        lexicErrorCount++; }

%%

int yywrap(void) {
    return 1;
}
