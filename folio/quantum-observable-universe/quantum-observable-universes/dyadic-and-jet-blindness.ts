import { example } from "../../schema/builders";

export default example({
  label: "ex:dyadic-and-jet-blindness",
  title: "Dyadic and jet blindness of coarse counting rings",
  lean: {
    "ref": "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.dyadic_and_jet_blindness",
    "validation": "leanok"
  },
  uses: [
    "thm:ontological-transcription-counting-ring"
  ],
  tags: [
    "aether",
    "transcription-functor",
    "ground-ring",
    "jet-ring"
  ],
  proofs: [
    "prf:dyadic-and-jet-blindness"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Split from thm:ontological-transcription-counting-ring (old item 2) under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `dyadic_and_jet_blindness`: lean-direct exit 0, standard axioms."
    }
  ],
});
