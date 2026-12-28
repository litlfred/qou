import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExpNegLeNormCanonicalProduct

/-!
# `HadamardMinimumModulus`, step 8 of 15: `exists_separated_radius`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_separated_radius
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-! ## (C) Existence of separated circles -/

/-- **Separated radii exist in every window.** If `∑ ‖aₙ‖^{-σ} = S < ∞`, every interval
`[R, R + 2S + 1]` contains a radius `r` with `|r - ‖aₙ‖| > ‖aₙ‖^{-σ}` for every `n`: the
excluded radii form a union of intervals of total length `≤ 2S`. -/
theorem exists_separated_radius {ι : Type*} [Countable ι] {a : ι → ℂ} {σ : ℝ}
    (hs : Summable (fun i => ‖a i‖ ^ (-σ))) (R : ℝ) :
    ∃ r ∈ Set.Icc R (R + 2 * (∑' i, ‖a i‖ ^ (-σ)) + 1),
      ∀ i, ‖a i‖ ^ (-σ) < |r - ‖a i‖| := by
  set δ : ι → ℝ := fun i => ‖a i‖ ^ (-σ) with hδ
  set S := ∑' i, δ i with hS
  have hδ0 : ∀ i, 0 ≤ δ i := fun i => Real.rpow_nonneg (norm_nonneg _) _
  have hS0 : 0 ≤ S := tsum_nonneg hδ0
  by_contra hcon
  push_neg at hcon
  have hsub : Set.Icc R (R + 2 * S + 1) ⊆ ⋃ i, Set.Icc (‖a i‖ - δ i) (‖a i‖ + δ i) := by
    intro r hr
    obtain ⟨i, hi⟩ := hcon r hr
    refine Set.mem_iUnion.mpr ⟨i, ?_⟩
    have := abs_le.mp hi
    constructor <;> linarith [this.1, this.2]
  have hvol := MeasureTheory.measure_mono (μ := MeasureTheory.volume) hsub
  have hU : MeasureTheory.volume (⋃ i, Set.Icc (‖a i‖ - δ i) (‖a i‖ + δ i))
      ≤ ENNReal.ofReal (2 * S) := by
    refine (MeasureTheory.measure_iUnion_le _).trans ?_
    simp only [Real.volume_Icc]
    have h2 : ∀ i, ‖a i‖ + δ i - (‖a i‖ - δ i) = 2 * δ i := fun i => by ring
    simp only [h2]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun i => by linarith [hδ0 i]) (hs.mul_left 2),
      tsum_mul_left]
  rw [Real.volume_Icc] at hvol
  have hlt : ENNReal.ofReal (2 * S) < ENNReal.ofReal (R + 2 * S + 1 - R) :=
    (ENNReal.ofReal_lt_ofReal_iff (by linarith)).mpr (by linarith)
  exact absurd (hvol.trans hU) (not_le.mpr hlt)

end QOU.Mathlib.HadamardMinimumModulus
