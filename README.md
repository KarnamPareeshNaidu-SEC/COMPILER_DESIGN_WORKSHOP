# COMPILER_DESIGN_WORKSHOP
# Experiment: CGPA Calculator Using Lex and Yacc


# DEVELOPED BY:
## STUDENT 1:
## NAME: Karnam Pareesh Naidu 
## REG.NO: 212225230129
## STUDENT 2:
## NAME:Chevuru Koushik
## REG.NO:212225240028
## 1. Aim

To develop a menu-driven CGPA Calculator using Lex and Yacc that calculates semester GPA and cumulative CGPA based on subject grades and credits.

## 2. Objectives

- To understand lexical analysis using Lex.
- To understand syntax analysis using Yacc.
- To implement a menu-driven CGPA Calculator.
- To calculate GPA based on grades and subject credits.
- To calculate CGPA across multiple semesters.

## 3. Software Requirements

- Operating System: Windows
- Compiler: GCC (TDM-GCC)
- Lexical Analyzer: Flex
- Parser Generator: Bison
- Text Editor: Notepad / VS Code

## 4. Description

The CGPA Calculator is developed using Flex and Bison. Flex identifies the input tokens, such as menu choices, grades, and credits. Bison processes these tokens according to the grammar rules and performs the required calculations.

The application provides three options:

1. Add Subject – Adds a subject with its grade and credit value.
2. Calculate GPA / Next Semester – Calculates the current semester GPA and allows the user to proceed.
3. Calculate CGPA and Exit – Calculates the cumulative CGPA and terminates the application.

## 5. Grade Point System

| Grade | Grade Point |
|---|---:|
| O | 10 |
| A+ | 9 |
| A | 8 |
| B+ | 7 |
| B | 6 |
| C | 5 |
| P | 4 |
| F | 0 |

### GPA Formula

GPA = Total of (Grade Point × Credits) / Total Credits

### CGPA Formula

CGPA = Total of (All Semester Grade Points × Credits) / Total of All Semester Credits

## 6. Lex Source Code – lexer_pareesh.l

```lex
%{
#include "y.tab.h"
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
```

## 7. Yacc Source Code – paraser_pareesh.y

```yacc
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);

double semester_points = 0;
int semester_credits = 0;

double total_points = 0;
int total_credits = 0;

int grade_point(char *grade)
{
    if(strcmp(grade, "O") == 0) return 10;
    if(strcmp(grade, "A+") == 0) return 9;
    if(strcmp(grade, "A") == 0) return 8;
    if(strcmp(grade, "B+") == 0) return 7;
    if(strcmp(grade, "B") == 0) return 6;
    if(strcmp(grade, "C") == 0) return 5;
    if(strcmp(grade, "P") == 0) return 4;
    return 0;
}

void calculate_semester()
{
    if(semester_credits > 0)
    {
        double gpa = semester_points / semester_credits;

        printf("\nSemester GPA: %.2f\n", gpa);

        total_points += semester_points;
        total_credits += semester_credits;

        semester_points = 0;
        semester_credits = 0;
    }
    else
    {
        printf("\nNo subjects added.\n");
    }
}

%}

%union
{
    char *grade;
    int credit;
}

%token MENU1 MENU2 MENU3
%token <grade> GRADE
%token <credit> NUMBER

%%

program:
    commands
    ;

commands:
    /* empty */
    | commands command
    ;

command:
    MENU1 GRADE NUMBER
    {
        semester_points += grade_point($2) * $3;
        semester_credits += $3;

        printf("Subject added successfully!\n");

        free($2);
    }
    |
    MENU2
    {
        calculate_semester();
    }
    |
    MENU3
    {
        calculate_semester();

        if(total_credits > 0)
        {
            printf("Final CGPA: %.2f\n",
                   total_points / total_credits);
        }
        else
        {
            printf("No subjects available to calculate CGPA.\n");
        }

        printf("Exiting CGPA Calculator...\n");

        YYACCEPT;
    }
    ;

%%

void yyerror(const char *s)
{
    printf("Error: %s\n", s);
}

int main()
{
    printf("===== CGPA CALCULATOR =====\n");
    printf("1. Add Subject\n");
    printf("2. Calculate GPA / Next Semester\n");
    printf("3. Calculate CGPA and Exit\n");

    printf("\nEnter your choice:\n");

    yyparse();

    return 0;
}
```

## 8. Compilation and Execution Commands

Open the command prompt in the directory containing the source files.

Execute the following commands in order:

**Step 1: Generate the Lex file**

```cmd
flex lexer_pareesh.l
```

**Step 2: Generate the Yacc parser files**

```cmd
bison -dy paraser_pareesh.y
```

**Step 3: Compile the generated C files**

```cmd
gcc y.tab.c lex.yy.c -w
```

**Step 4: Execute the program**

```cmd
a.exe
```

## OUTPUT:
![alt text](output1.png)
![alt text](output2.png)
## 9. Sample Input

```text
===== CGPA CALCULATOR =====
1. Add Subject
2. Calculate GPA / Next Semester
3. Calculate CGPA and Exit

Enter your choice:

1
A 3

1
O 4

2

1
B+ 3

2

3
```

## 10. Expected Output

```text
===== CGPA CALCULATOR =====
1. Add Subject
2. Calculate GPA / Next Semester
3. Calculate CGPA and Exit

Enter your choice:

Subject added successfully!
Subject added successfully!

Semester GPA: 9.14

Subject added successfully!

Semester GPA: 7.00

Final CGPA: 8.36
Exiting CGPA Calculator...
```

## 11. Result

Thus, the CGPA Calculator was implemented successfully using Lex and Yacc. The application recognizes user inputs, adds subjects, calculates semester GPA, and determines cumulative CGPA based on subject credits and grade points.