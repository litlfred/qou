import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.PrincipalCircleChernOnCocycleGaugeInv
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
# `CechChernGoodCoverLift`, step 11 of 12: `principalCircleChernCechH2Hom_mk`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 principalCircleChernCechH2Hom_mk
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

@[simp] theorem principalCircleChernCechH2Hom_mk {U : I → Opens X} (hU : IsGoodCover U)
    (c : TransitionCocycle U _root_.Circle) :
    principalCircleChernCechH2Hom hU (Additive.ofMul (CechH1.mk c)) =
      principalCircleChernOnCocycle hU.2 c := rfl

/-- Composition of `principalCircleChernCechH2Hom` into the cover-independent filtered colimit
group `CechH2Colim X ℤ`. -/
noncomputable def principalCircleChernColimHom {U : I → Opens X} (hU : IsGoodCover U)
    (hcov : ∀ x : X, ∃ i : I, x ∈ U i) :
    Additive (CechH1 U _root_.Circle) →+ CechH2Colim X ℤ :=
  (CechH2Colim.toCechH2Colim U hcov).comp (principalCircleChernCechH2Hom hU)

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
