import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:characters-and-weights",
  title: "Characters and weights of charged strands",
  tags: ["exterior-power", "charge", "character", "weight"],
  proofs: ["prf:characters-and-weights"],
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqMat.characters_and_weights", validation: "leanok" },
  uses: ["def:strand-degree", "def:fundamental-object", "def:exterior-states-of-a-sum", "prop:exterior-states-of-a-sum"],
  cites: ["klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Approved by the owner on a card in the swarm manager's session, 2027-01-01 (relayed), verbatim option \"A Approve all (Recommended)\". Bean qou-flv1." },
    { kind: "caveat", date: "2027-01-01", body: "Items 3 and 4 assume the basis by subsets and its weights. For one strand of O_q(SL_k) the basis is the Lean theorem QOU.AlgebraicSubstrate.OqMat.strandExterior_basis (CompactQuantumMetrics/OqSLExterior.lean), for r^k q = 1 and 1 + q^2 a unit. It does not state the weights." },
  ],
});
