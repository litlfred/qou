import QOU.Nuclear.BohrWheelerSpheroidShapeFactors
import QOU.Transcendental.Nuclear.BohrWheelerSpheroidShapeFactors

/-!
Sibling Lean file for
[`prop:bohr-wheeler-quadrupole-shape-factors`](bohr-wheeler-quadrupole-shape-factors.md).

The algebraic declarations (jets, even-quartic coefficients, and for any `PolarMean`
`volume_b2_eq_zero_iff`, `surface_shape_factor`, `coulomb_shape_factor`, conditional on the
cited `coulombJet15`, plus `deformation_energy_b2` and
`bwDeformationEnergy_from_shape_factors`) live in
[`QOU.Nuclear.BohrWheelerSpheroid`](../lean/QOU/Nuclear/BohrWheelerSpheroidShapeFactors.lean);
the one archimedean step, `even_quartic_integral` (the real interval integral is a
`PolarMean`), lives in
[`QOU.Transcendental.Nuclear.BohrWheelerSpheroidShapeFactors`](../lean/QOU/Transcendental/Nuclear/BohrWheelerSpheroidShapeFactors.lean).
`lean.ref` is `qou:QOU.Nuclear.BohrWheelerSpheroid.PolarMean.surface_shape_factor`.

-- Ref: [leitner2026] prop:bohr-wheeler-quadrupole-shape-factors — content block
-/
