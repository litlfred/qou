import { chapter, section } from "../../schema/builders";

/**
 * q-Hyperbolic Geometry.
 *
 * Geometric realisation of braid words as knot complements: Mobius
 * energy (self-avoidance), crossing energy (Coulomb charge), Lagrange
 * resolvents (q-deformed kinematics), knot-operator energy, and
 * braiding relations (spectral filter).
 *
 * The mass-derivation sections (vertex factorisation, Feynman
 * identification, Kashiwara-Jones, quantum dilogarithm, archimedean
 * realization) moved to the Mass chapter (2026-05-27) where they
 * belong as the geometric face of the mass endomorphism.
 */
export default chapter({
  title: "q-Hyperbolic Geometry",
  label: "chap:climax-volume-mass",
  sections: [
    section({
      title: "Categorical Mobius energy and self-avoidance",
      label: "sec:mobius-energy",
      blocks: [
        "mobius-energy-intro",
        "climax-volume-mass-chapter-thread",
        "mobius-energy",
        "mobius-energy-frobenius-kernel",
        "mobius-energy-frobenius-kernel-proof",
        "mobius-energy-proof",
        "jones-mobius-diagonal",
        "jones-mobius-diagonal-proof",
        "nsi-q-deformed-kernel",
        "nsi-q-deformed-kernel-proof",
        "non-self-intersection",
        "non-self-intersection-proof",
      ],
    }),
    // def:crossing-energy and def:coulomb-charge relocated to
    // knots-particles-confinement §7 (2026-08-09, decision 5).
    section({
      title: "Crossing energy, skein asymmetry, and the Coulomb–strong ratio",
      label: "sec:crossing-energy",
      blocks: [
        "crossing-energy-intro",
        "coulomb-strong-ratio-q-rational",
        "coulomb-strong-ratio-q-rational-proof",
        "skein-crossing-asymmetry-prop",
        "skein-crossing-asymmetry-prop-proof",
        "skein-bar-antisymmetry",
        "skein-bar-antisymmetry-proof",
      ],
    }),
    section({
      title: "Lagrange Resolvents and $q$-Deformed Kinematics",
      label: "sec:lagrange-q-kinematics",
      blocks: [
        "lagrange-q-kinematics-intro",
        "q-momentum",
        "q-momentum-properties",
        "q-momentum-properties-proof",
        "q-angular-momentum",
        "q-energy",
        "kinematic-inertia-dispersion-equivalence",
        "kinematic-inertia-dispersion-equivalence-proof",
      ],
    }),
    section({
      title: "Knot-operator energy",
      label: "sec:knot-operator-energy",
      blocks: [
        "atom-isotope-confinement-intro",
        "knot-operator-energy",
        "knot-operator-energy-exists",
        "knot-operator-energy-unique",
        "local-shadow-ordering",
        "shadow-price-continuity",
        "shadow-price-continuity-proof",
        "shadow-price-rationality-remark",
        "phase-boundary-variety",
        "phase-boundary-variety-proof",
        "confinement-local-constancy",
        "confinement-local-constancy-proof",
        "selection-rule-anchors-c1-c3",
        "selection-rule-anchors-c1-c3-proof",
        "selection-rule-c2-prediction",
        "selection-rule-c2-prediction-proof",
      ],
    }),
    section({
      title: "Braiding Relations and the Spectral Filter",
      label: "sec:braiding-relations",
      blocks: [
        "braiding-relations-intro",
        "vertex-algebra-relations",
        "vertex-algebra-relations-proof",
        "vertex-algebra-relations-catalogue",
        "vertex-algebra-relations-table1-data",
        "vertex-algebra-relations-table2-data",
        "vertex-algebra-relations-table3-data",
        "vertex-algebra-presentation",
        "vertex-algebra-jet-relations",
        "vertex-algebra-jet-relations-proof",
        "vertex-algebra-jet-relations-catalogue",
        "vertex-algebra-jet-relations-table1-data",
        "vertex-algebra-jet-relations-table2-data",
        "vertex-algebra-jet-relations-table3-data",
        "vertex-algebra-jet-presentation",
        "outro-climax-volume-mass",
      ],
    }),
    section({
      title: "Задачи: trefoil crossing energy and building-block $q$-momenta",
      label: "sec:climax-zadachi",
      blocks: [
        "climax-zadachi-intro",
        "crossing-energy-trefoil",
        "q-momentum-building-block-values",
      ],
    }),
    section({
      title: "Notes et remarques: crossing weights and the three energy terms",
      label: "sec:climax-complements",
      blocks: [
        "climax-complements-intro",
        "non-self-intersection-interpretation",
        "crossing-energy-categorical-origin",
        "commutative-crossing-energy",
        "commutative-crossing-energy-table1-data",
        "commutative-crossing-energy-table2-data",
        "branch-phase-mass-tower-witness",
        "skein-crossing-asymmetry",
        "lagrange-resolvents",
        "q-momentum-remark",
        "q-angular-momentum-interpretation",
        "q-energy-terms-and-limits",
        "noether-theorem-callout",
        "knot-operator-energy-vanishing",
        "knot-operator-energy-consumers",
        "skein-archimedean-shadow",
        "t211-ideal-annihilation",
      ],
    }),
  ],
});
