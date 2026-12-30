#include "ASTNode.h"

/**
 * @brief Init a node
 * @param type The type of node to init
 * @param out The node to init
 * @return 1 if success, 0 else
 */
bool ASTNodeInit(ASTNodeType type, ASTNode *out) {

    return 1;
}

/**
 * @brief Destroy an AST
 * @param ast The AST to destroy
 * @param freeRoot If the root should be freed or not
 */
static void ASTDestroy(ASTNode *ast, bool freeRoot) {


    if (freeRoot) free(ast);
}
