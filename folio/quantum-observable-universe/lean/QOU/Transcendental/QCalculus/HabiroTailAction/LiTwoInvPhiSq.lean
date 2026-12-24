import QOU.Transcendental.QCalculus.HabiroTailAction.ClassicalDilogInstance

/-!
# The golden-ratio value of the dilogarithm

`li2_inv_phi_sq` at the instance `classicalDilog`, read on the power series.

Archimedean step: T2 LiTwo_inv_phi_sq
-/

namespace QOU.QBeta.HabiroTailAction

open Real _root_.QPochhammer QOU.MathlibExt

/-- **`Li₂(φ⁻²) = π²/15 - ln²φ`** for the power series `Li₂(x) = Σ_{k ≥ 1} xᵏ/k²`, with no
hypotheses. -/
theorem LiTwo_inv_phi_sq : LiTwo ((phi⁻¹) ^ 2) = π ^ 2 / 15 - (Real.log phi) ^ 2 := by
  have hphi : 1 < phi := by nlinarith [phi_sq, phi_pos]
  have h1 : phi⁻¹ < 1 := inv_lt_one_of_one_lt₀ hphi
  have h0 : 0 < phi⁻¹ := inv_pos.2 phi_pos
  rw [← re_cLiTwoExt_ofReal_eq_LiTwo (by rw [abs_of_pos (by positivity)]; exact pow_lt_one₀ h0.le h1 two_ne_zero)]
  exact li2_inv_phi_sq

end QOU.QBeta.HabiroTailAction
