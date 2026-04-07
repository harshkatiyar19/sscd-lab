%{
#include<stdio.h>
#include<stdlib.h>
    %}

digit      [0-9]
letter     [a-zA-Z_]
id         {letter}({letter}|{digit})*
num        {digit}+
relop      "=="|"!="|"<"|">"|"<="|">="
arithop    "+"|"-"|"*"|"/"|"%"
assignop   "="
separator  ";"|","|"("|")"|"{"|"}"

%%

"int"|"float"|"char"|"if"|"else"|"while"|"for"|"return"
            { printf("KEYWORD: %s\n", yytext); }

{id}        { printf("IDENTIFIER: %s\n", yytext); }

{num}       { printf("NUMBER: %s\n", yytext); }

{relop}     { printf("RELATIONAL OPERATOR: %s\n", yytext); }

{arithop}   { printf("ARITHMETIC OPERATOR: %s\n", yytext); }

{assignop}  { printf("ASSIGNMENT OPERATOR: %s\n", yytext); }

{separator} { printf("SEPARATOR: %s\n", yytext); }

\".*\"      { printf("STRING: %s\n", yytext); }

[ \t\n]+    ;   /* Ignore spaces, tabs, newlines */

.           { printf("INVALID TOKEN: %s\n", yytext); }

%%

int main()
{
    printf("Enter C code:\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}