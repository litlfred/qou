/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Sections of a fixed size over a compact set

Let `p : E → X` be a local homeomorphism, and `N c x` a family of neighbourhoods that shrink
as `c → 0`. Concretely: inside any neighbourhood `V` of `x`, the sets `N c y` fit for some
`c > 0` and for all `y` near `x`. Smaller `c` gives smaller sets.

Then over a compact set `K ⊆ E` one size works everywhere. There is a `c > 0` such that every
`e ∈ K` has a continuous section through it over all of `N c (p e)`. This is the Lebesgue
number argument. It gives the fixed-size sections of the covering theorem
`QOU.Archimedean.IdealPoincareGlobalStep.bijective_of_uniform_sections` on the compact
(thick) part of a developed space.

Archimedean step: T3 uniform_sections_of_isCompact

-- Ref: [ratcliffe] §8.5, §11.2; [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology

/-- **Lebesgue number for local sections.** Over a compact `K`, a local homeomorphism has
continuous sections through every point of `K`, all over neighbourhoods `N c (p e)` of one
size `c > 0`. -/
theorem uniform_sections_of_isCompact {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
    {p : E → X} (hp : IsLocalHomeomorph p) (N : ℝ → X → Set X)
    (hmono : ∀ c c' x, 0 < c → c ≤ c' → N c x ⊆ N c' x)
    (hshrink : ∀ x, ∀ V ∈ 𝓝 x, ∃ c, 0 < c ∧ ∀ᶠ y in 𝓝 x, N c y ⊆ V)
    {K : Set E} (hK : IsCompact K) :
    ∃ c, 0 < c ∧ ∀ e ∈ K, ∃ s : X → E, ContinuousOn s (N c (p e)) ∧ s (p e) = e ∧
      ∀ y ∈ N c (p e), p (s y) = y := by
  -- For each point, a chart and a size that fits inside the chart's target near it.
  have hloc : ∀ e : E, ∃ φ : OpenPartialHomeomorph E X, p = φ ∧ ∃ c, 0 < c ∧
      ∃ Q : Set E, IsOpen Q ∧ e ∈ Q ∧ Q ⊆ φ.source ∧ ∀ e' ∈ Q, N c (p e') ⊆ φ.target := by
    intro e
    obtain ⟨φ, heφ, hφ⟩ := hp e
    have hT : φ.target ∈ 𝓝 (p e) := by
      rw [hφ]; exact φ.open_target.mem_nhds (φ.map_source heφ)
    obtain ⟨c, hc, hev⟩ := hshrink (p e) _ hT
    obtain ⟨O, hOsub, hO, hpeO⟩ := mem_nhds_iff.mp hev
    refine ⟨φ, hφ, c, hc, φ.source ∩ p ⁻¹' O, ?_, ⟨heφ, hpeO⟩, Set.inter_subset_left,
      fun e' he' => hOsub he'.2⟩
    exact hp.continuous.continuousOn.isOpen_inter_preimage φ.open_source hO
  choose φ hφ c hc Q hQo heQ hQφ hQN using hloc
  obtain ⟨t, hcover⟩ := hK.elim_nhds_subcover' (fun e _ => Q e)
    (fun e _ => (hQo e).mem_nhds (heQ e))
  rcases t.eq_empty_or_nonempty with ht | ht
  · refine ⟨1, one_pos, fun e he => ?_⟩
    obtain ⟨e₁, he₁t, -⟩ := Set.mem_iUnion₂.mp (hcover he)
    rw [ht] at he₁t
    exact absurd he₁t (Finset.notMem_empty _)
  · let c₀ := t.inf' ht (fun e => c e.1)
    have hc₀ : 0 < c₀ := (Finset.lt_inf'_iff ht).2 fun e _ => hc e.1
    refine ⟨c₀, hc₀, fun e he => ?_⟩
    obtain ⟨e₁, he₁t, hee₁⟩ := Set.mem_iUnion₂.mp (hcover he)
    have hsub : N c₀ (p e) ⊆ (φ e₁.1).target :=
      (hmono _ _ _ hc₀ (Finset.inf'_le _ he₁t)).trans (hQN e₁.1 e hee₁)
    have hsrc : e ∈ (φ e₁.1).source := hQφ e₁.1 hee₁
    have hpφ : p = φ e₁.1 := hφ e₁.1
    refine ⟨(φ e₁.1).symm, ((φ e₁.1).continuousOn_symm).mono hsub, ?_, fun y hy => ?_⟩
    · rw [hpφ]; exact (φ e₁.1).left_inv hsrc
    · rw [hpφ]; exact (φ e₁.1).right_inv (hsub hy)
end QOU.Archimedean.IdealPoincareGlobalStep
