import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-missing-bond-quadrupole-stiffness",
  lean: {
    ref: "qou:QOU.Nuclear.FCCMissingBondStiffness.stiffness_closed_form",
    validation: "leanok",
  },
  title:
    "Quadrupole stiffness of the FCC missing-bond surface: closed form about the ball, cusp at the Wulff shape",
  cites: [
    "matheron1975",
    "schneider2014",
    "mackenzie-moore-nicholas1962",
    "bohr-wheeler1939",
  ],
  uses: [
    "meqou-foundations:prop:fcc-zonotope-shadow-quadrupole-stiffness","prop:bohr-wheeler-quadrupole-shape-factors"],
  proofs: ["prf:fcc-missing-bond-quadrupole-stiffness"],
  tags: [
    "liquid-drop",
    "deformation",
    "quadrupole",
    "fcc",
    "wulff-shape",
    "anisotropy",
    "stiffness",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Machine-checked (lean-direct, `0` `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only). Algebraic layer over any `CommRing` in `QOU/Nuclear/FCCMissingBondStiffness.lean`: `shadow_jet`, `shadow_b2_quartic`; for any `CircleMean` (`8 J(a₀,a₂,a₄) = 8a₀ + 4a₂ + 3a₄`) `shadow_b0`, `shadow_b1`, `shadow_b2`, `shadow_P2_content`, `shadow_P4_content`; six-axis sums `six_axis_linear`, `six_axis_quadratic`, `six_axis_P4`; `stiffness_closed_form`, `spheroid_P4_content`, `spheroid_coefficient`, `stiffness_axes`, `lebedev26_average`, `lebedev26_average_P4_free`; Wulff integer sums `wulff_sphere_value`, `wulff_smooth_part`, `wulff_cusp` (by `decide`). One archimedean step (T3) in `QOU/Transcendental/Nuclear/FCCMissingBondStiffness.lean`: `circle_quartic_integral` (`realCircleMean`). Cited premises, stated as hypotheses (i)–(v) in the statement: Matheron's covariogram identity, Cauchy's planar area and the second-order support function, the Wulff shape of a support function and the zonotope shadow formula, and the one-sided slope of |·|. Item 2's average is the Lebedev-26 rule only. Probe: `computations/probes/fcc_wulff_stiffness/` (preregistered). Issue #14599. Owner card 2026-12-15 11:58Z, \"Lean + proposition block\".",
    },
  ],
});
