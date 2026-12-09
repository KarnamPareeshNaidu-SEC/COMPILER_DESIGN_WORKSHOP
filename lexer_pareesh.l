
%{
#include "paraser_pareesh.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
%}

%%

^[ \t]*1[ \t]*\r?\n    { return MENU1; }
^[ \t]*2[ \t]*\r?\n    { return MENU2; }
^[ \t]*3[ \t]*\r?\n    { return MENU3; }

"O"|"A+"|"A"|"B+"|"B"|"C"|"P"|"F" {
    yylval.grade = (char *)malloc(strlen(yytext) + 1);
    strcpy(yylval.grade, yytext);
    return GRADE;
}

[0-9]+ {
    yylval.credit = atoi(yytext);
    return NUMBER;
}

[ \t\r\n]+    ;
.             { printf("Invalid input: %s\n", yytext); }

%%

int yywrap(void)
{
    return 1;
}
