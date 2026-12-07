import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Contraction

namespace QOU.CategoricalActionExists

open TensorProduct

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]

/-- Coevaluation `1 ↦ ∑ bᵢ ⊗ bᵢ^∨` of a finite free module, built from a basis. -/
noncomputable def coev (b : Module.Basis ι R M) : M ⊗[R] Module.Dual R M :=
  ∑ i, b i ⊗ₜ b.coord i

/-- The categorical action `ev ∘ swap ∘ (Φ ⊗ id) ∘ coev`. -/
noncomputable def action (b : Module.Basis ι R M) (Φ : Module.End R M) : R :=
  contractLeft R M (TensorProduct.comm R M (Module.Dual R M)
    (TensorProduct.map Φ LinearMap.id (coev b)))

/-- **Existence of the categorical action**: the composite is a scalar and equals
the trace of `Φ`. -/
theorem categorical_action_exists (b : Module.Basis ι R M) (Φ : Module.End R M) :
    action b Φ = LinearMap.trace R M Φ := by
  rw [LinearMap.trace_eq_matrix_trace R b, Matrix.trace]
  simp [action, coev, map_sum, LinearMap.toMatrix_apply]

end QOU.CategoricalActionExists
