import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-markov-bar-covariant-cumulant-mixing",
  title: "Proof of prop:two-row-markov-bar-covariant-cumulant-mixing",
  proves: "prop:two-row-markov-bar-covariant-cumulant-mixing",
  tags: ["bar-involution", "markov-trace", "temperley-lieb", "wedderburn-weights", "cumulants"],
  lean: { ref: "qou:QOU.Nuclear.QBetaConventionDBarParity.qbeta_convention_d_bar_parity_complete", validation: "leanok" },
  uses: ["prop:two-row-markov-bar-covariant-cumulant-mixing"],
});
