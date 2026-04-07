%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

void yyerror(const char *s);
int yylex();
void printScientific(double num);
%}

%union {
    double dval;
}

%token <dval> NUMBER
%type <dval> expr

%left '+' '-'
%left '*' '/' '%'
%right UMINUS

%%

input:
      | input line
      ;

line:
      expr '\n'   { printScientific($1); }
      ;

expr:
      expr '+' expr      { $$ = $1 + $3; }
    | expr '-' expr      { $$ = $1 - $3; }
    | expr '*' expr      { $$ = $1 * $3; }
    | expr '/' expr      {
                            if($3 == 0){
                                printf("Division by zero error\n");
                                $$ = 0;
                            } else {
                                $$ = $1 / $3;
                            }
                          }
    | expr '%' expr      { $$ = fmod($1, $3); }
    | '(' expr ')'       { $$ = $2; }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | NUMBER             { $$ = $1; }
    ;

%%

void printScientific(double num) {
    if (num == 0) {
        printf("Result = 0\n");
        return;
    }

    int exponent = 0;
    double mantissa = num;

    while (fabs(mantissa) >= 10) {
        mantissa /= 10;
        exponent++;
    }

    while (fabs(mantissa) < 1) {
        mantissa *= 10;
        exponent--;
    }

    printf("Result = %.4f * 10^%d\n", mantissa, exponent);
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}