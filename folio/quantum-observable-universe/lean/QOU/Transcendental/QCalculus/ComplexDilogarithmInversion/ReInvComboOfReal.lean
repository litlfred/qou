import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.LogNegOfReal

/-!
# `ComplexDilogarithmInversion`, step 7 of 11: `re_invCombo_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 re_invCombo_ofReal
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-- **`Re (invCombo x) = −π²/6` for real `x ≥ 1`** — i.e. *on the cut*, where
`invCombo_eq` does not reach.

This is `re_inversion_identity` rearranged, and it is the reason only the real
part is claimed here: the imaginary part of `cLiTwoExt` on the cut is
`−π·log x`, which the tree does not prove. -/
theorem re_invCombo_ofReal {x : ℝ} (hx : 1 ≤ x) :
    (invCombo ((x : ℝ) : ℂ)).re = -(Real.pi ^ 2 / 6) := by
  have hx0 : (0 : ℝ) < x := lt_of_lt_of_le zero_lt_one hx
  have hinv : (((x : ℝ) : ℂ))⁻¹ = (((1 / x : ℝ)) : ℂ) := by
    rw [one_div, Complex.ofReal_inv]
  have hsq : (Complex.log (-((x : ℝ) : ℂ)) ^ 2).re = Real.log x ^ 2 - Real.pi ^ 2 := by
    rw [log_neg_ofReal hx0, pow_two, Complex.mul_re]
    simp [Complex.add_re, Complex.add_im]
    ring
  have hmain := re_inversion_identity hx
  simp only [invCombo, Complex.add_re, hinv, re_div_two, hsq]
  linarith

end QOU.MathlibExt
