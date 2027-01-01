import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-markov-bar-covariant-cumulant-mixing",
  title: "Bar-parity twist of the two-row Markov parameter $z(q) = q^3/(q^2 + 1)$, bar-covariant state $1/[2]_q$, and cumulant rung mixing",
  lean: {
    ref: "qou:QOU.Nuclear.QBetaConventionDBarParity.qbeta_convention_d_bar_parity_complete",
    validation: "leanok",
  },
  uses: ["def:bar-involution", "def:quantum-planck-constant"],
  cites: ["jones1985", "wenzl1988"],
  proofs: ["prf:two-row-markov-bar-covariant-cumulant-mixing"],
  tags: ["bar-involution", "markov-trace", "temperley-lieb", "wedderburn-weights", "cumulants"],
});
