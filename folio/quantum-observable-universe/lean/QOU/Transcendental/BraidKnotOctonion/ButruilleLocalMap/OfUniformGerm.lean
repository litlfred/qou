import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Comp
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Lift
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.OfAut
import QOU.Transcendental.MathlibExt.FiniteDeckGroup
import QOU.Transcendental.MathlibExt.GermExtension

/-!
# Uniform extension of germs makes the target a finite quotient

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_uniform_germ`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

/-- **Uniform extension of germs makes the target a finite quotient.** Let `Y` and `X` be
homogeneous, and `Y` compact and simply connected. Assume that a neighbourhood `V` of a point `o` of
`Y` has a local homothety to `X`, and that each germ of a homothety at a point of `V` with a fixed
value `x` extends to `V`. Then `X` is a finite quotient of `Y`, up to homothety. -/
theorem isFiniteQuotientOf_of_uniform_germ {X Y : NKManifold6} [SimplyConnectedSpace Y.M]
    [CompactSpace Y.M] (hX : X.IsHomogeneous) (hY : Y.IsHomogeneous) {c s : ℝ} (hc : 0 < c)
    (hs : s = 1 ∨ s = -1) {o : Y.M} {x : X.M} {V : Set Y.M} (hV : IsOpen V) (hoV : o ∈ V)
    (h₀ : ∃ f, ∀ y ∈ V, IsNKHomothetyNear Y.nk X.nk c s f y)
    (ext : ∀ y₁ ∈ V, ∀ f, IsNKHomothetyNear Y.nk X.nk c s f y₁ → f y₁ = x →
      ∃ f', (∀ y ∈ V, IsNKHomothetyNear Y.nk X.nk c s f' y) ∧ f' =ᶠ[𝓝 y₁] f) :
    IsFiniteQuotientOf X Y := by
  haveI : LocallyPathConnectedSpace Y.M := ChartedSpace.locPathConnectedSpace E6 Y.M
  have aut {Z : NKManifold6} {φ : Z.M ≃ₜ Z.M} (h : IsNKAut Z.nk φ) (y : Z.M) :
      IsNKHomothetyNear Z.nk Z.nk 1 1 φ y ∧ IsNKHomothetyNear Z.nk Z.nk 1 1 φ.symm y :=
    ⟨isNKHomothetyNear_iff.mpr h.1 y, isNKHomothetyNear_iff.mpr h.2 y⟩
  obtain ⟨V', hV', hVo, hoV', hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    inferInstance o V (hV.mem_nhds hoV)
  choose a ha ha' using fun y => hY o y
  obtain ⟨f₀, hf₀⟩ := h₀
  obtain ⟨p, hpn, -⟩ := exists_admissible_extension
    (adm := fun y f => IsNKHomothetyNear Y.nk X.nk c s f y) (fun y f f' h hf => hf.congr h)
    (fun y => (a y).symm ⁻¹' V') (fun y => hVo.preimage (a y).symm.continuous)
    (fun y => by
      have h1 : (a y).symm y = o := (a y).symm_apply_eq.mpr (ha' y).symm
      change (a y).symm y ∈ V'
      rwa [h1])
    (fun y z hz f hf => by
      obtain ⟨ψ, h1, h2⟩ := hX (f z) x
      have h3 : a y ((a y).symm z) = z := (a y).apply_symm_apply z
      have h4 : IsNKHomothetyNear Y.nk X.nk c s (ψ ∘ f ∘ a y) ((a y).symm z) := by
        have k1 : IsNKHomothetyNear Y.nk X.nk c s f (a y ((a y).symm z)) := by rwa [h3]
        have k2 := (aut h1 _).1.comp (k1.comp (aut (ha y) _).1)
        rwa [one_mul, mul_one, one_mul, mul_one] at k2
      obtain ⟨f', h5, h6⟩ := ext _ (hV' hz) _ h4 (by
        change ψ (f (a y ((a y).symm z))) = x
        rw [h3, h2])
      refine ⟨ψ.symm ∘ f' ∘ (a y).symm, fun w hw => ?_, ?_⟩
      · have k2 := (aut h1 _).2.comp ((h5 _ (hV' hw)).comp (aut (ha y) w).2)
        rwa [one_mul, mul_one, one_mul, mul_one] at k2
      · filter_upwards [(a y).symm.continuous.continuousAt.eventually h6] with w hw
        change ψ.symm (f' ((a y).symm w)) = f w
        rw [hw]
        change ψ.symm (ψ (f (a y ((a y).symm w)))) = f w
        rw [ψ.symm_apply_apply, (a y).apply_symm_apply])
    (fun y => ((a y).symm.isPreconnected_preimage).mpr hVc.isPreconnected)
    (fun U hU hUc f f' hf hf' z hz h => by
      let S : Set Y.M := {w | f =ᶠ[𝓝 w] f'}
      have hSo : IsOpen S := isOpen_iff_mem_nhds.mpr fun w hw => hw.eventually_nhds
      have h1 : U ⊆ S := hUc.subset_of_closure_inter_subset hSo ⟨z, hz, h⟩ fun w hw =>
        (hf w hw.2).eq_of_frequently hc (hf' w hw.2) (mem_closure_iff_frequently.mp hw.1)
      exact fun w hw => (h1 hw).eq_of_nhds)
    o f₀ (hf₀ o hoV)
  have hloc : IsLocalHomeomorph p := IsLocalHomeomorph.mk p fun y => by
    obtain ⟨e, h1, h2, -⟩ := (hpn y).exists_localInverse hc
    exact ⟨e, h1, h2⟩
  obtain ⟨hsurj, F, hF, hF1, hF2⟩ := hloc.exists_finite_deck
  have deck (f : Y.M → Y.M) (h : Continuous f) (h' : ∀ y, p (f y) = p y) :
      IsNKMap Y.nk Y.nk f :=
    isNKHomothetyNear_iff.mp fun y => IsNKHomothetyNear.lift hc hpn h h' y
  refine ⟨c, hc, p, hsurj, ⟨fun y => (hpn y).self_of_nhds.1,
    fun y => (hpn y).self_of_nhds.2.1, ?_⟩, F, hF, fun f hf => ⟨⟨deck f f.continuous (hF1 f hf),
      deck f.symm f.symm.continuous fun y => ?_⟩, hF1 f hf⟩, hF2⟩
  · rcases hs with rfl | rfl
    · exact Or.inl fun y v => ((hpn y).self_of_nhds.2.2 v).trans (one_smul _ _)
    · exact Or.inr fun y v => ((hpn y).self_of_nhds.2.2 v).trans (neg_one_smul _ _)
  · rw [← hF1 f hf, f.apply_symm_apply]

end QOU.Eightfold.ButruilleNK
