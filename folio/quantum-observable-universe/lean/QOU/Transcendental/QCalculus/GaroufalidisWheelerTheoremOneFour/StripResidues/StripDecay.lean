/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleFamilies.SimplePoleFam
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCompAffine

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `strip_decay`

The state integral is a finite sum of residues and an integral along a shifted line.

Archimedean step: T3 `strip_decay`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- uniform decay in a strip -/
theorem strip_decay {z τ c : ℂ} {A B : ι → ℂ} (h : 0 < τ.im)
    (h0 : 0 < ((τ - 1) * z / τ).im) (h1 : ((τ - 1) * (z + ∑ i, (A i - B i)) / τ).im < 0) (a b : ℝ) :
    ∃ C X : ℝ, ∀ v ∈ Icc a b, ∀ s : ℝ, X ≤ |s| → ‖integrand z A B τ (c + v * I * (τ - 1) + s * (τ - 1))‖ ≤ C / s ^ 2 := by
  refine (isCompact_Icc (a := a) (b := b)).induction_on (p := fun K => ∃ C X : ℝ, ∀ v ∈ K, ∀ s : ℝ, X ≤ |s| →
    ‖integrand z A B τ (c + (v:ℝ) * I * (τ - 1) + s * (τ - 1))‖ ≤ C / s ^ 2) ⟨0, 0, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, X, hC⟩; exact ⟨C, X, fun v hv => hC v (hst hv)⟩
  · rintro s t ⟨C, X, hC⟩ ⟨C', X', hC'⟩
    refine ⟨max C C', max X X', fun v hv x hx => ?_⟩
    rcases hv with hv | hv
    · exact (hC v hv x ((le_max_left _ _).trans hx)).trans (div_le_div_of_nonneg_right (le_max_left _ _) (sq_nonneg _))
    · exact (hC' v hv x ((le_max_right _ _).trans hx)).trans (div_le_div_of_nonneg_right (le_max_right _ _) (sq_nonneg _))
  · intro v _
    have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
    have hc : ContinuousAt (fun v : ℝ => c + v * I * (τ - 1)) v := by fun_prop
    obtain ⟨e1, e2⟩ := ends_upper (P := ℝ) (c := fun v => c + v * I * (τ - 1)) (d := fun _ => τ - 1) (A := fun _ => A) (B := fun _ => B)
      (u₀ := v) h hc continuousAt_const (fun _ => continuousAt_const) (fun _ => continuousAt_const) (by simpa using h)
      (by rw [sub_div, div_self hτ0, sub_im, one_im, zero_sub, ← neg_im, ← neg_div]; exact dual_im h)
    obtain ⟨δ, hδ, C, S, hS, hd⟩ := decay_tail (P := ℝ) (T := fun _ => τ) (z := fun _ => z)
      (c := fun v => c + v * I * (τ - 1)) (d := fun _ => τ - 1) (A := fun _ => A) (B := fun _ => B) (u₀ := v) (Or.inr h.ne') continuousAt_const continuousAt_const hc
      continuousAt_const (fun _ => continuousAt_const) (fun _ => continuousAt_const) e1 e2 h0 h1
    refine ⟨_, mem_nhdsWithin_of_mem_nhds hd, max C 0 * (2 / δ ^ 2), S + 1, fun v hv s hs => ?_⟩
    have hs0 : 0 < |s| := by linarith
    refine (hv s (by linarith)).2.trans ?_
    refine (mul_le_mul_of_nonneg_right (le_max_left C 0) (Real.exp_pos _).le).trans ?_
    rw [mul_div_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (le_max_right _ _)
    have h3 := Real.quadratic_le_exp_of_nonneg (mul_nonneg hδ.le hs0.le)
    have h4 : (δ * |s|) ^ 2 / 2 ≤ Real.exp (δ * |s|) := by have := mul_nonneg hδ.le hs0.le; linarith
    rw [Real.exp_neg, div_div, ← sq_abs s, ← mul_pow]
    rw [show 2 / (δ * |s|) ^ 2 = ((δ * |s|) ^ 2 / 2)⁻¹ by rw [inv_div]]
    exact inv_anti₀ (by positivity) h4

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
