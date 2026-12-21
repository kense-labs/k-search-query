namespace search_query_core;

import std;

// returns: 0=invalid, 1=should, 2=must(+), 3=must_not(-)
inline fn classify_token(tok: const u8[:]) -> i64 {
    if tok.len == 0 { return 0; }
    if tok[0] == 43 { return if tok.len > 1 { 2 } else { 0 }; }
    if tok[0] == 45 { return if tok.len > 1 { 3 } else { 0 }; }
    return 1;
}
