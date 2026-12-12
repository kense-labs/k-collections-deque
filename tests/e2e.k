import std;
import collections_deque from "..";

fn main() {
    var q = collections_deque::Deque { .. };
    for i in 256 { assert(collections_deque::push_front(q, i)); }
    assert(!collections_deque::push_back(q, 9));
    for i in 256 { let x, ok = collections_deque::pop_back(q); assert(ok && x == i); }
    assert(collections_deque::push_back(q, 9)); let v, b = collections_deque::pop_front(q); assert(b && v == 9);
    print("E2E OK");
}
