// A call shrinking several arrays while a reference that may point into
// them is live, but read only before the call: nothing reads it after, in
// the rest of the loop or its next iteration, nor through the nested
// function, which is called only before the loop (§5.1, §7.6).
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
    fn early() -> i64 { return r; }
    var acc = early();
    var i: i64 = 0;
    while i < 2 {
        shrink();
        acc += 1;
        i += 1;
    }
    return acc;
}
fn main() {
    g2.push(5);
    print(caller(g2));
    print(g2.len);
}
