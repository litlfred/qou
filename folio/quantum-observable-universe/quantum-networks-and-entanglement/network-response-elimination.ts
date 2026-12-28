import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:network-response-elimination",
  lean: { ref: "qou:QOU.QuantumNetworks.network_response_elimination" },
  title: "Vertices can be eliminated in any order, and a matrix computes the resistance",
  uses: ["def:electrical-network"],
  cites: ["baez-fong2018"],
  proofs: ["prf:network-response-elimination"],
  tags: ["electrical-network", "effective-resistance", "elimination", "commutative-ring"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Owner tap 2026-12-28 \"Define it, matrix as theorem\" (epic qou-x2v3, beans qou-9hrk and qou-xcpn). Lean, sorry-free: `MathlibExt/Electrical/ResistanceReading.lean` (`RingNet.boundaryResponse_of_subset`, `RingNet.eliminate_comm`, `RingNet.isResistance_effResUnit`, `RingNet.effResUnit_eq_effResUnit`), stated as one theorem in the sibling `network-response-elimination.lean`.",
    },
  ],
});
