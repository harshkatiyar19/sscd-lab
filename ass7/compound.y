%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token LBRACE RBRACE SEMICOLON ASSIGN PLUS MINUS MUL DIV ID NUM

%%

program:
        compound_stmt
        ;

compound_stmt:
        LBRACE stmt_list RBRACE
        {
            printf("Valid compound statement\n");
        }
        ;

stmt_list:
        stmt_list statement
        |
        ;

statement:
        ID ASSIGN expr SEMICOLON
        ;

expr:
        expr PLUS term
        | expr MINUS term
        | term
        ;

term:
        term MUL factor
        | term DIV factor
        | factor
        ;

factor:
        ID
        | NUM
        ;

%%

void yyerror(const char *s) {
    printf("Invalid compound statement\n");
}

int main() {
    printf("Enter compound statement:\n");
    yyparse();
    return 0;
}
