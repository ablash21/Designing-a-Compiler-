%{
    #include <bits/stdc++.h>
    #include "P1.tab.h" 
    #include <stdio.h>
    #include <string.h>
    #include "P1.tab.h"
    extern int line_counter;
    void yyerror(const char *);
    using namespace std; 
%}
%option noyywrap


%%
"import"                        { yylval.str = strdup(yytext); return IMPORT; }
"java.util.function.Function"   { yylval.str = strdup(yytext); return FUNCTION_IMPORT; }
"class"                         { yylval.str = strdup(yytext); return CLASS; }
"public"                        { yylval.str = strdup(yytext); return PUBLIC; }
"static"                        { yylval.str = strdup(yytext); return STATIC; }
"void"                          { yylval.str = strdup(yytext); return VOID; }
"main"                          { yylval.str = strdup(yytext); return MAIN; }
"String"                        { yylval.str = strdup(yytext); return STRING; }
"System.out.println"            { yylval.str = strdup(yytext); return PRINTLN; }
"int"                           { yylval.str = strdup(yytext); return INT; }
"boolean"                       { yylval.str = strdup(yytext); return BOOLEAN; }
"return"                        { yylval.str = strdup(yytext); return RETURN; }
"if"                            { yylval.str = strdup(yytext); return IF; }
"else"                          { yylval.str = strdup(yytext); return ELSE; }
"while"                         { yylval.str = strdup(yytext); return WHILE; }
"length"                        { yylval.str = strdup(yytext); return LENGTH; }
"true"                          { yylval.str = strdup(yytext); return TRUE; }
"false"                         { yylval.str = strdup(yytext); return FALSE; }
"this"                          { yylval.str = strdup(yytext); return THIS; }
"new"                           { yylval.str = strdup(yytext); return NEW; }
"#define"                       { yylval.str = strdup(yytext); return DEFINE; }
"Function"                      { yylval.str = strdup(yytext); return FUNCTION; }
"extends"                        { yylval.str = strdup(yytext); return EXTENDS; }



"!"       { yylval.str = strdup(yytext); return NOT; }
"&&"                            { yylval.str = strdup(yytext); return AND; }
"||"                            { yylval.str = strdup(yytext); return OR; }
"!="                            { yylval.str = strdup(yytext); return NEQ; }
"<="                            { yylval.str = strdup(yytext); return LEQ; }
"->"                            { yylval.str = strdup(yytext); return ARROW; }
"["                             { yylval.str = strdup(yytext); return LBRACKET; }
"]"                             { yylval.str = strdup(yytext); return RBRACKET; }
"."                             { yylval.str = strdup(yytext); return DOT; }
"+"                             { yylval.str = strdup(yytext); return PLUS; }
"-"                             { yylval.str = strdup(yytext); return MINUS; }
"*"                             { yylval.str = strdup(yytext); return MULT; }
"/"                             { yylval.str = strdup(yytext); return DIV; }
"="                             { yylval.str = strdup(yytext); return ASSIGN; }
"("                             { yylval.str = strdup(yytext); return LPAREN; }
")"                             { yylval.str = strdup(yytext); return RPAREN; }
"{"                             { yylval.str = strdup(yytext); return LBRACE; }
"}"                             { yylval.str = strdup(yytext); return RBRACE; }
";"                             { yylval.str = strdup(yytext); return SEMICOLON; }
","                             { yylval.str = strdup(yytext); return COMMA; }
"<"                             { yylval.str = strdup(yytext); return LT; }
">"                             { yylval.str = strdup(yytext); return GT; }


0|[1-9][0-9]*                  { yylval.str = strdup(yytext); return NUM; }
[a-zA-Z_][a-zA-Z0-9_]*         { yylval.str = strdup(yytext); return ID; }
[ \t]+                          /* Ignore whitespace */ 
[\n]                             {line_counter++;}
"//".*                          {}
.                               {  }  



%%
