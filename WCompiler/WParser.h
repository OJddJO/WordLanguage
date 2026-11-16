#ifndef __WPARSER_H__
#define __WPARSER_H__

#include <stdint.h>

#include <array.h>
#include "ASTNode.h"
#include "WLexer.h"
#include "werror.h"

typedef struct _WParser {
    WLexer      lexer;
    Array       program;    // Array of ASTs
} WParser;

bool parserInit(const char *src, WParser *parser);
void parserDestroy(WParser *parser);
Wstatus parserBuildAST(WParser *parser);
void ASTPrint(ASTNode *ast);
void parserPrintProgram(WParser *parser);

#endif
