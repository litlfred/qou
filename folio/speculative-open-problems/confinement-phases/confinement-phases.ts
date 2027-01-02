import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "For Which Values of $q$ a Particle Stays Bound",
  label: "chap:confinement-phases",
  sections: [
    section({
      title: "The set of values, and its boundary",
      label: "sec:confinement-phases",
      blocks: [
        "confinement-phases-intro",
        "confinement-phase-stratification",
        "confinement-phase-stratification-proof",
        "confinement-phase-stratification-interpretation",
        "confinement-phase-boundaries",
        "phase-scoped-applicability",
      ],
    }),
  ],
});
