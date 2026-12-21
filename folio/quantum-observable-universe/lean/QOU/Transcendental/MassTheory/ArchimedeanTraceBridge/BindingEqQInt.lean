import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge
import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge.BindingFreeEnergyPosIff
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceMultiplicative

/-!
# `ArchimedeanTraceBridge`, step 6 of 6: `binding_eq_qInt`

Split from `QOU.Transcendental.MassTheory.ArchimedeanTraceBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_eq_qInt
-/

namespace QOU.Mass.ArchimedeanTraceBridge
open Finset

/-- **The binding identity with the positivity hypothesis DISCHARGED**, for amplitudes drawn from
the quantum-integer class (constituent self-amplitudes `Tᵢ = [nᵢ]_q`, interaction factor `[m]_q`).
No `0 < T` is assumed: at the substrate `q > 1` positivity is a theorem (`qIntR_pos`). The
mass-deficit binding equals the connected free energy `−log [m]_q`. Only the *multiplicativity* input
— that the assembly amplitude factorises as `(∏ Tᵢ)·[m]_q` — remains carried by the shape of the
statement; that is the Jones-connected-sum theorem, the open formalisation item. -/
theorem binding_eq_qInt {ι : Type*} (s : Finset ι) (q : ℝ) (hq : 1 < q)
    (nT : ι → ℕ) (hnT : ∀ i ∈ s, 0 < nT i) (nI : ℕ) (hnI : 0 < nI) :
    (∑ i ∈ s, freeEnergy (qIntR q (nT i)))
        - freeEnergy ((∏ i ∈ s, qIntR q (nT i)) * qIntR q nI)
      = bindingFreeEnergy (qIntR q nI) :=
  binding_eq_bindingFreeEnergy s (fun i => qIntR q (nT i)) (qIntR q nI)
    (fun i hi => qIntR_pos hq (hnT i hi)) (qIntR_pos hq hnI)
end QOU.Mass.ArchimedeanTraceBridge
