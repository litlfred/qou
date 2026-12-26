import QOU.Transcendental.MathlibExt.DeterminantNormalisation.ExistsOneLeMulNorm

/-!
# The normalisation of the cone of Hermitian squares by the determinant

Let `A` be a real Banach algebra of finite dimension `d` with a continuous involution.  The function
`N(x) = |det L_x|^(1/d)`, where `L_x` is the left multiplication by `x`, is multiplicative and
smooth on the units, and `N(r) = r` for real `r > 0`.  So it is a homogeneous function on the cone
of the elements `g g*`.  If `N(g g*) = 1`, then the norms of `g` and `g⁻¹` are at most a constant
times `‖g‖ ‖g⁻¹‖`.

* `HermitianSquares.determinantNorm`: the homogeneous function.
* `HermitianSquares.determinantNorm_act_one`: it is `1` at `g g*` if `|det L_g| = 1`.
* `HermitianSquares.exists_norm_unit_le`: the bounds.

Archimedean step: T3 `HermitianSquares.exists_norm_unit_le`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

/-- **The bounds for the normalised units.** -/
theorem exists_norm_unit_le : ∃ C : ℝ, 1 ≤ C ∧
    ∀ g : Aˣ, ‖(((determinantNorm hd).unit g : Aˣ) : A)‖ ≤ C * weight g ∧
      ‖((((determinantNorm hd).unit g)⁻¹ : Aˣ) : A)‖ ≤ C * weight g := by
  obtain ⟨C, hC, h⟩ := exists_one_le_mul_norm (A := A)
  refine ⟨C, hC, fun g => ?_⟩
  have h₁ := modulus_unit hd g
  have h₂ : modulus ℝ ((determinantNorm hd).unit g)⁻¹ = 1 := by
    have h₃ := modulus_mul (R := ℝ) ((determinantNorm hd).unit g) ((determinantNorm hd).unit g)⁻¹
    rw [h₁, one_mul, mul_inv_cancel, modulus, Units.val_one, LinearMap.mulLeft_one,
        LinearMap.det_id,
      abs_one] at h₃
    exact h₃.symm
  have hw : weight ((determinantNorm hd).unit g) = weight g := weight_scalarUnit_mul _ g
  rw [← hw, weight]
  constructor
  · rw [mul_left_comm]
    exact le_mul_of_one_le_right (norm_nonneg _) (h _ h₂)
  · rw [← mul_assoc]
    exact le_mul_of_one_le_left (norm_nonneg _) (h _ h₁)

end MathlibExt.HermitianSquares
