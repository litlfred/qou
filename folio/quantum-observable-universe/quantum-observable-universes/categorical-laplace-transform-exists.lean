import Mathlib.LinearAlgebra.Trace

namespace QOU.CategoricalLaplaceExists

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The categorical Laplace transform at a fixed `s`: `f ↦ tr_M(E_s ∘ f)`, where
`E_s` is the action of the grouplike `exp_q(-s·)` on `A`. -/
noncomputable def laplace (E : Module.End R M) : Module.End R M →ₗ[R] R :=
  LinearMap.trace R M ∘ₗ LinearMap.mulLeft R E

/-- **Existence of the categorical Laplace transform**: for each `s` the value
`tr_M(E_s ∘ f)` is a well-defined scalar and is linear in `f`. -/
theorem categorical_laplace_exists (E : Module.End R M) :
    ∃ L : Module.End R M →ₗ[R] R, ∀ f, L f = LinearMap.trace R M (E * f) :=
  ⟨laplace E, fun _ => rfl⟩

theorem laplace_add (E f g : Module.End R M) :
    laplace E (f + g) = laplace E f + laplace E g := map_add _ _ _

theorem laplace_smul (E f : Module.End R M) (c : R) :
    laplace E (c • f) = c * laplace E f := by simp [laplace]

end QOU.CategoricalLaplaceExists
