import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.Core.LDLNegativePivotSubspace — negative pivots span a negative subspace

The certified upper bounds for the H₂⁺ rovibrational levels (issue 14736,
`computations/probes/h2plus/certify_c3_levels.py`) factor the exact rational matrix of
`H − E S` on a finite trial space as `L D Lᵀ` and count the negative pivots `dᵢ < 0`. In the
coordinates `c(x) = Lᵀ x` the quadratic form is `Q(x) = ∑ᵢ dᵢ c(x)ᵢ²`, and `L` unit triangular
gives a right inverse `b` of `c` (`b = L⁻ᵀ`). This file proves the algebraic half of the
certificate over an ordered commutative ring, with the coordinate change as plain functions
(no `Matrix`, no field):

* `quadForm_neg_of_negPivots` — for every nonzero `y` supported on the negative pivots,
  `Q(b y) < 0`;
* `coords_injective_on_image` — `c (b y) = y`, so `y ↦ b y` is injective and the negative
  pivots give a subspace of that dimension on which the form is negative definite.

The analytic half, that a `(k+1)`-dimensional space of trial functions on which `H − E` is
negative definite forces `λ_k ≤ E`, is the min–max principle (Reed–Simon IV, Theorem XIII.1),
cited and not formalised here.

## Results (no axiom, no `sorry`)
-/

namespace QOU.Core.LDLNegativePivotSubspace

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {n : Type*} [Fintype n]

/-- The diagonalised quadratic form `Q(x) = ∑ᵢ dᵢ c(x)ᵢ²`. -/
def quadForm (d : n → R) (c : (n → R) → (n → R)) (x : n → R) : R := ∑ i, d i * (c x i) ^ 2

/-- A nonzero `y` supported on the negative pivots has `∑ dᵢ yᵢ² < 0`. -/
theorem pivotSum_neg (d y : n → R) (hy : ∀ i, 0 ≤ d i → y i = 0) (hne : y ≠ 0) :
    ∑ i, d i * y i ^ 2 < 0 := by
  obtain ⟨j, hj⟩ : ∃ j, y j ≠ 0 := by
    by_contra h
    push_neg at h
    exact hne (funext h)
  have hdj : d j < 0 := by
    by_contra h
    exact hj (hy j (not_lt.mp h))
  have hterm : ∀ i ∈ Finset.univ, 0 ≤ -(d i * y i ^ 2) := by
    intro i _
    by_cases hi : 0 ≤ d i
    · simp [hy i hi]
    · have : d i < 0 := lt_of_not_ge hi
      nlinarith [sq_nonneg (y i)]
  have hpos : 0 < ∑ i, -(d i * y i ^ 2) :=
    Finset.sum_pos' hterm ⟨j, Finset.mem_univ _, by nlinarith [pow_pos (sq_pos_of_ne_zero hj) 1]⟩
  have : ∑ i, -(d i * y i ^ 2) = -∑ i, d i * y i ^ 2 := Finset.sum_neg_distrib _
  linarith

theorem quadForm_neg_of_negPivots (d : n → R) (c b : (n → R) → (n → R)) (hcb : ∀ y, c (b y) = y)
    (y : n → R) (hy : ∀ i, 0 ≤ d i → y i = 0) (hne : y ≠ 0) : quadForm d c (b y) < 0 := by
  unfold quadForm
  rw [hcb y]
  exact pivotSum_neg d y hy hne

omit [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Fintype n] in
theorem coords_injective_on_image (c b : (n → R) → (n → R)) (hcb : ∀ y, c (b y) = y) :
    Function.Injective b := fun y y' h => by rw [← hcb y, ← hcb y', h]

end QOU.Core.LDLNegativePivotSubspace
