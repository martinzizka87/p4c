/*
 * Copyright (C) 2026 Pantherun Technologies.
 * Protected as an unpublished work. All Rights Reserved.
 * Pantherun Technologies PROPRIETARY/CONFIDENTIAL.
 *
 * The computer program listings, specifications, and
 * documentation herein are the property of Pantherun
 * Technologies and shall not be reproduced, copied,
 * disclosed, or used in whole or in part for any reason
 * without the prior express written permission of
 * Pantherun Technologies.
 */

extern Checksum {
    Checksum();
    void update<T>(in T data);
}
control Pipe(in bit<32> value);
package Architecture(Pipe p);

control Test(in bit<32> value) {
    Checksum() checksum;
    apply { checksum.update({f0 = value, f1 = 16w1, f2 = 16w2}); }
}
Architecture(Test()) main;
