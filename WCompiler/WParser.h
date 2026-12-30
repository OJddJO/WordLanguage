#ifndef __WPARSER_H__
#define __WPARSER_H__

#include <stdint.h>

#include <array.h>
#include "ASTNode.h"
#include "WLexer.h"
#include "werror.h"

typedef struct _WParser {
    WLexer      lexer;
    ASTNode     program;
} WParser;


#endif
