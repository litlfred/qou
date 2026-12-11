import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-cocasimir-refuted-deuteron",
  title:
    "Frobenius co-Casimir $\\Delta_\\lambda$ ansatz refuted at the deuteron",
  uses: [],
  lean: {
    ref: "qou:QOU.BraidKnot.DeltaLambdaRefutation.coCasimir_refuted_deuteron",
  },
  tags: [
    "delta-lambda",
    "refutation",
    "co-casimir",
    "gap-a",
    "deuteron",
    "formalize-the-refutation",
    "symbolic",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Restated symbolically (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). The Lean theorems `coCasimir_refuted_deuteron` and `coCasimir_wrong_sign` now take the predicted sum, the target, the tolerance and the normalisation as variables over any linearly ordered commutative ring; the former ℚ literals (computed sum, measured −B_D/m_e, gap, tol) are retired. The numbers and the witness moved to rem:frobenius-cocasimir-refuted-deuteron-measured-comparison. Once symbolic the Lean is a short sign lemma; the step it does not formalise is that the co-Casimir sum is positive, which rests on the computed witness, not on a proof." },
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:rho-prefactor-structural` from uses: the refutation is a direct comparison of the co-Casimir sum with the deuteron target (Lean `coCasimir_refuted_deuteron`); the structural prefactor rule is the alternative it motivates, not an input (owner: propagation runs both ways)." },
  ],
});
