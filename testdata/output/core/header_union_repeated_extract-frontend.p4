#include <core.p4>


@command_line("--loopsUnroll") header First {
    bit<48> value;
}

header Second {
    bit<64> value;
}

header Third {
    bit<80> value;
}

header_union HU {
    First  first;
    Second second;
    Third  third;
}

parser Parser(packet_in packet, out HU hu, out bit<4> validity) {
    state start {
        packet.extract<First>(hu.first);
        packet.extract<Third>(hu.third);
        packet.extract<Second>(hu.second);
        validity = (bit<1>)hu.first.isValid() ++ (bit<1>)hu.second.isValid() ++ (bit<1>)hu.third.isValid() ++ (bit<1>)hu.isValid();
        transition accept;
    }
}

parser ParserType(packet_in packet, out HU hu, out bit<4> validity);
package Top(ParserType p);
Top(Parser()) main;
