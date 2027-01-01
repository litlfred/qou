import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-universe-vacuum-transcription-faithful",
  title: "Vacuum processes are transcribed faithfully",
  interprets: "thm:ontological-transcription-counting-ring",
  uses: [
    "thm:ontological-transcription-counting-ring",
    "def:quantum-universe",
    "def:quantum-observable-universe",
    "ex:dyadic-and-jet-blindness"
  ],
  tags: [
    "aether",
    "transcription-functor",
    "vacuum"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Vacuum faithfulness, formerly a clause of item 1 of thm:ontological-transcription-counting-ring, moved here under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). Lean: `QOU.Core.OntologicalTranscriptionAndCountingTower.quantumUniverseVacuum_faithful` (standard axioms)."
    }
  ],
});
