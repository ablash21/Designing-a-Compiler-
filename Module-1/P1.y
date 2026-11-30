%debug
%{
    #include <bits/stdc++.h>
    using namespace std;
    #include "P1.tab.h"
    void yyerror(const char*); 
    int yylex(void);
    int arg_counter=0;
    int line_counter =0 ; 
    int macro_time=0;  
    unordered_map<string,string>m_expression,m_statement;
    unordered_map<string,unordered_map<string,string>>m_arguments;
    string curMacro;
    
    vector<string> arg_handler(string s)
    {
        // cout<<1232<<" "<<s<<endl;
        vector<string>v_arguments;
        int n = s.length();
        char c =',';
        s+=c;
        // cout<<s<<endl;

        string adder;
        for(int i=0;i<=n;i++)
        {
            if(s[i]==',')
            {
                v_arguments.push_back(adder);
                // cout<<adder<<endl;
                adder="";
            }
            else adder+=s[i];
        }



        return v_arguments;
    }

%}

%union{

    char* str;
}

%token <str> IMPORT FUNCTION_IMPORT CLASS PUBLIC STATIC VOID MAIN STRING PRINTLN EXTENDS
%token <str> INT BOOLEAN RETURN IF ELSE WHILE LENGTH TRUE FALSE THIS NEW DEFINE FUNCTION
%token <str> AND OR NEQ LEQ ARROW LT GT NOT 
%token <str> LBRACKET RBRACKET DOT PLUS MINUS MULT DIV ASSIGN LPAREN RPAREN LBRACE RBRACE SEMICOLON COMMA
%token <str> NUM ID 

%left PLUS MINUS
%left MULT DIV
// non terminals 
%type <str> Goal ImportFunction MacroDefinitions MainClass TypeDeclarations TypeDeclaration Macro
%type <str> MethodDeclarations MethodDeclaration AGRUMENTS Type TypeIdentifiers
%type <str> Statements Statement Expressions Expression PrimaryExpression
%type <str> MacroDefinition MacroDefStatement MacroDefExpression Identifiers

%%

  
Goal:
    ImportFunction MacroDefinitions MainClass TypeDeclarations 
    { 
        $$ = strdup((string($1)+" "+string($3)+"\n"+string($4)).c_str()) ;     
        cout<<$$<<endl; 
    }
    | MacroDefinitions MainClass TypeDeclarations { $$ = strdup((string($2)+"\n"+string($3)).c_str()) ; cout<<$$<<endl;} 
    ;

ImportFunction:
    IMPORT FUNCTION_IMPORT SEMICOLON { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+"\n").c_str()) ; }   
    ;

MacroDefinitions:
    MacroDefinitions Macro { $$ = strdup((string($1)+" "+string($2)+"\n").c_str()) ;  }  
    |  {$$ = strdup(string("").c_str()) ;} 
    ;

MainClass:
    CLASS ID LBRACE PUBLIC STATIC VOID MAIN LPAREN STRING LBRACKET RBRACKET ID RPAREN LBRACE PRINTLN LPAREN Expression RPAREN SEMICOLON RBRACE RBRACE {$$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+"\n"+string($4)+" "+string($5)+" "+string($6)+" "+string($7)+" "+string($8)+" "+string($9)+" "+string($10)+" "+string($11)+" "+string($12)+" "+string($13)+" "+string($14)+" "+"\n"+string($15)+" "+string($16)+" "+string($17)+" "+string($18)+" "+string($19)+" "+string($20)+" "+"\n"+string($21)+"\n").c_str()) ; }
    ;

TypeDeclarations:
    TypeDeclarations TypeDeclaration { $$ = strdup((string($1)+" "+string($2)+"\n").c_str()) ;  } 
    |  {$$ = strdup(string("").c_str()) ;} 
    ;

TypeDeclaration:
    CLASS ID LBRACE TypeIdentifiers MethodDeclarations RBRACE {$$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+"\n"+string($4)+" "+string($5)+" "+string($6)+"\n").c_str()) ; }
    | CLASS ID EXTENDS ID LBRACE TypeIdentifiers MethodDeclarations RBRACE {$$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+" "+"\n"+string($6)+" "+string($7)+" "+string($8)+"\n").c_str()) ; } 
    ;

MethodDeclarations:
    MethodDeclarations MethodDeclaration { $$ = strdup((string($1)+" "+string($2)).c_str()) ;  }
    |  {$$ = strdup(string("").c_str()) ;} 
    ;

MethodDeclaration:
    PUBLIC Type ID LPAREN AGRUMENTS  RPAREN LBRACE  Statements RETURN Expression SEMICOLON RBRACE {$$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+" "+string($6)+" "+string($7)+" "+"\n"+string($8)+" "+string($9)+" "+string($10)+" "+string($11)+" "+"\n"+string($12)+"\n").c_str()) ; }
    ;

AGRUMENTS :
     AGRUMENTS  COMMA Type ID { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)).c_str()) ;  }
     | Type ID { $$ = strdup((string($1)+" "+string($2)).c_str()) ;  }
    |  {$$ = strdup(string("").c_str()) ;} 
    ;

Type:
    INT LBRACKET RBRACKET  { $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }
    | BOOLEAN { }
    | INT { }
    | ID { }
    | FUNCTION LT ID COMMA ID GT { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+" "+string($6)).c_str()) ;  }  
    ;

TypeIdentifiers:
    TypeIdentifiers Type ID SEMICOLON  { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+"\n").c_str()) ;  }
    | {$$ = strdup(string("").c_str()) ;} 
    ;

Statements :
    Statements Statement  { $$ = strdup((string($1)+" "+string($2)).c_str()) ;  }
    |  {$$ = strdup(string("").c_str()) ;} 
    ;

Statement:
    LBRACE Statements RBRACE  { $$ = strdup((string($1)+" "+"\n"+string($2)+" "+string($3)+"\n").c_str()) ;  } 
    | Type ID SEMICOLON { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+"\n").c_str()) ;  } 
    | PRINTLN LPAREN Expression RPAREN SEMICOLON {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+"\n").c_str()) ;   }
    | ID ASSIGN Expression SEMICOLON  
            { 
                    string s ; 
                if(macro_time)
                {
                     if(m_arguments[curMacro].find(string($1))!=m_arguments[curMacro].end()) 
                    {
                        s=m_arguments[curMacro][string($1)];
                    }
                    else s=string($1); 
                }
                else s=string($1); 
                $$ = strdup((s+" "+string($2)+" "+string($3)+" "+string($4)+"\n").c_str()) ; 

            }  
    | ID LBRACKET Expression RBRACKET ASSIGN Expression SEMICOLON 
            { 
                    string s ; 
                if(macro_time)
                {
                    if(m_arguments[curMacro].find(string($1))!=m_arguments[curMacro].end()) 
                    {
                        s=m_arguments[curMacro][string($1)];
                    }
                    else s=string($1); 
                }
                else  s=string($1);  
               { $$ = strdup((s+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+" "+string($6)+" "+string($7)+"\n").c_str()) ;  } 

            }   
    | IF LPAREN Expression RPAREN Statement  { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+"\n"+string($5)+"\n").c_str()) ;  } 
    | IF LPAREN Expression RPAREN Statement ELSE Statement  { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+"\n"+string($5)+" "+string($6)+"\n"+string($7)).c_str()) ;  }  
    | WHILE LPAREN Expression RPAREN Statement  { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+"\n"+string($5)).c_str()) ;  } 
    | ID  LPAREN  Expressions RPAREN  SEMICOLON
    {  
        
        vector<string>v_arguments = arg_handler(string($3));  
        // cout<<v_arguments.size()<<endl;
        if(m_statement.find(string($1))==m_statement.end())
        {
            yyerror(""); 
        }
        string exp  = m_statement[string($1)]; 
        // cout<<curMacro<<" "<<exp<<endl<<endl;
        // cout<<curMacro<<" "<<m_expression[curMacro]<<endl<<endl;
        // cout<<133<<m_statement[curMacro]<<endl; 
        // cout<<m_statement.size()<<endl;
        // for(auto p :m_statement) cout<<p.first<<" "<<p.second<<endl<<endl; 
        // for(auto p :m_expression) cout<<p.first<<" "<<p.second<<endl<<endl; 
        int n = exp.size();
        string final;
        for(int i=0;i<n;)
        {
            if(exp[i]=='@')
            {
                int j = i+1;
                while(j<n)
                {
                    if(exp[j]-'0'>=0 && exp[j]-'0'<=9)
                    {
                        j++;
                    }
                    else break;
                }
                string s(exp.begin()+i+1,exp.begin()+j);
                int num = stoi(s);
                i=j;
                final = final + v_arguments[num-1]+" ";

            }
            else { final+=exp[i]; i++; } 

        }
        $$=strdup(string(final).c_str());
        // cout<<final<<endl;

    } 
    ;

Expressions:
    Expressions COMMA Expression  {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  } 
    | Expression {  $$ = $1; }  
    | {$$ = strdup(string("").c_str()) ;} 


    ;

Expression:
    PrimaryExpression AND PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression OR PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression NEQ PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression LEQ PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression PLUS PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression MINUS PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression MULT PrimaryExpression{  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }    
    | PrimaryExpression DIV PrimaryExpression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | PrimaryExpression LBRACKET PrimaryExpression RBRACKET {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)+string($4)).c_str()) ;  }    
    | PrimaryExpression DOT LENGTH {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  } 
    | PrimaryExpression {  $$=$1;}  
    | PrimaryExpression DOT ID LPAREN Expressions RPAREN { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)+" "+string($6)).c_str()) ;  }  
    | ID  LPAREN  Expressions RPAREN   
    {  
        
        vector<string>v_arguments = arg_handler(string($3)); 
        if(m_expression.find(string($1))==m_expression.end())
        {
            yyerror("id=statement_error"); 
        }
        string exp  = m_expression[string($1)]; 
        int n = exp.size();
        string final;
        for(int i=0;i<n;)
        {
            if(exp[i]=='@')
            {
                int j = i+1;
                while(j<n)
                {
                    if(exp[j]-'0'>=0 && exp[j]-'0'<=9)
                    {
                        j++;
                    }
                    else break;
                }
                string s(exp.begin()+i+1,exp.begin()+j);
                int num = stoi(s);
                i=j;
                final = final +" ( "+v_arguments[num-1]+" )"+ " "; 

            }
            else { final+=exp[i]; i++; }
        }
        $$=strdup(string(final).c_str());
        // cout<<final<<endl;

    } 
    ;
    | LPAREN ID RPAREN ARROW Expression {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)).c_str()) ; }
    ;

PrimaryExpression:
    NUM {  $$=$1;}
    | TRUE { $$=$1;}
    | FALSE {$$=$1; }
    | ID { 
            if(macro_time)
            {
                if(m_arguments[curMacro].find(string($1))!=m_arguments[curMacro].end()) 
                {
                    $$ = strdup((m_arguments[curMacro][string($1)]).c_str()) ; 
                }
                else $$=$1;
            }
            else $$=$1;
         }
    | THIS { $$=$1 ;}
    | NEW INT LBRACKET Expression RBRACKET  {  $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)+" "+string($5)).c_str()) ; }
    | NEW ID LPAREN RPAREN { $$ = strdup((string($1)+" "+string($2)+" "+string($3)+" "+string($4)).c_str()) ;  } 
    | NOT Expression { $$ = strdup((string($1)+" "+string($2)).c_str()) ;  } 
    | LPAREN Expression RPAREN { $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  } 
    ;

    Macro :
    DEFINE ID{ curMacro=string($2);  macro_time =1; } LPAREN Identifiers RPAREN MacroDefinition {$$ = strdup((string($1)+" "+string($2)+" "+string($4)+"\n"+string($5)+" "+string($6)+"\n"+string($7)).c_str()) ; } 
    ;

    
MacroDefinition:
    MacroDefExpression {  $$=$1;}
    | MacroDefStatement {  $$=$1;}
    ;

MacroDefStatement:
    LBRACE Statements RBRACE { macro_time=0; m_statement[curMacro]=string($2);  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;    } 
    ;

MacroDefExpression:
     LPAREN Expression RPAREN {   macro_time=0;m_expression[curMacro]=string($2);  $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;       }    
    ;




Identifiers:
    Identifiers COMMA ID { arg_counter++;  m_arguments[curMacro][string($3)]="@"+to_string(arg_counter);   $$ = strdup((string($1)+" "+string($2)+" "+string($3)).c_str()) ;  }  
    | ID { 
            
            arg_counter=1; 
            m_arguments[curMacro][string($1)]="@"+to_string(arg_counter);   
            $$=strdup(string($1).c_str()) ;  
            
        }    
    |{ $$ = strdup(string("").c_str()) ;}    
    ;
%%
extern int yydebug;
void yyerror(const char *s) {
    printf("// Failed to parse macrojava code.");
    
    exit(1);
}
int main(void) {
    // yydebug =1;
    yyparse();
}