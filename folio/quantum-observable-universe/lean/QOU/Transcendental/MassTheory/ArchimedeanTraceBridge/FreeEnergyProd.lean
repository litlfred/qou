import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceMultiplicative

/-!
# `ArchimedeanTraceBridge`, step 2 of 6: `freeEnergy_prod`

Split from `QOU.Transcendental.MassTheory.ArchimedeanTraceBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 freeEnergy_prod
-/

namespace QOU.Mass.ArchimedeanTraceBridge
open Finset

/-- Extensivity over many constituents: the free energy of a product of positive self-amplitudes is
the sum of the constituent free energies. Rest mass adds over the `A` nucleons. -/
theorem freeEnergy_prod {ι : Type*} (s : Finset ι) (T : ι → ℝ) (hT : ∀ i ∈ s, 0 < T i) :
    freeEnergy (∏ i ∈ s, T i) = ∑ i ∈ s, freeEnergy (T i) := by
  unfold freeEnergy
  exact Real.log_prod s T (fun i hi => ne_of_gt (hT i hi))
end QOU.Mass.ArchimedeanTraceBridge
