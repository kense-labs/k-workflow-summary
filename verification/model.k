import std;
import workflow_summary from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for p in 0..3 {
        for f in 0..3 {
            for mb_i in 0..3 {
                let mb = if mb_i == 0 { 0 } else if mb_i == 1 { 8 } else { 64 };
                let exp = mb == 64;
                let r = workflow_summary::render_summary("j", p, f, 0, mb);
                let post = if exp {
                    r.rc == 0 && r.all_green == (f == 0) && starts_with(r.markdown[..], "## j: ")
                } else {
                    r.rc > 0 && r.markdown.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
