6 + 2 * 3 / 4; // Line comment.

#if /* comment */ DEBUG != !RELEASE && PROFILE

// Multi-line preprocessor directive.
#define OBJ_VAL(obj) \
    (Value)(SIGN_BIT | QNAN | \
    (uint64_t)(uintptr_t)(obj))

// Template types are understood as type names even though not capitalized.
map<vector<int, string>> things;
