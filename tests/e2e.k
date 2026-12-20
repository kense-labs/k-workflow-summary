import std;
import workflow_summary from "..";

fn main() {
    let s = workflow_summary::render_summary("ci", 4, 0, 1, 64);
    assert(s.ok && s.all_green && s.markdown[..] == "## ci: PASS (4/5)");

    let f = workflow_summary::render_summary("ci", 3, 1, 0, 64);
    assert(f.ok && !f.all_green && f.markdown[..] == "## ci: FAIL (3/4)");

    let small = workflow_summary::render_summary("ci", 1, 0, 0, 5);
    assert(!small.ok && small.rc == 2);
    assert(workflow_summary::summary_diagnostic(small.rc) == "summary_exceeds_byte_budget");
    assert(workflow_summary::summary_diagnostic(99) == "unknown_error");
    let e1 = workflow_summary::render_summary("", 1, 0, 0, 64);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
