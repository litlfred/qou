import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.PrincipalCircleChernCechH2HomMk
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
# `CechChernGoodCoverLift`, step 12 of 12: `principalCircleChernCechH2Hom_eq_zero_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 principalCircleChernCechH2Hom_eq_zero_iff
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

/-- **Exactness at `Ȟ¹(U; U(1))` (`principalCircleChernCechH2Hom_eq_zero_iff`, Bean `qou-bvxd` 4a & 4c):**
On a good cover `U`, a principal $U(1)$-bundle class `[c] ∈ CechH1 U Circle` has vanishing first
Chern class in `CechH2 U ℤ` **if and only if** `c` lifts to a real `TransitionCocycle U (Multiplicative ℝ)`. -/
theorem principalCircleChernCechH2Hom_eq_zero_iff {U : I → Opens X} (hU : IsGoodCover U)
    (c : TransitionCocycle U _root_.Circle) :
    principalCircleChernCechH2Hom hU (Additive.ofMul (CechH1.mk c)) = 0 ↔
      ∃ η : TransitionCocycle U (Multiplicative ℝ),
        ∀ (i j : I) (x : (U i ⊓ U j : Opens X)),
          _root_.Circle.exp (Multiplicative.toAdd (η.g i j x)) = c.g i j x := by
  rw [principalCircleChernCechH2Hom_mk, principalCircleChernOnCocycle,
    cechGerbeH2IntEquivCechH2_eq_zero_iff, chernH2OfGoodOverlapCover, chernH2_eq_one_iff]
  constructor
  · rintro ⟨η', hη'⟩
    refine ⟨(transitionCocycleEquivOneCocycle U (Multiplicative ℝ)).symm η', fun i j x => ?_⟩
    have h := congrArg (fun F : C((U i ⊓ U j : Opens X), _root_.Circle) => F x)
      (hη' i j (homOfLE inf_le_left) (homOfLE inf_le_right))
    exact h
  · rintro ⟨η, hη⟩
    refine ⟨transitionCocycleEquivOneCocycle U (Multiplicative ℝ) η, fun i j T a b => ?_⟩
    apply ContinuousMap.ext
    intro x
    exact hη i j ⟨x.1, a.le x.2, b.le x.2⟩

end PrincipalCircleChernBridge



end CechChernGoodCoverLift
