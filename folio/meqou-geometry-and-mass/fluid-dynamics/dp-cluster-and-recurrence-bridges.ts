import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dp-cluster-and-recurrence-bridges",
  renamedFrom: ["thm:divided-power-corpus-bridges-and-recurrences"],
  title: "Divided-power bridges for involution carriers, cluster cumulants, torsion moments, and Habiro heat-kernel jets",
  lean: { ref: "qou:QOU.Core.DividedPowerCorpusBridgesAndRecurrences.divided_power_corpus_bridges_and_recurrences", validation: "leanok" },
  proofs: ["prf:dp-cluster-and-recurrence-bridges"],
  uses: [
    "thm:dp-exponential-and-logarithm",
    "thm:dp-generating-functions-and-cumulants",
  ],
  cites: ["berthelot1974", "habiro2008"],
  tags: ["commutative-ring", "divided-powers", "cumulants", "habiro", "generating-functions"],
});
