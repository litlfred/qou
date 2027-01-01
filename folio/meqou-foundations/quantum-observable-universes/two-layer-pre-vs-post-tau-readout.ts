import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-layer-pre-vs-post-tau-readout",
  title: "Pre-transcription closed evaluation and post-transcription fibre trace",
  interprets: "def:quantum-observable-universe",
  tags: ["category-theory", "fibre-functor", "trace", "readout"],
  lean: {
    ref: "qou:QOU.Core.FunctorialModels.matrix_tracial_eq_smul_trace",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "thm:ontological-transcription-counting-ring",
    "prop:transcription-fibre-rank-two",
  ],
  cites: ["reshetikhin-turaev1990"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Owner Ruling Q1-A + Q1-B (2026-12-01): `QOUModel.closedEval` (`End(𝟙_ C) →* R`, Reshetikhin–Turaev `reshetikhin-turaev1990` ribbon link evaluation) and `fibreTrace` (`Matrix.traceLinearMap`, unique up to scale on `M_N(R)` over any `[CommRing R]` by `matrix_tracial_eq_smul_trace` in `QOU/Core/FunctorialQOUModelsAndNaturality.lean`) are determined by the pre-`τ` vs post-`τ` mathematical layer rather than by an empirical fit.",
    },
  ],
});
