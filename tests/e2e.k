import std;
import ecosystem_compat from "..";

fn main() {
    let cs: const i64[3] = [803, 805, 900];
    let r = ecosystem_compat::test_versions(804, 899, cs[..], 3);
    assert(r.ok && r.compatible_count == 1);

    let none = ecosystem_compat::test_versions(950, 999, cs[..], 3);
    assert(!none.ok && none.rc == 2);
    assert(ecosystem_compat::compat_diagnostic(none.rc) == "no_compatible_compiler_in_matrix");

    let e1 = ecosystem_compat::test_versions(900, 800, cs[..], 3);
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_compat::compat_diagnostic(0) == "ok");
    assert(ecosystem_compat::compat_diagnostic(1) == "invalid_compiler_version_range");
    print("E2E OK");
}
