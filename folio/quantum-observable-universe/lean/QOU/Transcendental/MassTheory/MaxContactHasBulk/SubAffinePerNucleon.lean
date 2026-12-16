import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import QOU.Core.SurfaceLawTower
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# `MaxContactHasBulk`, step 1 of 3: `subAffine_perNucleon`

Split from `QOU.Transcendental.MassTheory.MaxContactHasBulk` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MaxContactHasBulk.lean`.

Archimedean step: T3 subAffine_perNucleon
-/

namespace QOU.Mass.MaxContactHasBulk

open Filter QOU.Mass.SurfaceExponentIsDimension QOU.Mass.CoordinationBulkCriterion

/-- The **sub-affine** bond count: a linear bulk term minus a sublinear correction,
`M(A) = κ·A − c·A^θ`. This is the shape of a maximum-contact packing's contact number. -/
noncomputable def subAffineBondCount (κ c θ A : ℝ) : ℝ := κ * A - c * A ^ θ

/-- **The sub-affine per-nucleon law has exponent `1 − θ`.** The per-nucleon exponent is the
complement of the count's sublinear exponent — this is the whole mechanism. -/
theorem subAffine_perNucleon (ε κ c θ A : ℝ) (hA : 0 < A) :
    ε * subAffineBondCount κ c θ A / A = perNucleonExp (ε * κ) (ε * c) (1 - θ) A := by
  unfold subAffineBondCount perNucleonExp
  have hexp : -(1 - θ) = θ - 1 := by ring
  have hpow : A ^ (-(1 - θ)) = A ^ θ / A := by
    rw [hexp, Real.rpow_sub hA, Real.rpow_one]
  rw [hpow]
  field_simp

end QOU.Mass.MaxContactHasBulk
