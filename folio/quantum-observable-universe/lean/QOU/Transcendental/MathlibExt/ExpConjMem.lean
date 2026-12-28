import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Conjugation by exponentials preserves a Lie algebra

Archimedean step: T3 `MathlibExt.exp_conj_mem`
-/

namespace MathlibExt

open NormedSpace

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]

/-- **Conjugation by exponentials preserves a Lie algebra.** Let `S` be a space of elements of a
finite-dimensional algebra that is closed under commutators with `a`. Then
`exp(-t a) h exp(t a) ∈ S` for `h ∈ S`. -/
theorem exp_conj_mem [FiniteDimensional ℝ 𝔸] {S : Submodule ℝ 𝔸} {a : 𝔸}
    (hS : ∀ h ∈ S, h * a - a * h ∈ S) {h : 𝔸} (hh : h ∈ S) (t : ℝ) :
    exp (-(t • a)) * h * exp (t • a) ∈ S := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  let D : 𝔸 →L[ℝ] 𝔸 := (ContinuousLinearMap.mul ℝ 𝔸).flip a - ContinuousLinearMap.mul ℝ 𝔸 a
  have hD (x : 𝔸) : D x = x * a - a * x := rfl
  let w (t : ℝ) : 𝔸 := exp (-(t • a)) * h * exp (t • a)
  have d1 (t : ℝ) : HasDerivAt (fun t : ℝ => exp (t • a)) (a * exp (t • a)) t :=
    hasDerivAt_exp_smul_const' a t
  have d2 (t : ℝ) : HasDerivAt (fun t : ℝ => exp (-(t • a))) (-(exp (-(t • a)) * a)) t := by
    have := hasDerivAt_exp_smul_const (𝕂 := ℝ) (-a) t
    simpa only [smul_neg, mul_neg] using this
  have dw (t : ℝ) : HasDerivAt w (D (w t)) t := by
    refine (((d2 t).mul_const h).mul (d1 t)).congr_deriv ?_
    have c : a * exp (t • a) = exp (t • a) * a :=
      (((Commute.refl a).smul_right t).exp_right).eq
    have c' : a * exp (-(t • a)) = exp (-(t • a)) * a :=
      (((Commute.refl a).smul_right t).neg_right.exp_right).eq
    rw [hD, c]
    change _ = exp (-(t • a)) * h * exp (t • a) * a - a * (exp (-(t • a)) * h * exp (t • a))
    rw [← mul_assoc a, ← mul_assoc a, c']
    noncomm_ring
  -- the solution of the linear equation is `exp (t D) h`
  have dE (t : ℝ) : HasDerivAt (fun t : ℝ => exp (t • -D) (w t)) 0 t := by
    refine ((hasDerivAt_exp_smul_const (𝕂 := ℝ) (-D) t).clm_apply (dw t)).congr_deriv ?_
    change exp (t • -D) (-D (w t)) + exp (t • -D) (D (w t)) = 0
    rw [map_neg, neg_add_cancel]
  have e1 : exp (t • -D) (w t) = h := by
    have := is_const_of_deriv_eq_zero (fun t => (dE t).differentiableAt) (fun t => (dE t).deriv) t 0
    have z : exp ((0 : ℝ) • -D) = 1 := (congrArg exp (zero_smul ℝ (-D))).trans exp_zero
    have z' : w 0 = h := by simp only [w, zero_smul, neg_zero, exp_zero, one_mul, mul_one]
    beta_reduce at this
    rw [z, z'] at this
    exact this
  have e2 : w t = exp (t • D) h := by
    have h1 : exp (t • D) * exp (t • -D) = 1 := by
      rw [smul_neg, ← exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl (t • D)).neg_right
        (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top]), add_neg_cancel, exp_zero]
    rw [← e1]
    exact (DFunLike.congr_fun h1 (w t)).symm
  change w t ∈ S
  rw [e2]
  have h1 := (exp_series_hasSum_exp' (𝕂 := ℝ) (t • D)).mapL (ContinuousLinearMap.apply ℝ 𝔸 h)
  have h2 (n : ℕ) : ((t • D) ^ n) h ∈ S := by
    induction n with
    | zero => exact hh
    | succ n ih =>
      rw [pow_succ']
      exact S.smul_mem t (hS _ ih)
  exact S.closed_of_finiteDimensional.mem_of_tendsto h1 (Filter.Eventually.of_forall fun s =>
    S.sum_mem fun n _ => S.smul_mem _ (h2 n))

end MathlibExt
