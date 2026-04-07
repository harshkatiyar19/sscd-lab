%{
#include <stdio.h>
%}

digit [0-9]
letter [a-zA-Z_]
id {letter}({letter}|{digit})*
num {digit}+

%%

int|float|char|if|else|while|for|return    { printf("KEYWORD: %s\n", yytext); }
{id}                                        { printf("IDENTIFIER: %s\n", yytext); }
{num}                                       { printf("NUMBER: %s\n", yytext); }
"=="|"!="|"<="|">="|"<"|">"                { printf("RELATIONAL OPERATOR: %s\n", yytext); }
"+"|"-"|"*"|"/"|"%"                        { printf("ARITHMETIC OPERATOR: %s\n", yytext); }
"="                                         { printf("ASSIGNMENT OPERATOR: %s\n", yytext); }
";"|","|"("|")"|"{"|"}"                    { printf("SEPARATOR: %s\n", yytext); }
[ \t\n]+                                    ;
.                                           { printf("INVALID TOKEN: %s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
