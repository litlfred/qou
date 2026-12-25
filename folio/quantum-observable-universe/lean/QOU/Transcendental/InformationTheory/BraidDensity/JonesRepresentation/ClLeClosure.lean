import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.BraidRepSigma

/-!
# Cl le closure

The closed commutator subgroup lies in the closure of the image of the braid group.

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `Cl_le_closure`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Relations

variable {V : Type*} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- The closed commutator subgroup lies in the closure of the image of the braid group. -/
theorem Cl_le_closure (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) (n : ℕ) :
    Cl B (n + 1) ≤ (braidRep B hB n).range.topologicalClosure := by
  have h : Grp B (n + 1) ≤ (braidRep B hB n).range := (Subgroup.closure_le _).2 (by
    rintro _ ⟨i, rfl⟩; exact ⟨σ i, braidRep_σ B hB n i⟩)
  refine Subgroup.topologicalClosure_minimal _ ((Subgroup.commutator_le.2 fun x hx y hy => ?_).trans
    (Subgroup.le_topologicalClosure _)) (Subgroup.isClosed_topologicalClosure _)
  rw [commutatorElement_def]
  exact mul_mem (mul_mem (mul_mem (h hx) (h hy)) (inv_mem (h hx))) (inv_mem (h hy))

end Relations

end QOU.PathTower
