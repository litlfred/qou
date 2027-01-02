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
        "mobius-energy-additive-constant",
        "jones-mobius-diagonal",
        "jones-mobius-diagonal-proof",
        "jones-mobius-diagonal-strictness",
        "nsi-q-deformed-kernel",
        "nsi-q-deformed-kernel-proof",
        "non-self-intersection",
        "non-self-intersection-proof",
      ],
    }),
    // def:crossing-energy and def:coulomb-charge relocated to
    // knots-particles-confinement §7 (2026-08-09, decision 5).
    section({
      title: "Crossing energy and the bar-odd skein weight",
      label: "sec:crossing-energy",
      blocks: [
        "crossing-energy-intro",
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
        "selection-rule-anchors-c1-c3",
        "selection-rule-anchors-c1-c3-proof",
        "selection-rule-c2-prediction",
        "selection-rule-c2-prediction-proof",
        "multiscale-block-spin-and-ir-safe-sunset",
        "multiscale-block-spin-and-ir-safe-sunset-proof",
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
        "vertex-algebra-braid-action",
        "vertex-algebra-braid-action-proof",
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
    // ── Bring cohomology, quotient genera, and cleared skew-Cayley unitaries (qou-axp1 Tranche A8) ──
    section({
      title: "Bring cohomology, quotient genera, and cleared skew-Cayley unitaries",
      label: "sec:bring-cohomology-and-skew-cayley-algebra",
      blocks: [
        "bring-cohomology-skew-cayley-intro",
        "bring-h1-multiplicity-plane",
        "bring-hodge-splitting-s5",
        "bring-quotient-involution-genus",
        "bring-quotient-involution-genus-proof",
        "s5-swap-sign-and-torus-scale-rigidity",
        "s5-swap-sign-and-torus-scale-rigidity-proof",
        "tm1-cleared-rank-one-projectors",
        "tm1-cleared-rank-one-projectors-proof",
        "nearest-neighbor-skew-cayley-su3",
        "nearest-neighbor-skew-cayley-su3-proof",
        "two-sector-skew-cayley-quartet-max",
        "two-sector-skew-cayley-quartet-max-proof",
        "affine-scale-invariance-no-go",
        "affine-scale-invariance-no-go-proof",
        "parameter-blind-linear-slope-no-go",
        "parameter-blind-linear-slope-no-go-proof",
      ],
    }),
    section({
      title: "Задачи: trefoil crossing energy and building-block $q$-momenta",
      label: "sec:climax-zadachi",
      blocks: [
        "climax-zadachi-intro",
        "q-momentum-building-block-values",
      ],
    }),
    section({
      title: "Notes et remarques: crossing weights and the three energy terms",
      label: "sec:climax-complements",
      blocks: [
        "climax-complements-intro",
        "non-self-intersection-interpretation",
        "commutative-crossing-energy",
        "commutative-crossing-energy-table1-data",
        "lagrange-resolvents",
        "q-momentum-remark",
        "q-angular-momentum-interpretation",
        "q-energy-terms-and-limits",
        "noether-theorem-callout",
        "knot-operator-energy-vanishing",
        "skein-archimedean-shadow",
        "t211-ideal-annihilation",
      ],
    }),

    // ── Hyperbolic tilings, dilogarithm limits, volume-conjecture asymptotics, and Milnor bridge bounds (Vol 2 -> Vol 1 Tranche V2-4) ──
    section({
      title: "Hyperbolic tilings, dilogarithm limits, volume-conjecture asymptotics, and total curvature",
      label: "sec:volume-conjecture-dilogarithm-geometry",
      blocks: [
        "volume-conjecture-dilogarithm-geometry-intro",
        "borromean-ideal-octahedra-volume",
        "borromean-ideal-octahedra-volume-proof",
        "q-pochhammer-dilogarithm-limit",
        "q-pochhammer-dilogarithm-limit-proof",
        "q-pochhammer-dilogarithm-error",
        "q-pochhammer-dilogarithm-error-proof",
        "figure-eight-kashaev-saddle-analysis",
        "figure-eight-kashaev-saddle-analysis-proof",
        "figure-eight-kashaev-squeeze",
        "figure-eight-kashaev-squeeze-proof",
        "figure-eight-borromean-volume-conjecture",
        "figure-eight-borromean-volume-conjecture-proof",
        "torus-knot-kashaev-volume-zero",
        "torus-knot-kashaev-volume-zero-proof",
        "torus-knot-costin-garoufalidis-resurgence",
        "torus-knot-costin-garoufalidis-resurgence-proof",
        "five-two-cubic-branch-reflection",
        "five-two-cubic-branch-reflection-proof",
        "milnor-total-curvature-bridge-number",
        "milnor-total-curvature-bridge-number-proof",
        "q-dilogarithm-product-form",
        "q-dilogarithm-product-form-proof",
      ],
    }),
  ],
});
