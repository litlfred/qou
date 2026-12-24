import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogEqOfExpEq

/-!
# `ComplexRogersDilog`, step 11 of 18: `im_eq_pi_of_exp_eq_neg_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 im_eq_pi_of_exp_eq_neg_ofReal
-/

namespace QOU.MathlibExt
open Complex

/-- **The window lemma.** `exp u` a *negative real* forces `Im u ≡ π (mod 2π)`;
a window of width less than `2π` containing `π` then pins it. `(0, 3π)` is the
window the saddle supplies, and it is far from tight. -/
theorem im_eq_pi_of_exp_eq_neg_ofReal {u : ℂ} {t : ℝ} (ht : 0 < t)
    (h : Complex.exp u = ((-t : ℝ) : ℂ)) (hlo : -Real.pi < u.im) (hhi : u.im < 3 * Real.pi) :
    u.im = Real.pi := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  have hbase : Complex.exp (((Real.log t : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I)
      = ((-t : ℝ) : ℂ) := by
    rw [Complex.exp_add, Complex.exp_pi_mul_I, ← Complex.ofReal_exp, Real.exp_log ht]
    push_cast
    ring
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp (h.trans hbase.symm)
  have him : u.im = Real.pi + n * (2 * Real.pi) := by
    rw [hn]
    simp [Complex.add_im, Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re]
  rw [him] at hlo hhi
  have hn0 : n = 0 := by
    have h1 : (-1 : ℝ) < n := by nlinarith [hlo, hpi]
    have h2 : (n : ℝ) < 1 := by nlinarith [hhi, hpi]
    have hl : (-1 : ℤ) < n := by exact_mod_cast h1
    have hr : n < (1 : ℤ) := by exact_mod_cast h2
    omega
  rw [him, hn0]
  push_cast
  ring

end QOU.MathlibExt
