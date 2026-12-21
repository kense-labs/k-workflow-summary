namespace workflow_summary_core;

import std;

inline fn status_word(all_green: bool) -> const u8[:] {
    return if all_green { "PASS" } else { "FAIL" };
}
