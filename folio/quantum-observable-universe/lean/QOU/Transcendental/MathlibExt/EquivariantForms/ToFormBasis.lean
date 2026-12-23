import QOU.Transcendental.MathlibExt.EquivariantForms.ToFormApply

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space, step 4 of 6: `toForm_basis`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantForms`.

Archimedean step: T3 `EquivariantForms.toForm_basis`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable {b} {a : κ → E →ₗ[ℝ] E} {u : κ → H →L[ℝ] H}

theorem toForm_basis (F : forms b n a u) (x : Fin n → β) :
    toForm F (fun i => b (x i)) = F.1 x := ext_basis b F.1 x

end MathlibExt.EquivariantForms
