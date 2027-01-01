import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ontological-transcription-counting-ring",
  of: "thm:ontological-transcription-counting-ring",
  title:
    "Proof of aether transcription into counting rings: base-change naturality and counting towers",
  lean: {
    ref: "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ontological_transcription_naturality_and_towers",
    validation: "leanok",
  },
  uses: [
    "thm:ontological-transcription-counting-ring",
    "ex:dyadic-and-jet-blindness",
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
