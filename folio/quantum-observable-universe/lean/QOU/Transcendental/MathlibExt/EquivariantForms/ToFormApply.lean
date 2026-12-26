import QOU.Transcendental.MathlibExt.EquivariantForms.IsClosedForms

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space, step 3 of 6: `toForm_apply`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantForms`.

Archimedean step: T3 `EquivariantForms.toForm_apply`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable {b} {a : κ → E →ₗ[ℝ] E} {u : κ → H →L[ℝ] H}

/-- The alternating map of an element. -/
noncomputable def toForm (F : forms b n a u) : E [⋀^Fin n]→ₗ[ℝ] H :=
  { ext b F.1 with map_eq_zero_of_eq' := fun v i j hv hij => F.2.1 v i j hv hij }

theorem toForm_apply (F : forms b n a u) (v : Fin n → E) : toForm F v = ext b F.1 v := rfl

end MathlibExt.EquivariantForms
