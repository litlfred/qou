import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift

/-!
# The lattice of the integrals of a form

Let `u` be a primitive of `ω` modulo a lattice `Λ` on a compact surface, and `u'` one modulo a group
`Λ'`. Suppose that `u` takes every value, and that `u'` has the same value modulo `Λ'` at two points
where `u` has the same value modulo `Λ`, except at the points of a set `S` with countably many
values. Then `Λ ≤ Λ'`.

For `z ∈ ℂ` take a point `x` with `u(x) = z` modulo `Λ`, and put `d(z) = u'(x) - z` modulo `Λ'`.
This does not depend on `x`, and it is locally constant, since `u` and `u'` have the same
derivative. So `d` is constant. A number `l ∈ Λ` has the same points `x` as `0`, so
`d(l) = d(0) - l`, and `l ∈ Λ'`.

Archimedean step: T3 `IsTorusMap.le_of_factor`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] [CompactSpace X]
  {Λ Λ' : AddSubgroup ℂ} {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u u' : X → ℂ}

theorem IsTorusMap.le_of_factor (hΛ : IsDiscreteGroup Λ) (h : IsTorusMap Λ ω u) (h' :
    IsTorusMap Λ' ω u')
    {S : Set X} (hD : {z : ℂ | ∃ s ∈ S, u s - z ∈ Λ}.Countable) (hs : ∀ z : ℂ, ∃ x, u x - z ∈ Λ)
    (hf : ∀ x ∉ S, ∀ y ∉ S, u x - u y ∈ Λ → u' x - u' y ∈ Λ') : Λ ≤ Λ' := by
  obtain ⟨ε, hε, hΛ⟩ := hΛ
  choose p hp using hs
  set D : Set ℂ := {z : ℂ | ∃ s ∈ S, u s - z ∈ Λ} with hDdef
  have hpS : ∀ z ∉ D, p z ∉ S := fun z hz h1 => hz ⟨p z, h1, hp z⟩
  -- the difference is locally constant
  have key : ∀ z₀ ∉ D, ∀ᶠ z in 𝓝 z₀, (u' (p z) - z) - (u' (p z₀) - z₀) ∈ Λ' ∨ z ∈ D := by
    intro z₀ hz₀
    by_contra hne
    rw [not_eventually] at hne
    set l := 𝓝 z₀ ⊓ 𝓟 {z | ¬ ((u' (p z) - z) - (u' (p z₀) - z₀) ∈ Λ' ∨ z ∈ D)} with hl
    haveI : l.NeBot := frequently_mem_iff_neBot.1 hne
    obtain ⟨x, -, hx⟩ := isCompact_univ.exists_clusterPt (f := map p l) (by simp)
    obtain ⟨W, hW, e⟩ := h x
    obtain ⟨W', hW', e'⟩ := h' x
    -- points near `x` in the image of points near `z₀`
    have hfr : ∀ s ∈ 𝓝 x, ∀ t ∈ 𝓝 z₀, ∃ z ∈ t, p z ∈ s ∧ ¬ (u' (p z) - z) - (u' (p z₀) - z₀) ∈
        Λ' := by
      intro s hs t ht
      have h1 : ∃ᶠ z in l, p z ∈ s := by
        have := (mapClusterPt_iff_frequently.1 hx) s hs
        exact this
      have h2 : ∀ᶠ z in l, z ∈ t ∧ ¬ ((u' (p z) - z) - (u' (p z₀) - z₀) ∈ Λ' ∨ z ∈ D) :=
        (Filter.Eventually.filter_mono inf_le_left ht).and
          (Filter.Eventually.filter_mono inf_le_right (mem_principal_self _))
      obtain ⟨z, h3, h4, h5⟩ := (h1.and_eventually h2).exists
      exact ⟨z, h4, h3, fun h6 => h5 (Or.inl h6)⟩
    -- the number `W(p z) - z` lies in the lattice and is near `W(x) - z₀`
    have hmem : ∀ z, u (p z) - W (p z) ∈ Λ → W (p z) - z ∈ Λ := fun z hz => by
      have := Λ.sub_mem (hp z) hz
      rwa [sub_sub_sub_cancel_left] at this
    have hball : ∀ δ > 0, ∀ᶠ y in 𝓝 x, ‖W y - W x‖ < δ := fun δ hδ => by
      filter_upwards [Metric.continuousAt_iff'.1 hW.continuousAt δ hδ] with y hy
      rwa [dist_eq_norm] at hy
    set a := W x - z₀ with ha
    have hnear : ∀ δ > 0, ∃ v ∈ Λ, ‖v - a‖ < δ := fun δ hδ => by
      obtain ⟨z, h1, ⟨h2, h3⟩, -⟩ := hfr _ ((hball (δ / 2) (half_pos hδ)).and e) _
        (Metric.ball_mem_nhds z₀ (half_pos hδ))
      refine ⟨_, hmem z h3, ?_⟩
      rw [Metric.mem_ball, dist_eq_norm] at h1
      have : W (p z) - z - a = (W (p z) - W x) - (z - z₀) := by rw [ha]; ring
      rw [this]; linarith [norm_sub_le (W (p z) - W x) (z - z₀)]
    have huniq : ∀ v ∈ Λ, ∀ w ∈ Λ, ‖v - a‖ < ε / 2 → ‖w - a‖ < ε / 2 → v = w :=
        fun v hv w hw h1 h2 => by
      refine sub_eq_zero.1 (hΛ _ (Λ.sub_mem hv hw) ?_)
      have : v - w = (v - a) - (w - a) := by ring
      rw [this]; linarith [norm_sub_le (v - a) (w - a)]
    obtain ⟨v, hv, hva⟩ := hnear (ε / 2) (half_pos hε)
    have hav : v = a := by
      by_contra hne
      obtain ⟨w, hw, hwa⟩ := hnear (min (ε / 2) ‖v - a‖)
        (lt_min (half_pos hε) (norm_pos_iff.2 (sub_ne_zero.2 hne)))
      rw [huniq v hv w hw hva (hwa.trans_le (min_le_left _ _))] at hwa
      exact lt_irrefl _ (hwa.trans_le (min_le_right _ _))
    -- so `x` lies over `z₀`
    have hx0 : u x - z₀ ∈ Λ := by
      have := Λ.add_mem e.self_of_nhds (hav ▸ hv)
      rwa [ha, sub_add_sub_cancel] at this
    obtain ⟨z, h1, ⟨⟨h2, h3⟩, h4, h5⟩, h6⟩ := hfr _ (((hball (ε / 4) (by linarith)).and e).and
      (e'.and (hW.eventually_sub_eq hW'))) _ (Metric.ball_mem_nhds z₀ (show 0 < ε / 4 by linarith))
    have h7 : W (p z) - z = a := by
      refine (huniq _ (hmem z h3) v hv ?_ hva).trans hav
      rw [Metric.mem_ball, dist_eq_norm] at h1
      have : W (p z) - z - a = (W (p z) - W x) - (z - z₀) := by rw [ha]; ring
      rw [this]; linarith [norm_sub_le (W (p z) - W x) (z - z₀)]
    refine h6 ?_
    have h8 := hf x (fun h1 => hz₀ ⟨x, h1, hx0⟩) (p z₀) (hpS z₀ hz₀) (by
      have := Λ.sub_mem hx0 (hp z₀)
      rwa [sub_sub_sub_cancel_right] at this)
    have h9 := Λ'.add_mem (Λ'.sub_mem h4 e'.self_of_nhds) h8
    refine (show (u' (p z) - z) - (u' (p z₀) - z₀) = _ from ?_) ▸ h9
    rw [ha] at h7
    linear_combination h7 - h5
  have hconn : IsConnected Dᶜ :=
    Set.Countable.isConnected_compl_of_one_lt_rank
      (by rw [Complex.rank_real_complex]; exact Nat.one_lt_ofNat) hD
  obtain ⟨z₁, hz₁⟩ := hconn.nonempty
  have hconst : ∀ z ∉ D, (u' (p z) - z) - (u' (p z₁) - z₁) ∈ Λ' := by
    haveI : PreconnectedSpace (Dᶜ : Set ℂ) := isPreconnected_iff_preconnectedSpace.1 hconn.2
    have h1 : IsLocallyConstant fun z : (Dᶜ : Set ℂ) => ((u' (p z) - z : ℂ) : ℂ ⧸ Λ') :=
      (IsLocallyConstant.iff_eventually_eq _).2 fun z => by
        filter_upwards [continuous_subtype_val.continuousAt.eventually (key z.1 z.2)] with w hw
        rw [eq_comm, QuotientAddGroup.eq]
        rw [neg_add_eq_sub]
        exact hw.resolve_right w.2
    intro z hz
    have h2 := h1.apply_eq_of_preconnectedSpace ⟨z₁, hz₁⟩ ⟨z, hz⟩
    rw [QuotientAddGroup.eq, neg_add_eq_sub] at h2
    exact h2
  intro l hl
  have hz₂ : z₁ + l ∉ D := fun ⟨s, h1, h2⟩ => hz₁ ⟨s, h1, by
    have := Λ.add_mem h2 hl
    refine (show u s - z₁ = _ from ?_) ▸ this
    ring⟩
  have h1 := hf (p (z₁ + l)) (hpS _ hz₂) (p z₁) (hpS _ hz₁) (by
    have := Λ.add_mem (Λ.sub_mem (hp (z₁ + l)) (hp z₁)) hl
    refine (show u (p (z₁ + l)) - u (p z₁) = _ from ?_) ▸ this
    ring)
  have h2 := Λ'.sub_mem h1 (hconst _ hz₂)
  refine (show l = _ from ?_) ▸ h2
  ring

end MathlibExt.FormPrimitive
