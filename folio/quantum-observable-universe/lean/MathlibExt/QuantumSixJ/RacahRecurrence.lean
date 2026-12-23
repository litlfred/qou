/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QRacah
import MathlibExt.QuantumSixJ.RacahPentagon

/-!
# The three-term recurrence of the Racah sum in one colour

Fix five colours of a tetrahedron and let the sixth, `E`, run through its values `E - 2, E, E + 2`.
The three Racah sums satisfy a linear relation whose coefficients are products of quantum
integers.  This is the recurrence of the `6j` symbol in the channel label `E`.  In the parameters of
`MathlibExt.QuantumSixJ.QRacah` a step in `E` also moves some of the parameters, so the recurrence
is proved here directly from the Racah sum.

In Racah data, raising `E = A + B - S` by `2` raises the two face numbers `A`, `B` and the two pair
numbers `P`, `Q` by `1`.  The proof goes through the half-way points: `rSum_up_down`, applied at
the middle value and at the two points between, gives three relations among five sums, and two of
the sums are eliminated.

## Main results

* `zInt_map`: `[n]` at integer `n` commutes with ring homomorphisms.
* `racahSum_three_term`: the recurrence, in every commutative ring.
* `quantum_sixJ_qRacah`: the identification with the `q`-Racah polynomial, cleared and with units,
  and the recurrence, together.

## References

* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
* R. Koekoek, P. A. Lesky, R. F. Swarttouw, *Hypergeometric Orthogonal Polynomials and Their
  `q`-Analogues*, Springer 2010, §14.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset Polynomial

variable {R : Type*} [CommRing R]

theorem zInt_map {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (n : ℤ) :
    f (zInt δ n) = zInt (f δ) n := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg <;> simp [zInt_neg, map_qInt]

/-- The coefficient of the upper neighbour `E + 2`. -/
def recUp (δ : R) (α A B C P Q S : ℤ) : R :=
  zInt δ (A + B - S) * (zInt δ (P - α + 1) * zInt δ (P - C + 1)) *
    (zInt δ (Q - α + 1) * zInt δ (Q - C + 1))

/-- The coefficient of the lower neighbour `E - 2`. -/
def recDown (δ : R) (A B S : ℤ) : R :=
  zInt δ (A + B - S + 2) * (zInt δ (S - A + 1) * zInt δ (S - B + 1)) *
    (zInt δ (A + 1) * zInt δ (B + 1))

/-- The coefficient of the middle term. -/
def recMid (δ : R) (α A B C P Q S : ℤ) : R :=
  zInt δ (Q - A) * zInt δ (P - B + 1) *
      (zInt δ (A + B - S) * zInt δ (A + B - S + 1) * zInt δ (A + B - S + 2))
    - zInt δ (P - α + 1) * zInt δ (P - C + 1) * zInt δ (S - A) * zInt δ (A + 2)
      * zInt δ (A + B - S)
    - zInt δ (Q - α) * zInt δ (Q - C) * zInt δ (S - B + 1) * zInt δ (B + 1)
      * zInt δ (A + B - S + 2)

/-- The recurrence at integer arguments, before the common factor `[P - B + 1]` is cancelled. -/
theorem rSum_three_term_mul {δ : R} (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))
    {α A B C P Q S : ℤ} (hα : 0 ≤ α) (h : α + A + B + C = P + Q + S) :
    zInt δ (P - B + 1) * (recMid δ α A B C P Q S * rSum δ α A B C P Q S) =
      zInt δ (P - B + 1) *
        (recUp δ α A B C P Q S * rSum δ α (A + 1) (B + 1) C (P + 1) (Q + 1) S
          + recDown δ A B S * rSum δ α (A - 1) (B - 1) C (P - 1) (Q - 1) S) := by
  have r₀ := rSum_up_down hu hα h
  have r₁ := rSum_up_down hu (α := α) (A := B) (B := A + 1) (C := C) (P := Q) (Q := P + 1) (S := S)
    hα (by linarith)
  have r₂ := rSum_up_down hu (α := α) (A := B - 1) (B := A) (C := C) (P := Q - 1) (Q := P) (S := S)
    hα (by linarith)
  rw [rSum_perm₂ α B (A + 1), rSum_perm₂ α (B + 1) (A + 1), rSum_perm₂ α B (A + 1 - 1)] at r₁
  rw [rSum_perm₂ α (B - 1) A, rSum_perm₂ α (B - 1 + 1) A, rSum_perm₂ α (B - 1) (A - 1)] at r₂
  simp only [add_sub_cancel_right, sub_add_cancel] at r₁ r₂
  rw [show P + 1 - B = P - B + 1 by ring, show B + (A + 1) - S + 1 = A + B - S + 2 by ring,
    show S - (A + 1) + 1 = S - A by ring, show A + 1 + 1 = A + 2 by ring] at r₁
  rw [show P - (B - 1) = P - B + 1 by ring, show B - 1 + A - S + 1 = A + B - S by ring,
    show Q - 1 - α + 1 = Q - α by ring, show Q - 1 - C + 1 = Q - C by ring] at r₂
  unfold recMid recUp recDown
  linear_combination
    zInt δ (P - B + 1) ^ 2 * zInt δ (A + B - S + 2) * zInt δ (A + B - S) * r₀
    + zInt δ (P - α + 1) * zInt δ (P - C + 1) * zInt δ (P - B + 1) * zInt δ (A + B - S) * r₁
    + zInt δ (S - B + 1) * zInt δ (B + 1) * zInt δ (P - B + 1) * zInt δ (A + B - S + 2) * r₂

/-- **The three-term recurrence of the Racah sum**, in every commutative ring and for every `δ`.
The middle term has face numbers `α, A + 1, B + 1, C` and pair numbers `P + 1, Q + 1, S`; its
neighbours have `A, B, P, Q` raised or lowered by `1`, so the colour `E = A + B + 2 - S` is raised
or lowered by `2` and the other five colours stay. -/
theorem racahSum_three_term (δ : R) {α A B C P Q S : ℕ} (h : α + A + B + C = P + Q + S)
    (hBP : B ≤ P) :
    recMid δ α (A + 1) (B + 1) C (P + 1) (Q + 1) S
        * racahSum δ ![α, A + 1, B + 1, C] ![P + 1, Q + 1, S] =
      recUp δ α (A + 1) (B + 1) C (P + 1) (Q + 1) S
          * racahSum δ ![α, A + 2, B + 2, C] ![P + 2, Q + 2, S]
        + recDown δ (A + 1) (B + 1) S * racahSum δ ![α, A, B, C] ![P, Q, S] := by
  have key := eq_of_universal δ
    (p := recMid X α (A + 1) (B + 1) C (P + 1) (Q + 1) S
      * racahSum X ![α, A + 1, B + 1, C] ![P + 1, Q + 1, S])
    (q := recUp X α (A + 1) (B + 1) C (P + 1) (Q + 1) S
        * racahSum X ![α, A + 2, B + 2, C] ![P + 2, Q + 2, S]
      + recDown X (A + 1) (B + 1) S * racahSum X ![α, A, B, C] ![P, Q, S]) (by
    have hu := isUnit_qInt_universal
    have r := rSum_three_term_mul hu (α := α) (A := A + 1) (B := B + 1) (C := C) (P := P + 1)
      (Q := Q + 1) (S := S) (Int.natCast_nonneg α) (by omega)
    have hne : IsUnit (zInt (algebraMap ℤ[X] (FractionRing ℤ[X]) X)
        ((P : ℤ) + 1 - (B + 1) + 1)) := by
      rw [show (P : ℤ) + 1 - (B + 1) + 1 = ((P - B + 1 : ℕ) : ℤ) by omega, zInt_natCast]
      exact hu _
    have r := hne.mul_left_cancel r
    have s₀ := racahSum_eq_rSum hu h
    have s₁ := racahSum_eq_rSum hu (α := α) (A := A + 1) (B := B + 1) (C := C) (P := P + 1)
      (Q := Q + 1) (S := S) (by omega)
    have s₂ := racahSum_eq_rSum hu (α := α) (A := A + 2) (B := B + 2) (C := C) (P := P + 2)
      (Q := Q + 2) (S := S) (by omega)
    push_cast at s₁ s₂
    simp only [add_sub_cancel_right, add_assoc, show (1 : ℤ) + 1 = 2 from rfl] at r
    simp only [recMid, recUp, recDown, map_add, map_sub, map_mul, zInt_map, map_racahSum, s₀, s₁, s₂]
    simp only [recMid, recUp, recDown] at r
    exact r)
  simpa only [recMid, recUp, recDown, map_add, map_sub, map_mul, zInt_map, map_racahSum,
    specialize_X] using key

/-- **The quantum `6j` symbols are `q`-Racah polynomials.**  Let `q` be a unit of a commutative ring
and `δ = q + q⁻¹`.  For Racah data `a, b` whose largest face number is `a 0`:

1. the Racah sum is the terminating `₄φ₃` series in base `q ^ 2`, cleared, with no further
   hypothesis on `q`;
2. it is a constant times a `q`-Racah polynomial when `1 - q ^ (2 m)` is a unit for `1 ≤ m ≤ b 0`;
3. in one colour it satisfies the three-term recurrence, for every value of the loop variable. -/
theorem quantum_sixJ_qRacah (q : Rˣ) :
    (∀ (a : Fin 4 → ℕ) (b : Fin 3 → ℕ), ∑ i, a i = ∑ j, b j → (∀ i, a i ≤ a 0) →
      (∀ j, a 0 ≤ b j) →
      racahSum (loopOf q) a b * racahHead (loopOf q) a b *
          phiDen (racahLower q a) ((q ^ 2 : Rˣ) : R) (b 0 - a 0) =
        (-1) ^ a 0 * qFact (loopOf q) (a 0 + 1) *
          phiNum (racahUpper q a b) (racahLower q a) ((q ^ 2 : Rˣ) : R) ((q ^ 2 : Rˣ) : R)
            (b 0 - a 0)) ∧
    (∀ (a : Fin 4 → ℕ) (b : Fin 3 → ℕ), ∑ i, a i = ∑ j, b j → (∀ i, a i ≤ a 0) →
      (∀ j, a 0 ≤ b j) → (∀ m : ℕ, 1 ≤ m → m ≤ b 0 → IsUnit (1 - (q : R) ^ (2 * m))) →
      racahSum (loopOf q) a b * racahHead (loopOf q) a b =
        (-1) ^ a 0 * qFact (loopOf q) (a 0 + 1) *
          qRacahPoly (q ^ 2) ((q ^ 2) ^ ((a 0 : ℤ) - a 1)) ((q ^ 2) ^ ((a 0 : ℤ) + a 1 + 1 - b 0))
            ((q ^ 2) ^ ((a 0 : ℤ) - a 3)) ((q ^ 2) ^ ((a 0 : ℤ) + a 3 - b 1 - b 2 - 1))
            (b 0 - a 0) (b 1 - a 0)) ∧
    (∀ (δ : R) (α A B C P Q S : ℕ), α + A + B + C = P + Q + S → B ≤ P →
      recMid δ α (A + 1) (B + 1) C (P + 1) (Q + 1) S
          * racahSum δ ![α, A + 1, B + 1, C] ![P + 1, Q + 1, S] =
        recUp δ α (A + 1) (B + 1) C (P + 1) (Q + 1) S
            * racahSum δ ![α, A + 2, B + 2, C] ![P + 2, Q + 2, S]
          + recDown δ (A + 1) (B + 1) S * racahSum δ ![α, A, B, C] ![P, Q, S]) :=
  ⟨fun _ b hab ha hb => racahSum_mul_phiDen hab ha hb ⟨0, by have := hb 0; omega⟩,
    fun _ _ hab ha hb hu => racahSum_eq_qRacahPoly hab ha hb hu,
    fun δ _ _ _ _ _ _ _ h hBP => racahSum_three_term δ h hBP⟩

end MathlibExt.QuantumSixJ
