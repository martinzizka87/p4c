extern Checksum {
    Checksum();
    void update<T>(in T data);
}

control Pipe(in bit<32> value);
package Architecture(Pipe p);
control Test(in bit<32> value) {
    Checksum() checksum;
    apply {
        checksum.update({f0 = value,f1 = 16w1,f2 = 16w2});
    }
}

Architecture(Test()) main;
