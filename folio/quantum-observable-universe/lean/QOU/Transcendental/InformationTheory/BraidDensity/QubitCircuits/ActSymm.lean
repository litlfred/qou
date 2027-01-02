import QOU.Transcendental.InformationTheory.BraidDensity.QubitCircuits.ActExch

/-!
# act symm

The order of the two qubits can be exchanged.

One step of `QubitCircuits.lean`.

Archimedean step: T3 `act_symm`
-/

namespace QOU.InformationTheory

open Finset Function

/-- The order of the two qubits can be exchanged. -/
theorem act_symm {m : ℕ} {i j : Fin m} (hij : i ≠ j) (U : unitary (Two →L[ℂ] Two)) :
    act j i U = act i j (exch * U * exch) := by
  funext ψ
  refine PiLp.ext fun x => ?_
  show _ = U.1 _ (x j, x i)
  refine congrArg (fun φ : Two => U.1 φ (x j, x i)) (PiLp.ext fun b => ?_)
  exact congrArg ψ (update_comm hij.symm _ _ _)

end QOU.InformationTheory
