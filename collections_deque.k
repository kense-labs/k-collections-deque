namespace collections_deque;

import std;

struct Deque { data: i64[256] = [0; 256], head: i64 = 0, n: i64 = 0 }
fn push_front(q: Deque&, x: i64) -> bool {
    if q.n == 256 { return false; }
    q.head = (q.head + 255) % 256; q.data[q.head] = x; q.n += 1; return true;
}
fn push_back(q: Deque&, x: i64) -> bool {
    if q.n == 256 { return false; }
    q.data[(q.head + q.n) % 256] = x; q.n += 1; return true;
}
fn pop_front(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    let x = q.data[q.head]; q.head = (q.head + 1) % 256; q.n -= 1; return x, true;
}
fn pop_back(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    q.n -= 1; return q.data[(q.head + q.n) % 256], true;
}
fn deque_diagnostic(q: Deque&) -> const u8[:] { if q.n == 0 { return "empty"; } if q.n == 256 { return "full"; } return ""; }
