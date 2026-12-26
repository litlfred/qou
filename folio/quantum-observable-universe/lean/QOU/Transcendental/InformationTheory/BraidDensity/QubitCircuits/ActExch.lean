import QOU.Transcendental.InformationTheory.BraidDensity.Placement
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# act exch

One step of `QubitCircuits.lean`.

Archimedean step: T3 `act_exch`
-/

namespace QOU.InformationTheory

open Finset Function

/-- The states of `m` qubits. -/
abbrev Reg (m : ℕ) := EuclideanSpace ℂ (Fin m → Fin 2)

/-- The states of two qubits. -/
abbrev Two := EuclideanSpace ℂ (Fin 2 × Fin 2)

/-- The gate `U` on the qubits `i` and `j`. -/
noncomputable def act {m : ℕ} (i j : Fin m) (U : unitary (Two →L[ℂ] Two)) (ψ : Reg m) : Reg m :=
  WithLp.toLp 2 fun x => U.1 (restr (fun b : Fin 2 × Fin 2 => update (update x i b.1) j b.2) ψ) (x i, x j)

/-- The exchange of two qubits. -/
noncomputable def exch : unitary (Two →L[ℂ] Two) :=
  ⟨LinearMap.toContinuousLinearMap
    { toFun := restr Prod.swap, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }, by
    have h : ∀ v w : Two, inner ℂ (restr Prod.swap v) w = inner ℂ v (restr Prod.swap w) := by
      intro v w
      rw [PiLp.inner_apply, PiLp.inner_apply, ← (Equiv.prodComm (Fin 2) (Fin 2)).sum_comp]
      rfl
    set S : Two →L[ℂ] Two := LinearMap.toContinuousLinearMap
      { toFun := restr Prod.swap, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have h1 : star S = S := ((ContinuousLinearMap.eq_adjoint_iff S S).2 h).symm
    have h2 : S * S = 1 := ContinuousLinearMap.ext fun _ => rfl
    exact Unitary.mem_iff.2 ⟨by rw [h1, h2], by rw [h1, h2]⟩⟩

theorem act_exch {m : ℕ} {i j : Fin m} (hij : i ≠ j) (ψ : Reg m) (x : Fin m → Fin 2) :
    act i j exch ψ x = ψ (x ∘ Equiv.swap i j) := by
  show ψ (update (update x i (x j)) j (x i)) = _
  refine congrArg ψ.ofLp ?_
  funext k
  rw [comp_apply]
  by_cases hj : k = j
  · subst hj; rw [update_self, Equiv.swap_apply_right]
  · rw [update_of_ne hj]
    by_cases hi : k = i
    · subst hi; rw [update_self, Equiv.swap_apply_left]
    · rw [update_of_ne hi, Equiv.swap_apply_of_ne_of_ne hi hj]

end QOU.InformationTheory
