#include <core.p4>


@command_line("--loopsUnroll") header H {
    bit<8> value;
}

header_union HU {
    H first;
    H second;
}

parser Parser(packet_in packet, out HU hu, out bit<3> validity) {
    state start {
        packet.extract<H>(hu.first);
        packet.extract<H>(hu.second);
        validity = (bit<1>)hu.first.isValid() ++ (bit<1>)hu.second.isValid() ++ (bit<1>)hu.isValid();
        transition accept;
    }
}

parser ParserType(packet_in packet, out HU hu, out bit<3> validity);
package Top(ParserType p);
Top(Parser()) main;
