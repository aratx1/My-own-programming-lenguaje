%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);             
void yyerror(const char *s); 
extern char *yytext;         
%}


%union {
    int num;
    char *str;
}


%token <num> NUM
%token <str> ID


%token INICIA_FOQUITA TERMINA_FOQUITA FOQUITA
%token SI MIENTRAS LEER ESCRIBIR
%token ASSIGN
%token PLUS MINUS MUL DIV
%token GT LT EQ
%token SEMI
%token LPAREN RPAREN LBRACE RBRACE


%left GT LT EQ
%left PLUS MINUS
%left MUL DIV


%type <num> expresion condicion

%start programa

%%

programa:
      INICIA_FOQUITA lista_instrucciones TERMINA_FOQUITA
        { printf("\n Programa Foquita finalizado correctamente.\n"); }
    ;

lista_instrucciones:
      /* vacío */
    | lista_instrucciones instruccion
    ;

instruccion:
      declaracion
    | asignacion
    | si_bloque
    | mientras_bloque
    | bloque
    | expresion_bloque
    ;

declaracion:
      FOQUITA ID SEMI {
          printf("Declaración foquita 🦭 : %s\n", $2);
          free($2);
      }
    | FOQUITA ID ASSIGN expresion SEMI {
          printf("Declaración foquita 🦭 : %s = %d\n", $2, $4);
          free($2);
      }
    ;

asignacion:
      ID ASSIGN expresion SEMI {
          printf("Asignación a %s = %d\n", $1, $3);
          free($1);
      }
    ;


si_bloque:
      SI LPAREN condicion RPAREN bloque {
          printf("Bloque SI — condición evaluada: %d\n", $3);
      }
    ;

mientras_bloque:
      MIENTRAS LPAREN condicion RPAREN bloque {
          printf("Bloque MIENTRAS — condición evaluada: %d\n", $3);
      }
    ;

bloque:
      LBRACE lista_instrucciones RBRACE {
          printf("Bloque de código ejecutado 🦭\n");
      }
    ;

expresion_bloque:
      expresion SEMI {
          printf("Expresión evaluada: %d\n", $1);
      }
    ;

condicion:
      expresion GT expresion   { $$ = $1 > $3; }
    | expresion LT expresion   { $$ = $1 < $3; }
    | expresion EQ expresion   { $$ = $1 == $3; }
    ;

expresion:
      NUM                { $$ = $1; }
    | ID                 { $$ = 0; free($1); } /* Valor simulado */
    | expresion PLUS expresion  { $$ = $1 + $3; }
    | expresion MINUS expresion { $$ = $1 - $3; }
    | expresion MUL expresion   { $$ = $1 * $3; }
    | expresion DIV expresion   {
          if ($3 != 0) $$ = $1 / $3;
          else { yyerror("División por cero"); $$ = 0; }
      }
    | LPAREN expresion RPAREN   { $$ = $2; }
    ;

%%



int main(void) {
    printf(" Proyecto de Sintaxis: Compilador Foquita 🦭\n");
    printf("Escriba su código (Ctrl+D para terminar):\n\n");

    if (yyparse() == 0) {
        printf("\nAnalisis Sintáctico: OK.\n");
    } else {
        printf("\nAnalisis Sintáctico: Fallido.\n");
    }

    return 0;
}


void yyerror(const char *s) {
    fprintf(stderr, "Error Sintáctico cerca de '%s': %s\n", yytext, s);
}
