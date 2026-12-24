import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "The Six-Rung Relational Obstruction Hierarchy and Continuum Bridge (Rung 3b & Capstone)",
  label: "chap:cross-problem-unification",
  sections: [
    section({
      title: "The six-rung relational obstruction poset and the $q$-Navier--Stokes continuum bridge",
      label: "sec:relational-obstruction-hierarchy",
      blocks: [
        "relational-hierarchy-intro",
        "six-rung-obstruction-hierarchy",
        "six-rung-hierarchy-diagram",
        "navier-stokes-continuum-and-tower-bridge",
      ],
    }),
    section({
      title: "Why naive flat tables fail: surreal monomial squeezes, $HH^2$ spoke collapse, and lacunary $q$-series",
      label: "sec:cross-problem-unification",
      blocks: [
        "millennium-bounds-via-surreals-intro",
        "surreal-bounds-graded-mikusinski",
        "millennium-unification",
        "millennium-unification-table1-data",
        "qou-obstruction-millennium-specializations",
        "skein-filtration-trichotomy",
        "open-problems-liouville-dichotomies",
      ],
    }),
    section({
      title: "Primes, continued fractions, and triple symbols",
      label: "sec:primes-continued-fraction-links",
      blocks: ["q-redei-triple-symbol", "two-bridge-shell-volume", "continued-fraction-prime-claims"],
    }),
  ],
});
