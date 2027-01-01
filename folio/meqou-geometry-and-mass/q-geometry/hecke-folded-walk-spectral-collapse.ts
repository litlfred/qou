import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hecke-folded-walk-spectral-collapse",
  renamedFrom: ["thm:feynman-history-vs-spectral-collapse"],
  title:
    "Folded-walk history sum, two-row Schur--Weyl sector collapse, and Gelfand--Tsetlin eigenbasis dichotomy",
  lean: {
    ref: "qou:QOU.MassTheory.FeynmanHistoryVsSpectralCollapse.feynman_history_vs_spectral_collapse_package",
    validation: "leanok",
  },
  proofs: ["prf:hecke-folded-walk-spectral-collapse"],
  uses: [
    "meqou-foundations:thm:folded-walk-jet-cutoff-and-interval-pruner",
    "prop:h3-markov-wenzl-weights",
    "meqou-foundations:lem:feynman-eigenbasis-decomposition",
    "meqou-foundations:def:feynman-trace-collapse",
    "lem:feynman-markov-identification",
    "prop:feynman-categorical-trace",
  ],
  cites: [
    "feynman1948",
    "jones1987",
    "wenzl1988",
    "hoefsmit1974",
    "okounkov-vershik1996",
    "ram2006",
  ],
  tags: [
    "feynman",
    "path-integral",
    "hecke-algebra",
    "markov-trace",
    "schur-weyl",
    "jucys-murphy",
    "gelfand-tsetlin",
    "hoefsmit",
    "ring-first",
  ],
});
