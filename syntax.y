// Describes the syntax, not a fully functional bison parser

%token STRUCT ID TYPE IMPL FN VAR LITERAL AS
%token IF ELSE WHILE BREAK RETURN
%token PROMOTE
%token IS ADD SUB MUL DIV MOD
%token AND OR GT GE LE LT EQ NEQ UNARY

%right IS
%left OR
%left AND
%left EQ NEQ
%left GT GE LE LT
%left ADD SUB
%left MUL DIV MOD
%right UNARY

%%
Program
    :   Program Declaration
    |   Program Implementation
    |
    ;

Declaration
    :   GlobalVariableDecl
    |   StructDeclaration
    |   FunctionDeclaration
    ;

GlobalVariableDecl
    :   GlobalVariableDecl VariableDecl
    |   GlobalVariableDecl VAR Type ID IS LITERAL ','
    |
    ;

Type
    :   TYPE
    |   ID
    ;

VariableDecl
    :   VAR Type ID ','
    ;

StructDeclaration
    :   STRUCT ID '{' StructFields '}'
    ;

StructFields
    :   StructFields VariableDecl
    |
    ;

FunctionDeclaration
    :   FN Type ID '(' ArgsDecl ')' Body
    |   FN Type ID '(' ')' Body
    ;

ArgsDecl
    :   ArgsDecl ',' VAR Type ID
    |   VAR Type ID
    ;

Body
    :   '{' ListInstr '}'
    ;

ListInstr
    :   ListInstr Instr
    |
    ;

Instr
    :   VAR Type ID ','
    |   VAR Type ID IS Expr ','
    |   IF '(' Expr ')' Body
    |   IF '(' Expr ')' Body ELSE Body
    |   WHILE '(' Expr ')' Body
    |   '{' ListInstr '}'
    |   BREAK ','
    |   RETURN Expr ','
    |   RETURN
    |   PROMOTE Expr ','
    |   Expr ','
    |   ','
    |
    ;

ListExpr
    :   ListExpr ',' Expr
    |   Expr
    ;

Expr
    :   UNARY Expr
    |   BinaryExpr
    |   PostfixExpr
    ;

PostfixExpr
    :   PrimaryExpr
    |   PostfixExpr '(' ArgumentList ')'
    |   PostfixExpr '[' Expr ']'
    |   PostfixExpr '.' ID
    ;

ArgumentList
    :   ListExpr
    |
    ;

PrimaryExpr
    :   ID
    |   LITERAL
    |   '(' Expr ')'
    ;

BinaryExpr
    :   Expr ADD Expr
    |   Expr SUB Expr
    |   Expr MUL Expr
    |   Expr DIV Expr
    |   Expr MOD Expr
    |   Expr GT Expr
    |   Expr GE Expr
    |   Expr LE Expr
    |   Expr LT Expr
    |   Expr EQ Expr
    |   Expr NEQ Expr
    |   Expr AND Expr
    |   Expr OR Expr
    |   PostfixExpr IS Expr
    |   Expr AS Type
    ;

Implementation
    : IMPL ID '{' ImplDecls '}'
    ;

ImplDecls
    : ImplDecls FunctionDeclaration
    | FunctionDeclaration
    |
    ;

%%
