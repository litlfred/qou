import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Cross-Problem Speculative Tables and Analogies",
  label: "chap:cross-problem-unification",
  sections: [
    section({
      title: "Surreal monomial tables, Kummer evaluations, and length-filtered systems",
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
