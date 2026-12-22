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
        result.right = 32w0;
        result.left = 32w0;
        result.negative_right = -32s1;
        result.positive_right = 32s0;
        result.signed_left = 32s0;
        result.huge = 32w0;
        result.normal = 32w2;
        result.identity = 32w5;
        transition accept;
    }
}

Pipeline(MyParser()) main;
