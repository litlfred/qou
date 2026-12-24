/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularLines.TopUpperUnif

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ends_upper'`

Lines through `0` along which the state integral converges.

Archimedean step: T3 `ends_upper'`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

theorem ends_upper' {P : Type*} [TopologicalSpace P] {c d T : P → ℂ} {A B : P → ι → ℂ} {u₀ : P} (h : 0 < (T u₀).im)
    (hT : ContinuousAt T u₀) (hc : ContinuousAt c u₀) (hd : ContinuousAt d u₀)
    (hA' : ∀ i, ContinuousAt (fun u => A u i) u₀) (hB : ∀ i, ContinuousAt (fun u => B u i) u₀)
    (d1 : 0 < (d u₀).im) (d2 : 0 < (d u₀ / T u₀).im) :
    (∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → ∀ i, TopOK (T u) (c u + s * d u + A u i) ∧ TopOK (T u) (c u + s * d u + B u i)) ∧
    ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, s ≤ -S → ∀ i, TopOK (T u) (1 + T u - (c u + s * d u + A u i)) ∧
      TopOK (T u) (1 + T u - (c u + s * d u + B u i)) := by
  obtain ⟨Y, hY⟩ := top_upper_unif h
  have hτ0 : T u₀ ≠ 0 := by intro h0; rw [h0] at h; simp at h
  have key : ∀ x : P → ℂ, ContinuousAt x u₀ → ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → TopOK (T u) (x u + s * d u) := fun x hx => by
    obtain ⟨S₁, h1⟩ := line_up hx hd d1 Y
    obtain ⟨S₂, h2⟩ := line_up (hx.div hT hτ0) (hd.div hT hτ0) d2 Y
    refine ⟨max S₁ S₂, ?_⟩
    filter_upwards [h1, h2, hT.eventually hY] with u h1 h2 h3 s hs
    refine h3 _ (h1 s ((le_max_left _ _).trans hs)) ?_
    rw [show (x u + s * d u) / T u = x u / T u + s * (d u / T u) by ring]
    exact h2 s ((le_max_right _ _).trans hs)
  have key2 : ∀ x : ι → P → ℂ, (∀ i, ContinuousAt (x i) u₀) → ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → ∀ i, TopOK (T u) (x i u + s * d u) :=
    fun x hx => by
    choose S hS using fun i => key (x i) (hx i)
    refine ⟨∑ i, |S i|, ?_⟩
    filter_upwards [eventually_all.2 hS] with u hu s hs i
    exact hu i s (((le_abs_self _).trans (Finset.single_le_sum (fun i _ => abs_nonneg (S i)) (Finset.mem_univ i))).trans hs)
  obtain ⟨S₁, h1⟩ := key2 (fun i u => c u + A u i) fun i => hc.add (hA' i)
  obtain ⟨S₂, h2⟩ := key2 (fun i u => c u + B u i) fun i => hc.add (hB i)
  obtain ⟨S₃, h3⟩ := key2 (fun i u => 1 + T u - (c u + A u i)) fun i => (continuousAt_const.add hT).sub (hc.add (hA' i))
  obtain ⟨S₄, h4⟩ := key2 (fun i u => 1 + T u - (c u + B u i)) fun i => (continuousAt_const.add hT).sub (hc.add (hB i))
  constructor
  · refine ⟨max S₁ S₂, ?_⟩
    filter_upwards [h1, h2] with u h1 h2 s hs i
    rw [add_right_comm _ _ (A u i), add_right_comm _ _ (B u i)]
    exact ⟨h1 s ((le_max_left _ _).trans hs) i, h2 s ((le_max_right _ _).trans hs) i⟩
  · refine ⟨max S₃ S₄, ?_⟩
    filter_upwards [h3, h4] with u h3 h4 s hs i
    have e3 := h3 (-s) ((le_max_left _ _).trans (le_neg.1 hs)) i
    have e4 := h4 (-s) ((le_max_right _ _).trans (le_neg.1 hs)) i
    refine ⟨?_, ?_⟩
    · convert e3 using 1; push_cast; ring
    · convert e4 using 1; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
