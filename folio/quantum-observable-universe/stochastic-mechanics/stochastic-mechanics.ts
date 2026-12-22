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
      title: "The stochastic reading",
      label: "sec:pilot-wave-scope",
      renamedFrom: ["sec:stochastic-mechanics-intro"],
      blocks: [
        "stochastic-mechanics-intro",
        "stochastic-mechanics-chapter-thread",
        "gibbs-weight",
        "vertex-factor",
      ],
    }),
    section({
      title: "Leibniz bar decomposition of $c_5$",
      label: "sec:bar-leibniz-c5-bratteli-walks",
      renamedFrom: ["sec:markov-axioms-braid-link"],
      blocks: [
        "c5-leibniz-decomposition-intro",
        "c5-involution-leibniz-decomposition",
        "c5-involution-leibniz-decomposition-proof",
        "c5-involution-leibniz-decomposition-comparison",
        "c5-involution-leibniz-decomposition-interpretation",
        "bar-involution-table3-data",
      ],
    }),
    section({
      title: "The Markov closure map and $c_k$ extraction",
      label: "sec:markov-axioms-braid-link-markov-closure-map",
      blocks: [
        "markov-closure-ck-extraction-intro",
        "F3-eps6-leading-eq-neg-2b-cubed",
        "markov-closure-map-axiomatic",
        "braid-group-n-strand-table2-data",
        "q-beta-gamma-gamma-canonical-derivation",
        "ck-extraction-from-algebraic-rules-table2-data",
        "ck-extraction-from-algebraic-rules-table1-data",
      ],
    }),
    section({
      title: "The Reeb infinitesimal and motivic-Galois braid commutation",
      label: "sec:reeb-infinitesimal-galois-braid-commutation",
      blocks: [
        "reeb-infinitesimal-galois-braid-commutation-intro",
        "joint-galois-braid-figure-8-verified",
        "joint-galois-braid-figure-8-verified-proof",
        "joint-galois-braid-figure-8-verified-interpretation",
      ],
    }),
    section({
      title: "Lusztig canonical basis, the AJ correspondence, and the reverse limit",
      label: "sec:canonical-basis-reverse-limits",
      renamedFrom: ["sec:stochastic-mechanics-orphan-reconnect", "sec:classical-limit-implications"],
      blocks: [
        "canonical-basis-reverse-limits-intro",
        "lusztig-canonical-basis-q-eq-1",
        "phi-q-aj-machinery-identification",
        "phi-q-aj-machinery-identification-details",
        "reverse-limit-q-to-infinity",
        "jackson-depth-filtration",
        "graded-baer-star-Hq",
        "outro-stochastic-mechanics",
      ],
    }),
  ],
});
