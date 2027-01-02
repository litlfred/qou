import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isovector-pairing-isospin-energy",
  title: "Isovector pairing on one shell costs $T(T+1)$",
  lean: { ref: "qou:QOU.Nuclear.IsovectorPairing.pairing_energy" },
  proofs: ["prf:isovector-pairing-isospin-energy"],
  uses: ["lem:quasi-spin-seniority-energy"],
  tags: ["pairing", "isospin", "wigner", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, level-filling cluster). Lean, sorry-free: `IsovectorPairing.pairing_energy`; the invariant is `invariant`, its commutation `invariant_comm₁` and `invariant_comm`, the relations are the structure `PairAlgebra`, and T(T+1) against (N-Z)^2 is `isospin_shape`. As in lem:quasi-spin-seniority-energy, states are elements of the algebra acted on from the left. That fermion pairs satisfy the relations is not in Lean; it was checked by computer with explicit fermion operators on one shell with 1 and 2 pair slots, together with the resulting values. Source of the formula: I. Talmi, Rev. Mod. Phys. 34 (1962) 704, as quoted by Neergård, nucl-th/0201009; not cited in the text because the article is not in the bibliography." },
  ],
});
