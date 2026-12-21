namespace collections_deque;

import std;

struct Deque { data: i64[256] = [0; 256], head: i64 = 0, n: i64 = 0 }
inline fn push_front(q: Deque&, x: i64) -> bool {
    if q.n == 256 { return false; }
    let h = (q.head + 255) & 255; q.head = h; q.data[h] = x; q.n += 1; return true;
}
inline fn push_back(q: Deque&, x: i64) -> bool {
    if q.n == 256 { return false; }
    q.data[(q.head + q.n) & 255] = x; q.n += 1; return true;
}
inline fn pop_front(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    let x = q.data[q.head & 255]; q.head = (q.head + 1) & 255; q.n -= 1; return x, true;
}
inline fn pop_back(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    q.n -= 1; return q.data[(q.head + q.n) & 255], true;
}
inline fn peek_front(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    return q.data[q.head & 255], true;
}
inline fn peek_back(q: Deque&) -> i64, bool {
    if q.n == 0 { return 0, false; }
    return q.data[(q.head + q.n - 1) & 255], true;
}
inline fn get(q: Deque&, idx: i64) -> i64, bool {
    if idx < 0 || idx >= q.n { return 0, false; }
    return q.data[(q.head + idx) & 255], true;
}
inline fn len(q: Deque&) -> i64 { return q.n; }
inline fn is_empty(q: Deque&) -> bool { return q.n == 0; }
inline fn clear(q: Deque&) { q.head = 0; q.n = 0; }
inline fn deque_diagnostic(q: Deque&) -> const u8[:] { if q.n == 0 { return "empty"; } if q.n == 256 { return "full"; } return ""; }
