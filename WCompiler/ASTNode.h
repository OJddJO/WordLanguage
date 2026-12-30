#ifndef __ASTNODE_H__
#define __ASTNODE_H__

#include <stdint.h>
#include <array.h>
#include "WLexer.h"

typedef enum _ASTNodeType : uint8_t {
    ASTNODE_NOT_INIT,

    ASTNODE_LITERAL,
    ASTNODE_IDENTIFIER,

    ASTNODE_BLOCK,
    ASTNODE_ARGS_DECL,

    ASTNODE_UNARY_OP,
    ASTNODE_BINARY_OP,

    ASTNODE_CLASS_DEF,
    ASTNODE_FUNC_DEF,
    ASTNODE_VAR_DECL,

    ASTNODE_IF,
    ASTNODE_WHILE,
    ASTNODE_CONTINUE,
    ASTNODE_BREAK,

    ASTNODE_CALL,
    ASTNODE_RETURN,
} ASTNodeType;

typedef struct _ASTNode ASTNode;
struct _ASTNode {
    ASTNodeType type;
    struct _AstNode *sibling;
    struct _AstNode *child;
};

bool ASTNodeInit(ASTNodeType type, ASTNode *out);
void ASTDestroy(ASTNode *ast, bool freeRoot);

#endif
