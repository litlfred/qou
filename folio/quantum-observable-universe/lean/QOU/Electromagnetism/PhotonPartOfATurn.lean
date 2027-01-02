import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.LinearCombination

/-!
# One scale for two charged strands, and the photon part of a turn

Strands of degrees `d`, `e` with crossing scales `s ^ (-e)`, `s ^ (-d)` and `q = s ^ (d e)` carry the line charges `e k` and `-d k`.

* `one_scale_degrees`: all crossings have one scale exactly if `s = u ^ ((d + e) k ^ 2)`.
* `mutual_turn`, `self_turn`: the parts of the line in the full turns, as powers of `q`, cleared of fractions.
* `photon_part`: a form on weights splits into its part along `Q`, which is the product of the charges, and a part that does not see `Q`.
* `norm_of_charge`: the norm of `Q` over the letters.
* `line_trace`: the line charge does not have quantum trace `0`.
-/

set_option autoImplicit false

open Finset

namespace QOU.Electromagnetism.PhotonPartOfATurn

section Scale

variable {G : Type*} [CommGroup G]

/-- **One scale.** The scales of the two strands with themselves, `s ^ (-e) u ^ ((e k)^2)` and `s ^ (-d) u ^ ((d k)^2)`, both equal the crossing
`u ^ (-(d e k^2))` of one with the other exactly if `s = u ^ ((d + e) k^2)`. -/
theorem one_scale_degrees (s u : G) (d e k : ℤ) (h : IsCoprime d e) :
    (s ^ (-e) * u ^ ((e * k) ^ 2) = u ^ (-(d * e * k ^ 2)) ∧ s ^ (-d) * u ^ ((d * k) ^ 2) = u ^ (-(d * e * k ^ 2))) ↔
      s = u ^ ((d + e) * k ^ 2) := by
  have key : ∀ m n : ℤ, n = -(d * e * k ^ 2) + m * ((d + e) * k ^ 2) →
      (s ^ (-m) * u ^ n = u ^ (-(d * e * k ^ 2)) ↔ (s * (u ^ ((d + e) * k ^ 2))⁻¹) ^ m = 1) := by
    rintro m _ rfl
    rw [mul_zpow, inv_zpow, ← zpow_mul, mul_comm _ m, zpow_add, zpow_neg, mul_inv_eq_one, ← mul_assoc, mul_comm (s ^ m)⁻¹, mul_assoc, mul_eq_left,
      inv_mul_eq_one]
  rw [key e _ (by ring), key d _ (by ring), ← mul_inv_eq_one (a := s)]
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨a, b, hab⟩ := h
    generalize s * (u ^ ((d + e) * k ^ 2))⁻¹ = w at h1 h2 ⊢
    rw [← zpow_one w, ← hab, zpow_add, mul_comm a, mul_comm b, zpow_mul, zpow_mul, h1, h2, one_zpow, one_zpow, one_mul]
  · intro h1
    rw [h1, one_zpow, one_zpow]; exact ⟨rfl, rfl⟩

/-- The full turn of one charged strand around the other, to the power `d + e`, is `q ^ (-2)`. -/
theorem mutual_turn (s u : G) (d e k : ℤ) (h : s = u ^ ((d + e) * k ^ 2)) :
    (u ^ (2 * ((e * k) * (-(d * k))))) ^ (d + e) = (s ^ (d * e)) ^ (-2 : ℤ) := by
  rw [h, ← zpow_mul, ← zpow_mul, ← zpow_mul]; congr 1; ring

/-- The line's part in the full turn of the strand of degree `d` around itself, to the power `d (d + e)`, is `q ^ (2 e)`. -/
theorem self_turn (s u : G) (d e k : ℤ) (h : s = u ^ ((d + e) * k ^ 2)) :
    (u ^ (2 * (e * k) ^ 2)) ^ (d * (d + e)) = (s ^ (d * e)) ^ (2 * e) := by
  rw [h, ← zpow_mul, ← zpow_mul, ← zpow_mul]; congr 1; ring

end Scale

section Form

variable {R ι : Type*} [CommRing R] (s : Finset ι)

/-- **The photon part of a turn is the product of the charges.** For weights `x`, `y` and a direction `Q` with norm `N`, let `a`, `b` be their
charges. Then `N x - a Q` and `N y - b Q` have charge `0`, and `N ^ 2` times the form of `x` and `y` is `N a b` plus the form of these two. -/
theorem photon_part (Q x y : ι → R) (N a b : R) (hN : ∑ i ∈ s, Q i * Q i = N) (ha : ∑ i ∈ s, Q i * x i = a) (hb : ∑ i ∈ s, Q i * y i = b) :
    ∑ i ∈ s, (N * x i - a * Q i) * Q i = 0 ∧
    N ^ 2 * ∑ i ∈ s, x i * y i = N * (a * b) + ∑ i ∈ s, (N * x i - a * Q i) * (N * y i - b * Q i) := by
  have e1 : ∑ i ∈ s, (N * x i - a * Q i) * Q i = N * ∑ i ∈ s, Q i * x i - a * ∑ i ∈ s, Q i * Q i := by
    simp only [mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by ring
  have e2 : ∑ i ∈ s, (N * x i - a * Q i) * (N * y i - b * Q i) =
      N ^ 2 * ∑ i ∈ s, x i * y i - N * b * ∑ i ∈ s, Q i * x i - a * N * ∑ i ∈ s, Q i * y i + a * b * ∑ i ∈ s, Q i * Q i := by
    simp only [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by ring
  rw [e1, e2, ha, hb, hN]
  constructor <;> ring

/-- **The norm of the charge.** One letter of charge `c`, one of charge `0` and `r` letters of charge `-1`, with `c = r`, the unit being `1 / r`: the sum
of the charges is `0` and the norm is `r (r + 1)`. -/
theorem norm_of_charge (r : ℕ) : (r : R) + 0 + ∑ _i ∈ range r, (-1 : R) = 0 ∧
    (r : R) * r + 0 * 0 + ∑ _i ∈ range r, (-1 : R) * (-1) = r * (r + 1) := by
  rw [sum_const, sum_const, card_range, nsmul_eq_mul, nsmul_eq_mul]
  constructor <;> ring

end Form

/-- **The line charge does not have quantum trace `0`.** With `δ` the quantum dimension of `V` and `δ ^ 2 - 1` that of `W`, the charge `3` on `V` and
`-2` on `W` has the trace `-(2 δ + 1) (δ - 2)`. The combination with trace `0` is `δ ^ 2 - 1` on `V` and `-δ` on `W`. -/
theorem line_trace {R : Type*} [CommRing R] (δ : R) :
    3 * δ + (-2) * (δ ^ 2 - 1) = -((2 * δ + 1) * (δ - 2)) ∧ (δ ^ 2 - 1) * δ + (-δ) * (δ ^ 2 - 1) = 0 := by
  constructor <;> ring

end QOU.Electromagnetism.PhotonPartOfATurn
