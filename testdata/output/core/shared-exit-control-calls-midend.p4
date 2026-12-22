control Pipe(inout bit<8> x);
package Arch(Pipe p);
control Main(inout bit<8> x) {
    bool hasExited;
    @hidden action sharedexitcontrolcalls13() {
        hasExited = true;
    }
    @hidden action act() {
        hasExited = false;
    }
    @hidden action sharedexitcontrolcalls13_0() {
        hasExited = true;
    }
    @hidden action sharedexitcontrolcalls22() {
        x = x + 8w1;
    }
    @hidden table tbl_act {
        actions = {
            act();
        }
        const default_action = act();
    }
    @hidden table tbl_sharedexitcontrolcalls13 {
        actions = {
            sharedexitcontrolcalls13();
        }
        const default_action = sharedexitcontrolcalls13();
    }
    @hidden table tbl_sharedexitcontrolcalls22 {
        actions = {
            sharedexitcontrolcalls22();
        }
        const default_action = sharedexitcontrolcalls22();
    }
    @hidden table tbl_sharedexitcontrolcalls13_0 {
        actions = {
            sharedexitcontrolcalls13_0();
        }
        const default_action = sharedexitcontrolcalls13_0();
    }
    apply {
        tbl_act.apply();
        if (x == 8w0) {
            tbl_sharedexitcontrolcalls13.apply();
        }
        if (hasExited) {
            ;
        } else {
            tbl_sharedexitcontrolcalls22.apply();
            if (x == 8w0) {
                tbl_sharedexitcontrolcalls13_0.apply();
            }
        }
    }
}

Arch(Main()) main;
