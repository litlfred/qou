import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Pauli product and the radial split of `σ·p`

Step 2 of the derivation of the radial Dirac pair (bean qou-zf2b, PR 15791; the Coulomb ladder is PR 15896).
`(σ·a)(σ·b) = a·b + i σ·(a × b)` over any ring, keeping every component product in the order `a` then `b`,
so it holds for operator-valued components such as `a = r̂`, `b = p`. With `(σ·r̂)² = 1` this gives the radial
split `σ·p = (σ·r̂)(r̂·p + i σ·(r̂ × p))`, the identity from which the spin-orbit operator `K = β(σ·L + 1)` enters
the radial pair. No measured value appears.

Reference: B. Thaller, *The Dirac Equation*, Springer 1992, §4.6.
-/

namespace QOU.Core.PauliRadialSplit

variable {R : Type*} [Ring R]

/-- `σ · a` for a triple `a` of (possibly non-commuting) components; `i` is a central square root of `-1`. -/
def sigmaDot (i : R) (a : Fin 3 → R) : Matrix (Fin 2) (Fin 2) R :=
  !![a 2, a 0 - i * a 1; a 0 + i * a 1, -a 2]

/-- Ordered dot product `a · b = Σ a_k b_k`, `a` on the left. -/
def dotL (a b : Fin 3 → R) : R := a 0 * b 0 + a 1 * b 1 + a 2 * b 2

/-- Ordered cross product, `a` on the left in every term. -/
def crossL (a b : Fin 3 → R) : Fin 3 → R :=
  ![a 1 * b 2 - a 2 * b 1, a 2 * b 0 - a 0 * b 2, a 0 * b 1 - a 1 * b 0]

/-- Pauli product identity `(σ·a)(σ·b) = (a·b) + i σ·(a×b)`, valid with the component order kept
(`a` left of `b`), so it holds for operator-valued `a = r̂`, `b = p`. -/
theorem sigmaDot_mul (i : R) (hi : i * i = -1) (hc : ∀ x : R, i * x = x * i) (a b : Fin 3 → R) :
    sigmaDot i a * sigmaDot i b
      = !![dotL a b, 0; 0, dotL a b] + i • sigmaDot i (crossL a b) := by
  have k1 : ∀ x y : R, x * (i * y) = i * (x * y) := by
    intro x y; rw [← mul_assoc, ← hc x, mul_assoc]
  have k3 : ∀ x : R, i * (i * x) = -x := by
    intro x; rw [← mul_assoc, hi, neg_one_mul]
  ext r s
  fin_cases r <;> fin_cases s <;>
    simp [sigmaDot, dotL, crossL, Matrix.mul_apply, Fin.sum_univ_two, mul_add, add_mul, mul_sub, sub_mul,
      mul_assoc, k1, k3] <;>
    noncomm_ring

/-- For pairwise-commuting components (position-like `r`), `r × r = 0`. -/
theorem crossL_self_of_comm (r : Fin 3 → R) (h : ∀ j k, r j * r k = r k * r j) : crossL r r = 0 := by
  ext k; fin_cases k
  · exact sub_eq_zero.mpr (h 1 2)
  · exact sub_eq_zero.mpr (h 2 0)
  · exact sub_eq_zero.mpr (h 0 1)

/-- `(σ·r)² = 1` when `r·r = 1` and `r × r = 0`. -/
theorem sigmaDot_sq_of_unit (i : R) (hi : i * i = -1) (hc : ∀ x : R, i * x = x * i)
    (r : Fin 3 → R) (hn : dotL r r = 1) (hx : crossL r r = 0) : sigmaDot i r * sigmaDot i r = 1 := by
  rw [sigmaDot_mul i hi hc, hn, hx]
  ext p t; fin_cases p <;> fin_cases t <;> simp [sigmaDot]

/-- Radial split of `σ·p`: with a unit `r̂` satisfying `(σ·r̂)² = 1`,
`σ·p = (σ·r̂) ((r̂·p) + i σ·(r̂ × p))`, all component products in the order `r̂` then `p`. -/
theorem radial_split (i : R) (hi : i * i = -1) (hc : ∀ x : R, i * x = x * i) (r p : Fin 3 → R)
    (hsq : sigmaDot i r * sigmaDot i r = 1) :
    sigmaDot i p = sigmaDot i r * (!![dotL r p, 0; 0, dotL r p] + i • sigmaDot i (crossL r p)) := by
  rw [← sigmaDot_mul i hi hc, ← mul_assoc, hsq, one_mul]

end QOU.Core.PauliRadialSplit

