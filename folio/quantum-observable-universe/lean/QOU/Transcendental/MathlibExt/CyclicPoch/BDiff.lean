import Mathlib.Analysis.Complex.RemovableSingularity
import QOU.Transcendental.MathlibExt.CyclicPoch.QEqOne

/-!
# `B` is analytic on the strip `|Re s| < 1`

Archimedean step: T3 differentiableOn_B
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset

/-- `B` is holomorphic on `|Re s| < 1`. -/
theorem differentiableOn_B {N : ℕ} (hN : N ≠ 0) : DifferentiableOn ℂ (B N) {s | -1 < s.re ∧ s.re < 1} := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have dQ : Differentiable ℂ (Q N) := by unfold Q; fun_prop
  have ne : ∀ u : ℂ, (0 < u.re ∧ u.re < N) → 1 - Q N u ≠ 0 := fun u hu h => by
    obtain ⟨n, hn⟩ := (Q_eq_one_iff hN u).1 (sub_eq_zero.1 h).symm
    rw [hn] at hu
    simp only [mul_re, intCast_re, natCast_re, intCast_im, natCast_im, mul_zero, sub_zero] at hu
    have h1 : (0 : ℝ) < n := pos_of_mul_pos_left hu.1 (by positivity)
    have h2 : (n : ℝ) < 1 := by by_contra h; nlinarith [hu.2]
    have h1 : 0 < n := by exact_mod_cast h1
    have h2 : n < 1 := by exact_mod_cast h2
    omega
  have oS : IsOpen {s : ℂ | -1 < s.re ∧ s.re < 1} :=
    (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  refine DifferentiableOn.sub (DifferentiableOn.fun_sum fun k hk => ?_) ?_
  · refine DifferentiableOn.mul (by fun_prop) ?_
    unfold psi
    refine DifferentiableOn.div ?_ ?_ fun s hs => ?_
    · exact (dQ.comp (differentiable_id.add_const _)).const_mul _ |>.differentiableOn
    · exact ((dQ.comp (differentiable_id.add_const _)).const_sub _).differentiableOn
    · have : (k : ℝ) + 1 ≤ N - 1 := by
        have := mem_range.1 hk
        rw [le_sub_iff_add_le]; exact_mod_cast (by omega : k + 1 + 1 ≤ N)
      refine ne _ ?_
      have e : (s + ((k : ℂ) + 1)).re = s.re + (k + 1) := by simp
      rw [e]
      have := (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
      constructor <;> linarith [hs.1, hs.2]
  · refine DifferentiableOn.div (dQ.const_mul _).differentiableOn ?_ fun s hs => ?_
    · exact (differentiableOn_dslope (oS.mem_nhds (by simp))).2 (dQ.const_sub _).differentiableOn
    · rcases eq_or_ne s 0 with rfl | h0
      · rw [dslope_same]
        have : HasDerivAt (fun u => 1 - Q N u) (-(2 * Real.pi * I / N)) 0 := by
          have := (((hasDerivAt_id (0 : ℂ)).const_mul (2 * Real.pi * I / N)).cexp).const_sub 1
          simpa [Q] using this
        rw [this.deriv, neg_ne_zero]
        exact div_ne_zero two_pi_I_ne_zero hN'
      · rw [dslope_of_ne _ h0, slope_def_field]
        have q0 : Q N 0 = 1 := by simp [Q]
        rw [q0, sub_self, sub_zero, sub_zero]
        refine div_ne_zero (fun h => ?_) h0
        obtain ⟨n, hn⟩ := (Q_eq_one_iff hN s).1 (sub_eq_zero.1 h).symm
        rw [hn] at hs h0
        simp only [Set.mem_setOf_eq, mul_re, intCast_re, natCast_re, intCast_im, natCast_im, mul_zero, sub_zero] at hs
        have hn0 : n ≠ 0 := by rintro rfl; simp at h0
        have h3 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn0
        have h4 : |(n : ℝ) * N| < 1 := abs_lt.2 hs
        rw [abs_mul, Nat.abs_cast] at h4
        nlinarith

end QOU.MathlibExt.CyclicPoch
