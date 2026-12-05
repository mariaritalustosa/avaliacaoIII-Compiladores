%{
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <cstring>
#include <map>
#include <string>

int yylex();
extern FILE *yyin;
extern int yylineno;
void yyerror(const char *m) { fprintf(stderr, "Erro na linha %d: %s\n", yylineno, m); exit(1); }

std::map<std::string, double> vars;  /* variáveis                         */
int ativo = 1;                       /* 0 = dentro de um if falso         */
int primeiro = 1;                    /* 1 = primeiro argumento do print   */
char indef[64] = "";                 /* nome da última variável indefinida */

void sep() { if (!primeiro) putchar(' '); primeiro = 0; }
%}

%union { double d; char *s; }

%token <d> NUM
%token <s> ID STR
%token IF PRINT SQRT POW GE LE EQ NE NL
%type <d> expr cond

%left '+' '-'
%left '*' '/'
%right UMINUS

%define parse.error verbose

%%

prog    : %empty | prog NL | prog stmt NL ;

stmt    : simples
        | IF cond opt_nl { ativo = $2; } simples { ativo = 1; }
        ;

opt_nl  : %empty | opt_nl NL ;

simples : ID '=' expr {
              if (ativo && std::isnan($3)) { fprintf(stderr, "Erro: variavel indefinida '%s'\n", indef); exit(1); }
              if (ativo) vars[$1] = $3;
              free($1);
          }
        | PRINT { primeiro = 1; } args { if (ativo) putchar('\n'); }
        ;

args    : arg | args ',' arg ;

arg     : STR  { if (ativo) { sep(); fputs($1, stdout); } free($1); }
        | expr { if (ativo) { sep();
                   if (std::isnan($1) && indef[0]) { fputs(indef, stdout); indef[0] = 0; }  /* print aprovado */
                   else printf("%.10g", $1); } }
        ;

cond    : expr '>' expr { $$ = $1 >  $3; }
        | expr '<' expr { $$ = $1 <  $3; }
        | expr GE expr  { $$ = $1 >= $3; }
        | expr LE expr  { $$ = $1 <= $3; }
        | expr EQ expr  { $$ = $1 == $3; }
        | expr NE expr  { $$ = $1 != $3; }
        ;

expr    : NUM { $$ = $1; }
        | ID  { auto it = vars.find($1);
                if (it != vars.end()) $$ = it->second;
                else { $$ = NAN; strncpy(indef, $1, 63); }
                free($1); }
        | expr '+' expr { $$ = $1 + $3; }
        | expr '-' expr { $$ = $1 - $3; }
        | expr '*' expr { $$ = $1 * $3; }
        | expr '/' expr { $$ = $1 / $3; }
        | '-' expr %prec UMINUS { $$ = -$2; }
        | '(' expr ')'  { $$ = $2; }
        | SQRT '(' expr ')'          { $$ = sqrt($3); }
        | POW '(' expr ',' expr ')'  { $$ = pow($3, $5); }
        ;

%%

int main(int argc, char **argv) {
    if (argc != 2) { fprintf(stderr, "Uso: %s arquivo.txt\n", argv[0]); return 1; }
    yyin = fopen(argv[1], "r");
    if (!yyin) { perror(argv[1]); return 1; }
    yyparse();
    return 0;
}
