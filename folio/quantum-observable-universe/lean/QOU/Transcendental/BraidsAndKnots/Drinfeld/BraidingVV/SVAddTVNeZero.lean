import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.QVSubInvNeZero

/-!
# `BraidingVV`, step 16 of 17: `sV_add_tV_ne_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 sV_add_tV_ne_zero
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Spectral
variable (c : ℂ)

/-- **`s ≠ −t`** for transcendental `ℏ`: the two eigenvalues `s` and `−t` of `β_{V,V}` differ.
Otherwise `s⁴ = −1`, so `e^{4iπℏ} = 1` and `ℏ` would be rational. -/
theorem sV_add_tV_ne_zero (hc : Transcendental ℚ c) : sV c + tV c ≠ 0 := by
  intro e
  have hs := sV_ne_zero c
  rw [tV_eq] at e
  have h8 : sV c ^ 8 = 1 := by
    field_simp at e
    linear_combination (sV c ^ 4 - 1) * e
  have he : Complex.exp ((2 * c) * (2 * Real.pi * Complex.I)) = 1 := by
    rw [← h8]; unfold sV; rw [← Complex.exp_nat_mul]; ring_nf
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 he
  have h2pi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
    simp [Real.pi_ne_zero, Complex.I_ne_zero]
  have hcn : c = ((n / 2 : ℚ) : ℂ) := by
    have := mul_right_cancel₀ h2pi hn
    push_cast
    linear_combination this / 2
  exact hc (hcn ▸ isAlgebraic_algebraMap (R := ℚ) (A := ℂ) ((n : ℚ) / 2))

end Spectral

end QOU.KZ.Drinfeld
end
