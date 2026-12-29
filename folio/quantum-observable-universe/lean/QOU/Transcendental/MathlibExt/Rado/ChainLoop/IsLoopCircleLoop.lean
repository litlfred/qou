/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.CisAddTwoPi
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# The boundary loop of a cycle of arcs: `isLoop_circleLoop`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `isLoop_circleLoop`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

theorem isLoop_circleLoop : IsLoop circleLoop where
  continuousOn := by
    unfold circleLoop cis
    exact (cplx.continuous.comp (Complex.continuous_exp.comp (by fun_prop))).continuousOn
  closes := by
    unfold circleLoop
    rw [mul_zero, mul_one, show 2 * Real.pi = 0 + 2 * Real.pi by ring, cis_add_two_pi]
  injOn := by
    intro t ht t' ht' h
    have h' := cplx.injective h
    unfold cis at h'
    obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h'
    have him := congrArg Complex.im hn
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re,
      Complex.I_im, Complex.add_im, Complex.intCast_re, Complex.intCast_im, mul_zero,
      mul_one, zero_mul, add_zero, sub_zero, Complex.mul_re, Complex.ofReal_mul,
      Complex.re_ofNat, Complex.im_ofNat] at him
    have hpi := Real.pi_pos
    have htt : t = t' + n := by
      have : 2 * Real.pi * t = 2 * Real.pi * t' + n * (2 * Real.pi) := by linarith
      nlinarith
    have hn1 : (n : ℝ) < 1 := by linarith [ht.2, ht'.1]
    have hn2 : (-1 : ℝ) < n := by linarith [ht.1, ht'.2]
    have : n = 0 := by
      have a : n < 1 := by exact_mod_cast hn1
      have b : -1 < n := by exact_mod_cast hn2
      omega
    rw [htt, this]; simp

end MathlibExt.Rado
