/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.CutLimit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableClosure.ExtClosure
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `exists_dir`

Removal of the false poles of a function on a hyperplane arrangement.

Archimedean step: T3 `exists_dir`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

theorem exists_dir {κ : Type*} (s : Finset κ) {φ : κ → E →L[ℂ] ℂ} (h : ∀ i ∈ s, φ i ≠ 0) : ∃ v, ∀ i ∈ s, φ i v ≠ 0 := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨0, by simp⟩
  | cons a s ha ih =>
    obtain ⟨v, hv⟩ := ih fun i hi => h i (by simp [hi])
    obtain ⟨w, hw⟩ := DFunLike.ne_iff.1 (h a (by simp))
    have hw' : φ a w ≠ 0 := by simpa using hw
    have h1 : ∀ᶠ t in 𝓝[≠] (0:ℂ), ∀ i ∈ s, φ i (v + t • w) ≠ 0 := by
      refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      rw [Filter.eventually_all_finset]
      intro i hi
      have : ContinuousAt (fun t : ℂ => φ i (v + t • w)) 0 := by fun_prop
      exact this.eventually_ne (by simpa using hv i hi)
    have h2 : ∀ᶠ t in 𝓝[≠] (0:ℂ), φ a (v + t • w) ≠ 0 := by
      simp only [map_add, map_smul, smul_eq_mul]
      by_cases h0 : φ a v = 0
      · filter_upwards [self_mem_nhdsWithin] with t ht
        rw [h0, zero_add]; exact mul_ne_zero ht hw'
      · refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
        have : ContinuousAt (fun t : ℂ => φ a v + t * φ a w) 0 := by fun_prop
        exact this.eventually_ne (by simpa using h0)
    obtain ⟨t, ht1, ht2⟩ := (h1.and h2).exists
    refine ⟨v + t • w, fun i hi => ?_⟩
    rcases Finset.mem_cons.1 hi with rfl | hi
    · exact ht2
    · exact ht1 i hi

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
