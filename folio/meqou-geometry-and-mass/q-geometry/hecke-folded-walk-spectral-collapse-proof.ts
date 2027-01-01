import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-folded-walk-spectral-collapse",
  renamedFrom: ["prf:feynman-history-vs-spectral-collapse"],
  of: "thm:hecke-folded-walk-spectral-collapse",
  title:
    "Proof of folded-walk history sum, two-row Schur--Weyl sector collapse, and Gelfand--Tsetlin eigenbasis dichotomy",
  lean: {
    ref: "qou:QOU.MassTheory.FeynmanHistoryVsSpectralCollapse.feynman_history_vs_spectral_collapse_package",
    validation: "leanok",
  },
  uses: [
    "thm:hecke-folded-walk-spectral-collapse",
    "meqou-foundations:thm:folded-walk-jet-cutoff-and-interval-pruner",
    "prop:h3-markov-wenzl-weights",
    "lem:feynman-markov-identification",
  ],
});
