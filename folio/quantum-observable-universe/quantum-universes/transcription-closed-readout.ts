import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:transcription-closed-readout",
  title: "Two transcriptions agree on closed diagrams",
  tags: ["category-theory", "transcription-functor", "tannaka-krein", "gauge"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0ClosedDiagramGauge.closed_readout_of_monoidal_iso",
    validation: "not_checked",
  },
  uses: ["prop:closed-diagram-observer-independence", "def:quantum-universe", "def:quantum-universe-model", "def:tannaka-dual"],
  proofs: ["prf:transcription-closed-readout"],
  cites: ["deligne1990", "egno2015"],
});
