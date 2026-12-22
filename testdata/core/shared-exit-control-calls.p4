/*
 * SPDX-FileCopyrightText: 2026 Pantherun Technologies
 *
 * SPDX-License-Identifier: Apache-2.0
 */

control Pipe(inout bit<8> x);
package Arch(Pipe p);

control Callee(inout bit<8> x) {
    apply {
        if (x == 0) {
            exit;
        }
    }
}

control Main(inout bit<8> x) {
    Callee() c;
    apply {
        c.apply(x);
        x = x + 1;
        c.apply(x);
    }
}

Arch(Main()) main;
