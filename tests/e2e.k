import std;
import collections_deque from "..";

fn main() {
    var q = collections_deque::Deque { .. };
    assert(collections_deque::is_empty(q) && collections_deque::len(q) == 0);
    let _, pf0 = collections_deque::peek_front(q); assert(!pf0);
    let _, pb0 = collections_deque::peek_back(q); assert(!pb0);
    let _, g0 = collections_deque::get(q, 0); assert(!g0);
    for i in 256 { assert(collections_deque::push_front(q, i)); }
    assert(!collections_deque::is_empty(q) && collections_deque::len(q) == 256);
    assert(!collections_deque::push_back(q, 9));
    let pf, pfok = collections_deque::peek_front(q); assert(pfok && pf == 255);
    let pb, pbok = collections_deque::peek_back(q); assert(pbok && pb == 0);
    let gv, gok = collections_deque::get(q, 1); assert(gok && gv == 254);
    for i in 256 { let x, ok = collections_deque::pop_back(q); assert(ok && x == i); }
    assert(collections_deque::push_back(q, 9));
    let v, b = collections_deque::pop_front(q); assert(b && v == 9);
    collections_deque::push_back(q, 42);
    collections_deque::clear(q);
    assert(collections_deque::is_empty(q));
    print("E2E OK");
}
