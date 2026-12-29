import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ontological-transcription-counting-ring",
  of: "thm:ontological-transcription-counting-ring",
  title:
    "Proof of aether transcription into counting rings and monotonic observational refinement",
  lean: {
    ref: "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt",
    validation: "leanok",
  },
  uses: [
    "thm:ontological-transcription-counting-ring",
    "def:quantum-universe", "def:quantum-universe-model",
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "rem:q-generic-ground-ring",
  ],
  tags: [
    "aether",
    "transcription-functor",
    "ground-ring",
    "constructive-mathematics",
  ],
});
