import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge
import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge.FreeEnergyProd
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceMultiplicative

/-!
# `ArchimedeanTraceBridge`, step 3 of 6: `binding_eq_bindingFreeEnergy`

Split from `QOU.Transcendental.MassTheory.ArchimedeanTraceBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_eq_bindingFreeEnergy
-/

namespace QOU.Mass.ArchimedeanTraceBridge
open Finset

/-- **The self/mutual partition, lifted to the multiplicative trace.** If the assembly amplitude is
`(∏ Tᵢ) · I` (constituent self-traces times the interaction factor), the observable free energy
splits as `Σ Eᵢ + log I`, so the mass-deficit binding `Σ Eᵢ − E_assembly` equals `−log I =
bindingFreeEnergy I`. This is `SelfMutualPartition.binding_eq_neg_mutualEnergy` DERIVED at the
Markov-trace level: the additivity is a consequence of trace multiplicativity, not an assumption. -/
theorem binding_eq_bindingFreeEnergy {ι : Type*} (s : Finset ι) (T : ι → ℝ) (I : ℝ)
    (hT : ∀ i ∈ s, 0 < T i) (hI : 0 < I) :
    (∑ i ∈ s, freeEnergy (T i)) - freeEnergy ((∏ i ∈ s, T i) * I) = bindingFreeEnergy I := by
  unfold bindingFreeEnergy
  rw [freeEnergy_connectedSum (∏ i ∈ s, T i) I (Finset.prod_pos hT) hI, freeEnergy_prod s T hT]
  ring
end QOU.Mass.ArchimedeanTraceBridge
