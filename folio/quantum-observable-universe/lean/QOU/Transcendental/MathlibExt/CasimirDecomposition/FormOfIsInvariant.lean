import QOU.Transcendental.MathlibExt.CasimirDecomposition.FormOfBasis

/-!
# Exact and coexact forms with values in an orthogonal representation, step 3 of 14: `formOf_isInvariant`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.formOf_isInvariant`
-/

namespace MathlibExt.CasimirDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable {P : Submodule ℝ A} [Fintype β] {b : Module.Basis β ℝ P} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → P ≃ₗ[ℝ] P}

omit [CompleteSpace A] in
theorem formOf_isInvariant (F : smooth π b n fun k => (a k : P →ₗ[ℝ] P)) :
    IsInvariant a (formOf F) := fun k v => Subtype.ext (F.1.2.2 k v)

end MathlibExt.CasimirDecomposition
