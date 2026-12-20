namespace core;

import std;

fn valid_span(lo: i64, hi: i64) -> bool {
    return lo > 0 && hi >= lo;
}
