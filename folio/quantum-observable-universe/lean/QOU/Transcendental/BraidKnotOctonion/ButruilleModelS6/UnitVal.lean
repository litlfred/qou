import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContinuousDot

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 21 of 36: `unit_val`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.unit_val`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

/-- The unit vector of a nonzero vector. -/
noncomputable def unit (y : V7 ℝ) (h : 0 < y ⬝ᵥ y) : Sphere :=
  ⟨(√(y ⬝ᵥ y))⁻¹ • y, by
    have h1 := inv_mul_cancel₀ (Real.sqrt_pos.mpr h).ne'
    have h2 := Real.mul_self_sqrt h.le
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
    nth_rewrite 3 [← h2]
    linear_combination ((√(y ⬝ᵥ y))⁻¹ * √(y ⬝ᵥ y) + 1) * h1⟩

theorem unit_val (y : V7 ℝ) (h : 0 < y ⬝ᵥ y) : (unit y h).1 = (√(y ⬝ᵥ y))⁻¹ • y := rfl

end QOU.Eightfold.ButruilleNK.S6
