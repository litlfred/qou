import QOU.Transcendental.InformationTheory.BraidDensity.Placement.SumRestrAdd

/-!
# sum norm restr

The norm of a vector from its parts on the contexts.

One step of `Placement.lean`.

Archimedean step: T3 `sum_norm_restr`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

/-- The norm of a vector from its parts on the contexts. -/
theorem sum_norm_restr (e : R ≃ Y × β) (ψ : EuclideanSpace ℂ R) :
    ∑ y, ‖restr (fun b => e.symm (y, b)) ψ‖ ^ 2 = ‖ψ‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq ψ, ← e.symm.sum_comp, Fintype.sum_prod_type]
  exact sum_congr rfl fun y _ => EuclideanSpace.norm_sq_eq _

end QOU.InformationTheory
