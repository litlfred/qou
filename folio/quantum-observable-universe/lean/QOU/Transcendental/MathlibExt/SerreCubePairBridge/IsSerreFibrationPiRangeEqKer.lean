import QOU.Transcendental.MathlibExt.SerreCubePairBridge
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 2 of 2: `IsSerreFibration.pi_range_eq_ker`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsSerreFibration.pi_range_eq_ker
-/

set_option autoImplicit false

namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor

/-! ## §3 — Automatic Middle-Spot Homotopy Exactness for Every `IsSerreFibration` -/

/-- **Serre-Fibration Exactness at `π_{n+1}(E, e)` (`range = ker`, `0 sorry`):**
Combines `serreCubePairBridge` with `FibrationExactness.pi_range_eq_ker`, eliminating the manual
`HasHomotopyLiftingPropertyRel` hypothesis for every `IsSerreFibration p`! -/
theorem IsSerreFibration.pi_range_eq_ker
    {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
    {p : C(E, B)} (hserre : IsSerreFibration p)
    {e : E} {b : B} (he : p e = b) (n : ℕ) :
    (homotopyGroupHom (N := Fin (n + 1)) (x := (⟨e, he⟩ : Fibre p b)) (y := e)
        (fibreIncl p b) rfl).range =
      (homotopyGroupHom (N := Fin (n + 1)) p he).ker :=
  FibrationExactness.pi_range_eq_ker p he
    (serreCubePairBridge p (Fin (n + 1)) (hserre (n + 1)))

end HomotopyLifting
