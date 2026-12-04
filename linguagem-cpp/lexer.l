%{
#include <cstdlib>
#include <cstring>
#include "parser.hh"
%}
%option noyywrap yylineno noinput nounput
%%
[ \t\r]+|#.*             { }
"if"                     { return IF; }
"print"                  { return PRINT; }
"sqrt"                   { return SQRT; }
"pow"                    { return POW; }
[0-9]+(\.[0-9]+)?        { yylval.d = atof(yytext); return NUM; }
[A-Za-z_][A-Za-z_0-9]*   { yylval.s = strdup(yytext); return ID; }
\"[^\"\n]*\"             { yylval.s = strndup(yytext + 1, yyleng - 2); return STR; }
">="                     { return GE; }
"<="                     { return LE; }
"=="                     { return EQ; }
"!="                     { return NE; }
\n+                      { return NL; }
<<EOF>>                  { static int fim = 0; if (!fim) { fim = 1; return NL; } return 0; }
.                        { return yytext[0]; }
%%
