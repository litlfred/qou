import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# N12 / O5 — T(3,5) versus the electroweak triplet T(2,4), T(2,6), T(2,8)

Exploratory probe (not a content block).  Companion of
`computations/probes/n12_t35_triplet_relation.py`.  Ring-first: every statement is an
identity in an arbitrary commutative ring (or monoid), no fractions, no `sorry`, no axioms.

* `t35_braid_word` — in any monoid with the braid relation, `(ab)^5 = (aba)^3 b`
  (the corpus claim "T(3,5) is the electron word cubed times one letter").
* `alexander_T35` — `(x^15-1)(x-1) = (x^3-1)(x^5-1) Φ₁₅(x)`.
* `alexander_T35_triplet_bezout` / `..._no_common_root` — Φ₁₅ and the product of the
  triplet Alexander polynomials generate the ideal `(5)`: no common root wherever `5 ≠ 0`.
* `jones_T35_triplet_bezout_*` — the same for the Jones polynomials (constants 2, 3, 1).
* `monodromy_T35_fifth_power_fixed_free` — an eigenvalue of the T(3,5) monodromy is never a
  5th root of unity where `3 ≠ 0`, so `h^5` (order 3) fixes no nonzero homology class,
  while every order-3 element of `S₅ = Aut(Bring)` fixes a rank-4 sublattice of `H₁(Bring)`.
* `monodromy_T29_ninth_power` — `x^9 + 1 = (x+1) Φ₆(x) Φ₁₈(x)`, so the T(2,9) monodromy
  satisfies `h^9 = -1`, which no element of `S₅` does on `H₁(Bring) = 2·std`.
-/

namespace QOU.Probes.N12T35

/-- `(σ₀σ₁)^5 = (σ₀σ₁σ₀)^3 σ₁` from the braid relation alone. -/
theorem t35_braid_word {M : Type*} [Monoid M] (a b : M) (h : a * b * a = b * a * b) :
    (a * b) ^ 5 = (a * b * a) ^ 3 * b := by
  calc (a * b) ^ 5 = (a * b * a) * ((b * a * b) * (a * b * a * b)) := by
          simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = (a * b * a) * ((a * b * a) * (a * b * a * b)) := by rw [← h]
    _ = (a * b * a) ^ 3 * b := by simp only [pow_succ, pow_zero, one_mul, mul_assoc]

/-- Φ₁₅, the Alexander polynomial of T(3,5). -/
def phi15 {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 8 - x ^ 7 + x ^ 5 - x ^ 4 + x ^ 3 - x + 1

/-- Alexander polynomials of T(2,4), T(2,6), T(2,8): `(x^{2k}-1)/(x+1)`. -/
def alex24 {R : Type*} [CommRing R] (x : R) : R := (x - 1) * (x ^ 2 + 1)
def alex26 {R : Type*} [CommRing R] (x : R) : R := (x - 1) * (x ^ 2 - x + 1) * (x ^ 2 + x + 1)
def alex28 {R : Type*} [CommRing R] (x : R) : R := (x - 1) * (x ^ 2 + 1) * (x ^ 4 + 1)

theorem alexander_T35 {R : Type*} [CommRing R] (x : R) :
    (x ^ 15 - 1) * (x - 1) = (x ^ 3 - 1) * (x ^ 5 - 1) * phi15 x := by
  unfold phi15; ring

theorem alexander_T2k {R : Type*} [CommRing R] (x : R) :
    alex24 x * (x + 1) = x ^ 4 - 1 ∧ alex26 x * (x + 1) = x ^ 6 - 1 ∧
      alex28 x * (x + 1) = x ^ 8 - 1 := by
  unfold alex24 alex26 alex28; refine ⟨by ring, by ring, by ring⟩

/-- Integer Bezout identity: `u Φ₁₅ + v (Δ₂₄ Δ₂₆ Δ₂₈) = 5`. -/
theorem alexander_T35_triplet_bezout {R : Type*} [CommRing R] (x : R) :
    (14 * x ^ 14 - 34 * x ^ 13 + 53 * x ^ 12 - 87 * x ^ 11 + 115 * x ^ 10 - 137 * x ^ 9
        + 160 * x ^ 8 - 163 * x ^ 7 + 154 * x ^ 6 - 139 * x ^ 5 + 110 * x ^ 4 - 86 * x ^ 3
        + 53 * x ^ 2 - 26 * x + 18) * phi15 x
      + (-14 * x ^ 7 + 6 * x ^ 6 + 15 * x ^ 5 - 5 * x ^ 4 - 3 * x ^ 3 - 14 * x ^ 2 - 5 * x + 13)
        * (alex24 x * alex26 x * alex28 x) = 5 := by
  unfold phi15 alex24 alex26 alex28; ring

theorem alexander_T35_triplet_no_common_root {R : Type*} [CommRing R] (x : R)
    (h5 : (5 : R) ≠ 0) (h : phi15 x = 0) : alex24 x * alex26 x * alex28 x ≠ 0 := by
  intro hp
  apply h5
  rw [← alexander_T35_triplet_bezout x, h, hp]; ring

/-- Jones polynomials, stripped of their monomial unit, in `s = t^{1/2}`:
`J₃₅ = s^12 - s^4 - 1`, `J₂₄ = s^8 - s^6 + s^4 + 1`, `J₂₆ = (s^4+1)(s^8-s^6+1)`,
`J₂₈ = s^16 - s^14 + s^12 - s^10 + s^8 - s^6 + s^4 + 1`. -/
theorem jones_T35_triplet_bezout_24 {R : Type*} [CommRing R] (s : R) :
    (-2 * s ^ 6 + 3 * s ^ 4 - 2 * s ^ 2 - 1) * (s ^ 12 - s ^ 4 - 1)
      + (2 * s ^ 10 - s ^ 8 - s ^ 6 + s ^ 4 - 2 * s ^ 2 + 1) * (s ^ 8 - s ^ 6 + s ^ 4 + 1)
      = 2 := by ring

theorem jones_T35_triplet_bezout_26 {R : Type*} [CommRing R] (s : R) :
    (-s ^ 6 + 2 * s ^ 4 - s ^ 2 - 1) * (s ^ 12 - s ^ 4 - 1)
      + (s ^ 6 - s ^ 4 - s ^ 2 + 2) * ((s ^ 4 + 1) * (s ^ 8 - s ^ 6 + 1)) = 3 := by ring

theorem jones_T35_triplet_bezout_28 {R : Type*} [CommRing R] (s : R) :
    (-s ^ 14 - s ^ 12 + 3 * s ^ 10 - 2 * s ^ 8 + s ^ 2 - 3) * (s ^ 12 - s ^ 4 - 1)
      + (s ^ 10 + 2 * s ^ 8 - 2 * s ^ 6 - s ^ 4 + s ^ 2 - 2)
        * (s ^ 16 - s ^ 14 + s ^ 12 - s ^ 10 + s ^ 8 - s ^ 6 + s ^ 4 + 1) = 1 := by ring

/-- `Φ₃ Φ₁₅ - (x^5+2)(x^5-1) = 3`. -/
theorem phi15_t5_bezout {R : Type*} [CommRing R] (x : R) :
    (x ^ 2 + x + 1) * phi15 x - (x ^ 5 + 2) * (x ^ 5 - 1) = 3 := by
  unfold phi15; ring

/-- A root of Φ₁₅ is never a fifth root of unity (where `3 ≠ 0`): `h^5` has no eigenvalue 1. -/
theorem monodromy_T35_fifth_power_fixed_free {R : Type*} [CommRing R] (x : R)
    (h3 : (3 : R) ≠ 0) (h : phi15 x = 0) : x ^ 5 ≠ 1 := by
  intro h5
  apply h3
  rw [← phi15_t5_bezout x, h, h5]; ring

/-- `x^9 + 1 = (x+1) Φ₆ Φ₁₈`, and `Δ_{T(2,9)} = Φ₆ Φ₁₈`. -/
theorem monodromy_T29_ninth_power {R : Type*} [CommRing R] (x : R) :
    x ^ 9 + 1 = (x + 1) * ((x ^ 2 - x + 1) * (x ^ 6 - x ^ 3 + 1)) := by ring


/-! ## O8: linking numbers of two-component torus links

A two-component torus link is `T(2a, 2b)` with `gcd(a, b) = 1`; its components are `T(a, b)` and
its linking number is `a * b` (Rolfsen §5.D).  The triplet is `a = 1`, `b = k ∈ {2, 3, 4}`, so
`lk = k`, and Seifert genus `k - 1`.  `lk = 1` forces `a = b = 1`, the Hopf link `T(2,2)`,
of genus `0`, which condition C1 (`0 < g < 4`) of the triplet conjecture excludes. -/

theorem torus_link_lk_one {a b : ℕ} (h : a * b = 1) : a = 1 ∧ b = 1 :=
  ⟨Nat.eq_one_of_mul_eq_one_right h, Nat.eq_one_of_mul_eq_one_left h⟩

theorem triplet_window_lk_ge_two {k : ℕ} (hg : 0 < k - 1) : k ≠ 1 := by omega

end QOU.Probes.N12T35
