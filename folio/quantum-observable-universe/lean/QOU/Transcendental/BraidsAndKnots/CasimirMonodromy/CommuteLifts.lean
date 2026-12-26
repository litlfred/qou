import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsIntertwine

/-!
# What commutes with `𝔤𝔩_{k+1}` commutes with the Tits lifts and the residues

* **`commute_gens`**: an operator that commutes with a finite-dimensional action of `𝔤𝔩_{k+1}` commutes with the Tits lifts and with the residues of the Casimir connection.

*Proof.* The two families are made from the action by exponentials and products. ∎

Archimedean step: T3 `commute_gens`
-/

set_option autoImplicit false

namespace KZHolonomy

variable {k : ℕ}

theorem commute_gens {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (k + 1) → Fin (k + 1) → Module.End ℂ V} {L : Module.End ℂ V}
    (h : ∀ a b, Commute L (x a b)) (i : Fin k ⊕ Fin k) : Commute L (liftsAndResidues x i) := by
  rcases i with j | j
  · exact LinearMap.ext fun v => titsEnd_intertwine (fun v => LinearMap.congr_fun (h _ _).eq v) (fun v => LinearMap.congr_fun (h _ _).eq v) v
  · exact ((h _ _).mul_right (h _ _)).add_right ((h _ _).mul_right (h _ _))

end KZHolonomy
