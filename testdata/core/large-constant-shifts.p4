/*
 * SPDX-FileCopyrightText: 2026 Pantherun Technologies
 *
 * SPDX-License-Identifier: Apache-2.0
 */

struct results_t {
    bit<32> right;
    bit<32> left;
    int<32> negative_right;
    int<32> positive_right;
    int<32> signed_left;
    bit<32> huge;
    bit<32> normal;
    bit<32> identity;
}
parser Parser(out results_t result);
package Pipeline(Parser p);

parser MyParser(out results_t result) {
    state start {
        bit<32> value = 5;
        int<32> negative = -5;
        result.right = value >> 65568;
        result.left = value << 65568;
        result.negative_right = negative >> 65568;
        result.positive_right = (int<32>)value >> 65568;
        result.signed_left = negative << 65568;
        result.huge = value >> (1 << 30);
        result.normal = value >> 1;
        result.identity = value >> 0;
        transition accept;
    }
}
Pipeline(MyParser()) main;
