import QOU.Transcendental.MathlibExt.StraightBlochWigner.IsBasisMap

/-!
# The straight class on two by two matrices, step 4 of 9: `idealIntegral_map`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_map`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

/-- The ideal integral of four vectors over the ring is a multiple of the Bloch–Wigner function of their cross-ratio class. -/
theorem idealIntegral_map (σ : R →+* ℂ) {c : ℝ} (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z) {a b x y : Fin 2 → R}
    (hab : IsBasis a b) (hac : IsBasis a x) (had : IsBasis a y) (hbc : IsBasis b x) (hbd : IsBasis b y) (hcd : IsBasis x y) :
    idealIntegral (σ ∘ a) (σ ∘ b) (σ ∘ x) (σ ∘ y) = c * dilogAt σ (crossClass [a, b, x, y]) := by
  have m (v w : Fin 2 → R) : σ (area v w) = area (σ ∘ v) (σ ∘ w) := by
    simp only [area, Function.comp_apply, map_sub, map_mul]
  set r := PlaneConfiguration.crossRatio hab hac had hbc hbd hcd with hr
  have ui (a : Rˣ) : σ ((a⁻¹ : Rˣ) : R) = (σ a)⁻¹ := by
    refine eq_inv_of_mul_eq_one_left ?_
    rw [← map_mul, Units.inv_mul, map_one]
  have e : σ r.u = area (σ ∘ a) (σ ∘ y) * area (σ ∘ b) (σ ∘ x) / (area (σ ∘ a) (σ ∘ x) * area (σ ∘ b) (σ ∘ y)) := by
    change σ ((areaUnit had * areaUnit hbc / (areaUnit hac * areaUnit hbd) : Rˣ) : R) = _
    rw [div_eq_mul_inv, div_eq_mul_inv, Units.val_mul, map_mul, ui, Units.val_mul, Units.val_mul, map_mul, map_mul,
      coe_areaUnit, coe_areaUnit, coe_areaUnit, coe_areaUnit, m, m, m, m]
  rw [crossClass_apply hab hac had hbc hbd hcd, dilogAt_preBlochClass, idealIntegral_eq_crossIntegral (isBasis_map σ hab) (isBasis_map σ hac)
    (isBasis_map σ had) (isBasis_map σ hbc) (isBasis_map σ hbd) (isBasis_map σ hcd), ← e, hc]
  · exact (r.u.isUnit.map σ).ne_zero
  · have := (r.oneSub.isUnit.map σ).ne_zero
    rw [r.val_oneSub, map_sub, map_one] at this
    exact (sub_ne_zero.1 this).symm

end MathlibExt.GeneralLinear
