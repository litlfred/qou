/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.PoleSetTendsto

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_eq_series`

The state integral equals the series of its residues.

Archimedean step: T3 `stateLine_eq_series`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- **Residue series of the state integral** for `τ` in the upper half plane. -/
theorem stateLine_eq_series [DecidableEq ι] {z τ c : ℂ} {A B : ι → ℂ} (h : GenericLine A B τ c) (hR : ∀ i, latLevel τ (c + B i) < 2) (hB : GenericLower B τ)
    (h0 : 0 < ((τ - 1) * z / τ).im) (h1 : ((τ - 1) * (z + ∑ i, (A i - B i)) / τ).im < 0)
    (h2 : 0 < z.im) (h3 : 0 < ((z + ∑ i, (A i - B i)) / τ).im) :
    stateLine c (τ - 1) z A B τ = -(2 * Real.pi * I * ∑ j, poleResidue z A B τ j * ((∑' k : ℕ, ∏ l ∈ Finset.range k, stepTau z A B τ j l) * ∑' m : ℕ, ∏ l ∈ Finset.range m, stepOne z A B τ j l)) := by
  have hp := h.im_pos
  have hi := hp.ne'
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at hi
  have hadm : Admissible z A B τ (c, τ - 1) := by
    refine adm_upper hp (by simpa using hp) ?_ (fun s i => ⟨?_, fun hc => ?_⟩) h0 h1
    · simp only; rw [sub_div, div_self hτ0, sub_im, one_im, zero_sub, ← neg_im, ← neg_div]; exact dual_im hp
    · refine not_cone_neg hi ?_
      simp only; rw [show c + s * (τ - 1) + A i = c + A i + s * (τ - 1) by ring, latLevel_line hi]; exact h.left i
    · obtain ⟨k, hk⟩ := latLevel_cone_int hi hc
      simp only at hk
      rw [show -(1 + τ - (c + s * (τ - 1) + B i)) = (c + B i + s * (τ - 1)) - 1 - τ by ring, latLevel_sub, latLevel_sub, latLevel_one,
        latLevel_tau hi, latLevel_line hi] at hk
      exact h.off i (k + 2) (by rw [Int.cast_add, Int.cast_ofNat]; linarith)
  have hv := stateLine_vanish h hadm h2 h3
  have hj : ∀ j, HasSum (fun p : ℕ × ℕ => residueAt z A B τ (j, p)) (poleResidue z A B τ j * ((∑' k : ℕ, ∏ l ∈ Finset.range k, stepTau z A B τ j l) * ∑' m : ℕ, ∏ l ∈ Finset.range m, stepOne z A B τ j l)) := fun j => by
    have s1 := summable_prod (stepTau_tendsto (z := z) (A := A) (B := B) hp j) (norm_e_lt h2)
    have s2 := summable_prod (stepOne_tendsto (z := z) (A := A) hp hB j) (norm_e_lt h3)
    have s3 := summable_mul_of_summable_norm s1 s2
    have := (s1.of_norm.hasSum.mul s2.of_norm.hasSum s3).mul_left (poleResidue z A B τ j)
    refine (congrArg (fun f => HasSum f _) (funext fun p => ?_)).mp this
    simp only [residueAt]; ring
  have hlim : Tendsto (fun M : ℕ => stateLine c (τ - 1) z A B τ + 2 * Real.pi * I * ∑ t ∈ poleSet (fun i => ⌊latLevel τ (c + B i)⌋) M, residueAt z A B τ t) atTop
      (𝓝 (stateLine c (τ - 1) z A B τ + 2 * Real.pi * I * ∑ j, poleResidue z A B τ j * ((∑' k : ℕ, ∏ l ∈ Finset.range k, stepTau z A B τ j l) * ∑' m : ℕ, ∏ l ∈ Finset.range m, stepOne z A B τ j l))) := by
    refine tendsto_const_nhds.add (Tendsto.const_mul _ ?_)
    simp only [sum_poleSet]
    exact tendsto_finset_sum _ fun j _ => by
      have h4 : Tendsto (fun s : Finset (ℕ × ℕ) => ∑ p ∈ s, residueAt z A B τ (j, p)) atTop (𝓝 (poleResidue z A B τ j * ((∑' k : ℕ, ∏ l ∈ Finset.range k, stepTau z A B τ j l) * ∑' m : ℕ, ∏ l ∈ Finset.range m, stepOne z A B τ j l))) := by
        simpa only [HasSum, SummationFilter.unconditional_filter] using hj j
      exact h4.comp (poleSet_tendsto _)
  have := tendsto_nhds_unique (hlim.congr' ?_) hv
  · exact eq_neg_of_add_eq_zero_left this
  · filter_upwards [eventually_gt_atTop 0] with M hM
    rw [← stateLine_strip h hR hB h0 h1 hM]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
