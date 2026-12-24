/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.DecayTail

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `decay`

Exponential decay of the integrand along a line.

Archimedean step: T3 `decay`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

/-- **Decay of the integrand** along a line, uniformly near a parameter value. -/
theorem decay {z T c d : P → ℂ} {A B : P → ι → ℂ} {u₀ : P} (h : T u₀ ∈ slitPlane)
    (hz : ContinuousAt z u₀) (hT : ContinuousAt T u₀) (hc : ContinuousAt c u₀) (hd : ContinuousAt d u₀)
    (hA' : ∀ i, ContinuousAt (fun u => A u i) u₀) (hB : ∀ i, ContinuousAt (fun u => B u i) u₀)
    (hline : ∀ s : ℝ, OffPoles (A u₀) (B u₀) (T u₀) (c u₀ + s * d u₀))
    (htop : ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → ∀ i, TopOK (T u) (c u + s * d u + A u i) ∧ TopOK (T u) (c u + s * d u + B u i))
    (hbot : ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, s ≤ -S → ∀ i, TopOK (T u) (1 + T u - (c u + s * d u + A u i)) ∧
      TopOK (T u) (1 + T u - (c u + s * d u + B u i)))
    (h0 : 0 < (d u₀ * z u₀ / T u₀).im) (h1 : (d u₀ * (z u₀ + ∑ i, (A u₀ i - B u₀ i)) / T u₀).im < 0) :
    ∃ δ > 0, ∃ C, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, OffPoles (A u) (B u) (T u) (c u + s * d u) ∧
      ‖integrand (z u) (A u) (B u) (T u) (c u + s * d u)‖ ≤ C * Real.exp (-(δ * |s|)) := by
  obtain ⟨δ, hδ0, C', S, hS0, ht⟩ := decay_tail h hz hT hc hd hA' hB htop hbot h0 h1
  -- the middle part
  have hmid : ∃ M, ∀ᶠ u in 𝓝 u₀, ∀ s ∈ Icc (-S) S, OffPoles (A u) (B u) (T u) (c u + (s:ℝ) * d u) ∧
      ‖integrand (z u) (A u) (B u) (T u) (c u + (s:ℝ) * d u)‖ ≤ M := by
    refine (isCompact_Icc (a := -S) (b := S)).induction_on (p := fun K => ∃ M, ∀ᶠ u in 𝓝 u₀, ∀ s ∈ K, OffPoles (A u) (B u) (T u) (c u + (s:ℝ) * d u) ∧
      ‖integrand (z u) (A u) (B u) (T u) (c u + (s:ℝ) * d u)‖ ≤ M) ⟨0, by simp⟩ ?_ ?_ ?_
    · rintro s t hst ⟨M, hM⟩; exact ⟨M, hM.mono fun u hu s hs => hu s (hst hs)⟩
    · rintro s t ⟨M, hM⟩ ⟨M', hM'⟩
      refine ⟨max M M', (hM.and hM').mono fun u hu x hx => ?_⟩
      rcases hx with hx | hx
      · exact ⟨(hu.1 x hx).1, (hu.1 x hx).2.trans (le_max_left _ _)⟩
      · exact ⟨(hu.2 x hx).1, (hu.2 x hx).2.trans (le_max_right _ _)⟩
    · intro s _
      have f1 : ContinuousAt (Prod.fst : P × ℝ → P) (u₀, s) := continuousAt_fst
      have f2 : ContinuousAt (fun p : P × ℝ => ((p.2 : ℝ) : ℂ)) (u₀, s) := by fun_prop
      have g : ∀ {f : P → ℂ}, ContinuousAt f u₀ → ContinuousAt (fun p : P × ℝ => f p.1) (u₀, s) := fun hf =>
        ContinuousAt.comp (f := (Prod.fst : P × ℝ → P)) hf f1
      have gy := (g hc).add (f2.mul (g hd))
      have h2 := eventually_off_poles (u := (u₀, s)) (T := fun p : P × ℝ => T p.1) (A := fun p => A p.1) (B := fun p => B p.1) h (hline s) (g hT) gy
        (fun i => g (hA' i)) fun i => g (hB i)
      have h3 := (continuousAt_integrand (u := (u₀, s)) (T := fun p : P × ℝ => T p.1) (A := fun p => A p.1) (B := fun p => B p.1) h (hline s) (g hz) (g hT) gy
        (fun i => g (hA' i)) fun i => g (hB i)).norm.eventually (gt_mem_nhds (lt_add_one _))
      obtain ⟨U, hU, StateParam, hV, hUV⟩ := mem_nhds_prod_iff.1 (h2.and h3)
      exact ⟨StateParam, mem_nhdsWithin_of_mem_nhds hV, _, eventually_of_mem hU fun u hu s hs => ⟨(hUV (mk_mem_prod hu hs)).1, (hUV (mk_mem_prod hu hs)).2.le⟩⟩
  obtain ⟨M, hM⟩ := hmid
  refine ⟨δ, hδ0, max (max M 0 * Real.exp (δ * S)) C', ?_⟩
  filter_upwards [hM, ht] with u hM ht s
  by_cases hs : s ∈ Icc (-S) S
  · refine ⟨(hM s hs).1, (hM s hs).2.trans ?_⟩
    calc M ≤ max M 0 * Real.exp (δ * S) * Real.exp (-(δ * |s|)) := by
          rw [mul_assoc, ← Real.exp_add]
          refine (le_max_left M 0).trans (le_mul_of_one_le_right (le_max_right _ _) (Real.one_le_exp ?_))
          have := mul_le_mul_of_nonneg_left (abs_le.2 hs) hδ0.le
          linarith
      _ ≤ _ := by gcongr; exact le_max_left _ _
  · have := ht s (by by_contra hc; exact hs (abs_le.1 (not_lt.1 hc)))
    exact ⟨this.1, this.2.trans (by gcongr; exact le_max_right _ _)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
