import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.HeckeMat

/-!
# `BraidingVV`, step 15 of 17: `qV_sub_inv_ne_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 qV_sub_inv_ne_zero
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Spectral

variable (c : ℂ)

theorem qV_sub_inv_ne_zero (hc : Transcendental ℚ c) : qV c - (qV c)⁻¹ ≠ 0 := by
  intro h
  have hq0 : qV c ≠ 0 := Complex.exp_ne_zero _
  have h2 : qV c * qV c = 1 := by
    have := congrArg (qV c * ·) h
    simp only [mul_sub, mul_inv_cancel₀ hq0, mul_zero] at this
    exact sub_eq_zero.1 this
  have he : Complex.exp (c * (2 * Real.pi * Complex.I)) = 1 := by
    rw [← h2]; unfold qV; rw [← Complex.exp_add]; ring_nf
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 he
  have h2pi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
    simp [Real.pi_ne_zero, Complex.I_ne_zero]
  have hcn : c = n := mul_right_cancel₀ h2pi hn
  exact hc (hcn ▸ isAlgebraic_int (R := ℚ) (A := ℂ) n)

end Spectral
end QOU.KZ.Drinfeld
end
