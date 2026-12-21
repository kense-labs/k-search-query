namespace search_query;

import std;
import .internal.search_query_core;

struct ParsedQuery {
    ok:       bool = false,
    rc:       i64  = 0,
    must:     i64  = 0,
    should:   i64  = 0,
    must_not: i64  = 0,
}

inline fn query_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "malformed query operator token"; }
    return "query requires at least one positive clause";
}

inline fn parse_query(expr: const u8[:]) -> ParsedQuery {
    var must:     i64 = 0;
    var should:   i64 = 0;
    var must_not: i64 = 0;
    var start:    i64 = 0;
    for i in 0..(expr.len + 1) {
        if i == expr.len || expr[i] == 32 {
            if i > start {
                let kind = search_query_core::classify_token(expr[start..i]);
                if kind == 0 {
                    return ParsedQuery { ok: false, rc: 1, .. };
                }
                if kind == 1 { should += 1; }
                else if kind == 2 { must += 1; }
                else { must_not += 1; }
            }
            start = i + 1;
        }
    }
    if must + should == 0 {
        return ParsedQuery { ok: false, rc: 2, .. };
    }
    return ParsedQuery { ok: true, rc: 0, must: must, should: should, must_not: must_not };
}
