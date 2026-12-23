import { chapter, section } from "../../schema/builders";

/**
 * Chapter 1: Quantum Universes.
 *
 * The QU axioms: a braided monoidal category (rigidity is imposed only
 * in Chapter 2, on a quantum observable universe) with a
 * Frobenius--Hopf object, a fibre functor, and a differential
 * calculus.  Chapter 2 adds observability, measurability, and the
 * volume constraint to obtain the Quantum Observable Universe (QOU).
 *
 * Structures available on a QU alone: Frobenius pairing, higher forms,
 * involutive/dagger structure, Tannaka--Krein, connections, jets,
 * and the Hodge star.
 */
export default chapter({
  title: "Quantum Universes",
  label: "chap:qu",
  sections: [
    section({
      title: "Introduction and rigid monoidal categories",
      label: "sec:rigid-monoidal",
      blocks: [
        "quantum-universes-intro",
        "quantum-universes-chapter-thread",
        "scheme-notation",
        "rigid-monoidal-intro",
        "snake-identity",
        "rigid-monoidal-category",
        "rigid-monoidal-vect",
      ],
    }),

    section({
      title: "Closed diagrams, traces and observers",
      label: "sec:closed-diagrams",
      blocks: [
        "closed-diagrams-intro",
        "vacuum-monoid",
        "vacuum-monoid-proof",
        "vacuum-ring",
        "vacuum-ring-proof",
        "categorical-trace",
        "categorical-trace-properties",
        "categorical-trace-properties-proof",
        "pivotal-structures-torsor",
        "pivotal-structures-torsor-proof",
        "closed-diagram-observer-independence",
        "closed-diagram-observer-independence-proof",
        "braid-closure",
        "markov-moves-trace-identities",
        "markov-moves-trace-identities-proof",
        "markov-curl-twist",
        "universal-temperley-lieb-vacuum-ring",
        "self-dual-loop-sign",
        "self-dual-loop-sign-proof",
        "full-twist-twists",
        "full-twist-twists-proof",
        "ribbon-twist-jets-from-braiding",
        "coend-ribbon-functional",
        "coend-ribbon-functional-proof",
      ],
    }),

    section({
      title: "The Quantum Universe",
      label: "sec:quantum-universe",
      blocks: [
        "quantum-universe-intro",
        "frobenius-hopf-substrate",
        "quantum-universe",
        "quantum-universe-model",
        "qu-axioms-as-diagrams",
        "closed-diagram-frame-coinvariant",
        "closed-diagram-frame-coinvariant-proof",
        "frame-vs-framing",
        "trace-prefix-causal-site",
        "trace-prefix-causal-site-proof",
        "trace-monoid-braid-words",
        "haar-integral-hypotheses",
        "quantum-universe-exists",
        "quantum-universe-exists-proof",
        "tau-notation",
        "frobenius-pairing",
        "frobenius-pairing-exists",
        "frobenius-pairing-exists-proof",
      ],
    }),
    section({
      title: "Uniqueness and the $\\mathrm{SU}(2)$ realisation",
      label: "sec:quantum-universe-frobenius-pairing-unique",
      blocks: [
        "quantum-universe-frobenius-pairing-unique-intro",
        "frobenius-pairing-unique",
        "frobenius-pairing-unique-proof",
        "frobenius-pairing-unique-hypotheses",
        "frobenius-pairing-su2",
        "quantum-universe-su2",
        "quantum-universe-su2-table1-data",
        "higher-forms",
        "fundamental-object-explication",
        "fundamental-object",
        "tannaka-dual",
        "simple-objects-V",
        "hochschild-homology",
        "grothendieck-group-of-a-qou",
        "chern-character",
      ],
    }),

    section({
      title: "Consequences of the QU axioms",
      label: "sec:qu-consequences",
      blocks: [
        "qu-consequences-intro",
        "frobenius-relation",
        "frobenius-relation-proof",
        "involutive-structure",
        "positive-definite-dagger",
        "positive-definite-dagger-proof",
        "transcription-naturality-and-tannakian-comparison",
        "transcription-naturality-and-tannakian-comparison-proof",
        "transcription-closed-readout",
        "transcription-closed-readout-proof",
      ],
    }),

    section({
      title: "Structures on a Quantum Universe",
      label: "sec:qu-structures",
      blocks: [
        "qu-structures-intro",
        "categorical-connection",
        "categorical-connection-exists",
        "categorical-connection-exists-proof",
        "categorical-connection-exists-braided",
        "categorical-connection-unique",
        "categorical-connection-unique-proof",
        "categorical-module-connection",
        "module-connection-twist",
        "module-connection-twist-proof",
        "categorical-jet",
        "categorical-hodge-star",
        "categorical-hodge-star-exists",
        "categorical-hodge-star-exists-proof",
        "categorical-hodge-star-unique",
        "categorical-hodge-star-unique-proof",
        "poisson-object",
        "outro-quantum-universes",
      ],
    }),

    section({
      title: "Задачи: the structures of a quantum universe on $\\mathrm{SU}(2)$",
      label: "sec:qu-zadachi",
      blocks: [
        "qu-zadachi-intro",
        "higher-forms-su2",
        "fundamental-object-su2",
        "vacuum-algebra-quantum-plane",
        "tannaka-dual-su2",
        "frobenius-relation-su2",
        "involutive-structure-example",
        "positive-dagger-su2",
        "categorical-connection-su2",
        "hodge-su2",
      ],
    }),

    section({
      title: "Notes et remarques: the axioms and Tannaka--Krein duality",
      label: "sec:qu-complements",
      blocks: [
        "qu-complements-intro",
        "monoidal-justification",
        "frobenius-hopf-two-coproducts",
        "quantum-universe-axiom-motivation",
        "frobenius-geometric-role",
        "fundamental-object-remark",
        "tannaka-dual-remark",
        "unit-simplicity",
        "grothendieck-group-of-a-qou-remark",
        "dagger-notation",
        "tannaka-krein-overview",
        "axiom-independence",
        "categorical-hodge-star-remark",
        "poisson-hkr-connection",
      ],
    }),
  ],
});
