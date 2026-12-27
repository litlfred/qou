import QOU.Transcendental.RadoBridge.SliceNhd

/-!
# A lift of a continuous map through the orbit map has a limit at a locally connected corner

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Let a finite group `G` act by homeomorphisms on a Hausdorff space `M`, with orbit map
`π : M → M / G`. Let `f : X → M / G` be continuous at `c` within `S`, and let `F`, continuous on a set
`S` with `c` in its closure, lift `f` on `S` (`π ∘ F = f` there). Suppose `c` has arbitrarily
small neighbourhoods `N` with `N ∩ S` preconnected. Then `F` has a limit at `c` along `S`, and
the limit lies over `f c` (`exists_tendsto_lift`).

This is the step that extends the lift of a face minus its corners to the closed face: near a
corner the face is convex minus an extreme point, which is convex, hence preconnected.

**Proof.** Take `x` over `f c` and a slice `U` at `x` (`exists_slice_nhd`). Near `c`, `f`
lands in the open set `π U`, so `F` lands in the union of the translates `g • U`. Translates
that differ by an element outside the stabilizer are disjoint, so on a preconnected piece `F`
stays in a single translate `g₀ • U`. Shrinking the slice inside `g₀⁻¹ • V`, for any
neighbourhood `V` of `g₀ • x`, the same argument and the slice property force `F` into `V`.

Archimedean step: T3 MathlibExt.Rado.exists_tendsto_lift

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set Filter Topology

/-- **The lift has a limit at a locally connected corner.** -/
theorem exists_tendsto_lift {G M X : Type*} [Group G] [Finite G] [MulAction G M]
    [TopologicalSpace M] [T2Space M] [ContinuousConstSMul G M] [TopologicalSpace X]
    {S : Set X} {c : X} (hc : c ∈ closure S) (f : X → Quotient (MulAction.orbitRel G M))
    (hf : Tendsto f (𝓝[S] c) (𝓝 (f c))) (F : X → M) (hF : ContinuousOn F S)
    (hFf : ∀ p ∈ S, Quotient.mk _ (F p) = f p)
    (hbasis : ∀ W ∈ 𝓝 c, ∃ N ∈ 𝓝 c, N ⊆ W ∧ IsPreconnected (N ∩ S)) :
    ∃ y : M, Quotient.mk _ y = f c ∧ Tendsto F (𝓝[S] c) (𝓝 y) := by
  classical
  obtain ⟨x, hx⟩ := Quotient.exists_rep (f c)
  have hπ : IsOpenMap (Quotient.mk (MulAction.orbitRel G M)) := isOpenMap_quotient_mk'_mul
  -- a point lies over `π U` iff some translate of it lies in `U`
  have hover : ∀ (U : Set M) (z : M), Quotient.mk (MulAction.orbitRel G M) z ∈
      Quotient.mk (MulAction.orbitRel G M) '' U → ∃ g : G, g⁻¹ • z ∈ U := by
    rintro U z ⟨u, hu, huz⟩
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 (Quotient.exact huz)
    exact ⟨g⁻¹, by rw [inv_inv]; exact (show g • z = u from hg) ▸ hu⟩
  -- on a small preconnected piece, `F` stays in a single translate of a slice
  have key : ∀ U : Set M, IsOpen U → x ∈ U →
      (∀ g ∈ MulAction.stabilizer G x, ∀ y ∈ U, g • y ∈ U) →
      (∀ g : G, ∀ y ∈ U, g • y ∈ U → g • x = x) →
      ∃ g₀ : G, ∃ N ∈ 𝓝 c, ∀ p ∈ N ∩ S, g₀⁻¹ • F p ∈ U := by
    intro U hUo hxU hinv hsep
    have hπU : f ⁻¹' (Quotient.mk _ '' U) ∈ 𝓝[S] c :=
      hf (hπ U hUo |>.mem_nhds (by rw [← hx]; exact ⟨x, hxU, rfl⟩))
    obtain ⟨N', hN', hN'S⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.1 hπU
    obtain ⟨N, hN, hNW', hNc⟩ := hbasis _ hN'
    have hNW : ∀ p ∈ N ∩ S, f p ∈ Quotient.mk _ '' U := fun p hp => hN'S ⟨hNW' hp.1, hp.2⟩
    obtain ⟨p₀, hp₀N, hp₀S⟩ := mem_closure_iff_nhds.1 hc N hN
    have hcov : ∀ p ∈ N ∩ S, ∃ g : G, g⁻¹ • F p ∈ U := fun p hp =>
      hover U (F p) (by rw [hFf p hp.2]; exact hNW p hp)
    obtain ⟨g₀, hg₀⟩ := hcov p₀ ⟨hp₀N, hp₀S⟩
    refine ⟨g₀, N, hN, ?_⟩
    let A : Set M := (fun z => g₀⁻¹ • z) ⁻¹' U
    let B : Set M := ⋃ g : G, ⋃ (_ : g₀⁻¹ * g ∉ MulAction.stabilizer G x),
      (fun z => g⁻¹ • z) ⁻¹' U
    have hA : IsOpen A := hUo.preimage (continuous_const_smul _)
    have hB : IsOpen B := isOpen_iUnion fun g => isOpen_iUnion fun _ =>
      hUo.preimage (continuous_const_smul _)
    have hmove : ∀ g : G, ∀ z : M, g₀⁻¹ • z ∈ U → g⁻¹ • z ∈ U →
        g₀⁻¹ * g ∈ MulAction.stabilizer G x := fun g z h0 h1 => by
      refine MulAction.mem_stabilizer_iff.2 (hsep _ _ h1 ?_)
      rwa [smul_smul, mul_assoc, mul_inv_cancel, mul_one]
    have hAB : Disjoint A B := by
      rw [Set.disjoint_left]
      intro z hzA hzB
      obtain ⟨g, hz⟩ := mem_iUnion.1 hzB
      obtain ⟨hg, hz⟩ := mem_iUnion.1 hz
      exact hg (hmove g z hzA hz)
    have hsub : F '' (N ∩ S) ⊆ A ∪ B := by
      rintro _ ⟨p, hp, rfl⟩
      obtain ⟨g, hg⟩ := hcov p hp
      by_cases hs : g₀⁻¹ * g ∈ MulAction.stabilizer G x
      · left
        have := hinv _ hs _ hg
        rwa [smul_smul, mul_assoc, mul_inv_cancel, mul_one] at this
      · exact Or.inr (mem_iUnion.2 ⟨g, mem_iUnion.2 ⟨hs, hg⟩⟩)
    have hconn : IsPreconnected (F '' (N ∩ S)) := hNc.image F (hF.mono inter_subset_right)
    have hne : (F '' (N ∩ S) ∩ A).Nonempty := ⟨F p₀, ⟨p₀, ⟨hp₀N, hp₀S⟩, rfl⟩, hg₀⟩
    intro p hp
    exact hconn.subset_left_of_subset_union hA hB hAB hsub hne ⟨p, hp, rfl⟩
  obtain ⟨U₀, hU₀o, hxU₀, -, hinv₀, hsep₀⟩ := exists_slice_nhd (G := G) x univ_mem
  obtain ⟨g₀, N₀, hN₀, hF₀⟩ := key U₀ hU₀o hxU₀ hinv₀ hsep₀
  refine ⟨g₀ • x, by rw [← hx]; exact Quotient.sound (MulAction.orbitRel_apply.2 ⟨g₀, rfl⟩), ?_⟩
  intro V hV
  have hV' : (fun z => g₀ • z) ⁻¹' V ∩ U₀ ∈ 𝓝 x :=
    inter_mem ((continuous_const_smul g₀).continuousAt.preimage_mem_nhds hV)
      (hU₀o.mem_nhds hxU₀)
  obtain ⟨U₁, hU₁o, hxU₁, hU₁V, hinv₁, hsep₁⟩ := exists_slice_nhd (G := G) x hV'
  obtain ⟨g₁, N₁, hN₁, hF₁⟩ := key U₁ hU₁o hxU₁ hinv₁ hsep₁
  refine mem_nhdsWithin_iff_exists_mem_nhds_inter.2 ⟨N₀ ∩ N₁, inter_mem hN₀ hN₁, ?_⟩
  rintro p ⟨⟨hp₀, hp₁⟩, hpS⟩
  have h0 := hF₀ p ⟨hp₀, hpS⟩
  have h1 := hF₁ p ⟨hp₁, hpS⟩
  have hst : g₀⁻¹ * g₁ ∈ MulAction.stabilizer G x := by
    refine MulAction.mem_stabilizer_iff.2 (hsep₀ _ _ (hU₁V h1).2 ?_)
    rwa [smul_smul, mul_assoc, mul_inv_cancel, mul_one]
  have h2 := hinv₁ _ hst _ h1
  rw [smul_smul, mul_assoc, mul_inv_cancel, mul_one] at h2
  have := (hU₁V h2).1
  simpa [smul_smul] using this

end MathlibExt.Rado
