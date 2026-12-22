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
    @name("MyParser.value") bit<32> value_0;
    @name("MyParser.negative") int<32> negative_0;
    state start {
        value_0 = 32w5;
        negative_0 = -32s5;
        result.right = value_0 >> 65568;
        result.left = value_0 << 65568;
        result.negative_right = negative_0 >> 65568;
        result.positive_right = (int<32>)value_0 >> 65568;
        result.signed_left = negative_0 << 65568;
        result.huge = value_0 >> 1073741824;
        result.normal = value_0 >> 1;
        result.identity = value_0;
        transition accept;
    }
}

Pipeline(MyParser()) main;
