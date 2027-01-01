import { chapter, section } from "../../schema/builders";

/**
 * Lifting and Descent.
 *
 * Covers jet prolongation, the recursive brane tower, Yekutieli lifting,
 * the main QOU theorem, cosimplicial structure, descent, mass decomposition,
 * and the quantum dilogarithm.
 *
 * Hadron, proton/neutron, bundle, and topological-mass blocks moved to
 * braids-and-knots and q-geometric-langlands during
 * chapter restructuring (2026-03).
 */
export default chapter({
  title: "Lifting and Descent",
  label: "chap:torsion",
  sections: [
    // ── Foundations ─────────────────────────────────────────────────────
    // (Recursive Brane Tower merged here — only 2 blocks)
    section({
      title: "Jet Prolongation and the Recursive Brane Tower",
      label: "sec:jet-prolongation",
      blocks: [
        "jet-prolongation-intro",
        "lifting-and-descent-chapter-thread",
        "jet-prolongation",
        "jet-prolongation-categorical-jet",
        "jet-prolongation-categorical-jet-proof",
        "jet-comul-does-not-restrict",
        "jet-no-bialgebra-primitive",
        "jet-no-bialgebra-primitive-proof",
        "jet-no-bialgebra-group-like",
        "jet-no-bialgebra-group-like-proof",
        "sweedler-hopf-algebra",
        "sweedler-hopf-algebra-proof",
        "sweedler-noncommutative-jet",
        "sweedler-noncommutative-jet-proof",
        "sweedler-frobenius-nakayama",
        "sweedler-frobenius-nakayama-proof",
        "sweedler-antipode-from-frobenius",
        "sweedler-antipode-from-frobenius-proof",
        "jet-prolongation-proof",
        "noncommutative-jet",
        "noncommutative-jet-proof",
        "tangent-torsor-lift",
        "tangent-torsor-lift-proof",
        "recursive-brane-tower",
        "arc-space",
      ],
    }),

    // ── Categorical lifting ─────────────────────────────────────────────
    section({
      title: "Categorical Lifting: Transport and Torsion",
      label: "sec:lifting",
      blocks: [
        "lifting-intro",
        "categorical-jet-prolongation",
        "categorical-jet-prolongation-proof",
        "categorical-q-reeb-flow",
        "chen-signature-group-like",
        "chen-signature-group-like-proof",
        "chen-signature-divided-powers",
        "chen-signature-divided-powers-proof",
        "integral-shuffle-character-trivial",
        "integral-shuffle-character-trivial-proof",
        "lie-series-and-shuffles",
        "lie-series-and-shuffles-proof",
        "exponential-of-lie-series",
        "exponential-of-lie-series-proof",
        "integral-shuffle-lie-denominators",
      ],
    }),

    // ── Descent primitives (only need jet + brane tower) ───────────────
    section({
      title: "Descent Preliminaries",
      label: "ssec:descent-prelim",
      blocks: [
        "sdescent-prelim-intro",
        "descent-lemma",
        "descent-lemma-proof",
        "descent-involution",
      ],
    }),

    // ── Yekutieli lifting (needed by cosimplicial + descent) ───────────
    // Detangler P3 split (2026-05-23): 22-block sec:yekutieli-lifting
    // split into construction (lifting + QCC) and kummer-motivic
    // (Kummer filtration + motivic substrate / Galois).
    section({
      title: "Categorical lifting and quantum characteristic classes",
      label: "sec:yekutieli-lifting-construction",
      blocks: [
        "yekutieli-lifting-intro",
        "yekutieli-lifting-condition",
        "yekutieli-lifting-condition-cases",
        "quantum-characteristic-classes",
        "quantum-characteristic-classes-exists",
        "quantum-characteristic-classes-unique",
        "quantum-characteristic-classes-unique-proof",
        "quantum-characteristic-classes-exists-proof",
        "quantum-characteristic-classes-gerbe",
        "yekutieli-lifting",
        "yekutieli-lifting-proof",
        "tangent-torsor-lifting",
        "tangent-torsor-lifting-proof",
        "unit-tangent-euler-number",
        "unit-tangent-euler-number-proof",
        "riemann-hurwitz",
        "riemann-hurwitz-proof",
        "riemann-surface-euler-characteristic",
        "riemann-surface-euler-characteristic-proof",
        "qu-to-qou",
        "qu-to-qou-terminal-fibre",
        "jet-tower-splitting-bring",
      ],
    }),
    // Note: def:motivic-base-ring — substrate of the classical-limit functor;
    // lives alongside motivic-galois-character + qou-motivic-galois-instance
    // (its consumers). Detangler P34 (2026-05-22).
    section({
      title: "Kummer filtration and motivic Galois enrichment",
      label: "sec:yekutieli-lifting-kummer-motivic",
      blocks: [
        "yekutieli-lifting-kummer-motivic-intro",
        "kummer-tower",
        "adelic-substrate",
        "motivic-substrate",
        "hochschild-kummer-connection",
        "motivic-galois-character",
        "motivic-perpetual-obstruction",
        "motivic-perpetual-obstruction-proof",
        "motivic-perpetual-obstruction-euler",
        "classical-limit-functor",
        "classical-limit-functor-remark",
        "quantum-gap-collapse",
        "quantum-gap-collapse-proof",
        "quantum-gap-collapse-serre-remark",
        "aether-classical-limit-canonical-ring",
        "bring-canonical-ring-serre-duality",
        "bring-canonical-ring-serre-duality-proof",
        "classical-limit-obstruction",
        "classical-limit-obstruction-remark",
        "classical-limit-obstruction-properties",
      ],
    }),

    // ── Algebraic infrastructure ───────────────────────────────────────
    // jet-stratified-reduction + jet-stratified-benchmark moved here from
    // unital-groebner-bases (owner ruling 2026-11-28).
    section({
      title: "Direct Limit Algebra",
      label: "sec:direct-limit",
      blocks: [
        "direct-limit-intro",
        "direct-limit-algebra",
        "jet-shell",
        "vacuum-state",
        "vacuum-state-proof",
        "twisted-associative-deformation",
        "global-gluing",
        "global-gluing-proof",
        "global-gluing-twisted-quantization-remark",
        "twisted-deformation-gluing",
        "twisted-deformation-gluing-proof",
        "ordering-jet-compatibility",
        "ordering-jet-compatibility-proof",
        "jet-stratified-reduction",
        "jet-stratified-benchmark",
      ],
    }),

    // prop:gb-spectral-sequence moved from braids-and-knots per detangler P29
    // (2026-05-22); mass-identity, mass-noncommutative-drag, topological-mass
    // and their proof trees moved to mass-theory (2026-05-27).
    section({
      title: "Mass in the Brane Tower",
      label: "sec:mass-brane",
      blocks: [
        "mass-brane-intro",
        "euler-char-stability",
        "euler-char-stability-proof",
        "euler-char-stability-C",
        "tower-geometric-lower-bound",
        "tower-geometric-lower-bound-proof",
        "level-selection-not-linear",
        "level-selection-not-linear-proof",
      ],
    }),

    section({
      title: "Betti Numbers and Harmonic Basis",
      label: "sec:betti-harmonic",
      blocks: [
        "betti-harmonic-intro",
        "betti-numbers-brane",
        "q-harmonic-basis-brane",
        "weight-space-decomposition-brane",
        "algebraic-filter-classification",
        "algebraic-filter",
        "distributional-connection",
      ],
    }),

    // ── Descent (must precede cosimplicial groupoid) ───────────────────
    section({
      title: "Descent",
      label: "ssec:descent",
      blocks: [
        "descent-intro",
        "descent-eigenspaces",
        "descent-eigenspaces-proof",
        "brane-boundary",
        "brane-boundary-structure",
        "brane-boundary-codimension",
        "brane-boundary-exceptional-object",
        "brane-boundary-exceptional-object-proof",
        "brane-boundary-chirality-interface",
        "general-tower-clifford-bott-and-anomaly-parity",
        "general-tower-clifford-bott-and-anomaly-parity-proof",
      ],
    }),

    // ── Cosimplicial structure (now all deps are upstream) ─────────────
    // (Yekutieli Categorical Mapping merged here — only 1 block)
    section({
      title: "Cosimplicial Crossed Groupoid Structure",
      label: "ssec:cosimplicial-crossed-groupoid",
      blocks: [
        "cosimplicial-intro",
        "yekutieli-triple",
        "ccg-cosimplicial-identities",
        "tangent-cosimplicial-group",
        "tangent-cosimplicial-group-proof",
        "twisted-cocycle-lift",
        "twisted-cocycle-lift-proof",
        "cosimplicial-crossed-groupoid",
        "ccg-crossed-module-structure",
        "ccg-crossed-module-structure-proof",
        "crossed-module-inertia-central",
        "crossed-module-inertia-central-proof",
        "cosimplicial-crossed-groupoid-proof",
        "descent-condition",
        "descent-cocycle-deviation",
        "descent-cocycle-deviation-proof",
        "descent-condition-proof",
        "p3-blowup-yekutieli-intro",
        "p3-blowup-yekutieli",
        "tower-lifting-obstruction",
        "tower-lifting-obstruction-proof",
        "weak-equiv-invariance",
        "weak-equiv-invariance-proof",
        "weak-equiv-gns-vectors",
        "yekutieli-mapping-table",
      ],
    }),

    // ── Localized knots & Archimedean specialisations ─────────────────
    section({
      title: "Localized knots and Archimedean specialisations",
      label: "sec:archimedean-lifting-foundations",
      renamedFrom: ["sec:localized-knots"],
      blocks: [
        "localized-knot-intro",
        "localized-knot",
        "archimedean-lifting-intro",
        "jet-prolongation-C",
        "jet-prolongation-C-proof",
        "fibre-jet-connection",
        "fibre-jet-connection-proof",
        "qu-to-qou-proof",
        "brane-boundary-structure-proof",
        "outro-lifting-and-descent",
      ],
    }),

    // ── Causal cone and the energy–momentum relation (owner, 2026-12-10: end of Volume I) ─
    section({
      title: "The causal cone and the energy--momentum relation",
      label: "sec:causal-cone-energy-momentum",
      blocks: [
        "causal-cone-energy-momentum-intro",
        "information-speed-of-light",
        "energy-momentum-relation",
        "energy-momentum-relation-proof",
        "mass-energy-equivalence",
        "mass-energy-legendre-proof",
      ],
    }),

    // ── Formal groups at the classical point (bean qou-658f, 2026-12-25) ─
    section({
      title: "The multiplicative formal group at the classical point",
      label: "sec:formal-groups-classical-point",
      blocks: [
        "formal-groups-classical-point-intro",
        "gm-formal-group-law",
        "gm-formal-group-law-proof",
        "formal-group-law-comultiplication",
        "formal-group-law-comultiplication-proof",
        "distribution-algebra",
        "distribution-algebra-proof",
        "gm-formal-logarithm",
        "gm-formal-logarithm-proof",
        "gm-formal-exponential",
        "gm-formal-exponential-proof",
        "gm-automorphisms",
        "gm-automorphisms-proof",
        "gm-primitive-distribution",
        "gm-primitive-distribution-proof",
        "cartier-divided-power-bialgebra",
        "cartier-divided-power-bialgebra-proof",
        "splay-integration-any-ring",
        "splay-integration-any-ring-proof",
      ],
    }),

    section({
      title: "Задачи: descent and lifting for $\\mathrm{SU}(2)$",
      label: "sec:lifting-zadachi",
      blocks: [
        "lifting-zadachi-intro",
        "jet-prolongation-su2",
        "recursive-brane-tower-su2",
        "brane-tower-levels",
        "descent-lemma-su2",
        "descent-involution-su2",
        "yekutieli-lifting-condition-su2",
        "quantum-characteristic-classes-su2",
        "yekutieli-lifting-su2",
        "qu-to-qou-su2",
        "direct-limit-algebra-su2",
        "vacuum-state-su2",
        "descent-eigenspaces-su2",
        "brane-boundary-su2",
      ],
    }),

    section({
      title: "Notes et remarques: the brane tower and the direct limit algebra",
      label: "sec:lifting-complements",
      blocks: [
        "lifting-complements-intro",
        "prolongation-categorical",
        "arc-space-brane-tower",
        "reeb-primes-as-orbits",
        "yekutieli-setting-explicit",
        "kummer-filtration-obstruction",
        "hkr-theorem",
        "s1-action-and-loop-space",
        "motivic-galois-character-remark",
        "kummer-tower-motivic-galois",
        "thrice-punctured-exceptional-divisor",
        "thrice-punctured-exceptional-divisor-proof",
        "direct-limit-algebra-remark",
        "direct-limit-lusztig",
        "stack-like-structure",
        "global-gluing-interpretation",
        "ordering-jet-compatibility-time",
        "algebraic-filter-physical",
        "fermionic-twisted-sectors",
        "brane-boundary-remark",
        "descent-reduction-zero",
        "descent-reduction",
        "descent-reduction-two",
        "descent-reduction-three",
        "descent-fixed-point",
        "yekutieli-triple-remark",
        "ccg-cosimplicial-identities-remark",
        "jet-as-descent",
        "p3-blowup-yekutieli-sobolev",
        "blowup-cohomological-address",
        "localized-knot-remark",
        "yekutieli-archimedean-band",
      ],
    }),
  ],
});
