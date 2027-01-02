import QOU.Transcendental.RadoBridge.HolomorphicCellLifts
import QOU.Transcendental.RadoBridge.FaceExtend

/-!
# Lifted closed faces cover `M`

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Let a finite group `G` act faithfully by holomorphic maps on a compact connected Hausdorff
Riemann surface `M`, and assume Radó with prescribed vertices on `M / G`
(`MathlibExt.Rado.BranchTriangulable`, no instance given here). Then `M / G` has a
triangulation `T` with every branch point a vertex, and each face `t` of `T` has a continuous
lift `F t` of the closed face to `M`: it lies over the face's image in `M / G`. The translates
`g • F t (x)` of these closed lifted faces cover `M` (`exists_closedFaceLifts`).

Each lift comes from a lift of the face minus its corners to the regular locus
(`exists_triangulation_cellLifts`), extended to the closed face (`exists_extend_lift`). A
compact Hausdorff space is regular, so the extension applies. Covering: every point of `M`
lies over a point of some closed face, and two points with the same image in `M / G` differ
by an element of `G`. On the face minus its corners each lift stays in the regular locus,
where `G` acts freely.

Not yet here: that distinct translates meet only along shared edges and corners, which is what
makes the lifted complex homeomorphic to `M`.

Archimedean step: T3 MathlibExt.Rado.exists_closedFaceLifts

No axiom, no `sorry`.
-/

set_option autoImplicit false

open scoped Manifold
open MathlibExt.SingularSet MathlibExt.Rado.FiniteTriangulation

namespace MathlibExt.Rado

/-- **Lifted closed faces cover `M`**, for a finite faithful holomorphic action on a compact
connected Riemann surface, conditional on Radó with prescribed vertices. -/
theorem exists_closedFaceLifts (G : Type*) (M : Type*) [Group G] [MulAction G M]
    [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M] [Finite G] [T2Space M]
    [ConnectedSpace M] [CompactSpace M] [FaithfulSMul G M]
    [BranchTriangulable (Quotient (MulAction.orbitRel G M))]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    ∃ T : FiniteTriangulation (Quotient (MulAction.orbitRel G M)),
      T.HasVertices (branchSet G M) ∧
      ∃ F : ∀ t ∈ T.faces, (T.V → ℝ) → M,
        (∀ t ht, ContinuousOn (F t ht) (simplex t)) ∧
        (∀ t ht x (hx : x ∈ simplex t),
          Quotient.mk _ (F t ht x) =
            T.homeo ⟨x, Set.subset_iUnion₂ (s := fun s (_ : s ∈ T.faces) => simplex s) t ht hx⟩) ∧
        (∀ t ht, ∀ x ∈ punctured t, F t ht x ∉ singularSet G M) ∧
        ∀ y : M, ∃ t, ∃ ht : t ∈ T.faces, ∃ g : G, ∃ x ∈ simplex t, g • F t ht x = y := by
  haveI : ContinuousConstSMul G M := ⟨fun g => (hhol g).continuous⟩
  obtain ⟨T, hB, hface, -⟩ := exists_triangulation_cellLifts G M hhol
  refine ⟨T, hB, ?_⟩
  obtain ⟨y₀⟩ : Nonempty M := inferInstance
  have hsub : ∀ t ∈ T.faces, simplex t ⊆ realization T.faces := fun t ht =>
    Set.subset_iUnion₂ (s := fun s (_ : s ∈ T.faces) => simplex s) t ht
  -- the closed face map to `M / G`
  let f : (T.V → ℝ) → Quotient (MulAction.orbitRel G M) :=
    Function.extend (Subtype.val : realization T.faces → T.V → ℝ) (fun p => T.homeo p)
      (fun _ => Quotient.mk _ y₀)
  have hf_apply : ∀ p : realization T.faces, f p.1 = T.homeo p := fun p =>
    Subtype.val_injective.extend_apply _ _ p
  have hlift : ∀ t (ht : t ∈ T.faces), ∃ F' : (T.V → ℝ) → M, ContinuousOn F' (simplex t) ∧
      (∀ x (hx : x ∈ simplex t), Quotient.mk _ (F' x) = T.homeo ⟨x, hsub t ht hx⟩) ∧
      ∀ x ∈ punctured t, F' x ∉ singularSet G M := by
    intro t ht
    have h2 : 2 ≤ t.card := by rw [T.card_face t ht]; norm_num
    obtain ⟨f', hf', hcard⟩ := hface t ht
    letI := regularAction G M
    have hpos : 0 < Nat.card {F : C(punctured t, ↥(singularSet G M)ᶜ) //
        Quotient.mk _ ∘ F = f'} := by rw [hcard]; exact Nat.card_pos
    obtain ⟨⟨Fr, hFr⟩⟩ := (Nat.card_pos_iff.1 hpos).1
    let Fp : (T.V → ℝ) → M :=
      Function.extend (Subtype.val : punctured t → T.V → ℝ) (fun p => (Fr p).1) (fun _ => y₀)
    have hFp : ∀ p : punctured t, Fp p.1 = (Fr p).1 := fun p =>
      Subtype.val_injective.extend_apply _ _ p
    have hFpc : ContinuousOn Fp (punctured t) := by
      rw [continuousOn_iff_continuous_restrict]
      have : (punctured t).domRestrict Fp = fun p => (Fr p).1 := funext hFp
      rw [this]; exact continuous_subtype_val.comp Fr.continuous
    have hfc : ContinuousOn f (simplex t) := by
      rw [continuousOn_iff_continuous_restrict]
      have : (simplex t).domRestrict f = fun p => T.homeo (Set.inclusion (hsub t ht) p) :=
        funext fun p => hf_apply (Set.inclusion (hsub t ht) p)
      rw [this]; exact T.homeo.continuous.comp (continuous_inclusion _)
    have hFpf : ∀ p ∈ punctured t, Quotient.mk _ (Fp p) = f p := by
      intro p hp
      rw [hFp ⟨p, hp⟩, hf_apply ⟨p, T.punctured_subset_realization ht hp⟩]
      have h1 := congrFun hFr ⟨p, hp⟩
      have h2 := congrFun hf' ⟨p, hp⟩
      simp only [Function.comp_apply] at h1 h2
      rw [← h1] at h2
      exact h2
    obtain ⟨F', hF'c, hF'e, hF'f⟩ := exists_extend_lift t h2 f hfc Fp hFpc hFpf
    refine ⟨F', hF'c, fun x hx => (hF'f x hx).trans (hf_apply ⟨x, hsub t ht hx⟩), fun x hx => ?_⟩
    rw [hF'e hx, hFp ⟨x, hx⟩]
    exact (Fr ⟨x, hx⟩).2
  choose F hFc hFf hFreg using hlift
  refine ⟨F, hFc, hFf, hFreg, fun y => ?_⟩
  obtain ⟨⟨x, hx⟩, hxy⟩ : ∃ r, T.homeo r = Quotient.mk _ y := ⟨_, T.homeo.apply_symm_apply _⟩
  obtain ⟨t, ht, hxt⟩ := Set.mem_iUnion₂.1 hx
  have := (hFf t ht x hxt).trans hxy
  obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 (Quotient.exact this.symm)
  exact ⟨t, ht, g, x, hxt, hg⟩

end MathlibExt.Rado
