import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ReInvComboEq

/-!
# `ComplexDilogarithmInversion`, step 9 of 11: `re_log_neg_sq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 re_log_neg_sq
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## `Re log(−w)²` is continuous across the positive reals -/

/-- **The rewrite that carries the theorem.** `arg (−w)` jumps by `2π` across
the positive reals; `|arg w|` does not jump there at all, and

    Re(log(−w)²) = (log‖w‖)² − (|arg w| − π)²

holds for **every** `w ≠ 0`, including on both jump loci. Route 37 G6 checks it
*on* the positive and negative reals, not merely near them. -/
theorem re_log_neg_sq {w : ℂ} (hw : w ≠ 0) :
    (Complex.log (-w) ^ 2).re = Real.log ‖w‖ ^ 2 - (|Complex.arg w| - Real.pi) ^ 2 := by
  have hsq : (Complex.log (-w) ^ 2).re
      = (Complex.log (-w)).re ^ 2 - (Complex.log (-w)).im ^ 2 := by
    rw [pow_two, Complex.mul_re]; ring
  rw [hsq, Complex.log_re, norm_neg, Complex.log_im]
  congr 1
  rcases lt_trichotomy w.im 0 with h | h | h
  · rw [Complex.arg_neg_eq_arg_add_pi_of_im_neg h,
      abs_of_neg (Complex.arg_neg_iff.2 h)]
    ring
  · rcases lt_trichotomy w.re 0 with hr | hr | hr
    · have h1 : Complex.arg w = Real.pi := Complex.arg_eq_pi_iff.2 ⟨hr, h⟩
      have h2 : Complex.arg (-w) = 0 :=
        Complex.arg_eq_zero_iff.2 ⟨by simp; linarith, by simp [h]⟩
      rw [h1, h2, abs_of_nonneg Real.pi_pos.le]
      ring
    · exact absurd (Complex.ext hr h) hw
    · have h1 : Complex.arg w = 0 := Complex.arg_eq_zero_iff.2 ⟨hr.le, h⟩
      have h2 : Complex.arg (-w) = Real.pi :=
        Complex.arg_eq_pi_iff.2 ⟨by simp; linarith, by simp [h]⟩
      rw [h1, h2]
      simp
  · rw [Complex.arg_neg_eq_arg_sub_pi_of_im_pos h,
      abs_of_nonneg (Complex.arg_nonneg_iff.2 h.le)]

end QOU.MathlibExt
