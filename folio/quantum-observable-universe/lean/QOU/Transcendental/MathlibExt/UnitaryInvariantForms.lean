import QOU.Transcendental.MathlibExt.UnitaryInvariantForms.SumUpdateCommutatorOfExpUnit

/-!
# Unitary invariant alternating forms

Let `A` be a finite-dimensional real algebra with a continuous involution.  The value at `1` of an
invariant form on the cone of the elements `g g*` is a continuous alternating form on the space
`E` of self-adjoint elements, fixed by the stabiliser of `1`.  This file rewrites that condition
algebraically: such forms are the alternating forms `α` on `E` with
`α(u v₁ u*, …, u vₙ u*) = α(v₁, …, vₙ)` for each unitary `u`.  They also satisfy the infinitesimal
condition `∑ᵢ α(v₁, …, [x, vᵢ], …, vₙ) = 0` for each `x` with `x* = -x`.

These are the two conditions that define the cochains of the Lie algebra of `A` relative to the
unitary group, restricted to the complement `E` of the skew-adjoint elements.

* `HermitianSquares.isotropyInvariants_iff`: the condition for unitary elements.
* `HermitianSquares.unitaryInvariantsEquiv`: the algebraic description.
* `HermitianSquares.sum_update_commutator_eq_zero`: the infinitesimal condition.

Archimedean step: T3 `HermitianSquares.sum_update_commutator_eq_zero`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable (A F n) in
/-- The alternating forms on the self-adjoint elements that are fixed by the unitary group. -/
def unitaryInvariants : Submodule ℝ (Herm A [⋀^Fin n]→ₗ[ℝ] F) where
  carrier := {α | ∀ u : Aˣ, (u : A) * star (u : A) = 1 →
    ∀ v, α (fun i => sandwich (u : A) (star (u : A)) (v i)) = α v}
  zero_mem' _ _ _ := rfl
  add_mem' h h' u hu v := congrArg₂ (· + ·) (h u hu v) (h' u hu v)
  smul_mem' c _ h u hu v := congrArg (c • ·) (h u hu v)

/-- The values at `1` of the invariant forms are the alternating forms fixed by the unitary
group. -/
noncomputable def unitaryInvariantsEquiv [FiniteDimensional ℝ A] :
    (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 ≃ₗ[ℝ] unitaryInvariants A F n where
  toFun α := ⟨α.1.toAlternatingMap, (isotropyInvariants_iff α.1).1 α.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun α := ⟨{ α.1 with cont := continuous_of_multilinear α.1.toMultilinearMap },
    (isotropyInvariants_iff _).2 α.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The infinitesimal form of invariance under the unitary group. -/
theorem sum_update_commutator_eq_zero {α : Herm A [⋀^Fin n]→L[ℝ] F}
    (hα : α ∈ (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) {x : A}
    (hx : star x = -x) (v : Fin n → Herm A) :
    ∑ i, α (Function.update v i (proj A (x * v i - v i * x))) = 0 :=
  sum_update_commutator_of_expUnit hx v fun t =>
    (isotropyInvariants_iff α).1 hα (expUnit x t) (expUnit_mul_star hx t) v

end MathlibExt.HermitianSquares
