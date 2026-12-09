// error: cannot call caller: it shrinks g2 while r is still used, and r may refer into g2
// A call shrinking several arrays judges each of them in turn at the same
// point, and a reference still read after the call is reported for the one
// it may point into (§5.1).
var g0: i64[>..] = [];
var g1: i64[>..] = [];
var g2: i64[>..] = [];
fn shrink() {
    g0.clear();
    g1.clear();
    g2.clear();
}
fn caller(p: i64[>..]&) -> i64 {
    let r: const i64& = p[0];
    shrink();
    return r;
}
fn main() {
    g2.push(1);
    print(caller(g2));
}
