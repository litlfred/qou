import QOU.Transcendental.BraidsAndKnots.KZ4.ContinuousOnFderivOmegay

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `fderiv_Ωx_snd`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

/-- `∂_y Ω_x = t₂₃/(x−y)²`. -/
theorem fderiv_Ωx_snd {p : ℝ × ℝ} (hp : p ∈ Δ) :
    fderiv ℝ t.Ωx p (0, 1) = ((p.1 - p.2) ^ 2)⁻¹ • t.t23 := by
  obtain ⟨h0, h01, h1⟩ := hp
  have hl : HasDerivAt (fun b : ℝ => ((p.1, b) : ℝ × ℝ)) (0, 1) p.2 :=
    (hasDerivAt_const _ _).prodMk (hasDerivAt_id _)
  have h1' := (hasFDerivAt_Ωx t ⟨h0, h01, h1⟩).comp_hasDerivAt p.2 hl
  have hne : p.1 - p.2 ≠ 0 := (sub_neg.mpr h01).ne
  have h2 : HasDerivAt (fun b : ℝ => t.Ωx (p.1, b)) (((p.1 - p.2) ^ 2)⁻¹ • t.t23) p.2 := by
    have := (((hasDerivAt_id p.2).const_sub p.1).inv hne).smul_const t.t23
    have := ((hasDerivAt_const p.2 ((p.1)⁻¹ • t.t12)).add this).add
      (hasDerivAt_const p.2 ((p.1 - 1)⁻¹ • t.t24))
    convert this using 1
    all_goals first | (funext y; rfl) | simp [div_eq_mul_inv]
  exact h1'.unique h2

end Smooth
end QOU.KZ.KZ4
