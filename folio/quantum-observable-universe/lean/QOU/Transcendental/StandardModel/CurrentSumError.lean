import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The exact error of a sum over currents, cut after `n` orders in the coupling

A finite lattice gives the averaged vacuum weight as `Z t = ∑ j, c j * exp (-(t * Q j))`, where the
weights `c j` may have either sign. `order_n_error_exact` is the exact error after `n` orders.
`response_deriv` is the first derivative of the response, a truncated average: this is the form in which
parts of the lattice that do not speak to each other drop out.

Archimedean step: T2 exp_error_exact
-/

set_option autoImplicit false

namespace QOU.StandardModel.CurrentSumError

open Finset intervalIntegral

theorem step_identity (n : ℕ) (x : ℝ) :
    x * (∫ u in (0 : ℝ)..1, (1 - u) ^ (n + 1) * Real.exp (-(u * x)))
      = 1 - (n + 1) * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x)) := by
  have hd : ∀ u : ℝ, HasDerivAt (fun u : ℝ => -((1 - u) ^ (n + 1) * Real.exp (-(u * x))))
      ((n + 1) * ((1 - u) ^ n * Real.exp (-(u * x))) + x * ((1 - u) ^ (n + 1) * Real.exp (-(u * x))))
      u := by
    intro u
    have h1 : HasDerivAt (fun u : ℝ => (1 - u) ^ (n + 1)) (((n + 1 : ℕ) : ℝ) * (1 - u) ^ n * -1) u := by
      exact ((hasDerivAt_id u).const_sub 1).fun_pow (n + 1)
    have h2 : HasDerivAt (fun u : ℝ => Real.exp (-(u * x))) (Real.exp (-(u * x)) * -(1 * x)) u :=
      (((hasDerivAt_id u).mul_const x).neg).exp
    refine (h1.mul h2).neg.congr_deriv ?_
    push_cast; ring
  have c1 : Continuous fun u : ℝ => (1 - u) ^ n * Real.exp (-(u * x)) := by fun_prop
  have c2 : Continuous fun u : ℝ => (1 - u) ^ (n + 1) * Real.exp (-(u * x)) := by fun_prop
  have h := integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun u _ => hd u)
    (((c1.const_mul _).add (c2.const_mul _)).intervalIntegrable _ _)
  rw [integral_add ((c1.const_mul _).intervalIntegrable _ _) ((c2.const_mul _).intervalIntegrable _ _),
    integral_const_mul, integral_const_mul] at h
  simp at h
  linarith

/-- **The exact error of the exponential series after `n + 1` terms.** -/
theorem exp_error_exact (n : ℕ) (x : ℝ) :
    Real.exp (-x) - ∑ k ∈ range (n + 1), (-x) ^ k / (k.factorial : ℝ)
      = (-x) ^ (n + 1) / (n.factorial : ℝ)
        * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x)) := by
  induction n with
  | zero =>
    have hd : ∀ u : ℝ, HasDerivAt (fun u : ℝ => Real.exp (-(u * x))) (-x * Real.exp (-(u * x))) u := by
      intro u
      refine ((((hasDerivAt_id u).mul_const x).neg).exp).congr_deriv ?_
      simp; ring
    have c : Continuous fun u : ℝ => -x * Real.exp (-(u * x)) := by fun_prop
    have h := integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun u _ => hd u)
      (c.intervalIntegrable _ _)
    rw [integral_const_mul] at h
    simp at h
    simp
    linarith
  | succ n ih =>
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    have hf : (n.factorial : ℝ) ≠ 0 := by positivity
    have hs := step_identity n x
    rw [sum_range_succ, ← sub_sub, ih]
    simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    rw [pow_succ (-x) (n + 1)]
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x))) = A at hs ⊢
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ (n + 1) * Real.exp (-(u * x))) = B at hs ⊢
    generalize (-x) ^ (n + 1) = y
    field_simp
    linear_combination y * hs

variable {ι : Type*}

/-- **The exact error after `n + 1` orders** of a sum over currents with weights of either sign. -/
theorem order_n_error_exact (c Q : ι → ℝ) (S : Finset ι) (n : ℕ) (t : ℝ) :
    (∑ j ∈ S, c j * Real.exp (-(t * Q j)))
        - ∑ k ∈ range (n + 1), (-t) ^ k / (k.factorial : ℝ) * ∑ j ∈ S, c j * Q j ^ k
      = (-t) ^ (n + 1) / (n.factorial : ℝ)
        * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * ∑ j ∈ S, c j * Q j ^ (n + 1) * Real.exp (-(u * t * Q j)) := by
  have hI : (∫ u in (0 : ℝ)..1, (1 - u) ^ n * ∑ j ∈ S, c j * Q j ^ (n + 1) * Real.exp (-(u * t * Q j)))
      = ∑ j ∈ S, c j * Q j ^ (n + 1)
          * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * (t * Q j))) := by
    simp_rw [← integral_const_mul]
    rw [← integral_finsetSum fun j _ => Continuous.intervalIntegrable (by fun_prop) _ _]
    refine integral_congr fun u _ => ?_
    simp only [mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_assoc u t]; ring
  rw [hI, mul_sum]
  simp_rw [mul_sum]
  rw [sum_comm, ← sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  have h := exp_error_exact n (t * Q j)
  have e : (∑ k ∈ range (n + 1), (-t) ^ k / (k.factorial : ℝ) * (c j * Q j ^ k))
      = c j * ∑ k ∈ range (n + 1), (-(t * Q j)) ^ k / (k.factorial : ℝ) := by
    rw [mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [← neg_mul, mul_pow]; ring
  rw [e, ← mul_sub, h, ← neg_mul, mul_pow]; ring

/-- The sum over currents of `f`, damped by the photon. -/
noncomputable def cur (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ) : ℝ :=
  ∑ j ∈ S, c j * f j * Real.exp (-(t * Q j))

theorem cur_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ) :
    HasDerivAt (cur c Q S f) (-cur c Q S (fun j => f j * Q j) t) t := by
  have h : ∀ j ∈ S, HasDerivAt (fun t : ℝ => c j * f j * Real.exp (-(t * Q j)))
      (-(c j * (f j * Q j) * Real.exp (-(t * Q j)))) t := fun j _ => by
    refine ((((hasDerivAt_id t).mul_const (Q j)).neg).exp.const_mul (c j * f j)).congr_deriv ?_
    simp; ring
  have h2 := HasDerivAt.fun_sum h
  rw [sum_neg_distrib] at h2
  exact h2

/-- **The slope of the response.** The average `⟨f⟩` moves with the coupling by minus the truncated average
`⟨f Q⟩ - ⟨f⟩⟨Q⟩`. -/
theorem response_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ)
    (hZ : cur c Q S (fun _ => 1) t ≠ 0) :
    HasDerivAt (fun t => cur c Q S f t / cur c Q S (fun _ => 1) t)
      (-(cur c Q S (fun j => f j * Q j) t / cur c Q S (fun _ => 1) t
        - cur c Q S f t / cur c Q S (fun _ => 1) t
          * (cur c Q S Q t / cur c Q S (fun _ => 1) t))) t := by
  have h1 := cur_deriv c Q S f t
  have h2 := cur_deriv c Q S (fun _ => 1) t
  simp only [one_mul] at h2
  refine (h1.div h2 hZ).congr_deriv ?_
  have e : cur c Q S (fun j => Q j) t = cur c Q S Q t := rfl
  rw [e]
  field_simp
  ring

end QOU.StandardModel.CurrentSumError
