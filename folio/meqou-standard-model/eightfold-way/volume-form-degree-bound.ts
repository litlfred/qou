import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:volume-form-degree-bound",
  title: "The first derivatives of a volume form bound its degree by three",
  proofs: ["prf:volume-form-degree-bound"],
  lean: { ref: "qou:QOU.BraidsAndKnots.DegreeThreeReason.derivatives_bound_degree", validation: "leanok" },
  uses: ["meqou-foundations:prop:volume-form-noetherian-degree-bound", "def:flavoured-quantum-observable-universe"],
  cites: ["berger-marconnet2006", "dubois-violette2007-multilinear"],
  tags: ["eightfold-way", "volume-form", "noetherian"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: question 13:39Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9zo8nCuSmv9YRBGzz3cYTC), verbatim \"Like we would need a fourth relation for higher?\"; card tap 14:39Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMSyKybrxKR3CPmxM9Rxrqy4), option \"Yes, and draft the axiom change\". No axiom is changed here. Audit docs/audits/2026-12-29-why-strands-stop-at-degree-three.md." },
  ],
});
