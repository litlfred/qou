import { chapter, section } from "../../schema/builders";

/**
 * Chapter 18 — Stochastic Mechanics.
 *
 * The Markov trace $\mathrm{tr}_M$ that packages braid-word combinatorics
 * also admits an interpretation as a transition kernel of a stochastic
 * dynamics on the categorical state space. This chapter develops the
 * stochastic mechanics that emerges from the Markov trace, bar-involution
 * parity decompositions, Temperley--Lieb Bratteli walks, and the classical
 * and reverse limits of the deformed Hopf machinery.
 */
export default chapter({
  title: "Stochastic Mechanics",
  label: "chap:stochastic-mechanics",
  sections: [
    section({
      title: "Stochastic Markov kernels, pilot-wave scope, and the logarithmic-mean chain rule",
      label: "sec:pilot-wave-scope",
      renamedFrom: ["sec:stochastic-mechanics-intro"],
      blocks: [
        "stochastic-mechanics-intro",
        "pilot-wave-scope",
        "log-mean-chain-rule",
      ],
    }),
    section({
      title: "Markov braid-closure axioms and polynomial bar-involution tables",
      label: "sec:markov-axioms-braid-link",
      blocks: [
        "intro-markov-axioms-braid-link",
        "bar-involution-table1-data",
        "bar-involution-table2-data",
        "bar-involution-table3-data",
        "bar-involution-table4-data",
        "bar-involution-table5-data",
        "bar-involution-table6-data",
        "bar-involution-table7-data",
        "bar-involution-table8-data",
        "polynomial-bar-involution",
        "polynomial-bar-involution-proof",
      ],
    }),
    section({
      title: "Leibniz bar decomposition of $c_5$ and Temperley--Lieb Bratteli walks",
      label: "sec:bar-leibniz-c5-bratteli-walks",
      blocks: [
        "bar-leibniz-c5-bratteli-walks-intro",
        "polynomial-bar-involution-table-data",
        "c5-involution-leibniz-decomposition",
        "c5-involution-leibniz-decomposition-proof",
        "c5-involution-leibniz-decomposition-comparison",
        "c5-involution-leibniz-decomposition-interpretation",
        "braid-group-n-strand-table3-data",
        "tl-bratteli-walk",
        "tl-bratteli-walk-proof",
      ],
    }),
    section({
      title: "The Markov closure map and $c_k$ extraction",
      label: "sec:markov-axioms-braid-link-markov-closure-map",
      blocks: [
        "markov-closure-ck-extraction-intro",
        "braid-group-n-strand-table1-data",
        "F3-eps6-leading-eq-neg-2b-cubed",
        "markov-closure-map-axiomatic",
        "braid-group-n-strand-table2-data",
        "q-beta-gamma-gamma-canonical-derivation",
        "ck-extraction-from-algebraic-rules-table2-data",
        "ck-extraction-from-algebraic-rules-table1-data",
      ],
    }),
    section({
      title: "The classical-limit functor, quantum-gap collapse, and Hochschild deformation tower",
      label: "sec:classical-limit-construction",
      blocks: [
        "classical-limit-intro",
        "classical-limit-functor",
        "classical-limit-functor-remark",
        "classical-limit-adelic-assembly",
        "quantum-gap-collapse",
        "quantum-gap-collapse-proof",
        "quantum-gap-collapse-serre-remark",
        "classical-limit-obstruction",
        "classical-limit-obstruction-remark",
        "classical-limit-obstruction-properties",
        "classical-shadow-of-the-substrate",
      ],
    }),
    section({
      title: "Wigner obstruction reduction and twisted Hochschild tables",
      label: "sec:wigner-euler-obstruction-skein-tables",
      blocks: [
        "wigner-euler-obstruction-intro",
        "wigner-axiom",
        "qou-obstruction-reduction",
        "qou-obstruction-reduction-proof",
        "qou-obstruction-reduction-interpretation",
        "qou-obstruction-reduction-table4-data",
        "qou-obstruction-reduction-table3-data",
        "qou-obstruction-reduction-table2-data",
        "qou-obstruction-reduction-table1-data",
        "skein-resolution-obstruction",
      ],
    }),
    section({
      title: "The Reeb infinitesimal and motivic-Galois braid commutation",
      label: "sec:reeb-infinitesimal-galois-braid-commutation",
      blocks: [
        "reeb-infinitesimal-galois-braid-intro",
        "surreal-notation-cheat-sheet",
        "surreal-notation-cheat-sheet-table-data",
        "reeb-epsilon",
        "reeb-epsilon-remark",
        "q-from-epsilon",
        "q-from-epsilon-remark",
        "q-from-epsilon-rationale",
        "joint-galois-braid-figure-8-verified",
        "joint-galois-braid-figure-8-verified-proof",
        "joint-galois-braid-figure-8-verified-interpretation",
        "joint-galois-braid-discharged",
        "joint-galois-braid-discharged-proof",
      ],
    }),
    section({
      title: "Classical limit: implications",
      label: "sec:classical-limit-implications",
      blocks: [
        "classical-limit-implications-intro",
        "graded-baer-star-Hq",
        "two-filtration-bridge-small-cases",
        "two-filtration-bridge-small-cases-table-data",
        "classical-riemann-zeta",
        "classical-riemann-zeta-remark",
        "adelic-reeb-restricted-product",
        "adelic-reeb-restricted-product-proof",
        "adelic-tate-squeeze",
        "adelic-tate-motivic-dual",
      ],
    }),
    section({
      title: "Lusztig canonical basis, the AJ correspondence, and the reverse limit",
      label: "sec:canonical-basis-reverse-limits",
      renamedFrom: ["sec:stochastic-mechanics-orphan-reconnect"],
      blocks: [
        "canonical-basis-reverse-limits-intro",
        "lusztig-canonical-basis-q-eq-1",
        "phi-q-aj-machinery-identification",
        "phi-q-aj-machinery-identification-details",
        "reverse-limit-q-to-infinity",
        "outro-stochastic-mechanics",
      ],
    }),
  ],
});
