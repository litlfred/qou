import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bohr-wheeler-quadrupole-shape-factors",
  uses: ["meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors"],
  lean: {
    ref: "qou:QOU.Nuclear.BohrWheelerSpheroid.PolarMean.surface_shape_factor",
    validation: "leanok",
  },
  title:
    "Second-order shape factors of a quadrupole-deformed drop: volume, surface and Coulomb",
  cites: ["bohr-wheeler1939", "hasse-myers1988", "jackson1999", "meitner-frisch1939"],
  proofs: ["prf:bohr-wheeler-quadrupole-shape-factors"],
  tags: [
    "liquid-drop",
    "deformation",
    "quadrupole",
    "bohr-wheeler",
    "shape-factors",
    "stiffness",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Machine-checked (lean-direct, `0` `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only). Algebraic layer over any `CommRing` in `QOU/Nuclear/BohrWheelerSpheroidShapeFactors.lean`: jets with `b³ = 0` (`jet_sqrt`, `surface_sqrt_jet`, `surface_integrand_jet`, `volume_integrand_jet`, `ball_radius_pow_five_jet`), even-quartic coefficients (`volB2_quartic`, `surfB1_quartic`, `surfB2_quartic`, `P_sq_quartic`), and, for any `PolarMean` (a functional with `15 I(a₀,a₂,a₄) = 30a₀ + 10a₂ + 6a₄`), `volume_b2`, `volume_b2_eq_zero_iff`, `surface_b0`, `surface_b1`, `surface_b2`, `surface_shape_factor`, `coulomb_shape_factor`; `coulombJet15_jet`, `deformation_energy_b2`; the bridge to the cited formula, `bwDeformationEnergy_from_shape_factors` and `bwDeformationEnergy_two_mul`, is in `QOU/Nuclear/DeformedShellQuadrupole.lean`. One archimedean step (T3) in `QOU/Transcendental/Nuclear/BohrWheelerSpheroidShapeFactors.lean`: `even_quartic_integral` (the interval integral over `[−1, 1]` is a `PolarMean`, `realPolarMean`). No `π`, no fractions in statements. Item 3 is conditional on the cited decomposition `coulombJet15`. Owner card 2026-12-14 21:55Z, \"Lean plus a proposition block\".",
    },
  ],
});
