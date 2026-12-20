namespace workflow_summary;

import std;
import .internal.workflow_summary_core;

struct JobSummary {
    ok:        bool      = false,
    rc:        i64       = 0,
    all_green: bool      = false,
    markdown:  u8[..127] = "",
}

fn summary_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_job_summary_counts"; }
    if rc == 2 { return "summary_exceeds_byte_budget"; }
    return "unknown_error";
}

fn render_summary(job: const u8[:], passed: i64, failed: i64, skipped: i64, max_bytes: i64) -> JobSummary {
    if job.len == 0 || passed < 0 || failed < 0 || skipped < 0 || max_bytes <= 0 {
        return JobSummary { ok: false, rc: 1, .. };
    }
    let all_green = failed == 0;
    var buf: u8[>..] = [];
    buf.append("## ");
    buf.append(job);
    buf.append(": ");
    buf.append(workflow_summary_core::status_word(all_green));
    buf.append(" (");
    buf.append(str(passed)[..]);
    buf.push(47);
    buf.append(str(passed + failed + skipped)[..]);
    buf.push(41);
    if buf.len > max_bytes || buf.len > 127 {
        return JobSummary { ok: false, rc: 2, .. };
    }
    var out = JobSummary { ok: true, rc: 0, all_green: all_green, .. };
    out.markdown = buf[..];
    return out;
}
