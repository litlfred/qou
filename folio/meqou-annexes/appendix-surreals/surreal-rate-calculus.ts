import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-rate-calculus",
  title: "Surreal rate calculus for the classical-limit scaling laws",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.surreal_rate_asymptotic_calculus",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus", 
    "lem:surreal-squeeze",
    "rem:conway-normal-form",
    "rem:calculus-up-to-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:thm:quantum-gap-collapse",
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
