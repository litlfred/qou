import QOU.Transcendental.MathlibExt.ExactInvariantForm.RepConst

/-!
# An invariant form with a square-integrable primitive is zero, step 2 of 3: `inner_derivClass_const`

The overview is in `QOU.Transcendental.MathlibExt.ExactInvariantForm`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.inner_derivClass_const`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]

namespace IsSquareIntegrable

variable {ξ : smoothForms E (cone A) n} (h : IsSquareIntegrable Λ ν ξ)
include h

/-- The derivatives of the components along the group are orthogonal to the constants. -/
theorem inner_derivClass_const (v : Fin n → Herm A) (x : Herm A) (w : E) :
    ⟪h.derivClass v x, Lp.const 2 ν w⟫_ℝ = 0 := by
  have ho : ∀ y : A, IsUnit y → orbit (rep Aˣ E ν 2) (Lp.const 2 ν w) y = Lp.const 2 ν w := by
    rintro y ⟨g, rfl⟩
    rw [orbit_coe, rep_const]
  have hs : Lp.const 2 ν w ∈ smoothVectors (rep Aˣ E ν 2) :=
    (contDiffOn_const (c := Lp.const 2 ν w)).congr fun y hy => ho y hy
  have h₁ := h.inner_lieHom v x ⟨_, hs⟩
  have h₂ : (lieHom (rep Aˣ E ν 2) x ⟨_, hs⟩ : Lp E 2 ν) = 0 := by
    rw [coe_lieHom, Filter.EventuallyEq.fderiv_eq (f₁ := orbit (rep Aˣ E ν 2) (Lp.const 2 ν w))
      (f := fun _ => Lp.const 2 ν w), fderiv_fun_const]
    · rfl
    · filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y hy using ho y hy
  rw [h₂, inner_zero_right] at h₁
  exact neg_eq_zero.1 h₁.symm

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
