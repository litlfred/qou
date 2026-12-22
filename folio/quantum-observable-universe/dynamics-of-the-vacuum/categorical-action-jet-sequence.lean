import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# prop:categorical-action-jet-sequence

Trace additivity along one jet step. Let `M₁` (the truncation `A≤J`) and `M₂` (the
graded piece of degree `J+1`) be finite free modules over a commutative ring `R`, and
let `Φ` be an endomorphism of `M₁ × M₂` (the truncation `A≤J+1`) that preserves `M₁`.
Then `tr Φ = tr (Φ on M₁) + tr (Φ on M₂)`, the second term being the induced map on
the quotient. So the truncated actions `S_J = tr(Φ on A≤J)` satisfy
`S_{J+1} = S_J + tr(Φ on gr_{J+1})`: they change with `J` unless `Φ` has trace zero on
the new piece.

LaTeX: `\label{prop:categorical-action-jet-sequence}`
-/

namespace QOU.DynamicsOfTheVacuum.ActionJet

open LinearMap

variable {R M₁ M₂ : Type*} [CommRing R]
  [AddCommGroup M₁] [Module R M₁] [Module.Free R M₁] [Module.Finite R M₁]
  [AddCommGroup M₂] [Module R M₂] [Module.Free R M₂] [Module.Finite R M₂]

/-- A block upper-triangular endomorphism of `M₁ × M₂`: `a` on `M₁`, `d` on the
quotient `M₂`, and an off-diagonal part `b : M₂ → M₁`. Every endomorphism preserving
`M₁` has this form. -/
def blockTri (a : M₁ →ₗ[R] M₁) (b : M₂ →ₗ[R] M₁) (d : M₂ →ₗ[R] M₂) :
    (M₁ × M₂) →ₗ[R] (M₁ × M₂) :=
  prodMap a d + (inl R M₁ M₂) ∘ₗ b ∘ₗ (snd R M₁ M₂)

/-- One jet step: `tr Φ = tr a + tr d`; the off-diagonal part contributes nothing. -/
theorem trace_blockTri (a : M₁ →ₗ[R] M₁) (b : M₂ →ₗ[R] M₁) (d : M₂ →ₗ[R] M₂) :
    trace R _ (blockTri a b d) = trace R _ a + trace R _ d := by
  have hoff : trace R _ ((inl R M₁ M₂) ∘ₗ (b ∘ₗ (snd R M₁ M₂))) = 0 := by
    rw [trace_comp_comm', comp_assoc, snd_comp_inl, comp_zero, map_zero]
  simp only [blockTri, map_add, trace_prodMap', hoff, add_zero]

end QOU.DynamicsOfTheVacuum.ActionJet
