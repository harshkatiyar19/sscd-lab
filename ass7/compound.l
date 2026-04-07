%{
#include "y.tab.h"
%}

%%
"{"             { return LBRACE; }
"}"             { return RBRACE; }
";"             { return SEMICOLON; }
"="             { return ASSIGN; }
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MUL; }
"/"             { return DIV; }

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; }
[0-9]+                   { return NUM; }

[ \t\n]                  ;
.                        { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
