import MathlibExt.BringSymmetricLocus
import Mathlib.Tactic.Positivity

/-!
# Positivity: the `S₅`-symmetric points of Bring's Siegel space form one sheet

`BringSymmetricLocus` shows that the `S₅`-invariant complex structures `u(f) = Σ fₖ Mₖ` on
`H₁(Bring)` that preserve the intersection form `ω` form the two-sheeted hyperboloid
`Q(f) = 4`, `f₁ + f₂ + 2f₃ = 0`. A complex structure gives a point of the Siegel space exactly when
the form `v ↦ ω(v, u v)` is positive definite. This file proves (`omega_u_pos_iff`) that, on
`Q(f) = 4`, this holds exactly when `f₀ − 2f₁ − 2f₂ > 0`: one sheet, a copy of the upper
half-plane. So the `S₅`-symmetric points of the Siegel space form one hyperbolic plane.

The proof is an exact sum-of-squares identity (`gram_certificate`). The commutant splits as
`2 × 2` matrices over `ℚ`, with `n = M₂ − M₁` (`n² = 1`) and `x = −2M₀ + M₁ − M₂` (`x² = −5`);
on the eigenvectors of `n` the form `ω(v, u v)` becomes a sum of four binary forms of discriminant
`−Q(f)`, and completing the square in each gives the identity
`120 (f₀ − 2f₁ − 2f₂) ω(v, u v) = Σₖ wₖ ((P aₖ − α bₖ)² + Q(f) bₖ²)`
with integer linear forms `aₖ, bₖ` of `v`, weights `w = (15, 15, 5, 1)`, `P = −f₀ + 2f₁ + 2f₂` and
`α = −f₀ − f₁ + f₂`. It holds over every commutative ring.
-/

set_option autoImplicit false

namespace BringSymmetricLocus

open Finset

variable {R : Type*} [CommRing R]

/-- `ω(v, M v)` is the quadratic form of the table `C M`. -/
theorem omega_op_self (M : Fin 8 → Fin 8 → ℤ) (v : Fin 8 → R) :
    omega v (op M v) = ∑ i, ∑ j, (tmul tC M i j : R) * v i * v j := by
  simp only [omega_apply, op_apply, tmul, Int.cast_sum, Int.cast_mul, mul_sum, sum_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- The tables `C Mₖ`. -/
def gramTab : Fin 4 → Fin 8 → Fin 8 → ℤ :=
  ![![![2, -1, 0, 1, -1, 1, -1, 0],
      ![-1, 2, -1, 0, 0, -1, 1, -1],
      ![0, -1, 2, -1, 0, 1, -1, 1],
      ![1, 0, -1, 2, -1, 0, 0, -1],
      ![-1, 0, 0, -1, 2, -1, 0, 1],
      ![1, -1, 1, 0, -1, 2, -1, 0],
      ![-1, 1, -1, 0, 0, -1, 2, -1],
      ![0, -1, 1, -1, 1, 0, -1, 2]],
    ![![-2, 1, -1, 1, 1, -1, 2, -1],
      ![0, -1, 1, 0, 0, 0, -1, 0],
      ![0, 0, -2, 1, -1, 1, 1, -1],
      ![0, 1, 0, -1, 1, 0, 0, 0],
      ![2, -1, 0, 0, -2, 1, -1, 1],
      ![-1, 0, 0, 1, 0, -1, 1, 0],
      ![1, -1, 2, -1, 0, 0, -2, 1],
      ![0, 0, -1, 0, 0, 1, 0, -1]],
    ![![-2, 1, -1, 0, 1, -1, 2, 0],
      ![0, -1, 1, 0, 1, 0, -1, 0],
      ![0, 0, -2, 1, -1, 0, 1, -1],
      ![-1, 1, 0, -1, 1, 0, 1, 0],
      ![2, 0, 0, 0, -2, 1, -1, 0],
      ![-1, 0, -1, 1, 0, -1, 1, 0],
      ![1, -1, 2, 0, 0, 0, -2, 1],
      ![1, 0, -1, 0, -1, 1, 0, -1]],
    ![![0, 1, -1, 1, -1, 0, 1, -1],
      ![-1, 0, 1, -1, 1, 0, 0, 0],
      ![1, -1, 0, 1, -1, 1, -1, 0],
      ![-1, 1, -1, 0, 1, -1, 1, 0],
      ![1, -1, 1, -1, 0, 1, -1, 1],
      ![0, 0, -1, 1, -1, 0, 1, -1],
      ![-1, 0, 1, -1, 1, -1, 0, 1],
      ![1, 0, 0, 0, -1, 1, -1, 0]]]

theorem tmul_tC_tM : ∀ k, tmul tC (tM k) = gramTab k := by decide +kernel

/-- `ω(v, M0 v)` written out. -/
theorem gram_0 (v : Fin 8 → R) :
    omega v (op (tM 0) v) = 2 * v 0 ^ 2 - 2 * v 0 * v 1 + 2 * v 0 * v 3 - 2 * v 0 * v 4 +
      2 * v 0 * v 5 - 2 * v 0 * v 6 + 2 * v 1 ^ 2 - 2 * v 1 * v 2 - 2 * v 1 * v 5 + 2 * v 1 * v 6 -
      2 * v 1 * v 7 + 2 * v 2 ^ 2 - 2 * v 2 * v 3 + 2 * v 2 * v 5 - 2 * v 2 * v 6 + 2 * v 2 * v 7 +
      2 * v 3 ^ 2 - 2 * v 3 * v 4 - 2 * v 3 * v 7 + 2 * v 4 ^ 2 - 2 * v 4 * v 5 + 2 * v 4 * v 7 +
      2 * v 5 ^ 2 - 2 * v 5 * v 6 + 2 * v 6 ^ 2 - 2 * v 6 * v 7 + 2 * v 7 ^ 2 := by
  rw [omega_op_self, tmul_tC_tM]
  simp only [Fin.sum_univ_eight]
  show (((2 : ℤ) : R) * v 0 * v 0 + ((-1 : ℤ) : R) * v 0 * v 1 +
          ((0 : ℤ) : R) * v 0 * v 2 + ((1 : ℤ) : R) * v 0 * v 3 +
          ((-1 : ℤ) : R) * v 0 * v 4 + ((1 : ℤ) : R) * v 0 * v 5 +
          ((-1 : ℤ) : R) * v 0 * v 6 + ((0 : ℤ) : R) * v 0 * v 7) +
        (((-1 : ℤ) : R) * v 1 * v 0 + ((2 : ℤ) : R) * v 1 * v 1 +
          ((-1 : ℤ) : R) * v 1 * v 2 + ((0 : ℤ) : R) * v 1 * v 3 +
          ((0 : ℤ) : R) * v 1 * v 4 + ((-1 : ℤ) : R) * v 1 * v 5 +
          ((1 : ℤ) : R) * v 1 * v 6 + ((-1 : ℤ) : R) * v 1 * v 7) +
        (((0 : ℤ) : R) * v 2 * v 0 + ((-1 : ℤ) : R) * v 2 * v 1 +
          ((2 : ℤ) : R) * v 2 * v 2 + ((-1 : ℤ) : R) * v 2 * v 3 +
          ((0 : ℤ) : R) * v 2 * v 4 + ((1 : ℤ) : R) * v 2 * v 5 +
          ((-1 : ℤ) : R) * v 2 * v 6 + ((1 : ℤ) : R) * v 2 * v 7) +
        (((1 : ℤ) : R) * v 3 * v 0 + ((0 : ℤ) : R) * v 3 * v 1 +
          ((-1 : ℤ) : R) * v 3 * v 2 + ((2 : ℤ) : R) * v 3 * v 3 +
          ((-1 : ℤ) : R) * v 3 * v 4 + ((0 : ℤ) : R) * v 3 * v 5 +
          ((0 : ℤ) : R) * v 3 * v 6 + ((-1 : ℤ) : R) * v 3 * v 7) +
        (((-1 : ℤ) : R) * v 4 * v 0 + ((0 : ℤ) : R) * v 4 * v 1 +
          ((0 : ℤ) : R) * v 4 * v 2 + ((-1 : ℤ) : R) * v 4 * v 3 +
          ((2 : ℤ) : R) * v 4 * v 4 + ((-1 : ℤ) : R) * v 4 * v 5 +
          ((0 : ℤ) : R) * v 4 * v 6 + ((1 : ℤ) : R) * v 4 * v 7) +
        (((1 : ℤ) : R) * v 5 * v 0 + ((-1 : ℤ) : R) * v 5 * v 1 +
          ((1 : ℤ) : R) * v 5 * v 2 + ((0 : ℤ) : R) * v 5 * v 3 +
          ((-1 : ℤ) : R) * v 5 * v 4 + ((2 : ℤ) : R) * v 5 * v 5 +
          ((-1 : ℤ) : R) * v 5 * v 6 + ((0 : ℤ) : R) * v 5 * v 7) +
        (((-1 : ℤ) : R) * v 6 * v 0 + ((1 : ℤ) : R) * v 6 * v 1 +
          ((-1 : ℤ) : R) * v 6 * v 2 + ((0 : ℤ) : R) * v 6 * v 3 +
          ((0 : ℤ) : R) * v 6 * v 4 + ((-1 : ℤ) : R) * v 6 * v 5 +
          ((2 : ℤ) : R) * v 6 * v 6 + ((-1 : ℤ) : R) * v 6 * v 7) +
        (((0 : ℤ) : R) * v 7 * v 0 + ((-1 : ℤ) : R) * v 7 * v 1 +
          ((1 : ℤ) : R) * v 7 * v 2 + ((-1 : ℤ) : R) * v 7 * v 3 +
          ((1 : ℤ) : R) * v 7 * v 4 + ((0 : ℤ) : R) * v 7 * v 5 +
          ((-1 : ℤ) : R) * v 7 * v 6 + ((2 : ℤ) : R) * v 7 * v 7) = _
  push_cast; ring

/-- `ω(v, M1 v)` written out. -/
theorem gram_1 (v : Fin 8 → R) :
    omega v (op (tM 1) v) = -2 * v 0 ^ 2 + v 0 * v 1 - v 0 * v 2 + v 0 * v 3 + 3 * v 0 * v 4 -
      2 * v 0 * v 5 + 3 * v 0 * v 6 - v 0 * v 7 - v 1 ^ 2 + v 1 * v 2 + v 1 * v 3 - v 1 * v 4 -
      2 * v 1 * v 6 - 2 * v 2 ^ 2 + v 2 * v 3 - v 2 * v 4 + v 2 * v 5 + 3 * v 2 * v 6 -
      2 * v 2 * v 7 - v 3 ^ 2 + v 3 * v 4 + v 3 * v 5 - v 3 * v 6 - 2 * v 4 ^ 2 + v 4 * v 5 -
      v 4 * v 6 + v 4 * v 7 - v 5 ^ 2 + v 5 * v 6 + v 5 * v 7 - 2 * v 6 ^ 2 + v 6 * v 7 -
      v 7 ^ 2 := by
  rw [omega_op_self, tmul_tC_tM]
  simp only [Fin.sum_univ_eight]
  show (((-2 : ℤ) : R) * v 0 * v 0 + ((1 : ℤ) : R) * v 0 * v 1 +
          ((-1 : ℤ) : R) * v 0 * v 2 + ((1 : ℤ) : R) * v 0 * v 3 +
          ((1 : ℤ) : R) * v 0 * v 4 + ((-1 : ℤ) : R) * v 0 * v 5 +
          ((2 : ℤ) : R) * v 0 * v 6 + ((-1 : ℤ) : R) * v 0 * v 7) +
        (((0 : ℤ) : R) * v 1 * v 0 + ((-1 : ℤ) : R) * v 1 * v 1 +
          ((1 : ℤ) : R) * v 1 * v 2 + ((0 : ℤ) : R) * v 1 * v 3 +
          ((0 : ℤ) : R) * v 1 * v 4 + ((0 : ℤ) : R) * v 1 * v 5 +
          ((-1 : ℤ) : R) * v 1 * v 6 + ((0 : ℤ) : R) * v 1 * v 7) +
        (((0 : ℤ) : R) * v 2 * v 0 + ((0 : ℤ) : R) * v 2 * v 1 +
          ((-2 : ℤ) : R) * v 2 * v 2 + ((1 : ℤ) : R) * v 2 * v 3 +
          ((-1 : ℤ) : R) * v 2 * v 4 + ((1 : ℤ) : R) * v 2 * v 5 +
          ((1 : ℤ) : R) * v 2 * v 6 + ((-1 : ℤ) : R) * v 2 * v 7) +
        (((0 : ℤ) : R) * v 3 * v 0 + ((1 : ℤ) : R) * v 3 * v 1 +
          ((0 : ℤ) : R) * v 3 * v 2 + ((-1 : ℤ) : R) * v 3 * v 3 +
          ((1 : ℤ) : R) * v 3 * v 4 + ((0 : ℤ) : R) * v 3 * v 5 +
          ((0 : ℤ) : R) * v 3 * v 6 + ((0 : ℤ) : R) * v 3 * v 7) +
        (((2 : ℤ) : R) * v 4 * v 0 + ((-1 : ℤ) : R) * v 4 * v 1 +
          ((0 : ℤ) : R) * v 4 * v 2 + ((0 : ℤ) : R) * v 4 * v 3 +
          ((-2 : ℤ) : R) * v 4 * v 4 + ((1 : ℤ) : R) * v 4 * v 5 +
          ((-1 : ℤ) : R) * v 4 * v 6 + ((1 : ℤ) : R) * v 4 * v 7) +
        (((-1 : ℤ) : R) * v 5 * v 0 + ((0 : ℤ) : R) * v 5 * v 1 +
          ((0 : ℤ) : R) * v 5 * v 2 + ((1 : ℤ) : R) * v 5 * v 3 +
          ((0 : ℤ) : R) * v 5 * v 4 + ((-1 : ℤ) : R) * v 5 * v 5 +
          ((1 : ℤ) : R) * v 5 * v 6 + ((0 : ℤ) : R) * v 5 * v 7) +
        (((1 : ℤ) : R) * v 6 * v 0 + ((-1 : ℤ) : R) * v 6 * v 1 +
          ((2 : ℤ) : R) * v 6 * v 2 + ((-1 : ℤ) : R) * v 6 * v 3 +
          ((0 : ℤ) : R) * v 6 * v 4 + ((0 : ℤ) : R) * v 6 * v 5 +
          ((-2 : ℤ) : R) * v 6 * v 6 + ((1 : ℤ) : R) * v 6 * v 7) +
        (((0 : ℤ) : R) * v 7 * v 0 + ((0 : ℤ) : R) * v 7 * v 1 +
          ((-1 : ℤ) : R) * v 7 * v 2 + ((0 : ℤ) : R) * v 7 * v 3 +
          ((0 : ℤ) : R) * v 7 * v 4 + ((1 : ℤ) : R) * v 7 * v 5 +
          ((0 : ℤ) : R) * v 7 * v 6 + ((-1 : ℤ) : R) * v 7 * v 7) = _
  push_cast; ring

/-- `ω(v, M2 v)` written out. -/
theorem gram_2 (v : Fin 8 → R) :
    omega v (op (tM 2) v) = -2 * v 0 ^ 2 + v 0 * v 1 - v 0 * v 2 - v 0 * v 3 + 3 * v 0 * v 4 -
      2 * v 0 * v 5 + 3 * v 0 * v 6 + v 0 * v 7 - v 1 ^ 2 + v 1 * v 2 + v 1 * v 3 + v 1 * v 4 -
      2 * v 1 * v 6 - 2 * v 2 ^ 2 + v 2 * v 3 - v 2 * v 4 - v 2 * v 5 + 3 * v 2 * v 6 -
      2 * v 2 * v 7 - v 3 ^ 2 + v 3 * v 4 + v 3 * v 5 + v 3 * v 6 - 2 * v 4 ^ 2 + v 4 * v 5 -
      v 4 * v 6 - v 4 * v 7 - v 5 ^ 2 + v 5 * v 6 + v 5 * v 7 - 2 * v 6 ^ 2 + v 6 * v 7 -
      v 7 ^ 2 := by
  rw [omega_op_self, tmul_tC_tM]
  simp only [Fin.sum_univ_eight]
  show (((-2 : ℤ) : R) * v 0 * v 0 + ((1 : ℤ) : R) * v 0 * v 1 +
          ((-1 : ℤ) : R) * v 0 * v 2 + ((0 : ℤ) : R) * v 0 * v 3 +
          ((1 : ℤ) : R) * v 0 * v 4 + ((-1 : ℤ) : R) * v 0 * v 5 +
          ((2 : ℤ) : R) * v 0 * v 6 + ((0 : ℤ) : R) * v 0 * v 7) +
        (((0 : ℤ) : R) * v 1 * v 0 + ((-1 : ℤ) : R) * v 1 * v 1 +
          ((1 : ℤ) : R) * v 1 * v 2 + ((0 : ℤ) : R) * v 1 * v 3 +
          ((1 : ℤ) : R) * v 1 * v 4 + ((0 : ℤ) : R) * v 1 * v 5 +
          ((-1 : ℤ) : R) * v 1 * v 6 + ((0 : ℤ) : R) * v 1 * v 7) +
        (((0 : ℤ) : R) * v 2 * v 0 + ((0 : ℤ) : R) * v 2 * v 1 +
          ((-2 : ℤ) : R) * v 2 * v 2 + ((1 : ℤ) : R) * v 2 * v 3 +
          ((-1 : ℤ) : R) * v 2 * v 4 + ((0 : ℤ) : R) * v 2 * v 5 +
          ((1 : ℤ) : R) * v 2 * v 6 + ((-1 : ℤ) : R) * v 2 * v 7) +
        (((-1 : ℤ) : R) * v 3 * v 0 + ((1 : ℤ) : R) * v 3 * v 1 +
          ((0 : ℤ) : R) * v 3 * v 2 + ((-1 : ℤ) : R) * v 3 * v 3 +
          ((1 : ℤ) : R) * v 3 * v 4 + ((0 : ℤ) : R) * v 3 * v 5 +
          ((1 : ℤ) : R) * v 3 * v 6 + ((0 : ℤ) : R) * v 3 * v 7) +
        (((2 : ℤ) : R) * v 4 * v 0 + ((0 : ℤ) : R) * v 4 * v 1 +
          ((0 : ℤ) : R) * v 4 * v 2 + ((0 : ℤ) : R) * v 4 * v 3 +
          ((-2 : ℤ) : R) * v 4 * v 4 + ((1 : ℤ) : R) * v 4 * v 5 +
          ((-1 : ℤ) : R) * v 4 * v 6 + ((0 : ℤ) : R) * v 4 * v 7) +
        (((-1 : ℤ) : R) * v 5 * v 0 + ((0 : ℤ) : R) * v 5 * v 1 +
          ((-1 : ℤ) : R) * v 5 * v 2 + ((1 : ℤ) : R) * v 5 * v 3 +
          ((0 : ℤ) : R) * v 5 * v 4 + ((-1 : ℤ) : R) * v 5 * v 5 +
          ((1 : ℤ) : R) * v 5 * v 6 + ((0 : ℤ) : R) * v 5 * v 7) +
        (((1 : ℤ) : R) * v 6 * v 0 + ((-1 : ℤ) : R) * v 6 * v 1 +
          ((2 : ℤ) : R) * v 6 * v 2 + ((0 : ℤ) : R) * v 6 * v 3 +
          ((0 : ℤ) : R) * v 6 * v 4 + ((0 : ℤ) : R) * v 6 * v 5 +
          ((-2 : ℤ) : R) * v 6 * v 6 + ((1 : ℤ) : R) * v 6 * v 7) +
        (((1 : ℤ) : R) * v 7 * v 0 + ((0 : ℤ) : R) * v 7 * v 1 +
          ((-1 : ℤ) : R) * v 7 * v 2 + ((0 : ℤ) : R) * v 7 * v 3 +
          ((-1 : ℤ) : R) * v 7 * v 4 + ((1 : ℤ) : R) * v 7 * v 5 +
          ((0 : ℤ) : R) * v 7 * v 6 + ((-1 : ℤ) : R) * v 7 * v 7) = _
  push_cast; ring

/-- `ω(v, M3 v)` written out. -/
theorem gram_3 (v : Fin 8 → R) :
    omega v (op (tM 3) v) = 0 := by
  rw [omega_op_self, tmul_tC_tM]
  simp only [Fin.sum_univ_eight]
  show (((0 : ℤ) : R) * v 0 * v 0 + ((1 : ℤ) : R) * v 0 * v 1 +
          ((-1 : ℤ) : R) * v 0 * v 2 + ((1 : ℤ) : R) * v 0 * v 3 +
          ((-1 : ℤ) : R) * v 0 * v 4 + ((0 : ℤ) : R) * v 0 * v 5 +
          ((1 : ℤ) : R) * v 0 * v 6 + ((-1 : ℤ) : R) * v 0 * v 7) +
        (((-1 : ℤ) : R) * v 1 * v 0 + ((0 : ℤ) : R) * v 1 * v 1 +
          ((1 : ℤ) : R) * v 1 * v 2 + ((-1 : ℤ) : R) * v 1 * v 3 +
          ((1 : ℤ) : R) * v 1 * v 4 + ((0 : ℤ) : R) * v 1 * v 5 +
          ((0 : ℤ) : R) * v 1 * v 6 + ((0 : ℤ) : R) * v 1 * v 7) +
        (((1 : ℤ) : R) * v 2 * v 0 + ((-1 : ℤ) : R) * v 2 * v 1 +
          ((0 : ℤ) : R) * v 2 * v 2 + ((1 : ℤ) : R) * v 2 * v 3 +
          ((-1 : ℤ) : R) * v 2 * v 4 + ((1 : ℤ) : R) * v 2 * v 5 +
          ((-1 : ℤ) : R) * v 2 * v 6 + ((0 : ℤ) : R) * v 2 * v 7) +
        (((-1 : ℤ) : R) * v 3 * v 0 + ((1 : ℤ) : R) * v 3 * v 1 +
          ((-1 : ℤ) : R) * v 3 * v 2 + ((0 : ℤ) : R) * v 3 * v 3 +
          ((1 : ℤ) : R) * v 3 * v 4 + ((-1 : ℤ) : R) * v 3 * v 5 +
          ((1 : ℤ) : R) * v 3 * v 6 + ((0 : ℤ) : R) * v 3 * v 7) +
        (((1 : ℤ) : R) * v 4 * v 0 + ((-1 : ℤ) : R) * v 4 * v 1 +
          ((1 : ℤ) : R) * v 4 * v 2 + ((-1 : ℤ) : R) * v 4 * v 3 +
          ((0 : ℤ) : R) * v 4 * v 4 + ((1 : ℤ) : R) * v 4 * v 5 +
          ((-1 : ℤ) : R) * v 4 * v 6 + ((1 : ℤ) : R) * v 4 * v 7) +
        (((0 : ℤ) : R) * v 5 * v 0 + ((0 : ℤ) : R) * v 5 * v 1 +
          ((-1 : ℤ) : R) * v 5 * v 2 + ((1 : ℤ) : R) * v 5 * v 3 +
          ((-1 : ℤ) : R) * v 5 * v 4 + ((0 : ℤ) : R) * v 5 * v 5 +
          ((1 : ℤ) : R) * v 5 * v 6 + ((-1 : ℤ) : R) * v 5 * v 7) +
        (((-1 : ℤ) : R) * v 6 * v 0 + ((0 : ℤ) : R) * v 6 * v 1 +
          ((1 : ℤ) : R) * v 6 * v 2 + ((-1 : ℤ) : R) * v 6 * v 3 +
          ((1 : ℤ) : R) * v 6 * v 4 + ((-1 : ℤ) : R) * v 6 * v 5 +
          ((0 : ℤ) : R) * v 6 * v 6 + ((1 : ℤ) : R) * v 6 * v 7) +
        (((1 : ℤ) : R) * v 7 * v 0 + ((0 : ℤ) : R) * v 7 * v 1 +
          ((0 : ℤ) : R) * v 7 * v 2 + ((0 : ℤ) : R) * v 7 * v 3 +
          ((-1 : ℤ) : R) * v 7 * v 4 + ((1 : ℤ) : R) * v 7 * v 5 +
          ((-1 : ℤ) : R) * v 7 * v 6 + ((0 : ℤ) : R) * v 7 * v 7) = _
  push_cast; ring

/-- The quadratic form `Q(f) = 4f₀² − 12f₀f₁ − 8f₀f₂ + 4f₁f₂ − (f₁ + f₂)²`: `u(f)² = −Q(f)/4`
on the trace-zero part. -/
def bringQ (f : Fin 4 → R) : R :=
  4 * f 0 ^ 2 - 12 * f 0 * f 1 - 8 * f 0 * f 2 + 4 * f 1 * f 2 - (f 1 + f 2) ^ 2

/-- Coordinate `a0` of the certificate. -/
def ca0 (v : Fin 8 → R) : R := 2 * v 0 + 2 * v 2 - v 3 - v 4 + v 5 - 2 * v 6 + v 7

/-- Coordinate `b0` of the certificate. -/
def cb0 (v : Fin 8 → R) : R := -v 3 + v 4 - v 5 + v 7

/-- Coordinate `a1` of the certificate. -/
def ca1 (v : Fin 8 → R) : R := -v 0 - v 1 + 2 * v 2 + 2 * v 4 - v 5 - v 6 + v 7

/-- Coordinate `b1` of the certificate. -/
def cb1 (v : Fin 8 → R) : R := -v 0 + v 1 - v 5 + v 6 - v 7

/-- Coordinate `a2` of the certificate. -/
def ca2 (v : Fin 8 → R) : R := -2 * v 0 + 2 * v 1 - 3 * v 3 + 3 * v 4 + v 5 + 2 * v 6 - v 7

/-- Coordinate `b2` of the certificate. -/
def cb2 (v : Fin 8 → R) : R := 2 * v 1 - 2 * v 2 + v 3 + v 4 - v 5 - v 7

/-- Coordinate `a3` of the certificate. -/
def ca3 (v : Fin 8 → R) : R := -5 * v 0 + 5 * v 1 - 5 * v 5 + 5 * v 6 + 5 * v 7

/-- Coordinate `b3` of the certificate. -/
def cb3 (v : Fin 8 → R) : R := 3 * v 0 - v 1 - 2 * v 2 + 4 * v 3 - 2 * v 4 - v 5 + 3 * v 6 - v 7

/-- `ω(v, u(f) v)` as a combination of the four Gram forms. -/
theorem omega_u_self (f : Fin 4 → R) (v : Fin 8 → R) :
    omega v (u f v) = f 0 * omega v (op (tM 0) v) + f 1 * omega v (op (tM 1) v) +
      f 2 * omega v (op (tM 2) v) + f 3 * omega v (op (tM 3) v) := by
  simp only [u, Fin.sum_univ_four, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul,
    smul_eq_mul]

/-- **The sum-of-squares certificate**, over any commutative ring. -/
theorem gram_certificate (f : Fin 4 → R) (v : Fin 8 → R) :
    120 * (f 0 - 2 * f 1 - 2 * f 2) * omega v (u f v) =
      15 * (((-f 0 + 2 * f 1 + 2 * f 2) * ca0 v - (-f 0 - f 1 + f 2) * cb0 v) ^ 2 +
          bringQ f * cb0 v ^ 2) +
        15 * (((-f 0 + 2 * f 1 + 2 * f 2) * ca1 v - (-f 0 - f 1 + f 2) * cb1 v) ^ 2 +
          bringQ f * cb1 v ^ 2) +
        5 * (((-f 0 + 2 * f 1 + 2 * f 2) * ca2 v - (-f 0 - f 1 + f 2) * cb2 v) ^ 2 +
          bringQ f * cb2 v ^ 2) +
        (((-f 0 + 2 * f 1 + 2 * f 2) * ca3 v - (-f 0 - f 1 + f 2) * cb3 v) ^ 2 +
          bringQ f * cb3 v ^ 2) := by
  rw [omega_u_self, gram_0, gram_1, gram_2, gram_3]
  simp only [bringQ, ca0, ca1, ca2, ca3, cb0, cb1, cb2, cb3]
  ring

/-- The certificate coordinates determine `v`. -/
theorem eq_zero_of_coords [LinearOrder R] [IsStrictOrderedRing R] {v : Fin 8 → R}
    (ha0 : ca0 v = 0) (ha1 : ca1 v = 0) (ha2 : ca2 v = 0) (ha3 : ca3 v = 0)
    (hb0 : cb0 v = 0) (hb1 : cb1 v = 0) (hb2 : cb2 v = 0) (hb3 : cb3 v = 0) : v = 0 := by
  simp only [ca0, ca1, ca2, ca3, cb0, cb1, cb2, cb3] at ha0 ha1 ha2 ha3 hb0 hb1 hb2 hb3
  have e0 : (60 : R) * v 0 = 0 := by linear_combination (15 : R) * ha0 + (5 : R) * ha2 +
      (-2 : R) * ha3 + (15 : R) * hb0 + (5 : R) * hb2 + (10 : R) * hb3
  have e1 : (60 : R) * v 1 = 0 := by linear_combination (15 : R) * ha0 + (5 : R) * ha2 +
      (4 : R) * ha3 + (-15 : R) * hb0 + (15 : R) * hb2
  have e2 : (60 : R) * v 2 = 0 := by linear_combination (15 : R) * ha0 + (15 : R) * ha1 +
      (5 : R) * ha2 + (1 : R) * ha3 + (-15 : R) * hb0 + (15 : R) * hb1 + (-5 : R) * hb2 +
      (5 : R) * hb3
  have e3 : (60 : R) * v 3 = 0 := by linear_combination (15 : R) * ha1 + (3 : R) * ha3 +
      (-30 : R) * hb0 + (-15 : R) * hb1 + (10 : R) * hb2 + (5 : R) * hb3
  have e4 : (60 : R) * v 4 = 0 := by linear_combination (15 : R) * ha1 + (10 : R) * ha2 +
      (-1 : R) * ha3 + (-15 : R) * hb1 + (10 : R) * hb2 + (5 : R) * hb3
  have e5 : (30 : R) * v 5 = 0 := by linear_combination (5 : R) * ha2 + (1 : R) * ha3 +
      (-15 : R) * hb0 + (-15 : R) * hb1
  have e6 : (30 : R) * v 6 = 0 := by linear_combination (5 : R) * ha2 + (1 : R) * ha3 +
      (-5 : R) * hb2 + (5 : R) * hb3
  have e7 : (10 : R) * v 7 = 0 := by linear_combination (1 : R) * ha3 + (-5 : R) * hb1
  funext j
  fin_cases j
  · exact (mul_eq_zero.1 e0).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e1).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e2).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e3).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e4).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e5).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e6).resolve_left (by norm_num)
  · exact (mul_eq_zero.1 e7).resolve_left (by norm_num)

/-- **The `S₅`-symmetric points of the Siegel space form one sheet.** On the quadric `Q(f) = 4`,
the form `v ↦ ω(v, u(f) v)` is positive definite exactly when `f₀ − 2f₁ − 2f₂ > 0`. With
`u_sq_eq_neg_one_iff` and `omega_u_u`, the `S₅`-invariant complex structures that are compatible
with `ω` and positive form one sheet of the hyperboloid, a copy of the upper half-plane. -/
theorem omega_u_pos_iff [LinearOrder R] [IsStrictOrderedRing R] (f : Fin 4 → R)
    (hq : bringQ f = 4) :
    (∀ v : Fin 8 → R, v ≠ 0 → 0 < omega v (u f v)) ↔ 0 < f 0 - 2 * f 1 - 2 * f 2 := by
  constructor
  · intro h
    let v₁ : Fin 8 → R := fun _ => 1
    have hv₁ : v₁ ≠ 0 := fun e => one_ne_zero (congrFun e 0)
    have hg := h v₁ hv₁
    have hc := gram_certificate f v₁
    have hb : cb3 v₁ = 3 := by simp only [cb3, v₁]; norm_num
    rw [hq, hb] at hc
    by_contra hτ
    push_neg at hτ
    have h1 : 120 * (f 0 - 2 * f 1 - 2 * f 2) * omega v₁ (u f v₁) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) hg.le
    nlinarith [sq_nonneg ((-f 0 + 2 * f 1 + 2 * f 2) * ca0 v₁ - (-f 0 - f 1 + f 2) * cb0 v₁),
      sq_nonneg ((-f 0 + 2 * f 1 + 2 * f 2) * ca1 v₁ - (-f 0 - f 1 + f 2) * cb1 v₁),
      sq_nonneg ((-f 0 + 2 * f 1 + 2 * f 2) * ca2 v₁ - (-f 0 - f 1 + f 2) * cb2 v₁),
      sq_nonneg ((-f 0 + 2 * f 1 + 2 * f 2) * ca3 v₁ - (-f 0 - f 1 + f 2) * 3),
      sq_nonneg (cb0 v₁), sq_nonneg (cb1 v₁), sq_nonneg (cb2 v₁)]
  · intro hτ v hv
    by_contra hg
    push_neg at hg
    have hc := gram_certificate f v
    rw [hq] at hc
    have h1 : 120 * (f 0 - 2 * f 1 - 2 * f 2) * omega v (u f v) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hg
    generalize hX0 : (-f 0 + 2 * f 1 + 2 * f 2) * ca0 v - (-f 0 - f 1 + f 2) * cb0 v = X0
      at hc
    generalize hX1 : (-f 0 + 2 * f 1 + 2 * f 2) * ca1 v - (-f 0 - f 1 + f 2) * cb1 v = X1
      at hc
    generalize hX2 : (-f 0 + 2 * f 1 + 2 * f 2) * ca2 v - (-f 0 - f 1 + f 2) * cb2 v = X2
      at hc
    generalize hX3 : (-f 0 + 2 * f 1 + 2 * f 2) * ca3 v - (-f 0 - f 1 + f 2) * cb3 v = X3
      at hc
    have q0 := sq_nonneg X0; have q1 := sq_nonneg X1; have q2 := sq_nonneg X2
    have q3 := sq_nonneg X3; have r0 := sq_nonneg (cb0 v); have r1 := sq_nonneg (cb1 v)
    have r2 := sq_nonneg (cb2 v); have r3 := sq_nonneg (cb3 v)
    have hP : -f 0 + 2 * f 1 + 2 * f 2 ≠ 0 := by intro e; linarith
    have hb0 : cb0 v = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hb1 : cb1 v = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hb2 : cb2 v = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hb3 : cb3 v = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hx0 : X0 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hx1 : X1 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hx2 : X2 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    have hx3 : X3 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)
    rw [hb0, hx0, mul_zero, sub_zero] at hX0
    rw [hb1, hx1, mul_zero, sub_zero] at hX1
    rw [hb2, hx2, mul_zero, sub_zero] at hX2
    rw [hb3, hx3, mul_zero, sub_zero] at hX3
    exact hv (eq_zero_of_coords ((mul_eq_zero.1 hX0).resolve_left hP)
      ((mul_eq_zero.1 hX1).resolve_left hP) ((mul_eq_zero.1 hX2).resolve_left hP)
      ((mul_eq_zero.1 hX3).resolve_left hP) hb0 hb1 hb2 hb3)

end BringSymmetricLocus
