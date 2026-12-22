// SPDX-FileCopyrightText: 2026 The P4 Language Consortium
//
// SPDX-License-Identifier: Apache-2.0

#include <core.p4>
@command_line("--loopsUnroll")

header H { bit<8> value; }
header_union HU { H first; H second; H third; }

parser Parser(packet_in packet, out HU hu) {
    state start {
        transition select(packet.lookahead<bit<8>>()) {
            0: first;
            1: third;
            default: second;
        }
    }
    state first {
        packet.extract(hu.first);
        transition accept;
    }
    state third {
        packet.extract(hu.third);
        transition accept;
    }
    state second {
        packet.extract(hu.second);
        transition accept;
    }
}
parser ParserType(packet_in packet, out HU hu);
package Top(ParserType p);
Top(Parser()) main;
