import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:categorical-trace-properties",
  title: "Trace calculus of a pivotal category",
  tags: ["category-theory", "pivotal", "trace", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0CategoricalTrace.categorical_trace_properties",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "prop:vacuum-monoid", "def:snake-identity"],
  proofs: ["prf:categorical-trace-properties"],
  cites: ["turaev1994", "egno2015", "kassel1995", "joyal-street1991"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Wraps existing MathlibExt lemmas: `qTrRight_comp_comm`, `qTrRight_leftScalar_comp`, `qTrRight_unit`, `qTrRight_id_unit`, `qTrRight_id_eq_of_iso`, `qTrRight_tensorHom_of_braided`; independence of the dual is new (`qTrRight_eq_of_exactPairing`, via `MathlibExt.coev_comp_rightDualIso`). The braided (Drinfeld) dimension `QOU.MathlibExt.qDimWith` has its own independence-of-dual lemma `qDimWith_congr_dual`; it is a different closed diagram and is not multiplicative in general, so it is not used here." },
  ],
});
