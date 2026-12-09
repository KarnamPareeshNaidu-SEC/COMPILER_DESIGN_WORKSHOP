
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
void yyerror(char *s);

int semester = 1;

int semester_credit = 0;
float semester_points = 0;

int total_credit = 0;
float total_points = 0;

int grade_to_point(char *grade)
{
    if(strcmp(grade,"O")==0) return 10;
    if(strcmp(grade,"A+")==0) return 9;
    if(strcmp(grade,"A")==0) return 8;
    if(strcmp(grade,"B+")==0) return 7;
    if(strcmp(grade,"B")==0) return 6;
    if(strcmp(grade,"C")==0) return 5;
    if(strcmp(grade,"P")==0) return 4;
    if(strcmp(grade,"F")==0) return 0;

    return -1;
}

void add_subject(char *grade, int credit)
{
    int point = grade_to_point(grade);

    if(point == -1 || credit <= 0)
    {
        printf("Invalid grade or credit!\n");
        return;
    }

    semester_points += point * credit;
    semester_credit += credit;

    total_points += point * credit;
    total_credit += credit;

    printf("Subject added successfully!\n");
}

void calculate_gpa()
{
    if(semester_credit == 0)
    {
        printf("No subjects entered!\n");
        return;
    }

    float GPA = semester_points / semester_credit;

    printf("Semester %d GPA = %.2f\n", semester, GPA);

    semester++;
    semester_credit = 0;
    semester_points = 0;
}

void calculate_cgpa()
{
    if(semester_credit > 0)
    {
        calculate_gpa();
    }

    if(total_credit == 0)
    {
        printf("No records available!\n");
        return;
    }

    float CGPA = total_points / total_credit;

    printf("Final CGPA = %.2f\n", CGPA);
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
        /* empty */
      | program command
      ;

command:
        MENU1 subject
      | MENU2
        {
            calculate_gpa();
        }
      | MENU3
        {
            calculate_cgpa();
            YYACCEPT;
        }
      ;

subject:
        GRADE NUMBER
        {
            add_subject($1, $2);
            free($1);
        }
      ;

%%

void yyerror(char *s)
{
    printf("Error: %s\n", s);
}

int main()
{
    printf("\n===== CGPA CALCULATOR =====\n");

    printf("1. Add Subject\n");
    printf("2. Calculate GPA / Next Semester\n");
    printf("3. Calculate CGPA and Exit\n");

    printf("\nEnter your choice:\n");

    yyparse();

    return 0;
}
