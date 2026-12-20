/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne

set_option autoImplicit false

/-!
# The push of a polyhedral body is PL (issue #8902, stage 2, part 9)

Connects Minkowski `gauge (polySet φ r)` on a finite-dimensional real normed space to the pure
ordered-field `polyGauge φ r` from `BraidKnotOctonion/PLMaps.lean`, proving `isPL_push_polySet`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

lemma IsPL.clm (φ : E →L[ℝ] F) : IsPL ℝ φ :=
  IsPL.linear ℝ φ.toLinearMap

section GaugePolySet

variable [FiniteDimensional ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

lemma polySet_mem_nhds (hr : ∀ i, 0 < r i) : polySet φ r ∈ nhds (0 : E) := by
  refine Filter.mem_of_superset ((isOpen_iInter_of_finite (s := fun i => {y : E | φ i y < r i})
    fun i => isOpen_lt (φ i).continuous_of_finiteDimensional continuous_const).mem_nhds ?_) ?_
  · simp only [mem_iInter, mem_setOf_eq, map_zero]
    exact hr
  · intro y hy
    simp only [mem_iInter, mem_setOf_eq] at hy
    exact fun i => (hy i).le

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

/-- **The push of a polyhedral body is PL.** -/
theorem isPL_push_polySet (hr : ∀ i, 0 < r i) (w : E) : IsPL ℝ (push (polySet φ r) w) := by
  have hg : gauge (polySet φ r) = polyGauge φ r := funext (gauge_polySet hr)
  have h : IsPL ℝ (fun x => x + Max.max 0 (1 - polyGauge φ r x) • w) :=
    (IsPL.id ℝ).add (((IsPL.const ℝ 0).max ((IsPL.const ℝ 1).sub isPL_polyGauge)).smul_const w)
  convert h using 1
  funext x
  simp only [push, pushCoef, hg]

end GaugePolySet

end QOU.MathlibExt.PL
