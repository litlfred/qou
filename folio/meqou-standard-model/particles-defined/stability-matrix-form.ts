import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stability-matrix-form",
  lean: { ref: "qou:QOU.BraidKnot.stability_matrix_form" },
  title: "A matrix computes stability",
  uses: ["def:lp-stable"],
  cites: ["geckpfeiffer2000"],
  proofs: ["prf:stability-matrix-form"],
  tags: ["stability", "gram-matrix", "hecke-algebra", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner tap 2026-12-28 22:26:50Z \"By the word, same test\" (bean qou-kvok, epic qou-x2v3, PR 21410): the former definition G x >= 0, now a theorem. Lean, sorry-free, for every number of strands over any commutative ring with an order relation: `QOU/Confinement/WordStability.lean` (`stableElt_iff_reduced`, `stableElt_iff_coord`)." },
  ],
});
