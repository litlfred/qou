import QOU.Transcendental.QCalculus.HadamardAssembly.ExpNegLeNormCanonicalProduct
import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg
import QOU.Transcendental.QCalculus.HadamardQuotient

/-!
# `HadamardAssembly`, step 2 of 7: `exists_separated_radius`

Split from `QOU.Transcendental.QCalculus.HadamardAssembly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_separated_radius
-/

open Filter Topology Set Function
namespace QOU.Mathlib.HadamardAssembly
open HadamardFactorization
open QOU.Mathlib.HadamardMinimumModulus (minModConst two_le_minModConst
  exp_neg_le_norm_weierstrassFactor_div growthD growthD_nonneg exponent_le_growthD
  add_rpow_le_two_rpow_mul)
section General
variable {ι : Type*} {a : ι → ℂ}

/-- **Separated radii exist in every window**, countable index type. -/
theorem exists_separated_radius [Countable ι] {σ : ℝ}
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
end General
end QOU.Mathlib.HadamardAssembly
