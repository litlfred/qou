import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-square-varying-parameter",
  title: "The square of the Dirac operator with a varying parameter",
  tags: ["dirac", "laplacian", "varying-parameter", "ring-level", "pre-transcription"],
  cites: ["connes1994"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2DiracVaryingParameter.dirac_varying_every_item",
    validation: "leanok",
  },
  uses: ["def:categorical-dirac-operator", "def:aether-parameter"],
  proofs: ["prf:dirac-square-varying-parameter"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.PreTranscription.T2DiracVaryingParameter.dirac_varying_every_item (QOU/PreTranscription/DiracVaryingEveryItem.lean); before, it named dirac_square_varying_parameter only. Items 3 and 6 are new in the statement. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Owner card 2026-12-10, verbatim option: \"Prove (𝒟^q)² for central q (Recommended)\". Lean QOU/PreTranscription/T2DiracVaryingParameter.lean: a ring identity in E = End(A) (noncomm_ring), axioms [propext]. Item 6 is twist_comp_contraction_central in the same file (central varying q̂: hypotheses ι ∘ π_H = 0 and ι A-linear, LY ≫ ι = ι ≫ LZ; no idempotence); the scalar case twist_comp_contraction is its corollary. Owner card 2026-12-11 \"Add ι A-linear hypothesis + generalise Lean (Recommended)\". The squared operator is the corpus Dirac operator q⁻¹N + (1 − q⁻¹)P, not the composite (id + (q − 1)ι)∘∇ of the owner's note.",
    },
  ],
});
