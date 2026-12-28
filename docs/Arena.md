# arena allocator
each scopes have their own arena (heap memory) besides the stack.

arena is a structure (to be defined, memory access in O(1)), either a dynamic array or a hashmap, containing fixed size buffers (no resizing).

when leaving scope, the arena bound to the scope should be freed.

if a scope need to give a value to its parent scope, the value is allocated in the arena.
