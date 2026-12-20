import { proof } from "../../schema/builders";

export default proof({
  label: "prf:podles-spinor-curvature-trace",
  title: "Proof that the Podleś spinor curvature keeps its classical trace but is not scalar",
  of: "prop:podles-spinor-curvature-trace",
  uses: ["prop:podles-spinor-curvature-trace"],
  cites: ["mesland-rennie2024"],
  lean: { ref: "qou:QOU.PodlesSpinorCurvature.podles_spinor_curvature_trace" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean theorem `QOU.PodlesSpinorCurvature.podles_spinor_curvature_trace` proves the algebraic claims, items 1 to 4 of the statement, over any commutative ring,»" },
  ],
});
