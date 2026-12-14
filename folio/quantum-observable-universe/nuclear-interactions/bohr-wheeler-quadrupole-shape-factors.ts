import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bohr-wheeler-quadrupole-shape-factors",
  lean: {
    ref: "qou:QOU.Nuclear.BohrWheelerSpheroid.surface_shape_factor",
    validation: "leanok",
  },
  title:
    "Second-order shape factors of a quadrupole-deformed drop: volume, surface and Coulomb",
  cites: ["bohr-wheeler1939", "hasse-myers1988", "jackson1999"],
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
      body: "Machine-checked (lean-direct, `0` `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only) in `QOU/Nuclear/BohrWheelerSpheroidShapeFactors.lean`: `jet_sqrt`, `surface_sqrt_jet`, `surface_integrand_jet`, `volume_integrand_jet`, `ball_radius_pow_five_jet` over any `CommRing` with `b³ = 0`; `integral_P`, `integral_P_sq`, `integral_x_sq_one_sub`, `volume_b2_eq_zero_iff`, `surface_shape_factor`, `coulomb_shape_factor`, `coulombJet15_jet`, `deformation_energy_b2`, `bwDeformationEnergy_from_shape_factors` over `ℝ` (interval integrals only; no `π`, no fractions in statements). Item 3 is conditional on the cited decomposition `coulombJet15`. Owner card 2026-12-14 21:55Z, \"Lean plus a proposition block\".",
    },
  ],
});
