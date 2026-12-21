import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge
import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge.BindingEqBindingFreeEnergy
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceMultiplicative

/-!
# `ArchimedeanTraceBridge`, step 4 of 6: `bindingFreeEnergy_eq_zero_iff`

Split from `QOU.Transcendental.MassTheory.ArchimedeanTraceBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 bindingFreeEnergy_eq_zero_iff
-/

namespace QOU.Mass.ArchimedeanTraceBridge
open Finset

/-- **Binding vanishes exactly at independence.** For a positive interaction factor, the binding
free energy is zero iff the assembly amplitude factorises (`I = 1`, no interaction). Binding is
purely the connected part — the free-energy form of `binding_indep_of_self`. -/
theorem bindingFreeEnergy_eq_zero_iff (I : ℝ) (hI : 0 < I) :
    bindingFreeEnergy I = 0 ↔ I = 1 := by
  unfold bindingFreeEnergy freeEnergy
  rw [neg_eq_zero, Real.log_eq_zero]
  constructor
  · rintro (h | h | h)
    · exact absurd h (ne_of_gt hI)
    · exact h
    · linarith
  · intro h; right; left; exact h
end QOU.Mass.ArchimedeanTraceBridge
