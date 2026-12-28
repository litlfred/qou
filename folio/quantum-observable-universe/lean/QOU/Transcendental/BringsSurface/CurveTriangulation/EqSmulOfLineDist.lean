import QOU.Transcendental.BringsSurface.CurveTriangulation.LineDistSmul

/-!
# Lines at distance zero agree

Archimedean step: T3 `lineDist_eq_zero`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The distance of two lines is zero exactly when the lines agree. -/
theorem lineDist_eq_zero {u v : Fin 5 → ℂ} (hu : u ≠ 0) (hv : v ≠ 0) : lineDist u v = 0 ↔ ∃ c : ℂ, u = c • v := by
  constructor
  swap
  · rintro ⟨c, rfl⟩
    have h : (fun p : Fin 5 × Fin 5 => (c • v) p.1 * v p.2 - (c • v) p.2 * v p.1) = 0 := by
      funext p; simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply]; ring
    rw [lineDist, h, norm_zero, zero_div]
  intro h
  rcases div_eq_zero_iff.1 h with h | h
  · obtain ⟨j, hj⟩ := Function.ne_iff.1 hv
    refine ⟨u j / v j, funext fun i => ?_⟩
    have := congrFun (norm_eq_zero.1 h) (i, j)
    simp only [Pi.zero_apply] at this hj
    simp only [Pi.smul_apply, smul_eq_mul]
    field_simp; linear_combination this
  · exact absurd h (mul_ne_zero (norm_ne_zero_iff.2 hu) (norm_ne_zero_iff.2 hv))

end QOU.Brings.CurveChambers
