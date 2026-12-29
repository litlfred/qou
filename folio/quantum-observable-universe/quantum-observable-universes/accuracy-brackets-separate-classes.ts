import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:accuracy-brackets-separate-classes",
  title: "Disjoint rational brackets separate quotient classes",
  lean: {
    "ref": "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt",
    "validation": "leanok"
  },
  uses: [
    "thm:ontological-transcription-counting-ring"
  ],
  tags: [
    "aether",
    "constructive-mathematics",
    "observational-accuracy",
    "lawvere-cuts"
  ],
  proofs: [
    "prf:accuracy-brackets-separate-classes"
  ],
  cites: [
    "lawvere1973"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Split from thm:ontological-transcription-counting-ring (old item 4) under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). The Lean states the conclusion as `¬ IndistinguishableIn P (O.tower.spec N) x y`, which `distinguishable_iff_modelClass_ne` turns into the class inequality. Width monotonicity (`width_anti`) and benchmark exclusion (`excludesBenchmark_mono`) are kept as one sentence."
    }
  ],
});
