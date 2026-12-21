// SPDX-FileCopyrightText: 2026 The P4 Language Consortium
//
// SPDX-License-Identifier: Apache-2.0

#include <core.p4>
@command_line("--loopsUnroll")

header H { bit<8> value; }
header_union HU { H first; H second; }

parser Parser(packet_in packet, out HU hu, out bit<3> validity) {
    state start {
        packet.extract(hu.first);
        packet.extract(hu.second);
        // The second extraction must invalidate first, leaving the union valid.
        validity = (bit<1>)hu.first.isValid() ++
                   (bit<1>)hu.second.isValid() ++ (bit<1>)hu.isValid();
        transition accept;
    }
}

parser ParserType(packet_in packet, out HU hu, out bit<3> validity);
package Top(ParserType p);
Top(Parser()) main;
