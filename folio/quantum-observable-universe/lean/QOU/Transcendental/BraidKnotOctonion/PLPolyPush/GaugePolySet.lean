import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.PolySetMemNhds
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne

/-!
# `PLPolyPush`, step 3 of 4: `gauge_polySet`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPolyPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_polySet
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

section GaugePolySet

variable [FiniteDimensional ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}


/-- **The Minkowski gauge of a polyhedral body** agrees with `polyGauge φ r`. -/
theorem gauge_polySet (hr : ∀ i, 0 < r i) (y : E) : gauge (polySet φ r) y = polyGauge φ r y := by
  apply le_antisymm
  · refine le_of_forall_pos_le_add fun ε hε => ?_
    have hF : 0 ≤ polyGauge φ r y := (Finset.le_fold_max _).mpr (Or.inl le_rfl)
    set t := polyGauge φ r y + ε
    have ht : 0 < t := by positivity
    refine gauge_le_of_mem ht.le ⟨t⁻¹ • y, fun i => ?_, by simp [ht.ne']⟩
    have hi : φ i y / r i ≤ polyGauge φ r y :=
      (Finset.le_fold_max _).mpr (Or.inr ⟨i, Finset.mem_univ _, le_rfl⟩)
    rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ ht]
    rw [div_le_iff₀ (hr i)] at hi
    nlinarith [hr i]
  · refine (Finset.fold_max_le _).mpr ⟨gauge_nonneg _, fun i _ => ?_⟩
    by_contra hlt
    push_neg at hlt
    obtain ⟨b, hb, hba, z, hz, rfl⟩ :=
      exists_lt_of_gauge_lt (absorbent_nhds_zero (polySet_mem_nhds hr)) hlt
    have := hz i
    rw [map_smul, smul_eq_mul, lt_div_iff₀ (hr i)] at hba
    nlinarith [hr i]


end GaugePolySet
end QOU.MathlibExt.PL
