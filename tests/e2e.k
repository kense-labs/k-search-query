import std;
import search_query from "..";

fn main() {
    let r = search_query::parse_query("+rust klang -java");
    assert(r.ok && r.must == 1 && r.should == 1 && r.must_not == 1);

    let bad = search_query::parse_query("-only -neg");
    assert(!bad.ok && bad.rc == 2);
    assert(search_query::query_diagnostic(bad.rc) == "query requires at least one positive clause");

    let bare = search_query::parse_query("+ foo");
    assert(!bare.ok && bare.rc == 1);
    print("E2E OK");
}
