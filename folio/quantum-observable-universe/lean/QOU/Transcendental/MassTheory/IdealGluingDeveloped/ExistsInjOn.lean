import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevActFree
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ExistsSheet
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevProjEqIff
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ContinuousDevAct
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevIsLocalHomeomorph

/-!
# The developed space of an ideal gluing: `exists_injOn_devProj`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `exists_injOn_devProj`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The projection of the developed space is locally injective**: closed walks move a small
neighbourhood of each point off itself. -/
theorem exists_injOn_devProj {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (x : DevSpace D) : ∃ V, IsOpen V ∧ x ∈ V ∧ Set.InjOn (devProj hC) V := by
  obtain ⟨hloc, hsep⟩ := dev_isLocalHomeomorph D hC
  obtain ⟨St, V, hV, hxV, hSt⟩ := exists_sheet hC x
  -- the finitely many closed walks that can move `V` to a set meeting `V`
  let S : Set SL2C := (fun q : TetIdx D.toGluing D.pair 0 × TetIdx D.toGluing D.pair 0 =>
    q.2.1.2 * q.1.1.2⁻¹) '' ((St : Set _) ×ˢ (St : Set _))
  have hS : S.Finite := (St.finite_toSet.prod St.finite_toSet).image _
  have hmove : ∀ (γ : SL2C) (hγ : Reach D.toGluing D.pair 0 0 γ), ∀ a ∈ V, devAct hC hγ a ∈ V →
      γ ∈ S := by
    intro γ hγ a ha hb
    obtain ⟨⟨⟨k, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep a
    exact ⟨(k, holSMul hγ k), ⟨hSt k z hz ha, hSt _ _ _ hb⟩, by simp [holSMul]⟩
  -- a closed walk other than `1` moves `x`
  have hfree : ∀ (γ : SL2C) (hγ : Reach D.toGluing D.pair 0 0 γ), γ ≠ 1 → devAct hC hγ x ≠ x :=
    fun γ hγ h1 e => h1 (eq_one_of_devAct_eq hC hγ e)
  have hsm : ∀ γ : SL2C, ∃ B : Set (DevSpace D), IsOpen B ∧ x ∈ B ∧
      ∀ hγ : Reach D.toGluing D.pair 0 0 γ, γ ≠ 1 → ∀ a ∈ B, devAct hC hγ a ∉ B := by
    intro γ
    by_cases h : Reach D.toGluing D.pair 0 0 γ ∧ γ ≠ 1
    · obtain ⟨hγ, h1⟩ := h
      obtain ⟨A, B, hA, hB, hxA, hxB, hAB⟩ : ∃ A B, IsOpen A ∧ IsOpen B ∧ devAct hC hγ x ∈ A ∧
          x ∈ B ∧ Disjoint A B := by
        by_cases h2 : dev D (devAct hC hγ x) = dev D x
        · exact hsep _ _ h2 (hfree γ hγ h1)
        · obtain ⟨A, B, hA, hB, h3, h4, h5⟩ := t2_separation h2
          exact ⟨_, _, hA.preimage hloc.continuous, hB.preimage hloc.continuous, h3, h4,
            h5.preimage _⟩
      exact ⟨B ∩ devAct hC hγ ⁻¹' A, hB.inter (hA.preimage (continuous_devAct hC hγ)), ⟨hxB, hxA⟩,
        fun _ _ a ha ha' => Set.disjoint_left.1 hAB ha.2 ha'.1⟩
    · exact ⟨Set.univ, isOpen_univ, trivial, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose B hB hxB hBγ using hsm
  refine ⟨V ∩ ⋂ γ ∈ S, B γ, hV.inter (hS.isOpen_biInter fun γ _ => hB γ),
    ⟨hxV, Set.mem_iInter₂.2 fun γ _ => hxB γ⟩, fun a ha b hb e => ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := (devProj_eq_iff hC a b).1 e
  have hγS := hmove γ hγ a ha.1 hb.1
  by_cases h1 : γ = 1
  · subst h1
    obtain ⟨⟨⟨k, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep a
    have e1 : slAct 1 z = z := Subtype.ext (poincareExt_one _)
    have e2 : holSMul hγ k = k := holSMul_one k
    refine (devPt_eq_iff hz _).2 ⟨e1.symm, ?_⟩
    rw [e2]
    exact Relation.EqvGen.refl _
  · exact absurd (Set.mem_iInter₂.1 hb.2 γ hγS) (hBγ γ hγ h1 a (Set.mem_iInter₂.1 ha.2 γ hγS))

end QOU.Archimedean.IdealPoincareGlobalStep
