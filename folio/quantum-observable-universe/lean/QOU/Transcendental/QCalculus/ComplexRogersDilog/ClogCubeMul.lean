import QOU.Transcendental.QCalculus.ComplexRogersDilog.ImEqPiOfExpEqNegOfReal

/-!
# `ComplexRogersDilog`, step 12 of 18: `clog_cube_mul`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_cube_mul
-/

namespace QOU.MathlibExt
open Complex

/-- **The saddle's log identity, from the window.** If `a³·b = −t` with `t > 0`
and the two arguments sit in `[0, π/2]` and `[0, π]`, then

    3·log a + log b = log t + iπ

with no branch correction: the sum of arguments lands in `[0, 5π/2] ⊂ (−π, 3π)`,
and `π` is the only value there congruent to `π` mod `2π`. The window is not
tight, which is the point — the bounds needed are crude sign conditions.

Applied to `a₃³·y₁ = −y₃` (`FiveTwoComplexPentagon.saddle_arg_cube'`) this is
the angle identity Route 58's link G3 rests on. -/
theorem clog_cube_mul {a b : ℂ} {t : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (ht : 0 < t)
    (h : a ^ 3 * b = ((-t : ℝ) : ℂ))
    (ha1 : 0 ≤ a.arg) (ha2 : a.arg ≤ Real.pi / 2) (hb1 : 0 ≤ b.arg) :
    3 * Complex.log a + Complex.log b
      = ((Real.log t : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  set u : ℂ := 3 * Complex.log a + Complex.log b with hu
  have hexp : Complex.exp u = ((-t : ℝ) : ℂ) := by
    rw [hu, Complex.exp_add, show (3 : ℂ) * Complex.log a = Complex.log a + Complex.log a
      + Complex.log a by ring, Complex.exp_add, Complex.exp_add,
      Complex.exp_log ha, Complex.exp_log hb, ← h]
    ring
  have huim : u.im = 3 * a.arg + b.arg := by
    simp [hu, Complex.add_im, Complex.mul_im, Complex.log_im]
  have hlo : -Real.pi < u.im := by rw [huim]; nlinarith [Complex.arg_le_pi b]
  have hhi : u.im < 3 * Real.pi := by
    rw [huim]; nlinarith [Complex.arg_le_pi b]
  have him := im_eq_pi_of_exp_eq_neg_ofReal ht hexp hlo hhi
  have hlog : Complex.log ((-t : ℝ) : ℂ) = u := by
    rw [← hexp, Complex.log_exp (by rw [him]; linarith) (le_of_eq him)]
  have hneg : ((-t : ℝ) : ℂ) = -((t : ℝ) : ℂ) := by push_cast; ring
  rw [hneg, log_neg_ofReal ht] at hlog
  rw [← hlog]

end QOU.MathlibExt
