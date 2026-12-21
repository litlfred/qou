import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.CechGerbeH2IntEquivCechH2One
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
# `CechChernGoodCoverLift`, step 7 of 12: `cechGerbeH2IntEquivCechH2_eq_zero_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechGerbeH2IntEquivCechH2_eq_zero_iff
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

theorem cechGerbeH2IntEquivCechH2_eq_zero_iff {U : I → Opens X}
    (z : H2 U (contPresheaf X (Multiplicative ℤ))) :
    cechGerbeH2IntEquivCechH2 U z = 0 ↔ z = 1 := by
  rw [← cechGerbeH2IntEquivCechH2_one U]
  exact (cechGerbeH2IntEquivCechH2 U).apply_eq_iff_eq

/-- Additive Čech first Chern class in `CechH2 U ℤ` of a principal $U(1)$-transition cocycle on a
good-overlap cover `U`. -/
noncomputable def principalCircleChernOnCocycle {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (c : TransitionCocycle U _root_.Circle) : CechH2 U ℤ :=
  cechGerbeH2IntEquivCechH2 U
    (chernH2OfGoodOverlapCover hU (circleTransitionEquivOneCocycle U c))

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
