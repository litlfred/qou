/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.NormProdLe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `decay_tail`

Exponential decay of the integrand along a line.

Archimedean step: T3 `decay_tail`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

/-- Decay of the integrand at both ends of a line, uniformly near a parameter value. -/
theorem decay_tail {z T c d : P → ℂ} {A B : P → ι → ℂ} {u₀ : P} (h : T u₀ ∈ slitPlane)
    (hz : ContinuousAt z u₀) (hT : ContinuousAt T u₀) (hc : ContinuousAt c u₀) (hd : ContinuousAt d u₀)
    (hA' : ∀ i, ContinuousAt (fun u => A u i) u₀) (hB : ∀ i, ContinuousAt (fun u => B u i) u₀)
    (htop : ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S ≤ s → ∀ i, TopOK (T u) (c u + s * d u + A u i) ∧ TopOK (T u) (c u + s * d u + B u i))
    (hbot : ∃ S : ℝ, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, s ≤ -S → ∀ i, TopOK (T u) (1 + T u - (c u + s * d u + A u i)) ∧
      TopOK (T u) (1 + T u - (c u + s * d u + B u i)))
    (h0 : 0 < (d u₀ * z u₀ / T u₀).im) (h1 : (d u₀ * (z u₀ + ∑ i, (A u₀ i - B u₀ i)) / T u₀).im < 0) :
    ∃ δ > 0, ∃ C, ∃ S, 0 ≤ S ∧ ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, S < |s| → OffPoles (A u) (B u) (T u) (c u + s * d u) ∧
      ‖integrand (z u) (A u) (B u) (T u) (c u + s * d u)‖ ≤ C * Real.exp (-(δ * |s|)) := by
  obtain ⟨S₁, ht⟩ := htop
  obtain ⟨S₂, hb⟩ := hbot
  have hτ0 := slitPlane_ne_zero h
  set N : ℝ := 4 ^ Fintype.card ι with hN
  have hN0 : 0 ≤ N := by positivity
  have hsum : ContinuousAt (fun u => ∑ i, (A u i - B u i)) u₀ := tendsto_finset_sum _ fun i _ => (hA' i).sub (hB i)
  have c0 : ContinuousAt (fun u => (d u * z u / T u).im) u₀ := continuous_im.continuousAt.comp ((hd.mul hz).div hT hτ0)
  have c1 : ContinuousAt (fun u => (d u * (z u + ∑ i, (A u i - B u i)) / T u).im) u₀ :=
    continuous_im.continuousAt.comp ((hd.mul (hz.add hsum)).div hT hτ0)
  have c2 : ContinuousAt (fun u => ‖e (c u * z u / T u)‖) u₀ :=
    (continuous_e.continuousAt.comp ((hc.mul hz).div hT hτ0)).norm
  have c3 : ContinuousAt (fun u => ‖e (∑ i, (A u i - B u i) * (A u i + B u i - 1 - T u) / (2 * T u))‖ *
      ‖e (c u * (z u + ∑ i, (A u i - B u i)) / T u)‖) u₀ := by
    refine ContinuousAt.mul (continuous_e.continuousAt.comp ?_).norm (continuous_e.continuousAt.comp ((hc.mul (hz.add hsum)).div hT hτ0)).norm
    exact tendsto_finset_sum _ fun i _ => (((hA' i).sub (hB i)).mul ((((hA' i).add (hB i)).sub continuousAt_const).sub hT)).div
      (continuousAt_const.mul hT) (by simpa using hτ0)
  set k₀ := (d u₀ * z u₀ / T u₀).im / 2 with hk₀
  set k₁ := -(d u₀ * (z u₀ + ∑ i, (A u₀ i - B u₀ i)) / T u₀).im / 2 with hk₁
  have hk₀' : 0 < k₀ := by rw [hk₀]; linarith
  have hk₁' : 0 < k₁ := by rw [hk₁]; linarith
  set δ := 2 * Real.pi * min k₀ k₁ with hδ
  have hδ0 : 0 < δ := by have := Real.pi_pos; have := lt_min hk₀' hk₁'; positivity
  set C₁ := ‖e (c u₀ * z u₀ / T u₀)‖ + 1
  set C₂ := ‖e (∑ i, (A u₀ i - B u₀ i) * (A u₀ i + B u₀ i - 1 - T u₀) / (2 * T u₀))‖ *
      ‖e (c u₀ * (z u₀ + ∑ i, (A u₀ i - B u₀ i)) / T u₀)‖ + 1
  have hC₁ : 0 ≤ C₁ := by positivity
  have hC₂ : 0 ≤ C₂ := by positivity
  set S := max (max S₁ S₂) 0
  refine ⟨δ, hδ0, N * max C₁ C₂, S, le_max_right _ _, ?_⟩
  filter_upwards [ht, hb, c0.eventually (lt_mem_nhds (show k₀ < _ by rw [hk₀]; linarith)),
    c1.eventually (gt_mem_nhds (show _ < -k₁ by rw [hk₁]; linarith)), c2.eventually (gt_mem_nhds (lt_add_one _)),
    c3.eventually (gt_mem_nhds (lt_add_one _)), hT.eventually (isOpen_slitPlane.mem_nhds h)] with u ht hb e0 e1 e2 e3 hu s hs
  have hpi := Real.pi_pos
  · replace hs : s < -S ∨ S < s := by
      rcases lt_abs.1 hs with h | h
      · exact Or.inr h
      · exact Or.inl (by linarith)
    rcases hs with hs | hs
    · have hs2 : s ≤ -S₂ := by have := (le_max_right S₁ S₂).trans (le_max_left _ (0:ℝ)); linarith
      have hsn : s < 0 := by have := le_max_right (max S₁ S₂) (0:ℝ); linarith
      have h2 := hb s hs2
      refine ⟨fun i => ⟨?_, (h2 i).2.1⟩, ?_⟩
      · have := (h2 i).1.2.1
        rwa [show 1 + T u - (1 + T u - (c u + s * d u + A u i)) = c u + s * d u + A u i by ring] at this
      · rw [integrand_reflect hu, norm_mul, norm_mul]
        have h3 := norm_prod_le (f := fun i => faddeevPhi (1 + T u - (c u + s * d u + B u i)) (T u)) (g := fun i => faddeevRecip (1 + T u - (c u + s * d u + A u i)) (T u))
          fun i => ⟨(h2 i).2.2.2.1, (h2 i).1.2.2.2⟩
        have h4 : ‖e ((c u + s * d u) * (z u + ∑ i, (A u i - B u i)) / T u)‖ ≤
            ‖e (c u * (z u + ∑ i, (A u i - B u i)) / T u)‖ * Real.exp (-(δ * |s|)) := by
          rw [show (c u + s * d u) * (z u + ∑ i, (A u i - B u i)) / T u = c u * (z u + ∑ i, (A u i - B u i)) / T u +
            (s:ℝ) * (d u * (z u + ∑ i, (A u i - B u i)) / T u) by ring, e_add, norm_mul]
          refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
          rw [norm_e, im_ofReal_mul, Real.exp_le_exp, abs_of_neg hsn, hδ]
          have h5 : min k₀ k₁ ≤ -(d u * (z u + ∑ i, (A u i - B u i)) / T u).im := (min_le_right _ _).trans (by linarith)
          have := mul_le_mul_of_nonneg_left h5 (show 0 ≤ 2 * Real.pi * (-s) by nlinarith)
          linarith
        calc _ ≤ ‖e (∑ i, (A u i - B u i) * (A u i + B u i - 1 - T u) / (2 * T u))‖ * N *
              (‖e (c u * (z u + ∑ i, (A u i - B u i)) / T u)‖ * Real.exp (-(δ * |s|))) := by gcongr
          _ = N * (‖e (∑ i, (A u i - B u i) * (A u i + B u i - 1 - T u) / (2 * T u))‖ *
              ‖e (c u * (z u + ∑ i, (A u i - B u i)) / T u)‖) * Real.exp (-(δ * |s|)) := by ring
          _ ≤ N * C₂ * Real.exp (-(δ * |s|)) := by gcongr
          _ ≤ _ := by gcongr; exact le_max_right _ _
    · have hs2 : S₁ ≤ s := by have := (le_max_left S₁ S₂).trans (le_max_left _ (0:ℝ)); linarith
      have hsn : 0 < s := by have := le_max_right (max S₁ S₂) (0:ℝ); linarith
      have h2 := ht s hs2
      refine ⟨fun i => ⟨(h2 i).1.1, (h2 i).2.2.1⟩, ?_⟩
      unfold integrand
      rw [norm_mul]
      have h3 := norm_prod_le (f := fun i => faddeevPhi (c u + s * d u + A u i) (T u)) (g := fun i => faddeevRecip (c u + s * d u + B u i) (T u))
        fun i => ⟨(h2 i).1.2.2.1, (h2 i).2.2.2.2⟩
      have h4 : ‖e ((c u + s * d u) * z u / T u)‖ ≤ ‖e (c u * z u / T u)‖ * Real.exp (-(δ * |s|)) := by
        rw [show (c u + s * d u) * z u / T u = c u * z u / T u + (s:ℝ) * (d u * z u / T u) by ring, e_add, norm_mul]
        refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
        rw [norm_e, im_ofReal_mul, Real.exp_le_exp, abs_of_pos hsn, hδ]
        have h5 : min k₀ k₁ ≤ (d u * z u / T u).im := (min_le_left _ _).trans e0.le
        have := mul_le_mul_of_nonneg_left h5 (show 0 ≤ 2 * Real.pi * s by positivity)
        linarith
      calc _ ≤ N * (‖e (c u * z u / T u)‖ * Real.exp (-(δ * |s|))) := by gcongr
        _ ≤ N * (C₁ * Real.exp (-(δ * |s|))) := by gcongr
        _ = N * C₁ * Real.exp (-(δ * |s|)) := by ring
        _ ≤ _ := by gcongr; exact le_max_left _ _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
