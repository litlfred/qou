import QOU.Transcendental.HyperbolicVolume.Degenerate

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `liftH_ptOf`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `liftH_ptOf`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

/-! ### Finite simplices exhausting an ideal tetrahedron -/

/-- The point of `H³` on the ray of a future timelike vector. -/
noncomputable def ptOf (X : ℝ × ℂ × ℝ) (hQ : 0 < Q X) (hc : 0 < X.2.2) : H3 :=
  ⟨X.2.1 / X.2.2, Real.sqrt (Q X) / X.2.2, div_pos (Real.sqrt_pos.2 hQ) hc⟩

theorem liftH_ptOf (X : ℝ × ℂ × ℝ) (hQ : 0 < Q X) (hc : 0 < X.2.2) :
    liftH (ptOf X hQ hc) = (X.2.2)⁻¹ • X := by
  obtain ⟨a, w, c⟩ := X
  simp only at hc
  simp only [liftH, ptOf, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · rw [div_pow, Real.sq_sqrt hQ.le, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc, Q_eq_norm]
    simp only
    field_simp; ring
  · rw [Complex.real_smul, div_eq_inv_mul]; push_cast; ring
  · field_simp

end QOU.HyperbolicVolume
