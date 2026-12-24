import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree

/-!
# The space of an ideal gluing: `placed_wandering`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `placed_wandering`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core.TetTileGroup

/-- **Every point of `ℍ³` has a neighbourhood that no element of the pairing group other than `1` moves to a set meeting
it.** -/
theorem placed_wandering {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) (x : Fin 3 → ℝ)
    (hx : x ∈ upperHalf) : ∃ U : Set (Fin 3 → ℝ), IsOpen U ∧ x ∈ U ∧
      ∀ γ ∈ D.pairGroup, γ ≠ 1 → ∀ y ∈ U, y ∈ upperHalf → poincareExt (γ : SL2C) y ∉ U := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hUH : IsOpen (upperHalf : Set (Fin 3 → ℝ)) := isOpen_lt continuous_const (continuous_apply 2)
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  have hsurj : ∀ y ∈ (upperHalf : Set (Fin 3 → ℝ)), ∃ j : TetIdx D.toGluing D.pair 0, y ∈ tetTile D.stdForms D.g 1 j := by
    intro y hy
    obtain ⟨e, he⟩ := (placed_tet_tiling D hC).1.2 ⟨y, hy⟩
    obtain ⟨⟨⟨j, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep e
    obtain rfl : z = ⟨y, hy⟩ := he
    exact ⟨j, hz⟩
  obtain ⟨j, hj⟩ := hsurj x hx
  obtain ⟨St, U, hU, hxU, -, hcov, -, hcl, -⟩ := placed_tet_star D hC.toEdgeConditions j x hj
  -- the finitely many elements that can move `U` to a set meeting `U`
  let S : Set SL2C := (fun q : TetIdx D.toGluing D.pair 0 × TetIdx D.toGluing D.pair 0 => q.2.1.2 * q.1.1.2⁻¹) ''
    ((St : Set _) ×ˢ (St : Set _))
  have hS : S.Finite := (St.finite_toSet.prod St.finite_toSet).image _
  have hmove : ∀ γ ∈ D.pairGroup, ∀ y ∈ U, y ∈ upperHalf → poincareExt (γ : SL2C) y ∈ U → γ ∈ S := by
    intro γ hγ y hy hyu hγy
    have hγr : Reach D.toGluing D.pair 0 0 γ := (reach_iff_mem_closure hwf hpp hC.consistent hC.connected 0 γ).2 hγ
    obtain ⟨k, hk, hyk⟩ := Set.mem_iUnion₂.1 (hcov hy)
    obtain ⟨k', hk', hyk'⟩ := Set.mem_iUnion₂.1 (hcov hγy)
    have hγu : poincareExt (γ : SL2C) y ∈ upperHalf := poincareExt_mapsTo γ.2 hyu
    have h1 : poincareExt (γ : SL2C) y ∈ tetTile D.stdForms D.g 1 (holSMul hγr k) := by
      rw [mem_tetTile_smul, one_mul]
      have := (mem_tetTile_poincareExt hβ γ 1 k hyu).1 hyk
      rwa [mul_one] at this
    have h2 : holSMul hγr k ∈ St := hcl k' hk' _ hγy hyk' _ (devRel_of_mem D hC ⟨_, hγu⟩ hyk' h1)
    exact ⟨(k, holSMul hγr k), ⟨hk, h2⟩, by simp [holSMul]⟩
  -- for each of them, a smaller neighbourhood
  have hsep : ∀ γ : SL2C, ∃ V : Set (Fin 3 → ℝ), IsOpen V ∧ x ∈ V ∧
      (γ ∈ D.pairGroup → γ ≠ 1 → ∀ y ∈ V, y ∈ upperHalf → poincareExt (γ : SL2C) y ∉ V) := by
    intro γ
    by_cases h : γ ∈ D.pairGroup ∧ γ ≠ 1
    · have hne : poincareExt (γ : SL2C) x ≠ x := fun e => h.2 (placed_free D hC h.1 hx e)
      obtain ⟨A, B, hA, hB, hxA, hxB, hAB⟩ := t2_separation hne
      refine ⟨B ∩ (upperHalf ∩ poincareExt (γ : SL2C) ⁻¹' A),
        hB.inter ((continuousOn_poincareExt γ).isOpen_inter_preimage hUH hA), ⟨hxB, hx, hxA⟩, fun _ _ y hy _ hy' => ?_⟩
      exact Set.disjoint_left.1 hAB hy.2.2 hy'.1
    · exact ⟨Set.univ, isOpen_univ, trivial, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose V hV hxV hVγ using hsep
  refine ⟨U ∩ ⋂ γ ∈ S, V γ, hU.inter (hS.isOpen_biInter fun γ _ => hV γ), ⟨hxU, Set.mem_iInter₂.2 fun γ _ => hxV γ⟩, ?_⟩
  intro γ hγ h1 y hy hyu hy'
  have h2 := hmove γ hγ y hy.1 hyu hy'.1
  exact hVγ γ hγ h1 y (Set.mem_iInter₂.1 hy.2 γ h2) hyu (Set.mem_iInter₂.1 hy'.2 γ h2)

end QOU.Archimedean.IdealPoincareGlobalStep
