/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.HasFDerivSoftmax
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Algebra.BigOperators.Field

/-!
# Shifts of a simplex: the shift is onto in logarithmic coordinates

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `shift_surjective`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι]

/-- **For an antisymmetric matrix `S` the map `y ↦ y + S (softmax y)` is onto.** Its derivative is
injective, because `S` is antisymmetric and the variance of a function that is not constant is positive.
So its image is open. It differs from the identity by a bounded function, so its image is closed. -/
theorem shift_surjective [Nonempty ι] (S : ι → ι → ℝ) (hS : ∀ u v, S v u = -S u v) :
    Function.Surjective fun (y : ι → ℝ) (v : ι) => y v + ∑ u, S v u * softmax y u := by
  set G : (ι → ℝ) → ι → ℝ := fun y v => y v + ∑ u, S v u * softmax y u with hG
  have hZ : ∀ y : ι → ℝ, 0 < ∑ u, Real.exp (y u) := fun y => sum_pos (fun u _ => Real.exp_pos (y u)) univ_nonempty
  have hp : ∀ y v, 0 < softmax (ι := ι) y v := fun y v => div_pos (Real.exp_pos _) (hZ y)
  have hp1 : ∀ y : ι → ℝ, ∑ v, softmax y v = 1 := fun y => by
    simp only [softmax]; rw [← sum_div, div_self (hZ y).ne']
  have hle : ∀ y v, softmax (ι := ι) y v ≤ 1 := fun y v => by
    rw [← hp1 y]; exact single_le_sum (fun u _ => (hp y u).le) (mem_univ v)
  let P : (ι → ℝ) → ι → (ι → ℝ) →L[ℝ] ℝ := fun y v =>
    softmax y v • ((ContinuousLinearMap.proj v : (ι → ℝ) →L[ℝ] ℝ) -
      ∑ u, softmax y u • (ContinuousLinearMap.proj u : (ι → ℝ) →L[ℝ] ℝ))
  let G' : (ι → ℝ) → (ι → ℝ) →L[ℝ] (ι → ℝ) := fun y => ContinuousLinearMap.pi fun v =>
    (ContinuousLinearMap.proj v : (ι → ℝ) →L[ℝ] ℝ) + ∑ u, S v u • P y u
  have hd : ∀ y, HasFDerivAt G (G' y) y := fun y => hasFDerivAt_pi.2 fun v =>
    (hasFDerivAt_apply v y).add (HasFDerivAt.fun_sum fun u _ => (hasFDerivAt_softmax y u).const_mul (S v u))
  have hc : ContDiff ℝ 1 G := by
    rw [hG]
    refine contDiff_pi.2 fun v => (contDiff_apply ℝ (fun _ : ι => ℝ) v).add (ContDiff.sum fun u _ => contDiff_const.mul ?_)
    exact (Real.contDiff_exp.comp (contDiff_apply ℝ (fun _ : ι => ℝ) u)).div
      (ContDiff.sum fun w _ => Real.contDiff_exp.comp (contDiff_apply ℝ (fun _ : ι => ℝ) w)) fun y => (hZ y).ne'
  have hinj : ∀ y, Function.Injective (G' y) := by
    intro y
    refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    let c := ∑ u, softmax y u * x u
    let q : ι → ℝ := fun u => softmax y u * (x u - c)
    have hP : ∀ u, P y u x = q u := fun u => by simp [P, q, c]
    have h1 : ∀ v, x v + ∑ u, S v u * q u = 0 := fun v => by
      have := congrFun hx v
      simpa [G', ContinuousLinearMap.sum_apply, hP] using this
    have h2 : ∑ v, q v * ∑ u, S v u * q u = 0 := by
      have e : ∑ v, q v * ∑ u, S v u * q u = -∑ v, q v * ∑ u, S v u * q u := by
        simp only [mul_sum]
        conv_lhs => rw [sum_comm]
        rw [← sum_neg_distrib]
        refine sum_congr rfl fun v _ => ?_
        rw [← sum_neg_distrib]
        refine sum_congr rfl fun u _ => ?_
        rw [hS v u]; ring
      linarith
    have h3 : ∑ v, q v * x v = 0 := by
      have : ∑ v, q v * (x v + ∑ u, S v u * q u) = 0 := sum_eq_zero fun v _ => by rw [h1, mul_zero]
      simp only [mul_add, sum_add_distrib, h2, add_zero] at this
      exact this
    have h4 : ∑ v, q v = 0 := by
      simp only [q, mul_sub, sum_sub_distrib, ← sum_mul, hp1, one_mul]
      exact sub_self _
    have h5 : ∑ v, softmax y v * (x v - c) ^ 2 = 0 := by
      have : ∑ v, softmax y v * (x v - c) ^ 2 = ∑ v, q v * x v - (∑ v, q v) * c := by
        rw [sum_mul, ← sum_sub_distrib]
        exact sum_congr rfl fun v _ => by simp only [q]; ring
      rw [this, h3, h4, zero_mul, sub_zero]
    have h6 : ∀ v, q v = 0 := fun v => by
      have h7 := (sum_eq_zero_iff_of_nonneg fun v _ => mul_nonneg (hp y v).le (sq_nonneg (x v - c))).1 h5 v (mem_univ v)
      have h8 : x v - c = 0 := by simpa [(hp y v).ne'] using h7
      simp only [q, h8, mul_zero]
    funext v
    simpa [h6] using h1 v
  have hopen : IsOpenMap G := by
    let e : ∀ y, (ι → ℝ) ≃L[ℝ] (ι → ℝ) := fun y =>
      (LinearEquiv.ofInjectiveEndo (G' y : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) (hinj y)).toContinuousLinearEquiv
    refine isOpenMap_of_hasStrictFDerivAt_equiv (f' := e) fun y => ?_
    have h1 : ((e y : (ι → ℝ) ≃L[ℝ] (ι → ℝ)) : (ι → ℝ) →L[ℝ] (ι → ℝ)) = G' y :=
      ContinuousLinearMap.ext fun _ => rfl
    rw [h1]
    exact hc.contDiffAt.hasStrictFDerivAt' (hd y) one_ne_zero
  have hbd : ∃ C : ℝ, ∀ y, ‖y‖ ≤ ‖G y‖ + C := by
    refine ⟨∑ v, ∑ u, |S v u|, fun y => ?_⟩
    have h0 : 0 ≤ ∑ v, ∑ u, |S v u| := sum_nonneg fun v _ => sum_nonneg fun u _ => abs_nonneg _
    refine (pi_norm_le_iff_of_nonneg (add_nonneg (norm_nonneg _) h0)).2 fun v => ?_
    have h1 : y v = G y v - ∑ u, S v u * softmax y u := by simp [hG]
    have h2 : |∑ u, S v u * softmax y u| ≤ ∑ u, |S v u| := by
      refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun u _ => ?_)
      rw [abs_mul, abs_of_pos (hp y u)]
      exact mul_le_of_le_one_right (abs_nonneg _) (hle y u)
    have h3 : ∑ u, |S v u| ≤ ∑ v, ∑ u, |S v u| :=
      single_le_sum (f := fun v => ∑ u, |S v u|) (fun v _ => sum_nonneg fun u _ => abs_nonneg _) (mem_univ v)
    rw [h1]
    refine (norm_sub_le _ _).trans (add_le_add (norm_le_pi_norm _ v) ?_)
    rw [Real.norm_eq_abs]
    exact h2.trans h3
  have hclosed : IsClosedMap G := by
    refine (isProperMap_iff_tendsto_cocompact.2 ⟨hc.continuous, ?_⟩).isClosedMap
    obtain ⟨C, hC⟩ := hbd
    rw [← Metric.cobounded_eq_cocompact, ← tendsto_norm_atTop_iff_cobounded]
    refine Filter.tendsto_atTop_mono (fun y => sub_le_iff_le_add.2 (hC y)) ?_
    exact Filter.tendsto_atTop_add_const_right _ (-C) tendsto_norm_cobounded_atTop
  have h := IsClopen.eq_univ ⟨hclosed.isClosed_range, hopen.isOpen_range⟩ (Set.range_nonempty G)
  exact Set.range_eq_univ.1 h

end QOU.Archimedean.SimplexShift
