import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.PrincipalCircleChernOnCocycleOne
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import MathlibExt.CechH2ColimitAndBundleClassification
import QOU.Transcendental.MathlibExt.CechLocalLog
import QOU.Core.CutLimit
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Basic

/-!
# `CechChernGoodCoverLift`, step 9 of 12: `principalCircleChernOnCocycle_mul`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 principalCircleChernOnCocycle_mul
-/

set_option autoImplicit false


namespace CechChernGoodCoverLift

open CategoryTheory Opposite TopologicalSpace Complex Filter Topology
open _root_.CentralExtension
open CentralExtension.Cech
open CentralExtension.CechGerbe
open _root_.MathlibExt.CechH2ColimitAndBundleClassification
section PrincipalCircleChernBridge
variable {X : Type} [TopologicalSpace X] {I : Type}

theorem principalCircleChernOnCocycle_mul {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (c₁ c₂ : TransitionCocycle U _root_.Circle) :
    principalCircleChernOnCocycle hU (c₁ * c₂) =
      principalCircleChernOnCocycle hU c₁ + principalCircleChernOnCocycle hU c₂ := by
  let γ₁ := circleTransitionEquivOneCocycle U c₁
  let γ₂ := circleTransitionEquivOneCocycle U c₂
  let ξ₁ := nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₁
  let ξ₂ := nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₂
  have hξ₁ : IsRealLift γ₁ ξ₁ := isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₁
  have hξ₂ : IsRealLift γ₂ ξ₂ := isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₂
  have hmul_eq : circleTransitionEquivOneCocycle U (c₁ * c₂) =
      mulOneCocycle contPresheaf_comm γ₁ γ₂ := by
    apply oneCocycle_ext
    ext i j T a b
    rfl
  let ξ₁₂ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U := ξ₁ * ξ₂
  have hξ₁₂ : IsRealLift (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ := by
    rw [hmul_eq]
    intro i j T a b
    simp only [ξ₁₂, PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ₁ i j a b, hξ₂ i j a b]
    rfl
  have hindep : chernH2OfGoodOverlapCover hU (circleTransitionEquivOneCocycle U (c₁ * c₂)) =
      chernH2 (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ hξ₁₂ :=
    chernH2OfGoodOverlapCover_eq_chernH2 hU _ ξ₁₂ hξ₁₂
  dsimp only [principalCircleChernOnCocycle]
  rw [hindep]
  change cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle _ ξ₁₂ hξ₁₂)) =
    cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle γ₁ ξ₁ hξ₁)) +
      cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle γ₂ ξ₂ hξ₂))
  rw [← map_add]
  congr 1
  ext i j k x
  have hmul_c := chernClass_mul γ₁ ξ₁ hξ₁ γ₂ ξ₂ hξ₂ i j k
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
    (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
  have hcoc_eq : (chernCocycle (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ hξ₁₂).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) =
    (chernClass γ₁ ξ₁ hξ₁).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) *
    (chernClass γ₂ ξ₂ hξ₂).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) := by
    rw [← hmul_c]
    apply (expExtension X).injective
    have sA := (expExtension X).ι_obstruction (circleTransitionEquivOneCocycle U (c₁ * c₂))
      ξ₁₂ hξ₁₂ i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    have sB := (expExtension X).ι_obstruction (mulOneCocycle contPresheaf_comm γ₁ γ₂)
      (ξ₁ * ξ₂) (fun a₀ b₀ T₀ f₀ g₀ => by
        simp only [PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ₁ a₀ b₀ f₀ g₀,
          hξ₂ a₀ b₀ f₀ g₀]; rfl) i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    exact sA.trans sB.symm
  have hpt := congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op (U i ⊓ U j ⊓ U k)) =>
    Multiplicative.toAdd (sec F x)) hcoc_eq
  exact hpt

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
