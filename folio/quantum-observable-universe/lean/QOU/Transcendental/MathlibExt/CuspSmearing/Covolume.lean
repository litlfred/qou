/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Measure.Prod

/-!
# Haar measure of the elements that move a point into a set of finite measure

Let `G` act transitively on `Y` with an invariant measure `ν`, and let `μ` be a bi-invariant measure on
`G`. If `F ⊆ Y` has finite measure, so has the set of all `g` that move a given point into `F`, as soon
as this holds for the inverses and one set `B` of positive measure.

**Why.** By Tonelli's theorem `∫_B μ {g | g y ∈ F} dν = ∫_F μ {g | g⁻¹ z ∈ B} dν`, and by invariance of `μ`
the two integrands do not depend on the point.

Archimedean step: T3 measure_smul_mem_ne_top
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open MeasureTheory Set

/-- **The elements that move a point into a set of finite measure have finite measure.** -/
theorem measure_smul_mem_ne_top {G Y : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]
    [MeasurableInv G] (μ : MeasureTheory.Measure G) [SFinite μ] [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant]
    [MulAction G Y] [MeasurableSpace Y] (ν : Measure Y) [SFinite ν]
    (hm : Measurable fun x : G × Y => x.1 • x.2)
    (hν : ∀ (g : G) E, MeasurableSet E → ν ((g • ·) ⁻¹' E) = ν E) {y₀ : Y}
    (ht : ∀ y : Y, ∃ g : G, g • y₀ = y) {B : Set Y} (hB : MeasurableSet B) (hB0 : ν B ≠ 0)
    (hfB : μ {g : G | g⁻¹ • y₀ ∈ B} ≠ ⊤) {F : Set Y} (hF : MeasurableSet F) (hfF : ν F ≠ ⊤) :
    μ {g : G | g • y₀ ∈ F} ≠ ⊤ := by
  have h1 : ∀ y, μ {g : G | g • y ∈ F} = μ {g : G | g • y₀ ∈ F} := fun y => by
    obtain ⟨h, rfl⟩ := ht y
    rw [← measure_preimage_mul_right μ h {g : G | g • y₀ ∈ F}]
    simp only [preimage_setOf_eq, mul_smul]
  have h2 : ∀ z, μ {g : G | g⁻¹ • z ∈ B} = μ {g : G | g⁻¹ • y₀ ∈ B} := fun z => by
    obtain ⟨h, rfl⟩ := ht z
    rw [← measure_preimage_mul μ h⁻¹ {g : G | g⁻¹ • y₀ ∈ B}]
    simp only [preimage_setOf_eq, mul_inv_rev, inv_inv, mul_smul]
  have hi : Measurable fun x : G × Y => x.1⁻¹ • x.2 :=
    hm.comp ((measurable_inv.comp measurable_fst).prodMk measurable_snd)
  let P : Set (G × Y) := {x | x.2 ∈ B ∧ x.1 • x.2 ∈ F}
  let P' : Set (G × Y) := {x | x.1⁻¹ • x.2 ∈ B ∧ x.2 ∈ F}
  have hP : MeasurableSet P := (measurable_snd hB).inter (hm hF)
  have hP' : MeasurableSet P' := (hi hB).inter (measurable_snd hF)
  have e : (μ.prod ν) P = (μ.prod ν) P' := by
    rw [Measure.prod_apply hP, Measure.prod_apply hP']
    refine lintegral_congr fun g => ?_
    rw [← hν g _ (measurable_prodMk_left hP')]
    congr 1
    ext y
    simp [P, P']
  have eP : (μ.prod ν) P = μ {g : G | g • y₀ ∈ F} * ν B := by
    rw [Measure.prod_apply_symm hP]
    have : ∀ y, μ ((fun g => (g, y)) ⁻¹' P) = B.indicator (fun _ => μ {g : G | g • y₀ ∈ F}) y :=
      fun y => by
        by_cases hy : y ∈ B
        · rw [indicator_of_mem hy, ← h1 y]; simp [P, hy]
        · rw [indicator_of_notMem hy]; simp [P, hy]
    simp only [this]
    rw [lintegral_indicator hB, setLIntegral_const]
  have eP' : (μ.prod ν) P' = μ {g : G | g⁻¹ • y₀ ∈ B} * ν F := by
    rw [Measure.prod_apply_symm hP']
    have : ∀ y, μ ((fun g => (g, y)) ⁻¹' P') = F.indicator (fun _ => μ {g : G | g⁻¹ • y₀ ∈ B}) y :=
      fun y => by
        by_cases hy : y ∈ F
        · rw [indicator_of_mem hy, ← h2 y]; simp [P', hy]
        · rw [indicator_of_notMem hy]; simp [P', hy]
    simp only [this]
    rw [lintegral_indicator hF, setLIntegral_const]
  intro htop
  have := e.symm.trans eP
  rw [eP', htop, ENNReal.top_mul hB0] at this
  exact ENNReal.mul_ne_top hfB hfF this

end MathlibExt.CuspChains
