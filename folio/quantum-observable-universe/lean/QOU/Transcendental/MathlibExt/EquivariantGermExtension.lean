import Mathlib.Topology.Algebra.Group.Basic
import QOU.Transcendental.MathlibExt.GermExtension

/-!
# A local map between homogeneous spaces extends over a simply connected space

Let a compact group `G` act on a simply connected, locally path connected space `Y`, and let `Γ` be
a set of maps `X → X`, closed under composition. Let `f₀ : Y → X` be a map that is of interest
on an open set `U` around a point `o`. Assume that `f₀` is locally equivariant: each point of `U` is
`n • o` for an `n` with `f₀ (n • y) = ψ (f₀ y)` for `y` near `o` and some `ψ` in `Γ`. Assume also
that the maps `ψ ∘ f₀ ∘ g`, where they are defined, have unique continuation.

Then there is a map `F : Y → X` on all of `Y` that is near each point one of the maps
`ψ ∘ f₀ ∘ g`, and that agrees with `f₀` near `o` (`exists_equivariant_extension`).

The equivariance moves each germ to a germ at `o`, and the compactness of `G` gives one size of
neighbourhood on which all of them are defined.

Archimedean step: T3 `exists_equivariant_extension`
-/

open Topology Filter

/-- **A local map between homogeneous spaces extends over a simply connected space.** -/
theorem exists_equivariant_extension {G X Y : Type*} [Group G] [TopologicalSpace G]
    [CompactSpace G] [TopologicalSpace Y] [T1Space Y] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y] (a : G → Y → Y) (ha : Continuous fun q : G × Y => a q.1 q.2)
    (one : ∀ y, a 1 y = y) (mul : ∀ g h y, a (g * h) y = a g (a h y))
    {Γ : Set (X → X)} (hid : id ∈ Γ) (hcomp : ∀ ψ ∈ Γ, ∀ ψ' ∈ Γ, ψ ∘ ψ' ∈ Γ)
    {U : Set Y} (hU : IsOpen U) {o : Y} (ho : o ∈ U) (f₀ : Y → X)
    (rec' : ∀ u ∈ U, ∃ n, a n o = u ∧ ∃ ψ ∈ Γ, f₀ ∘ a n =ᶠ[𝓝 o] ψ ∘ f₀)
    {P : Y → (Y → X) → Prop} (hP : ∀ y f f', f =ᶠ[𝓝 y] f' → P y f → P y f')
    (hPf : ∀ ψ ∈ Γ, ∀ g y, a g y ∈ U → P y (ψ ∘ f₀ ∘ a g))
    (rigid : ∀ y f f', P y f → P y f' → (∃ᶠ z in 𝓝 y, f =ᶠ[𝓝 z] f') → f =ᶠ[𝓝 y] f') :
    ∃ F : Y → X, (∀ y, ∃ ψ ∈ Γ, ∃ g, a g y ∈ U ∧ F =ᶠ[𝓝 y] ψ ∘ f₀ ∘ a g) ∧ F =ᶠ[𝓝 o] f₀ := by
  have hag (g : G) : Continuous (a g) := ha.comp (Continuous.prodMk_right g)
  -- one size of neighbourhood
  have hW (y : Y) : ∃ W, IsOpen W ∧ y ∈ W ∧ IsPreconnected W ∧
      ∀ z ∈ W, ∀ w ∈ W, ∀ g, a g z = o → a g w ∈ U := by
    let O : Set (G × (Y × Y)) := {q | a q.1 q.2.1 ≠ o} ∪ {q | a q.1 q.2.2 ∈ U}
    have hO : IsOpen O := (isOpen_ne.preimage (ha.comp
        (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))).union
      (hU.preimage (ha.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))))
    obtain ⟨u, v, -, hv, hu, hyv, huv⟩ := generalized_tube_lemma (isCompact_univ (X := G))
      (isCompact_singleton (x := (y, y))) hO (by
        rintro ⟨g, q⟩ ⟨-, rfl⟩
        by_cases h : a g y = o
        · exact Or.inr (show a g y ∈ U from h ▸ ho)
        · exact Or.inl h)
    obtain ⟨v₁, h1, v₂, h2, h3⟩ := mem_nhds_prod_iff.mp (hv.mem_nhds (hyv rfl))
    obtain ⟨W, k1, k2, k3, k4⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      inferInstance y (v₁ ∩ v₂) (inter_mem h1 h2)
    refine ⟨W, k2, k3, k4.isPreconnected, fun z hz w hw g hg => ?_⟩
    have h4 : (g, (z, w)) ∈ O := huv ⟨hu (Set.mem_univ g), h3 ⟨(k1 hz).1, (k1 hw).2⟩⟩
    exact h4.resolve_left fun h => h hg
  choose W hWo hyW hWc hWU using hW
  refine exists_admissible_extension
    (adm := fun y f => ∃ ψ ∈ Γ, ∃ g, a g y ∈ U ∧ f =ᶠ[𝓝 y] ψ ∘ f₀ ∘ a g)
    ?_ W hWo hyW ?_ hWc ?_ o f₀ ⟨id, hid, 1, by rwa [one], ?_⟩
  · rintro y f f' h ⟨ψ, h1, g, h2, h3⟩
    exact ⟨ψ, h1, g, h2, h.symm.trans h3⟩
  · rintro y z hz f ⟨ψ, h1, g, h2, h3⟩
    obtain ⟨n, hn, ψ', h4, h5⟩ := rec' _ h2
    have hz' : a (n⁻¹ * g) z = o := by rw [mul, ← hn, ← mul, inv_mul_cancel, one]
    refine ⟨(ψ ∘ ψ') ∘ f₀ ∘ a (n⁻¹ * g), fun w hw =>
      ⟨ψ ∘ ψ', hcomp _ h1 _ h4, n⁻¹ * g, hWU y z hz w hw _ hz', EventuallyEq.rfl⟩, ?_⟩
    refine EventuallyEq.trans ?_ h3.symm
    have h6 : Tendsto (a (n⁻¹ * g)) (𝓝 z) (𝓝 o) := by
      simpa only [hz'] using (hag (n⁻¹ * g)).tendsto z
    filter_upwards [h6.eventually h5] with w hw
    have hw' : f₀ (a n (a (n⁻¹ * g) w)) = ψ' (f₀ (a (n⁻¹ * g) w)) := hw
    change ψ (ψ' (f₀ (a (n⁻¹ * g) w))) = ψ (f₀ (a g w))
    rw [← hw', ← mul, mul_inv_cancel_left]
  · intro N hN hNc f f' hf hf' z hz hzz
    have hPa : ∀ w f, (∃ ψ ∈ Γ, ∃ g, a g w ∈ U ∧ f =ᶠ[𝓝 w] ψ ∘ f₀ ∘ a g) → P w f := by
      rintro w f ⟨ψ, h1, g, h2, h3⟩
      exact hP w _ _ h3.symm (hPf ψ h1 g w h2)
    have h1 : N ⊆ {w | f =ᶠ[𝓝 w] f'} := by
      refine hNc.subset_of_closure_inter_subset isOpen_setOf_eventually_nhds ⟨z, hz, hzz⟩ ?_
      rintro w ⟨hw, hwN⟩
      exact rigid w f f' (hPa w f (hf w hwN)) (hPa w f' (hf' w hwN))
        (mem_closure_iff_frequently.mp hw)
    exact fun w hw => (h1 hw).eq_of_nhds
  · exact Eventually.of_forall fun y => by simp [one]
