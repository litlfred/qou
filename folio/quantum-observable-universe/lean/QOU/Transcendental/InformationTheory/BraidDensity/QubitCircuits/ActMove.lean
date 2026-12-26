import QOU.Transcendental.InformationTheory.BraidDensity.QubitCircuits.ActSymm

/-!
# act move

An exchange of neighbours moves a gate by one place.

One step of `QubitCircuits.lean`.

Archimedean step: T3 `act_move`
-/

namespace QOU.InformationTheory

open Finset Function

/-- An exchange of neighbours moves a gate by one place. -/
theorem act_move {m : ℕ} {i j k : Fin m} (hij : i ≠ j) (hik : i ≠ k) (hkj : k ≠ j)
    (U : unitary (Two →L[ℂ] Two)) (ψ : Reg m) :
    act k j exch (act i k U (act k j exch ψ)) = act i j U ψ := by
  ext x
  rw [act_exch hkj]
  show U.1 _ ((x ∘ Equiv.swap k j) i, (x ∘ Equiv.swap k j) k) = U.1 _ (x i, x j)
  rw [comp_apply, comp_apply, Equiv.swap_apply_of_ne_of_ne hik hij, Equiv.swap_apply_left]
  refine congrArg (fun φ : Two => U.1 φ (x i, x j)) (PiLp.ext fun b => ?_)
  show act k j exch ψ _ = ψ _
  rw [act_exch hkj]
  refine congrArg ψ.ofLp ?_
  funext l
  show update (update (x ∘ Equiv.swap k j) i b.1) k b.2 (Equiv.swap k j l) =
    update (update x i b.1) j b.2 l
  by_cases hj : l = j
  · subst hj; rw [Equiv.swap_apply_right, update_self, update_self]
  by_cases hk : l = k
  · subst hk
    rw [Equiv.swap_apply_left, update_of_ne hkj.symm, update_of_ne hij.symm, comp_apply,
      Equiv.swap_apply_right, update_of_ne hj, update_of_ne hik.symm]
  · rw [Equiv.swap_apply_of_ne_of_ne hk hj, update_of_ne hk, update_of_ne hj]
    by_cases hi : l = i
    · subst hi; rw [update_self, update_self]
    · rw [update_of_ne hi, update_of_ne hi, comp_apply, Equiv.swap_apply_of_ne_of_ne hk hj]

end QOU.InformationTheory
