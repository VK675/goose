// error: cannot call caller: it shrinks g2 while r is still used, and r may refer into g2
// A nested function declared in an outer open block reads the reference
// after the shrink, in the next iteration of the loop as well (§5.1, §7.6).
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
    fn later() -> i64 { return r; }
    var acc: i64 = 0;
    var i: i64 = 0;
    while i < 2 {
        shrink();
        acc += later();
        i += 1;
    }
    return acc;
}
fn main() {
    g2.push(1);
    print(caller(g2));
}
