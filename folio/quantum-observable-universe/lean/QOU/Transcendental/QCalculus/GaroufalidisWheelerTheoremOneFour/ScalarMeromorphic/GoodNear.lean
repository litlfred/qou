/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarMeromorphic.NotConeNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `good_near`

The state integral is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `good_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem good_near {x : LineParam ι} {τ : ℂ} (hs : τ ∈ slitPlane) (h : DiffRegular ((x, τ) : StateParam ι)) (a : ℂ) : ∀ᶠ ζ in 𝓝[≠] a, OffTruePoles (((ζ, x.2), τ) : StateParam ι) := by
  have t1 : Tendsto (fun ζ : ℂ => -ζ) (𝓝[≠] a) (𝓝[≠] (-a)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨(continuous_neg.tendsto a).mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with y hy h2
    exact hy (neg_injective h2)
  have t2 : Tendsto (fun ζ : ℂ => ζ + ∑ i, (x.2.1 i - x.2.2 i)) (𝓝[≠] a) (𝓝[≠] (a + ∑ i, (x.2.1 i - x.2.2 i))) := by
    refine tendsto_nhdsWithin_iff.2 ⟨((continuous_id.add continuous_const).tendsto a).mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with y hy h2
    exact hy (add_right_cancel h2)
  filter_upwards [t1.eventually (not_cone_near hs _), t2.eventually (not_cone_near hs _)] with ζ h1 h2
  exact ⟨h1, h2, h⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
