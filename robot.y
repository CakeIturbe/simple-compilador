%{
#include <stdio.h>
int yylex();
void yyerror(const char *s);
%}

%union {
 char *sval;
 }

%token <sval> T M DEG BA P R D I AND
%type <sval> sentence cmmnd 


%%

input: sentence	
 ;
sentence: R P cmmnd_list	
 ;

cmmnd_list: cmmnd
	| cmmnd AND cmmnd_list
	;

cmmnd: M I BA		{printf("MOV,%s\n",$2);}	
	| T D DEG         {printf("TURN,%s\n",$2);}
 ; 


 
%%

void yyerror(const char *s) {
    fprintf(stderr, "Error de sintaxis: %s\n", s);
}

 

