/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimNhdsLeMap
import Mathlib.Analysis.Complex.OpenMapping
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift

/-!
# A map from a compact surface to a plane modulo a lattice is onto

**Why.** The image in the plane modulo the lattice is compact, so it is closed. A primitive of a
form that is not zero near a point is open there, so the image is open. The plane is connected.

Archimedean step: T3 `IsTorusMap.surjective`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] {Λ :
    AddSubgroup ℂ}
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u : X → ℂ}

/-- **A map from a compact surface to the plane modulo a lattice is onto.** -/
theorem IsTorusMap.surjective [CompactSpace X] [Nonempty X] (hΛ : IsDiscreteGroup Λ)
    (h : IsTorusMap Λ ω u) (hω : ∀ p, ∃ᶠ x in 𝓝 p, ω x ≠ 0) (z : ℂ) : ∃ x, u x - z ∈ Λ := by
  have hd : DiscreteTopology Λ := by
    obtain ⟨ε, hε, hΛ⟩ := hΛ
    refine discreteTopology_of_isOpen_singleton_zero ?_
    refine Metric.isOpen_singleton_iff.2 ⟨ε, hε, fun y hy => Subtype.ext (hΛ _ y.2 ?_)⟩
    simpa [Subtype.dist_eq, dist_eq_norm] using hy
  have hcl : IsClosed (Λ : Set ℂ) := AddSubgroup.isClosed_of_discrete
  have hrel : ∀ a b : ℂ, ((a : ℂ ⧸ Λ) = b) ↔ b - a ∈ Λ := fun a b => by
    rw [QuotientAddGroup.eq, neg_add_eq_sub]
  have hc : Continuous fun x => (u x : ℂ ⧸ Λ) := continuous_iff_continuousAt.2 fun p => by
    obtain ⟨W, hW, e⟩ := h p
    have h1 : ContinuousAt (fun x => (W x : ℂ ⧸ Λ)) p :=
      (QuotientAddGroup.continuous_mk (N := Λ)).continuousAt.comp hW.continuousAt
    refine h1.congr ?_
    filter_upwards [e] with x hx using (hrel _ _).2 hx
  set S : Set ℂ := {z | ∃ x, u x - z ∈ Λ} with hS
  have hS1 : IsClosed S := by
    have h1 : IsClosed (Set.range fun x => (u x : ℂ ⧸ Λ)) := (isCompact_range hc).isClosed
    have h2 := h1.preimage (QuotientAddGroup.continuous_mk (N := Λ))
    refine (show S = _ from ?_) ▸ h2
    ext z
    refine exists_congr fun x => ?_
    rw [← hrel, eq_comm]
  have hS2 : IsOpen S := by
    refine isOpen_iff_mem_nhds.2 fun z ⟨x, hx⟩ => ?_
    obtain ⟨W, hW, e⟩ := h x
    have h1 : W x - z ∈ Λ := by
      have := Λ.sub_mem hx e.self_of_nhds
      rwa [sub_sub_sub_cancel_left] at this
    have h2 := hW.nhds_le_map (hω x) (Filter.image_mem_map e)
    have h3 : Tendsto (fun w => w + (W x - z)) (𝓝 z) (𝓝 (W x)) := by
      have : ContinuousAt (fun w => w + (W x - z)) z := by fun_prop
      simpa [ContinuousAt] using this
    filter_upwards [h3 h2] with w hw
    obtain ⟨y, hy, hy'⟩ := hw
    refine ⟨y, ?_⟩
    have h4 := Λ.add_mem hy h1
    rwa [hy', sub_add_eq_sub_sub, sub_add_cancel] at h4
  have h1 : S = Set.univ := by
    refine IsClopen.eq_univ ⟨hS1, hS2⟩ ?_
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    exact ⟨u x, x, by rw [sub_self]; exact Λ.zero_mem⟩
  exact (h1.symm ▸ Set.mem_univ z : z ∈ S)

end MathlibExt.FormPrimitive
