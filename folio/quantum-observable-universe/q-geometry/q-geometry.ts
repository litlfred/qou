import { chapter, section } from "../../schema/builders";

/**
 * q-Geometry.
 *
 * Opened 2026-12-19 (owner card tap 13:25Z, "New Vol I chapter after
 * networks" on "Where should the 106 q-Geometry blocks go?"; see
 * docs/coordination/owner-rulings.md). Collects the pure geometry that was
 * spread over seven chapters: quantum integers, q-cells and q-tetrahedra,
 * facet splits, q-geodesics, non-abelian Stokes on the shaped tetrahedron,
 * the Podleś sphere and the categorical Lichnerowicz formula, the
 * hyperelliptic quintic and Bring's surface, and ideal tetrahedra and knot
 * volumes. Particle readings and comparisons stay in their chapters.
 * Source chapters (main of 2026-12-26): braids-and-knots,
 * quantum-networks-and-entanglement, nuclear-interactions, mass-endomorphism,
 * quantum-observable-universes, brings-surface, mass-archimedean-realisation.
 *
 * prop/prf tetrahedral-simplicial-network-saturation (listed in the
 * proposal) stay in nuclear-interactions: they name the proton, neutron and
 * baryons, and the 2026-12-18 ruling "Vol I names no particle" moved them
 * to Vol II (6e87248e1). 104 blocks moved.
 *
 * Labels are unchanged. The three source sections emptied by the move keep
 * their labels through `renamedFrom`. No Задачи section yet: no exercise
 * blocks exist for this chapter (as in quantum-networks-and-entanglement).
 */
export default chapter({
  title: "$q$-Geometry",
  label: "chap:q-geometry",
  sections: [
    section({
      title: "Quantum integers and the $q^k$ scales",
      label: "sec:q-geometry-quantum-integers",
      blocks: [
        "quantum-integer-steinberg-factorisation",
      ],
    }),
    section({
      title: "$q$-cells, $q$-tetrahedra and hinge folding",
      label: "sec:q-geometry-q-cells-tetrahedra",
      blocks: [
        "q-cell-fcc-deficit-closed-form",
        "q-cell-fcc-deficit-closed-form-proof",
        "facet-lids",
        "high-energy-impact-folding-rebound",
        "high-energy-impact-folding-rebound-proof",
        "tetrahedron-plaquette-hinge-spectral-bridge",
        "tetrahedron-plaquette-hinge-spectral-bridge-proof",
      ],
    }),
    section({
      title: "The quantum tetrahedron: mirror symmetry and the edge $q$-Weyl algebra",
      label: "sec:q-geometry-tetrahedron-algebras",
      blocks: [
        "tetrahedron-mirror-invariance",
        "tetrahedron-mirror-invariance-proof",
        "tetrahedron-mirror-invariance-remark",
        "tetrahedral-net-symmetry",
      ],
    }),
    section({
      title: "Facet splits and the $q$-barycentre",
      label: "sec:q-geometry-facet-splits",
      blocks: [
        "facet-stellar-area-split",
        "facet-stellar-area-split-proof",
        "facet-split-net-depth2-figure",
        "facet-split-net-sim",
      ],
    }),
    section({
      title: "$q$-geodesics, caustics and belt folding",
      label: "sec:q-geometry-geodesics",
      renamedFrom: ["sec:huygens-q-geodesic-belt-folding"],
      blocks: [
        "huygens-q-geodesic-belt-folding-intro",
        "huygens-q-geodesic-caustic-and-belt-folding",
        "huygens-q-geodesic-caustic-and-belt-folding-proof",
        "spacetime-aw3-unimodular-td-pachner",
        "spacetime-aw3-unimodular-td-pachner-proof",
      ],
    }),
    section({
      title: "Non-abelian Stokes on the shaped tetrahedron",
      label: "sec:q-geometry-tetrahedral-stokes",
      blocks: [
        "shaped-tetrahedra-qsc-and-nonabelian-stokes",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes-proof",
      ],
    }),
    section({
      title: "The Podleś sphere and the categorical Lichnerowicz formula",
      label: "sec:q-geometry-podles",
      blocks: [
        "podles-spinor-curvature-trace",
        "podles-spinor-curvature-trace-proof",
        "suq2-weitzenbock",
        "suq2-weitzenbock-proof",
        "podles-surviving-axis-figure",
        "reeb-clifford-weitzenbock",
        "reeb-clifford-weitzenbock-proof",
        "categorical-lichnerowicz",
        "categorical-lichnerowicz-conjecture",
        "categorical-lichnerowicz-proof",
        "dolbeault-reading-square",
        "dolbeault-reading-square-proof",
        "twisted-dolbeault-square",
        "twisted-dolbeault-square-proof",
        "categorical-lichnerowicz-dolbeault",
      ],
    }),
    section({
      title: "The hyperelliptic quintic and its $\\mathbb{Z}_5$ symmetry",
      label: "sec:q-geometry-bring-quintic",
      blocks: [
        "bring-algebraic-substructure-intro",
        "hyperelliptic-quintic",
        "x5-z5-automorphism",
        "x5-z5-automorphism-proof",
        "x5-bring-weight-identification",
        "x5-bring-weight-identification-proof",
        "hyperelliptic-z5-classification",
        "hyperelliptic-z5-classification-proof",
      ],
    }),
    section({
      title: "Bring's surface",
      label: "sec:q-geometry-bring-surface",
      renamedFrom: ["sec:brings-surface-qou"],
      blocks: [
        "brings-surface-qou-intro",
        "brings-surface-def",
        "brings-euler-characteristic",
        "brings-euler-characteristic-proof",
        "chern-character-and-riemann-roch",
        "bring-map-euler-characteristic",
        "bring-map-euler-characteristic-proof",
        "three-euler-characteristics",
        "brings-riemann-hurwitz",
        "brings-riemann-hurwitz-proof",
        "brings-is-qou",
        "brings-is-qou-proof",
        "brings-is-qou-passage",
      ],
    }),
    section({
      title: "Symmetries, torus knots and the $\\{5,4\\}$ tiling of Bring's surface",
      label: "sec:q-geometry-bring-tiling",
      blocks: [
        "braid-group-action",
        "s5-equivariant-torus-knots",
        "s5-equivariant-torus-knots-table-data",
        "s5-equivariant-torus-knots-proof",
        "bring-tessellation-at-branch-point-figure",
        "hurwitz-dart-walk-and-chevalley-weil-a5",
        "hurwitz-dart-walk-and-chevalley-weil-a5-proof",
      ],
    }),
    section({
      title: "Ideal tetrahedra and hyperbolic volume",
      label: "sec:q-geometry-hyperbolic-volume",
      blocks: [
        "mass-geometric-face-intro",
        "thurston-volume-additivity",
        "flat-tetrahedron-zero-volume",
        "flat-tetrahedron-zero-volume-proof",
        "kummer-bloch-wigner-identity",
        "rivin-concavity-one-tetrahedron",
        "rivin-concavity-one-tetrahedron-proof",
        "ideal-tetrahedron-volume",
        "ideal-tetrahedron-volume-proof",
        "ideal-sines-five-two-saddle-collision-intro",
        "ideal-tetrahedron-relabelling-invariance",
        "ideal-tetrahedron-relabelling-invariance-proof",
        "ideal-tetrahedron-law-of-sines",
        "ideal-tetrahedron-law-of-sines-proof",
        "kummer-bloch-wigner-identity-proof",
        "straight-volume-fundamental-cycle",
        "straight-volume-fundamental-cycle-proof",
        "smearing-simplicial-volume",
        "smearing-simplicial-volume-proof",
        "gromov-thurston-volume",
        "gromov-thurston-volume-proof",
        "cusped-ideal-simplicial-norm",
        "cusped-ideal-simplicial-norm-proof",
        "closed-braid-simplicial-volume",
        "closed-braid-simplicial-volume-proof",
        "torus-link-simplicial-volume-zero",
        "torus-link-simplicial-volume-zero-proof",
        "torus-links-not-hyperbolic",
        "torus-links-not-hyperbolic-proof",
        "thurston-volume-additivity-proof",
      ],
    }),
    section({
      title: "Gluing equations, shape fields and knot volumes",
      label: "sec:q-geometry-knot-volumes",
      renamedFrom: ["sec:ideal-sines-five-two-saddle-collision"],
      blocks: [
        "ideal-gluing-presentation",
        "ideal-gluing-presentation-proof",
        "gluing-criterion",
        "gluing-criterion-proof",
        "gluing-equations-do-not-detect-hyperbolicity",
        "gluing-equations-do-not-detect-hyperbolicity-proof",
        "gluing-certification-mechanical-reach",
        "gluing-certification-mechanical-reach-proof",
        "shape-field-is-invariant-trace-field",
        "shape-field-is-invariant-trace-field-proof",
        "hyperbolic-knot-shape-fields",
        "hyperbolic-knot-shape-fields-proof",
        "hyperbolic-knot-shape-field-degrees",
        "figure-eight-ideal-triangulation",
        "figure-eight-complement",
        "figure-eight-complement-proof",
        "m004-angle-structure-symmetric-optimum",
        "m004-angle-structure-symmetric-optimum-proof",
        "l6a4-angle-structure-symmetric-point",
        "l6a4-angle-structure-symmetric-point-proof",
        "five-two-volume-constant",
        "five-two-complement",
        "five-two-complement-proof",
        "five-two-shape-bounds",
        "five-two-angles-exceed-two-ninths-pi",
        "figure-eight-volume-below-five-two",
        "five-two-ohtsuki-growth-rate",
        "five-two-unit-circle-root-structure",
        "five-two-saddle-pair-collision",
        "five-two-level-seven-log-correction",
        "figure-eight-leading-complex-volume",
        "figure-eight-quartic-complex-volume",
        "coloured-jones-q-holonomic",
        "coloured-jones-twist-knots",
        "figure-eight-kashaev-habiro-reading",
      ],
    }),
    section({
      title: "$q$-difference modules over $K((z))$",
      label: "sec:q-difference-modules",
      blocks: [
        "van-der-put-reversat-irreducible-q-difference-modules",
        "van-der-put-reversat-irreducible-q-difference-modules-proof",
      ],
    }),
    section({
      title: "Notes et remarques: $q$-Geometry",
      label: "sec:q-geometry-notes",
      blocks: [
        "facet-stellar-area-split-reading",
        "huygens-q-geodesic-caustic-and-belt-folding-remark",
        "pachner-2-3-regge-cocycle-and-aw3-remark",
        "shaped-tetrahedra-qsc-and-nonabelian-stokes-complements",
        "lichnerowicz-q-correction",
        "lichnerowicz-wkb-corollary",
        "x5-z5-automorphism-interpretation",
        "x5-bring-weight-geometric-content",
        "brings-surface-def-remark",
        "brings-realisations",
        "brings-is-qou-verification",
        "brings-qou-4tuple",
        "brings-qou-axiom-map",
        "four-colourability",
        "four-colour-theorem",
        "hurwitz-dart-walk-and-chevalley-weil-a5-prior-art",
      ],
    }),
  ],
});
