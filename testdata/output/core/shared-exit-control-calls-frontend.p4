control Pipe(inout bit<8> x);
package Arch(Pipe p);
control Main(inout bit<8> x) {
    apply {
        if (x == 8w0) {
            exit;
        }
        x = x + 8w1;
        if (x == 8w0) {
            exit;
        }
    }
}

Arch(Main()) main;
