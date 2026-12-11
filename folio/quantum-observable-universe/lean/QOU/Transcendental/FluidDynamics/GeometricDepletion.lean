import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Data.Real.Sqrt
import QOU.Core.GeometricDepletion

/-!
# GeometricDepletion: the archimedean step

The algebraic part of this module lives in `QOU.Core.GeometricDepletion` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `abs_depletionKernel_le_unit` (kept with it, because their statements or proofs are analytic or use it: `dot_self_nonneg`, `dot_sq_le`, `triple_sq_le`, `triple_sq_le_sub`, `depletionKernel_sq_le`, `depletionKernel_sq_le_cross_unit`, `cross_sq_le_sub_unit`, `cross_sq_le_add_unit`, `depletionKernel_sq_le_unit_sub`, `depletionKernel_sq_le_unit_add`, `euclidNorm`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 abs_depletionKernel_le_unit
-/
namespace QOU.FluidDynamics.GeometricDepletion

open Matrix

section Algebra

variable {R : Type*} [CommRing R]

end Algebra

section Bounds

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem dot_self_nonneg (v : Fin 3 → R) : 0 ≤ v ⬝ᵥ v := by
  simp only [dotProduct, Fin.sum_univ_three]
  nlinarith [mul_self_nonneg (v 0), mul_self_nonneg (v 1), mul_self_nonneg (v 2)]

/-- Cauchy–Schwarz for the dot product on `Fin 3 → R`. -/
theorem dot_sq_le (a b : Fin 3 → R) : (a ⬝ᵥ b) ^ 2 ≤ (a ⬝ᵥ a) * (b ⬝ᵥ b) := by
  have h := dot_self_nonneg (a ⨯₃ b)
  rw [cross_dot_self] at h
  linarith

/-- `det(e₁, e₂, e₃)² ≤ |e₁|² |e₂ × e₃|²`. -/
theorem triple_sq_le (e₁ e₂ e₃ : Fin 3 → R) :
    triple e₁ e₂ e₃ ^ 2 ≤ (e₁ ⬝ᵥ e₁) * ((e₂ ⨯₃ e₃) ⬝ᵥ (e₂ ⨯₃ e₃)) :=
  dot_sq_le _ _

/-- Hadamard in dimension 3, with the depletion shift:
`det(e₁, e₂, e₃)² ≤ |e₁|² |e₂|² |e₃ - e₂|²`. -/
theorem triple_sq_le_sub (e₁ e₂ e₃ : Fin 3 → R) :
    triple e₁ e₂ e₃ ^ 2 ≤ (e₁ ⬝ᵥ e₁) * ((e₂ ⬝ᵥ e₂) * ((e₃ - e₂) ⬝ᵥ (e₃ - e₂))) := by
  rw [triple_sub_second]
  refine (triple_sq_le _ _ _).trans ?_
  apply mul_le_mul_of_nonneg_left _ (dot_self_nonneg e₁)
  rw [cross_dot_self]
  nlinarith [sq_nonneg (e₂ ⬝ᵥ (e₃ - e₂))]

/-- Homogeneous Lipschitz-type bound on the depletion kernel:
`D(e₁, e₂, e₃)² ≤ |e₁|⁴ |e₂|² |e₃|² |e₃ - e₂|²`. -/
theorem depletionKernel_sq_le (e₁ e₂ e₃ : Fin 3 → R) :
    depletionKernel e₁ e₂ e₃ ^ 2 ≤
      (e₁ ⬝ᵥ e₁) * (e₃ ⬝ᵥ e₃) *
        ((e₁ ⬝ᵥ e₁) * ((e₂ ⬝ᵥ e₂) * ((e₃ - e₂) ⬝ᵥ (e₃ - e₂)))) := by
  rw [depletionKernel, mul_pow]
  exact mul_le_mul (dot_sq_le e₁ e₃) (triple_sq_le_sub e₁ e₂ e₃) (sq_nonneg _)
    (mul_nonneg (dot_self_nonneg _) (dot_self_nonneg _))

/-- Sharp unit form: for unit `e₁, e₃`, `D² ≤ |e₂ × e₃|²`, which for unit `e₂`
is `sin² ∠(e₂, e₃)`. -/
theorem depletionKernel_sq_le_cross_unit (e₁ e₂ e₃ : Fin 3 → R)
    (h₁ : e₁ ⬝ᵥ e₁ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    depletionKernel e₁ e₂ e₃ ^ 2 ≤ (e₂ ⨯₃ e₃) ⬝ᵥ (e₂ ⨯₃ e₃) := by
  have hc := dot_sq_le e₁ e₃
  rw [h₁, h₃, one_mul] at hc
  have ht := triple_sq_le e₁ e₂ e₃
  rw [h₁, one_mul] at ht
  rw [depletionKernel, mul_pow]
  calc (e₁ ⬝ᵥ e₃) ^ 2 * triple e₁ e₂ e₃ ^ 2
      ≤ 1 * triple e₁ e₂ e₃ ^ 2 := mul_le_mul_of_nonneg_right hc (sq_nonneg _)
    _ ≤ (e₂ ⨯₃ e₃) ⬝ᵥ (e₂ ⨯₃ e₃) := by rw [one_mul]; exact ht

/-- For unit vectors, `|e₂ × e₃|² ≤ |e₃ - e₂|²`. -/
theorem cross_sq_le_sub_unit (e₂ e₃ : Fin 3 → R)
    (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    (e₂ ⨯₃ e₃) ⬝ᵥ (e₂ ⨯₃ e₃) ≤ (e₃ - e₂) ⬝ᵥ (e₃ - e₂) := by
  rw [cross_dot_self, h₂, h₃]
  simp only [dotProduct_sub, sub_dotProduct, h₂, h₃, dotProduct_comm e₃ e₂]
  nlinarith [sq_nonneg (1 - e₂ ⬝ᵥ e₃)]

/-- For unit vectors, `|e₂ × e₃|² ≤ |e₃ + e₂|²`. -/
theorem cross_sq_le_add_unit (e₂ e₃ : Fin 3 → R)
    (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    (e₂ ⨯₃ e₃) ⬝ᵥ (e₂ ⨯₃ e₃) ≤ (e₃ + e₂) ⬝ᵥ (e₃ + e₂) := by
  rw [cross_dot_self, h₂, h₃]
  simp only [dotProduct_add, add_dotProduct, h₂, h₃, dotProduct_comm e₃ e₂]
  nlinarith [sq_nonneg (1 + e₂ ⬝ᵥ e₃)]

/-- Unit-vector depletion: `D(e₁, e₂, e₃)² ≤ |e₃ - e₂|²`. -/
theorem depletionKernel_sq_le_unit_sub (e₁ e₂ e₃ : Fin 3 → R)
    (h₁ : e₁ ⬝ᵥ e₁ = 1) (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    depletionKernel e₁ e₂ e₃ ^ 2 ≤ (e₃ - e₂) ⬝ᵥ (e₃ - e₂) :=
  (depletionKernel_sq_le_cross_unit e₁ e₂ e₃ h₁ h₃).trans (cross_sq_le_sub_unit e₂ e₃ h₂ h₃)

/-- Unit-vector depletion, anti-aligned side: `D(e₁, e₂, e₃)² ≤ |e₃ + e₂|²`. -/
theorem depletionKernel_sq_le_unit_add (e₁ e₂ e₃ : Fin 3 → R)
    (h₁ : e₁ ⬝ᵥ e₁ = 1) (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    depletionKernel e₁ e₂ e₃ ^ 2 ≤ (e₃ + e₂) ⬝ᵥ (e₃ + e₂) :=
  (depletionKernel_sq_le_cross_unit e₁ e₂ e₃ h₁ h₃).trans (cross_sq_le_add_unit e₂ e₃ h₂ h₃)

end Bounds

section Real

/-- Euclidean norm on `Fin 3 → ℝ` (the ambient `‖·‖` on this type is the sup
norm, so the Euclidean one is written out). -/
noncomputable def euclidNorm (v : Fin 3 → ℝ) : ℝ := Real.sqrt (v ⬝ᵥ v)

/-- **Pointwise geometric depletion.** For unit vectors,
`|D(e₁, e₂, e₃)| ≤ min(‖e₃ - e₂‖, ‖e₃ + e₂‖)` in the Euclidean norm. This is
the kernel-level reason a direction field that is Lipschitz *as a line field*
depletes vortex stretching. -/
theorem abs_depletionKernel_le_unit (e₁ e₂ e₃ : Fin 3 → ℝ)
    (h₁ : e₁ ⬝ᵥ e₁ = 1) (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    |depletionKernel e₁ e₂ e₃| ≤ min (euclidNorm (e₃ - e₂)) (euclidNorm (e₃ + e₂)) :=
  le_min (Real.abs_le_sqrt (depletionKernel_sq_le_unit_sub e₁ e₂ e₃ h₁ h₂ h₃))
    (Real.abs_le_sqrt (depletionKernel_sq_le_unit_add e₁ e₂ e₃ h₁ h₂ h₃))

end Real

end QOU.FluidDynamics.GeometricDepletion
