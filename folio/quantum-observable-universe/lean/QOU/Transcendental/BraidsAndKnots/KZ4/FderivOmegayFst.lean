import QOU.Transcendental.BraidsAndKnots.KZ4.FderivOmegaxSnd

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `fderiv_Ωy_fst`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

/-- `∂_x Ω_y = t₂₃/(y−x)²`. -/
theorem fderiv_Ωy_fst {p : ℝ × ℝ} (hp : p ∈ Δ) :
    fderiv ℝ t.Ωy p (1, 0) = ((p.2 - p.1) ^ 2)⁻¹ • t.t23 := by
  obtain ⟨h0, h01, h1⟩ := hp
  have hl : HasDerivAt (fun a : ℝ => ((a, p.2) : ℝ × ℝ)) (1, 0) p.1 :=
    (hasDerivAt_id _).prodMk (hasDerivAt_const _ _)
  have h1' := (hasFDerivAt_Ωy t ⟨h0, h01, h1⟩).comp_hasDerivAt p.1 hl
  have hne : p.2 - p.1 ≠ 0 := (sub_pos.mpr h01).ne'
  have h2 : HasDerivAt (fun a : ℝ => t.Ωy (a, p.2)) (((p.2 - p.1) ^ 2)⁻¹ • t.t23) p.1 := by
    have := (((hasDerivAt_id p.1).const_sub p.2).inv hne).smul_const t.t23
    have := ((hasDerivAt_const p.1 ((p.2)⁻¹ • t.t13)).add this).add
      (hasDerivAt_const p.1 ((p.2 - 1)⁻¹ • t.t34))
    convert this using 1
    all_goals first | (funext y; rfl) | simp [div_eq_mul_inv]
  exact h1'.unique h2

end Smooth
end QOU.KZ.KZ4
