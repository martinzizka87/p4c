// SPDX-FileCopyrightText: 2026 The P4 Language Consortium
//
// SPDX-License-Identifier: Apache-2.0

#include <core.p4>
@command_line("--loopsUnroll")

header First { bit<48> value; }
header Second { bit<64> value; }
header Third { bit<80> value; }
header_union HU { First first; Second second; Third third; }

parser Parser(packet_in packet, out HU hu, out bit<4> validity) {
    state start {
        packet.extract(hu.first);
        packet.extract(hu.third);
        packet.extract(hu.second);
        // All 24 bytes are consumed; only second remains valid.
        validity = (bit<1>)hu.first.isValid() ++
                   (bit<1>)hu.second.isValid() ++
                   (bit<1>)hu.third.isValid() ++ (bit<1>)hu.isValid();
        transition accept;
    }
}

parser ParserType(packet_in packet, out HU hu, out bit<4> validity);
package Top(ParserType p);
Top(Parser()) main;
