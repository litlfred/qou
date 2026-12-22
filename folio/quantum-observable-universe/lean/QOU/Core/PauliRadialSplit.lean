import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Pauli product and the radial split of `σ·p`

Step 2 of the derivation of the radial Dirac pair (bean qou-zf2b, PR 15791; the Coulomb ladder is PR 15896).
`(σ·a)(σ·b) = a·b + i σ·(a × b)` in any ring `E` holding three Pauli elements `σ₀, σ₁, σ₂` (no matrices), keeping every component product in the order `a` then `b`,
so it holds for operator-valued components such as `a = r̂`, `b = p`. With `(σ·r̂)² = 1` this gives the radial
split `σ·p = (σ·r̂)(r̂·p + i σ·(r̂ × p))`, the identity from which the spin-orbit operator `K = β(σ·L + 1)` enters
the radial pair. No measured value appears.

Reference: B. Thaller, *The Dirac Equation*, Springer 1992, §4.6.
-/

namespace QOU.Core.PauliRadialSplit

variable {E : Type*} [Ring E]

/-- `σ · a = Σ_k a_k σ_k`. -/
def sdot (σ a : Fin 3 → E) : E := a 0 * σ 0 + a 1 * σ 1 + a 2 * σ 2

/-- Ordered dot product `a · b = Σ a_k b_k`, `a` on the left. -/
def dotL (a b : Fin 3 → E) : E := a 0 * b 0 + a 1 * b 1 + a 2 * b 2

/-- Ordered cross product, `a` on the left in every term. -/
def crossL (a b : Fin 3 → E) (k : Fin 3) : E :=
  match k with
  | 0 => a 1 * b 2 - a 2 * b 1
  | 1 => a 2 * b 0 - a 0 * b 2
  | 2 => a 0 * b 1 - a 1 * b 0

/-- The Pauli relations: `σ_k² = 1` and `σ_j σ_k = i σ_l = -σ_k σ_j` for `(j,k,l)` cyclic. -/
structure PauliRel (σ : Fin 3 → E) (i : E) : Prop where
  sq0 : σ 0 * σ 0 = 1
  sq1 : σ 1 * σ 1 = 1
  sq2 : σ 2 * σ 2 = 1
  m01 : σ 0 * σ 1 = i * σ 2
  m10 : σ 1 * σ 0 = -(i * σ 2)
  m12 : σ 1 * σ 2 = i * σ 0
  m21 : σ 2 * σ 1 = -(i * σ 0)
  m20 : σ 2 * σ 0 = i * σ 1
  m02 : σ 0 * σ 2 = -(i * σ 1)

/-- Pauli product identity `(σ·a)(σ·b) = a·b + i σ·(a × b)`. Only `σ_j b_k = b_k σ_j` is used, so the
components of `a` and `b` may be operators that do not commute with each other (`a = r̂`, `b = p`). -/
theorem sdot_mul (σ a b : Fin 3 → E) (i : E) (P : PauliRel σ i)
    (hb : ∀ j k, σ j * b k = b k * σ j) :
    sdot σ a * sdot σ b = dotL a b + (crossL a b 0 * (i * σ 0) + crossL a b 1 * (i * σ 1)
      + crossL a b 2 * (i * σ 2)) := by
  have helper : ∀ j k, a j * σ j * (b k * σ k) = a j * b k * (σ j * σ k) := by
    intro j k
    rw [mul_assoc, ← mul_assoc (σ j), hb, mul_assoc, ← mul_assoc]
  simp only [sdot, add_mul, mul_add, helper, P.sq0, P.sq1, P.sq2, P.m01, P.m10, P.m12, P.m21, P.m20,
    P.m02, dotL, crossL]
  noncomm_ring

/-- For pairwise-commuting components (position-like `r`), `r × r = 0`. -/
theorem crossL_self_of_comm (r : Fin 3 → E) (h : ∀ j k, r j * r k = r k * r j) (k : Fin 3) :
    crossL r r k = 0 := by
  match k with
  | 0 => exact sub_eq_zero.mpr (h 1 2)
  | 1 => exact sub_eq_zero.mpr (h 2 0)
  | 2 => exact sub_eq_zero.mpr (h 0 1)

/-- `(σ·r)² = 1` for a unit `r` with commuting components. -/
theorem sdot_sq_of_unit (σ r : Fin 3 → E) (i : E) (P : PauliRel σ i)
    (hr : ∀ j k, σ j * r k = r k * σ j) (hc : ∀ j k, r j * r k = r k * r j) (hn : dotL r r = 1) :
    sdot σ r * sdot σ r = 1 := by
  rw [sdot_mul σ r r i P hr, hn, crossL_self_of_comm r hc 0, crossL_self_of_comm r hc 1,
    crossL_self_of_comm r hc 2]
  simp

/-- Radial split of `σ·p`: with `(σ·r̂)² = 1`, `σ·p = (σ·r̂)(r̂·p + i σ·(r̂ × p))`, every component
product in the order `r̂` then `p`. -/
theorem radial_split (σ r p : Fin 3 → E) (i : E) (P : PauliRel σ i)
    (hp : ∀ j k, σ j * p k = p k * σ j) (hsq : sdot σ r * sdot σ r = 1) :
    sdot σ p = sdot σ r * (dotL r p + (crossL r p 0 * (i * σ 0) + crossL r p 1 * (i * σ 1)
      + crossL r p 2 * (i * σ 2))) := by
  rw [← sdot_mul σ r p i P hp, ← mul_assoc, hsq, one_mul]

end QOU.Core.PauliRadialSplit
