import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symmetric-antisymmetric-weight-gap",
  title: "The weights of the symmetric and the antisymmetric block at every rank",
  lean: { ref: "qou:QOU.QBeta.QuantumTraceFamilyCoth.qtrace_family_closed_form" },
  proofs: ["prf:symmetric-antisymmetric-weight-gap"],
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality"],
  tags: ["quantum-dimension", "markov-trace", "hecke-algebra", "three-strands"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, braids and chains cluster). Lean, sorry-free, in `QuantumTraceFamilyCoth`: `qtrace_family_closed_form` (the statement, with both sides multiplied by the unit (q - 1/q)(q + 1/q)/2), `qtrace_family_rank_one` and `qtrace_family_rank_two` (the closed form at a = q and a = q^2). Since 2 is a unit here, the two forms are equivalent; the proof on paper does not use that 2 is a unit. The identification with quantum dimensions, the limit q -> 1 and the monotonicity in the rank are not in Lean." },
  ],
});
