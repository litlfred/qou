import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-cocasimir-refuted-deuteron",
  title:
    "Frobenius co-Casimir $\\Delta_\\lambda$ ansatz refuted at the deuteron",
  uses: [],
  lean: {
    ref: "qou:QOU.BraidKnot.DeltaLambdaRefutation.positive_sum_misses_negative_target",
  },
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_h3a_co_casimir.py",
    witness: "computations/rho-k-h3a-co-casimir.witness.json",
    status: "verified",
  },
  tags: [
    "delta-lambda",
    "refutation",
    "co-casimir",
    "gap-a",
    "deuteron",
    "formalize-the-refutation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "**Lean restated without the measured target (owner card 2026-12-26, \"Clean all, keep comparisons as prose\").** `positive_sum_misses_negative_target`: no positive rescaling of a positive sum reaches a negative target. It replaces `coCasimir_refuted_deuteron` and `coCasimir_wrong_sign`, which held the deuteron binding energy as a typed decimal; those are in fsh-guts retired-lean/q0-windows-main-2026-12-26/. The prediction in the text now reads +0.173 m_e, the value of the current witness (it read +0.145, from the witness before its 2026-10-05 regeneration).",
    },
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:rho-prefactor-structural` from uses: the refutation is a direct comparison of the co-Casimir sum with the deuteron target (Lean `coCasimir_refuted_deuteron`); the structural prefactor rule is the alternative it motivates, not an input (owner: propagation runs both ways)." },
  ],
});
