import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift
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
# `CechChernGoodCoverLift`, step 2 of 12: `exists_continuous_realLift_of_contractible`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_continuous_realLift_of_contractible
-/

set_option autoImplicit false


namespace CechChernGoodCoverLift

open CategoryTheory Opposite TopologicalSpace Complex Filter Topology
open _root_.CentralExtension
open CentralExtension.Cech
open CentralExtension.CechGerbe
open _root_.MathlibExt.CechH2ColimitAndBundleClassification
section HomotopyLift

/-- Every continuous map from a `ContractibleSpace` into `Circle` lifts continuously to `ℝ`. -/
theorem exists_continuous_realLift_of_contractible {Y : Type*} [TopologicalSpace Y]
    [ContractibleSpace Y] (f : C(Y, _root_.Circle)) :
    ∃ F : C(Y, ℝ), ∀ y : Y, _root_.Circle.exp (F y) = f y := by
  let e : ContinuousMap.HomotopyEquiv Y Unit :=
    Nonempty.some (ContractibleSpace.hequiv_unit Y)
  have hconst_eq : f.comp (e.invFun.comp e.toFun) = ContinuousMap.const Y (f (e.invFun ())) := by
    apply ContinuousMap.ext
    intro y
    exact congrArg (fun u : Unit => f (e.invFun u)) (Subsingleton.elim _ _)
  have hhom : f.Homotopic (ContinuousMap.const Y (f (e.invFun ()))) := by
    rw [← hconst_eq]
    exact (ContinuousMap.Homotopic.refl f).comp e.left_inv.symm
  exact exists_continuous_realLift_of_homotopic_const f (f (e.invFun ())) hhom

end HomotopyLift

end CechChernGoodCoverLift
