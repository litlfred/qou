import QOU.Transcendental.Observations.QCollatzConvergence.CurvePoint
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# An integer polynomial that is bounded on the curve has bounded degree

The curve has outer coefficient `21/20 > 1`. If `p` has degree `d` and leading coefficient `a`, then
`v ^ d · p(q(v)) · wt v` is a polynomial in `v` with value `a (21/20) ^ d` at `v = 0`. By the maximum
principle this value is at most the bound on the curve, and `|a| ≥ 1` because `a` is a nonzero
integer. This is Fekete's capacity argument, made explicit for one curve.

Archimedean step: T3 `degree_bound`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- A nonzero integer polynomial that is bounded on the curve has bounded degree: the curve has
outer coefficient `21/20 > 1`. -/
theorem degree_bound (p : Polynomial ℤ) (hp : p ≠ 0) (C : ℝ)
    (h : ∀ v : ℂ, ‖v‖ = 1 → ‖wt v‖ * ‖Polynomial.aeval (phi v / v - 1) p‖ ≤ C) :
    (21 / 20 : ℝ) ^ p.natDegree ≤ C := by
  let H : ℂ → ℂ := fun v => (∑ k ∈ Finset.range (p.natDegree + 1),
    (p.coeff k : ℂ) * (phi v - v) ^ k * v ^ (p.natDegree - k)) * wt v
  have hphi : Differentiable ℂ phi := by unfold phi; fun_prop
  have hwt : Differentiable ℂ wt := by unfold wt; fun_prop
  have hH : Differentiable ℂ H := by
    refine Differentiable.mul ?_ hwt
    exact Differentiable.fun_sum fun k _ => by fun_prop
  have hb : ‖H 0‖ ≤ C := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := Metric.ball (0 : ℂ) 1)
      Metric.isBounded_ball hH.diffContOnCl (fun v hv => ?_)
      (by rw [closure_ball _ one_ne_zero]; simp)
    rw [frontier_ball _ one_ne_zero] at hv
    have hv1 : ‖v‖ = 1 := by simpa using hv
    have hv0 : v ≠ 0 := by rintro rfl; simp at hv1
    have e : H v = v ^ p.natDegree * Polynomial.aeval (phi v / v - 1) p * wt v := by
      simp only [H]
      rw [Polynomial.aeval_eq_sum_range, Finset.mul_sum]
      congr 1
      refine Finset.sum_congr rfl fun k hk => ?_
      have hk' : k ≤ p.natDegree := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
      have e1 : v ^ p.natDegree = v ^ (p.natDegree - k) * v ^ k := by
        rw [← pow_add, Nat.sub_add_cancel hk']
      have e2 : (phi v - v) ^ k = v ^ k * (phi v / v - 1) ^ k := by
        rw [← mul_pow]; congr 1; field_simp
      rw [e1, e2, zsmul_eq_mul]; ring
    rw [e, norm_mul, norm_mul, norm_pow, hv1, one_pow, one_mul, mul_comm]
    exact h v hv1
  have h0 : H 0 = (p.leadingCoeff : ℂ) * (21 / 20 : ℂ) ^ p.natDegree := by
    simp only [H]
    rw [Finset.sum_range_succ, Finset.sum_eq_zero]
    · simp [phi, wt]; norm_num
    · intro k hk
      have : p.natDegree - k ≠ 0 := by have := Finset.mem_range.1 hk; omega
      simp [zero_pow this]
  rw [h0, norm_mul, norm_pow, norm_intCast] at hb
  have h1 : (1 : ℝ) ≤ |(p.leadingCoeff : ℝ)| := by
    exact_mod_cast Int.one_le_abs (Polynomial.leadingCoeff_ne_zero.2 hp)
  have h2 : ‖(21 / 20 : ℂ)‖ = 21 / 20 := by
    rw [norm_div]; norm_num
  rw [h2] at hb
  have : (0 : ℝ) ≤ (21 / 20) ^ p.natDegree := by positivity
  nlinarith

end QOU.Transcendental.Observations.QCollatz
