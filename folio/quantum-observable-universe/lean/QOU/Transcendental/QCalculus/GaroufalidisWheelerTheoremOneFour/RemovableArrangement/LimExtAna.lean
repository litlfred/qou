/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableArrangement.LimExtConvergesTo

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `limExt_ana`

Removal of the false poles of a function on a hyperplane arrangement.

Archimedean step: T3 `limExt_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

variable {S : E → ℂ} {l : K → E →L[ℂ] ℂ} {c : K → ℂ} {TruePole : K → Prop} {Ω : Set E}

/-- The extension by limits is analytic off the marked hyperplanes, and agrees with `S` where `S` was analytic. -/
theorem limExt_ana [Countable K] [DecidableEq K] (integrand : Arrangement Ω l c TruePole) (hS : ∀ p ∈ Ω, p ∉ planeUnion l c → MultiAnalytic S p)
    (hbase : ∀ k, ¬ TruePole k → ∀ x ∈ Ω, l k x = c k → (∀ k', l k' x = c k' → k' = k) →
      ∃ y, l k y = c k ∧ (∀ k', l k' y = c k' → k' = k) ∧ ExtendsAt S (planeUnion l c) y ∧ ∀ t : ℂ, x + t • (y - x) ∈ Ω)
    (hne : ∀ k, l k ≠ 0) :
    (∀ x ∈ Ω, (∀ k, l k x = c k → ¬ TruePole k) → MultiAnalytic (limExt S (planeUnion l c)) x) ∧ (∀ x ∈ Ω, x ∉ planeUnion l c → limExt S (planeUnion l c) x = S x) ∧
    ∀ x ∈ Ω, ∀ G : E → ℂ, ContinuousAt G x → (∀ᶠ p in 𝓝 x, p ∉ planeUnion l c → S p = G p) → limExt S (planeUnion l c) x = G x := by
  have hcl : ∀ x ∈ Ω, (𝓝[(planeUnion l c)ᶜ] x).NeBot := fun x hx => by
    obtain ⟨v, hv⟩ := exists_dir (integrand.fin x hx).toFinset fun k _ => hne k
    have hline : Tendsto (fun t : ℂ => x + t • v) (𝓝[≠] 0) (𝓝[(planeUnion l c)ᶜ] x) := by
      have h0 : ContinuousAt (fun t : ℂ => x + t • v) 0 := by fun_prop
      have h1 := h0.tendsto
      simp only [zero_smul, add_zero] at h1
      refine tendsto_nhdsWithin_iff.2 ⟨h1.mono_left nhdsWithin_le_nhds, ?_⟩
      filter_upwards [(h1.eventually (integrand.loc x hx)).filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht ht0
      rintro ⟨k, hk⟩
      have h2 := ht k hk
      rw [map_add, map_smul, h2, add_eq_left, smul_eq_mul] at hk
      exact (mul_ne_zero ht0 (hv k (by simpa using h2))) hk
    exact hline.neBot
  have key : ∀ x ∈ Ω, ∀ G : E → ℂ, ContinuousAt G x → (∀ᶠ p in 𝓝 x, p ∉ planeUnion l c → S p = G p) → limExt S (planeUnion l c) x = G x := fun x hx G hG he => by
    haveI := hcl x hx
    refine Tendsto.limUnder_eq ((hG.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
    filter_upwards [eventually_nhdsWithin_iff.2 he] with p hp using hp.symm
  refine ⟨fun x hx hxT => ?_, fun x hx hxB => key x hx S (hS x hx hxB).continuousAt (Eventually.of_forall fun _ _ => rfl), key⟩
  obtain ⟨G, hG, he⟩ := ext_all integrand hS hbase hx hxT
  refine hG.congr ?_
  filter_upwards [hG.eventually, he.eventually_nhds, integrand.open'.mem_nhds hx] with y h1 h2 h3 using key y h3 G h1.continuousAt h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
