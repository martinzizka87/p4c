control Pipe(inout bit<8> x);
package Arch(Pipe p);
control Callee(inout bit<8> x) {
    apply {
        if (x == 8w0) {
            exit;
        }
    }
}

control Main(inout bit<8> x) {
    Callee() c;
    apply {
        c.apply(x);
        x = x + 8w1;
        c.apply(x);
    }
}

Arch(Main()) main;
