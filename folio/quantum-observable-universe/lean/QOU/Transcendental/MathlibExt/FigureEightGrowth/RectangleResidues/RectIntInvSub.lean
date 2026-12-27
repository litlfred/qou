import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntEqParallelogram

/-!
# The residue theorem on a rectangle: `rectInt_inv_sub`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_inv_sub
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_inv_sub {a b c d : ℝ} {s : ℂ} (hs : s ∈ Ioo a b ×ℂ Ioo c d) :
    rectInt (fun z => (z - s)⁻¹) a b c d = 2 * Real.pi * I := by
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hs
  have hab : a < b := h1.trans h2
  have hcd : c < d := h3.trans h4
  have hb : 0 < b - a := sub_pos.2 hab
  have hd : 0 < d - c := sub_pos.2 hcd
  rw [rectInt_eq_parallelogram _ hab hcd]
  refine parallelogramIntegral_inv_sub_eq_two_pi_i _ _ _ s ?_ ((s.re - a) / (b - a))
      ((s.im - c) / (d - c))
    (div_pos (by linarith) hb) ((div_lt_one hb).2 (by linarith)) (div_pos (by linarith) hd)
    ((div_lt_one hd).2 (by linarith)) ?_
  · rw [Complex.div_ofReal_im]; simp; positivity
  · have e1 : ((b - a : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
    have e2 : ((d - c : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hd.ne'
    push_cast at e1 e2 ⊢
    rw [div_mul_cancel₀ _ e1, ← mul_assoc, div_mul_cancel₀ _ e2]
    conv_lhs => rw [← Complex.re_add_im s]
    ring

end MathlibExt.FigureEightGrowth
