import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.PrincipalCircleChernCechH2HomMk
import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift
import QOU.Transcendental.MathlibExt.CechChernClassH2
import MathlibExt.CechH2ColimitAndBundleClassification
import QOU.Transcendental.MathlibExt.CechLocalLog
import QOU.Core.CutLimit
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Basic

/-!
# `CechChernGoodCoverLift`, step 8 of 8: `principalCircleChernCechH2Hom_eq_zero_iff`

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

/-- Located-cut certificate routing `nullHomotopicRealLift`: its induced integer Čech 2-cocycle
class agrees with `chernH2 γ ξ hξ` for every real lift `(ξ, hξ)`, and on every triple overlap point
`x ∈ U i ⊓ U j ⊓ U k` its exact integer 2-cocycle value converges as a constant rational sequence
cut (`QOU.Core.CutLimit.ConvergesTo`). -/
def nullHomotopicRealLift_chernCocycle_convergesTo {U : I → Opens X}
    (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    PLift
      ((∀ (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
          (hξ : IsRealLift γ ξ),
          chernH2 γ (nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)
            (isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ) =
            chernH2 γ ξ hξ) ∧
        ∀ (i j k : I) (x : (U i ⊓ U j ⊓ U k : Opens X)),
          let v : ℤ :=
            (twoCocycleToCechTwoCocycleInt
              (chernCocycle γ (nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)
                (isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ))).1 i j k x
          QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => (v : ℚ)) (v : ℚ)) :=
  ⟨⟨fun ξ hξ => chernH2OfGoodOverlapCover_eq_chernH2 hU γ ξ hξ,
    fun _ _ _ _ => QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      rw [sub_self, abs_zero, zero_div]⟩⟩

end PrincipalCircleChernBridge

end CechChernGoodCoverLift


