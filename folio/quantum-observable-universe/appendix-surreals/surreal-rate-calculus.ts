import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-rate-calculus",
  title: "Surreal rate calculus for the classical-limit scaling laws",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.surreal_rate_calculus_conditional",
    validation: "not_checked",
  },
  uses: [
    "lem:surreal-squeeze",
    "rem:conway-normal-form",
    "rem:calculus-up-to-epsilon",
    "def:q-from-epsilon",
    "thm:quantum-gap-collapse",
  ],
  tags: [
    "surreal",
    "error-bounds",
    "rate-calculus",
    "mass-gap",
    "reeb-period",
    "enstrophy",
    "classical-limit",
    "millennium-problem",
  ],
});
