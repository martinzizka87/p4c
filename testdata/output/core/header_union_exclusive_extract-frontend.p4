#include <core.p4>


@command_line("--loopsUnroll") header H {
    bit<8> value;
}

header_union HU {
    H first;
    H second;
    H third;
}

parser Parser(packet_in packet, out HU hu) {
    @name("Parser.tmp") bit<8> tmp;
    @name("Parser.tmp_0") bit<8> tmp_0;
    state start {
        tmp_0 = packet.lookahead<bit<8>>();
        tmp = tmp_0;
        transition select(tmp) {
            8w0: first;
            8w1: third;
            default: second;
        }
    }
    state first {
        packet.extract<H>(hu.first);
        transition accept;
    }
    state third {
        packet.extract<H>(hu.third);
        transition accept;
    }
    state second {
        packet.extract<H>(hu.second);
        transition accept;
    }
}

parser ParserType(packet_in packet, out HU hu);
package Top(ParserType p);
Top(Parser()) main;
