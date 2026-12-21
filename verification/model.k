import std;
import collections_deque from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 {
        var q = collections_deque::Deque { .. }; var a: i64[5] = [0; 5]; var code = i; var n = 0; var valid = true; var expected = false; var ok = false;
        for j in 4 {
            let op = code % 4; code /= 4; expected = op < 2 || n > 0;
            if op == 0 { ok = collections_deque::push_front(q, j + 1); for k in n { a[n - k] = a[n - k - 1]; } a[0] = j + 1; n += 1; }
            if op == 1 { ok = collections_deque::push_back(q, j + 1); a[n] = j + 1; n += 1; }
            if op == 2 { let x, b = collections_deque::pop_front(q); ok = b; if n > 0 { valid = valid && x == a[0]; n -= 1; for k in n { a[k] = a[k + 1]; } } }
            if op == 3 { let x, b = collections_deque::pop_back(q); ok = b; if n > 0 { n -= 1; valid = valid && x == a[n]; } }
            valid = valid && collections_deque::len(q) == n && collections_deque::is_empty(q) == (n == 0) && expected == ok;
            if n > 0 {
                let pf, pfok = collections_deque::peek_front(q);
                let pb, pbok = collections_deque::peek_back(q);
                valid = valid && pfok && pf == a[0] && pbok && pb == a[n - 1];
            }
            for k in n { let gv, gok = collections_deque::get(q, k); valid = valid && gok && a[k] == gv; }
        }
        collections_deque::clear(q);
        law(i, expected, ok, valid && collections_deque::is_empty(q));
    }
}
