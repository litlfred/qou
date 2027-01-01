import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Tactic.NoncommRing

/-!
# The normalised invariant one-form of a left-invariant derivation

Let `A` be a Hopf algebra over a commutative ring `R` and `D : A → A` an `R`-linear map that is
left-invariant, `Δ ∘ D = (id ⊗ D) ∘ Δ`. The elements of `A ⊗ A` are written `∑ a ⊗ b`, read as
the one-form `∑ a · db`. Contraction with `D` is `contract D : a ⊗ b ↦ a · D b`.

* `contract_invariantForm`: the form `∑ S(y₁) ⊗ y₂` contracts to the scalar `ε(D y)`.
* `exists_normalised_form`: if `ε(D y) = 1` for some `y`, a form with contraction `1` exists.
* `exists_normalised_invariantForm_iff`: an invariant form with contraction `1` exists if and
  only if (for `R → A` injective) `ε ∘ D` takes the value `1`.
* `not_exists_normalised_of_zero`: for `D = 0` no form has contraction `1` when `A` is non-trivial.
* `normalised_unique_iff`: among the forms of a given submodule `W`, a normalised one is unique
  if and only if no non-zero form of `W` contracts to `0`.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace InvariantConnectionForm

variable {R A : Type*} [CommRing R] [Ring A] [HopfAlgebra R A]

/-- Contraction of the one-form `∑ a · db` with the vector field `D`. -/
noncomputable def contract (D : A →ₗ[R] A) : A ⊗[R] A →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ D.lTensor A

@[simp] theorem contract_tmul (D : A →ₗ[R] A) (a b : A) :
    contract D (a ⊗ₜ[R] b) = a * D b := by
  simp [contract]

/-- The exact form `db = 1 ⊗ b - b ⊗ 1` contracts to `D b`, when `D` kills the unit. -/
theorem contract_exact (D : A →ₗ[R] A) (h1 : D 1 = 0) (b : A) :
    contract D (1 ⊗ₜ[R] b - b ⊗ₜ[R] 1) = D b := by
  simp [h1]

/-- The invariant form `∑ S(y₁) · dy₂`. -/
noncomputable def invariantForm : A →ₗ[R] A ⊗[R] A :=
  (HopfAlgebra.antipode R (A := A)).rTensor A ∘ₗ Coalgebra.comul

/-- Left invariance of `D`: `Δ ∘ D = (id ⊗ D) ∘ Δ`. -/
def LeftInvariant (D : A →ₗ[R] A) : Prop :=
  Coalgebra.comul ∘ₗ D = D.lTensor A ∘ₗ (Coalgebra.comul (R := R) (A := A))

/-- **The invariant form contracts to a scalar**: `∑ S(y₁) · D y₂ = ε(D y)`. -/
theorem contract_invariantForm {D : A →ₗ[R] A} (hD : LeftInvariant D) (y : A) :
    contract D (invariantForm (R := R) y) =
      algebraMap R A (Coalgebra.counit (R := R) (D y)) := by
  have h1 : D.lTensor A ∘ₗ (HopfAlgebra.antipode R (A := A)).rTensor A
      = (HopfAlgebra.antipode R (A := A)).rTensor A ∘ₗ D.lTensor A := by
    rw [LinearMap.lTensor_comp_rTensor, LinearMap.rTensor_comp_lTensor]
  have h2 := LinearMap.congr_fun h1 (Coalgebra.comul (R := R) y)
  have h3 := LinearMap.congr_fun hD y
  simp only [LinearMap.comp_apply] at h2 h3
  simp only [contract, invariantForm, LinearMap.comp_apply]
  rw [h2, ← h3]
  exact HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) (D y)

/-- **Existence.** If `ε(D y) = 1` then `∑ S(y₁) · dy₂` is a normalised form. -/
theorem exists_normalised_form {D : A →ₗ[R] A} (hD : LeftInvariant D) {y : A}
    (hy : Coalgebra.counit (R := R) (D y) = 1) :
    ∃ θ : A ⊗[R] A, contract D θ = 1 :=
  ⟨invariantForm (R := R) y, by rw [contract_invariantForm hD, hy, map_one]⟩

/-- An invariant form that is normalised exists exactly when `ε ∘ D` takes the value `1`. -/
theorem exists_normalised_invariantForm_iff {D : A →ₗ[R] A} (hD : LeftInvariant D)
    (hinj : Function.Injective (algebraMap R A)) :
    (∃ y : A, contract D (invariantForm (R := R) y) = 1) ↔
      ∃ y : A, Coalgebra.counit (R := R) (D y) = 1 := by
  refine exists_congr fun y => ?_
  rw [contract_invariantForm hD, ← map_one (algebraMap R A), hinj.eq_iff]

/-- With the zero vector field (a trivial torus) no form is normalised. -/
theorem not_exists_normalised_of_zero [Nontrivial A] :
    ¬ ∃ θ : A ⊗[R] A, contract (0 : A →ₗ[R] A) θ = 1 := by
  rintro ⟨θ, h⟩
  have : contract (0 : A →ₗ[R] A) = 0 := by ext a b; simp
  simp [this] at h

/-- **Uniqueness.** Let `W` be the allowed forms and `θ ∈ W` a normalised one. It is the only one
exactly when no non-zero allowed form is horizontal (contracts to `0`). -/
theorem normalised_unique_iff {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N] (ι : M →ₗ[R] N) (W : Submodule R M) {θ : M} (hθ : θ ∈ W) :
    (∀ θ' ∈ W, ι θ' = ι θ → θ' = θ) ↔ ∀ β ∈ W, ι β = 0 → β = 0 := by
  constructor
  · intro h β hβ h0
    have := h (θ + β) (W.add_mem hθ hβ) (by rw [map_add, h0, add_zero])
    simpa using this
  · intro h θ' hθ' he
    exact sub_eq_zero.mp (h _ (W.sub_mem hθ' hθ) (by rw [map_sub, he, sub_self]))

end InvariantConnectionForm
