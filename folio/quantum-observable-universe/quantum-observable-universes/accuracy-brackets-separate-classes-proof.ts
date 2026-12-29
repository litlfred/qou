import { proof } from "../../schema/builders";

export default proof({
  label: "prf:accuracy-brackets-separate-classes",
  of: "cor:accuracy-brackets-separate-classes",
  title: "Proof that disjoint rational brackets separate quotient classes",
  lean: {
    "ref": "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt",
    "validation": "leanok"
  },
  uses: [
    "cor:accuracy-brackets-separate-classes",
    "thm:ontological-transcription-counting-ring"
  ],
  tags: [
    "aether",
    "observational-accuracy"
  ],
});
