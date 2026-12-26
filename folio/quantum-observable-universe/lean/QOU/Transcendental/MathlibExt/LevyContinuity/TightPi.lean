/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Tight

/-!
# Tightness from the coordinates

A family of measures on `ℝ^ι`, `ι` finite, is tight when each family of coordinate laws is tight.

Archimedean step: T3 `isTightMeasureSet_pi`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Set

namespace MeasureTheory

variable {ι : Type*} [Fintype ι]

/-- A family of measures on `ℝ^ι` with tight coordinates is tight. -/
theorem isTightMeasureSet_pi {S : Set (Measure (ι → ℝ))}
    (h : ∀ i, IsTightMeasureSet ((Measure.map fun x : ι → ℝ => x i) '' S)) :
    IsTightMeasureSet S := by
  rw [IsTightMeasureSet_iff_exists_isCompact_measure_compl_le]
  intro ε hε
  have hε' : 0 < ε / (Fintype.card ι + 1) := ENNReal.div_pos hε.ne' (by finiteness)
  choose K hK hKμ using fun i =>
    IsTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp (h i) _ hε'
  refine ⟨univ.pi K, isCompact_univ_pi hK, fun μ hμ => ?_⟩
  have hsub : (univ.pi K)ᶜ ⊆ ⋃ i, (fun x : ι → ℝ => x i) ⁻¹' (K i)ᶜ := fun x hx => by
    by_contra hx'
    refine hx fun i _ => ?_
    by_contra hi
    exact hx' (mem_iUnion.mpr ⟨i, hi⟩)
  calc μ (univ.pi K)ᶜ ≤ ∑ i, μ ((fun x : ι → ℝ => x i) ⁻¹' (K i)ᶜ) :=
        (measure_mono hsub).trans (measure_iUnion_fintype_le _ _)
    _ ≤ ∑ _i : ι, ε / (Fintype.card ι + 1) := Finset.sum_le_sum fun i _ => by
        rw [← Measure.map_apply (measurable_pi_apply i) (hK i).measurableSet.compl]
        exact hKμ i _ ⟨μ, hμ, rfl⟩
    _ = Fintype.card ι * (ε / (Fintype.card ι + 1)) := by
        rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    _ ≤ (Fintype.card ι + 1) * (ε / (Fintype.card ι + 1)) := by gcongr; exact le_self_add
    _ ≤ ε := ENNReal.mul_div_le

end MeasureTheory
