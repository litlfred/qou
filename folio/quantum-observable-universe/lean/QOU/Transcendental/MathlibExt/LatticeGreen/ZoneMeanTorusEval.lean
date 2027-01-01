import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import QOU.Transcendental.MathlibExt.LatticeGreen.Basic

/-!
# The mean over the zone is the constant term

Archimedean step: orthogonality of the characters of the torus.
-/

namespace LatticeGreen

open Real MeasureTheory LatticeWalk

/-- **The mean over the zone of a trigonometric polynomial is its constant term.** -/
theorem zoneMean_torusEval (p : Laurent) : zoneMean (fun k => torusEval k p) = ct p := by
  set S := Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π)
  have hpi : (2 * π : ℂ) ≠ 0 := by exact_mod_cast (by positivity : (2 * π : ℝ) ≠ 0)
  have one (n : ℤ) : ∫ x in Set.Icc (-π) π, Complex.exp (n * x * Complex.I) = if n = 0 then (2 * π : ℂ) else 0 := by
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
    split_ifs with h
    · subst h; simp; ring
    · have hn : (n * Complex.I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast h) Complex.I_ne_zero
      have e : (fun x : ℝ => Complex.exp (n * x * Complex.I)) = fun x : ℝ => Complex.exp (n * Complex.I * x) := by
        funext x; congr 1; ring
      rw [e, integral_exp_mul_complex hn, div_eq_zero_iff]
      left
      rw [sub_eq_zero, show (n * Complex.I * (π : ℝ) : ℂ) = n * Complex.I * ((-π : ℝ) : ℂ) + n * (2 * π * Complex.I) by
        push_cast; ring, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
  have mono (v : Fin 3 → ℤ) : ∫ k in S, character k (Multiplicative.ofAdd v) = if v = 0 then (2 * π : ℂ) ^ 3 else 0 := by
    have e (k : Fin 3 → ℝ) : character k (Multiplicative.ofAdd v) = ∏ i, Complex.exp (v i * k i * Complex.I) :=
      Complex.exp_sum _ _
    simp only [e]
    rw [volume_pi, Measure.restrict_pi_pi, integral_fintype_prod_eq_prod (fun i (x : ℝ) => Complex.exp (v i * x * Complex.I))]
    simp only [one]
    split_ifs with h
    · subst h; simp
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
      exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)
  have hc (v : Fin 3 → ℤ) : Continuous fun k => character k (Multiplicative.ofAdd v) := by
    change Continuous fun k : Fin 3 → ℝ => Complex.exp (∑ i, (v i : ℂ) * k i * Complex.I)
    fun_prop
  have hS : IsCompact S := isCompact_univ_pi fun _ => isCompact_Icc
  have e (k : Fin 3 → ℝ) : torusEval k p = ∑ v ∈ p.coeff.support, (p.coeff v : ℂ) * character k (Multiplicative.ofAdd v) := by
    refine (AddMonoidAlgebra.lift_apply (character k) p).trans (Finset.sum_congr rfl fun v _ => ?_)
    exact zsmul_eq_mul _ _
  rw [zoneMean]
  simp only [e]
  rw [integral_finset_sum _ fun v _ => ((hc v).continuousOn.integrableOn_compact hS).const_mul _]
  simp only [integral_const_mul, mono, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · rw [ct, mul_left_comm, ← mul_pow, inv_mul_cancel₀ hpi, one_pow, mul_one]
  · rw [ct, Finsupp.notMem_support_iff.1 h]; simp

end LatticeGreen
