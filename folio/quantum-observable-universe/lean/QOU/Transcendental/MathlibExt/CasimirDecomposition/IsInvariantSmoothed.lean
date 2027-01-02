import QOU.Transcendental.MathlibExt.CasimirDecomposition.CasimirFormMem

/-!
# Exact and coexact forms with values in an orthogonal representation, step 12 of 14: `isInvariant_smoothed`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.isInvariant_smoothed`
-/

namespace MathlibExt.CasimirDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable {P : Submodule ℝ A} [Fintype β] {b : Module.Basis β ℝ P} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → P ≃ₗ[ℝ] P}

variable {K : LieSubalgebra ℝ A} {B : LinearMap.BilinForm ℝ A} {α : Type*} [Fintype α] {y : α → A}

variable [FiniteDimensional ℝ A]

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [CompleteSpace H]
  [IsFiniteMeasureOnCompacts l] [l.IsMulLeftInvariant]

/-- The smoothing of a form with smooth values. -/
noncomputable def smoothed (l : Measure Aˣ) [IsFiniteMeasureOnCompacts l] [l.IsMulLeftInvariant]
    (hπc : ∀ v, Continuous fun g => π g v) (w : Weight U)
    (φ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π) : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π :=
  (((smoothingMap l hπc w).codRestrict (smoothVectors π) fun _ =>
    smoothing_mem hπc _ w.contDiff w.isCompact w.subset w.eq_zero) ∘ₗ
      (smoothVectors π).subtype).compAlternatingMap φ

theorem isInvariant_smoothed [l.IsMulRightInvariant] (hπc : ∀ v, Continuous fun g => π g v)
    (w : Weight U) {φ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π} (hφ : IsInvariant a φ) :
    IsInvariant a (smoothed l hπc w φ) := fun k v => Subtype.ext (by
  change smoothing π l w.f (φ fun i => a k (v i) : smoothVectors π) = _
  rw [hφ]
  exact (smoothing_apply_comm (l := l) hπc w.contDiff.continuous w.isCompact w.subset w.eq_zero
    (w.conj_apply k k.2) _).symm)

end MathlibExt.CasimirDecomposition
