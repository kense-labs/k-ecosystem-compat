namespace ecosystem_compat;

import std;
import .internal.ecosystem_compat_core;

struct CompatMatrix {
    ok:               bool = false,
    rc:               i64  = 0,
    compatible_count: i64  = 0,
}

inline fn compat_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_compiler_version_range"; }
    return "no_compatible_compiler_in_matrix";
}

inline fn test_versions(min_ver: i64, max_ver: i64, compilers: const i64[:], n: i64) -> CompatMatrix {
    if !ecosystem_compat_core::valid_span(min_ver, max_ver) || n <= 0 || n > compilers.len {
        return CompatMatrix { ok: false, rc: 1, .. };
    }
    var hits: i64 = 0;
    for i in 0..n {
        if compilers[i] >= min_ver && compilers[i] <= max_ver { hits += 1; }
    }
    if hits == 0 {
        return CompatMatrix { ok: false, rc: 2, compatible_count: 0 };
    }
    return CompatMatrix { ok: true, rc: 0, compatible_count: hits };
}
