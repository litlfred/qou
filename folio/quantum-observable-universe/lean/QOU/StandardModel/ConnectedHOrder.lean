/-
Connected h-order of products of vertex words (bean qou-ase8, PR #14068).

Owner ruling 2026-12-13: the "order in q" of a vertex word is its departure from the
classical (braid-relation) version, measured in powers of h = q - q⁻¹.

Everything here is stated over a generic ring `A` with a central element `h`; no
archimedean input, no measured value. The Hecke quadratic relation enters only as the
hypothesis `T * T = 1 + h * T`.

Contents.
* `connected_part_two`, `connected_part_three`: the inclusion–exclusion over which factors
  are replaced by their classical sections is the product of departures.
* `prod_hpow_mul`: if every departure is `h ^ vᵢ * Eᵢ`, their product is
  `h ^ (Σ vᵢ) * Π Eᵢ` (the connected order is at least the sum over the generators).
* `cross_block_mul_eq_zero`: departures supported in complementary central blocks multiply
  to zero (the 32 exactly-vanishing B₃ pairs of the probe).
* `inv_departure`, `sq_departure`, `pow_four_departure`: the generator orders used in the audit.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

namespace QOU.StandardModel.ConnectedHOrder

variable {A : Type*} [Ring A]

/-- Two factors: the alternating sum over replaced factors equals the product of departures. -/
theorem connected_part_two (x y cx cy : A) :
    x * y - cx * y - x * cy + cx * cy = (x - cx) * (y - cy) := by
  noncomm_ring

/-- Three factors: the same inclusion–exclusion identity. -/
theorem connected_part_three (x y z cx cy cz : A) :
    x * y * z - cx * y * z - x * cy * z - x * y * cz
      + cx * cy * z + cx * y * cz + x * cy * cz - cx * cy * cz
      = (x - cx) * (y - cy) * (z - cz) := by
  noncomm_ring

/-- If each departure is `h ^ vᵢ * Eᵢ` with `h` central, the product of departures is
`h ^ (Σ vᵢ) * Π Eᵢ`. Hence the connected order is at least the sum of the factor orders,
with equality whenever `Π Eᵢ` has nonzero reduction mod `h`. -/
theorem prod_hpow_mul (h : A) (hc : ∀ a : A, h * a = a * h) :
    ∀ l : List (ℕ × A),
      (l.map fun p => h ^ p.1 * p.2).prod = h ^ (l.map Prod.fst).sum * (l.map Prod.snd).prod
  | [] => by simp
  | (v, E) :: l => by
    have hpow : ∀ (n : ℕ) (a : A), h ^ n * a = a * h ^ n := by
      intro n
      induction n with
      | zero => intro a; simp
      | succ n ih =>
        intro a
        rw [pow_succ, mul_assoc, hc a, ← mul_assoc, ih a, mul_assoc]
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    rw [prod_hpow_mul h hc l, pow_add]
    calc h ^ v * E * (h ^ (l.map Prod.fst).sum * (l.map Prod.snd).prod)
        = h ^ v * ((E * h ^ (l.map Prod.fst).sum) * (l.map Prod.snd).prod) := by
          simp only [mul_assoc]
      _ = h ^ v * ((h ^ (l.map Prod.fst).sum * E) * (l.map Prod.snd).prod) := by
          rw [← hpow (l.map Prod.fst).sum E]
      _ = h ^ v * h ^ (l.map Prod.fst).sum * (E * (l.map Prod.snd).prod) := by
          simp only [mul_assoc]

/-- Departures supported in complementary central blocks multiply to zero (only `e` idempotent is used). -/
theorem cross_block_mul_eq_zero (e D₁ D₂ : A) (he : e * e = e)
    (h₁ : D₁ = D₁ * e) (h₂ : D₂ = (1 - e) * D₂) :
    D₁ * D₂ = 0 := by
  rw [h₁, h₂, mul_assoc, ← mul_assoc e, mul_sub, mul_one, he, sub_self, zero_mul, mul_zero]

section Generators

variable (h T : A) (hq : T * T = 1 + h * T) (hc : ∀ a : A, h * a = a * h)
include hq hc

/-- `T - h` is the inverse of `T`, so the departure of `σ⁻¹` from its classical
section `T` is `-h`: order 1. -/
theorem inv_departure : T * (T - h) = 1 ∧ (T - h) * T = 1 := by
  constructor
  · rw [mul_sub, hq, hc T]; abel
  · rw [sub_mul, hq, hc T]; abel

omit hc in
/-- `σ²` departs from the identity by `h * T`: order 1. -/
theorem sq_departure : T * T - 1 = h * T := by
  rw [hq]; abel

/-- `W = σ⁴` departs from the identity by `h * (2T + h + h²T)`: order 1. -/
theorem pow_four_departure :
    T * T * (T * T) - 1 = h * (T + T + h + h * h * T) := by
  have hT2 : T * T * (T * T) = (1 + h * T) * (1 + h * T) := by rw [hq]
  rw [hT2]
  have e1 : (1 + h * T) * (1 + h * T) = 1 + h * T + h * T + h * T * (h * T) := by noncomm_ring
  have e2 : h * T * (h * T) = h * h * (T * T) := by
    rw [mul_assoc, ← mul_assoc T h T, ← hc T, mul_assoc, ← mul_assoc]
  rw [e1, e2, hq]
  noncomm_ring

end Generators

end QOU.StandardModel.ConnectedHOrder
