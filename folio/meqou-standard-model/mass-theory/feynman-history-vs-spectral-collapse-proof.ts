import { proof } from "../../schema/builders";

export default proof({
  label: "prf:feynman-history-vs-spectral-collapse",
  title:
    "Proof of folded-walk history sum, two-row Schur--Weyl sector collapse, and Gelfand--Tsetlin eigenbasis dichotomy",
  lean: {
    ref: "qou:QOU.MassTheory.FeynmanHistoryVsSpectralCollapse.feynman_history_vs_spectral_collapse_package",
    validation: "leanok",
  },
  uses: [
    "thm:feynman-history-vs-spectral-collapse",
    "meqou-foundations:thm:folded-walk-jet-cutoff-and-interval-pruner",
    "meqou-geometry-and-mass:prop:h3-markov-wenzl-weights",
    "meqou-geometry-and-mass:lem:feynman-markov-identification",
  ],
});
