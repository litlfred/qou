import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.PrincipalCircleChernOnCocycleMul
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
# `CechChernGoodCoverLift`, step 10 of 12: `principalCircleChernOnCocycle_gauge_inv`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 principalCircleChernOnCocycle_gauge_inv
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

/-- **Gauge Invariance on Good Covers:**
Gauge-equivalent principal $U(1)$-transition cocycles on a good cover `U` induce identical first
Chern classes in `CechH2 U ℤ`. -/
theorem principalCircleChernOnCocycle_gauge_inv {U : I → Opens X} (hU : IsGoodCover U)
    {c₁ c₂ : TransitionCocycle U _root_.Circle} (hg : GaugeEquiv c₁ c₂) :
    principalCircleChernOnCocycle hU.2 c₁ = principalCircleChernOnCocycle hU.2 c₂ := by
  obtain ⟨h, hh⟩ := hg
  choose s hs using fun i : I =>
    exists_continuous_realLift_of_nonempty_contractible (hU.1 i) (h i)
  let sSec : ∀ i : I, (contPresheaf X (Multiplicative ℝ)).obj (op (U i)) := fun i =>
    (⟨fun x => Multiplicative.ofAdd (s i x), continuous_ofAdd.comp (s i).continuous⟩ :
      C(U i, Multiplicative ℝ))
  let γ₁ := circleTransitionEquivOneCocycle U c₁
  let γ₂ := circleTransitionEquivOneCocycle U c₂
  let ξ₁ := nullHomotopicRealLift hU.2.hasNullHomotopicOverlaps γ₁
  have hξ₁ : IsRealLift γ₁ ξ₁ := isRealLift_nullHomotopicRealLift hU.2.hasNullHomotopicOverlaps γ₁
  have hconj : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      γ₂.ev i j a b =
        (expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map a.op (sSec i)) *
          γ₁.ev i j a b *
          ((expExtension X).π.app (op T)
            ((contPresheaf X (Multiplicative ℝ)).map b.op (sSec j)))⁻¹ := by
    intro i j T a b
    apply ContinuousMap.ext
    intro x
    change c₂.g i j ⟨x.1, a.le x.2, b.le x.2⟩ =
      _root_.Circle.exp (s i ⟨x.1, a.le x.2⟩) * c₁.g i j ⟨x.1, a.le x.2, b.le x.2⟩ *
        (_root_.Circle.exp (s j ⟨x.1, b.le x.2⟩))⁻¹
    rw [hs i ⟨x.1, a.le x.2⟩, hs j ⟨x.1, b.le x.2⟩, hh i j x.1 (a.le x.2) (b.le x.2)]
  have heq : chernH2OfGoodOverlapCover hU.2 γ₂ = chernH2OfGoodOverlapCover hU.2 γ₁ := by
    rw [chernH2OfGoodOverlapCover_eq_chernH2 hU.2 γ₂ (conjLift ξ₁ sSec)
      (isRealLift_conjLift γ₁ ξ₁ hξ₁ sSec γ₂ hconj)]
    unfold chernH2OfGoodOverlapCover
    apply congrArg TwoCocycle.class
    apply twoCocycle_ext
    ext i j k T a b d
    exact congrArg (fun F => F.ev i j k a b d)
      (chernClass_conj γ₁ ξ₁ hξ₁ sSec γ₂ hconj)
  dsimp only [principalCircleChernOnCocycle]
  rw [heq]

/-- **Principal $U(1)$-Bundle First Chern Connecting Homomorphism (`principalCircleChernCechH2Hom`,
Bean `qou-bvxd` 4c):**
Canonical group homomorphism `δ : Ȟ¹(U; U(1)) →+ Ȟ²(U; ℤ)` on any good cover `U`, agreeing
with `CechChernClass.chernClass`. -/
noncomputable def principalCircleChernCechH2Hom {U : I → Opens X} (hU : IsGoodCover U) :
    Additive (CechH1 U _root_.Circle) →+ CechH2 U ℤ where
  toFun a := Quotient.liftOn (Additive.toMul a)
    (principalCircleChernOnCocycle hU.2)
    (fun _ _ hg => principalCircleChernOnCocycle_gauge_inv hU hg)
  map_zero' := principalCircleChernOnCocycle_one hU.2
  map_add' a₁ a₂ := by
    change Quotient.liftOn (Additive.toMul a₁ * Additive.toMul a₂)
        (principalCircleChernOnCocycle hU.2) _ =
      Quotient.liftOn (Additive.toMul a₁) (principalCircleChernOnCocycle hU.2) _ +
        Quotient.liftOn (Additive.toMul a₂) (principalCircleChernOnCocycle hU.2) _
    exact Quotient.inductionOn₂ (Additive.toMul a₁) (Additive.toMul a₂) fun c₁ c₂ =>
      principalCircleChernOnCocycle_mul hU.2 c₁ c₂

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
