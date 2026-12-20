import std;
import search_query from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    for i in 0..12 {
        var q: const u8[:] = "";
        var exp = false;
        var wm: i64 = 0;
        var ws: i64 = 0;
        var wn: i64 = 0;
        if i == 0 { q = "hello"; exp = true; ws = 1; }
        else if i == 1 { q = "+hello"; exp = true; wm = 1; }
        else if i == 2 { q = "+a b -c"; exp = true; wm = 1; ws = 1; wn = 1; }
        else if i == 3 { q = "a b"; exp = true; ws = 2; }
        else if i == 4 { q = "+a +b -c -d"; exp = true; wm = 2; wn = 2; }
        else if i == 5 { q = "  foo  "; exp = true; ws = 1; }
        else if i == 6 { q = ""; exp = false; }
        else if i == 7 { q = "   "; exp = false; }
        else if i == 8 { q = "-only"; exp = false; }
        else if i == 9 { q = "-a -b"; exp = false; }
        else if i == 10 { q = "+"; exp = false; }
        else { q = "foo -"; exp = false; }

        let r = search_query::parse_query(q);
        let post = if exp { r.rc == 0 && r.must == wm && r.should == ws && r.must_not == wn } else { r.rc > 0 && r.must == 0 && r.should == 0 };
        law(i, exp, r.ok, post);
    }
}
