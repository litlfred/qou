import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge
import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge.BindingFreeEnergyEqZeroIff
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceMultiplicative

/-!
# `ArchimedeanTraceBridge`, step 5 of 6: `bindingFreeEnergy_pos_iff`

Split from `QOU.Transcendental.MassTheory.ArchimedeanTraceBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 bindingFreeEnergy_pos_iff
-/

namespace QOU.Mass.ArchimedeanTraceBridge
open Finset

/-- **A bound state has positive binding iff its interaction factor is below one.** With the
mass-deficit sign convention, `bindingFreeEnergy I > 0 ↔ I < 1`: the assembly amplitude is
*suppressed* relative to independent constituents exactly when the state is bound. -/
theorem bindingFreeEnergy_pos_iff (I : ℝ) (hI : 0 < I) :
    0 < bindingFreeEnergy I ↔ I < 1 := by
  unfold bindingFreeEnergy freeEnergy
  rw [neg_pos]
  exact Real.log_neg_iff hI
end QOU.Mass.ArchimedeanTraceBridge
