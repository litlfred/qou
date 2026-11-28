/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Canonical Quantum Planck Parameter `hbarQ` = `1 - q⁻¹` (`[CommRing R]`, Bean `qou-6bla`)

Establishes the single canonical spelling and division-free body for the substrate quantum Planck
parameter (`ℏ_q = 1 - q⁻¹`) across the corpus (`qou-6bla`, Half One):

* **Canonical identifier:** `hbarQ` (and squared companion `hbarQSq`);
* **Canonical division-free body:** `1 - (↑q⁻¹ : R)` for `q : Rˣ` over **any `[CommRing R]`**
  (and `1 - q⁻¹` over division rings / fields, avoiding the unnecessary quotient `(q - 1) / q`);
* **Distinct bar-odd Hecke generator:** `barOddGen (q : Rˣ) : R := (q : R) - (↑q⁻¹ : R)` (`h`),
  proved strictly distinct from `hbarQ` off `q = 1` (`barOddGen q - hbarQ q = q - 1`).

All definitions and theorems below hold over **any `[CommRing R]`** with **zero `sorry`**,
**zero custom axioms**, **zero `Real.*`**, **zero `[Field]`**, and **zero `field_simp`**.

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995)
-/

set_option autoImplicit false

namespace QOU.HbarQ

section CommRing

variable {R : Type*} [CommRing R]

/-- **Canonical substrate quantum Planck parameter (`qou-6bla`):**
`ℏ_q = 1 - q⁻¹` over any commutative ring `R` for a unit `q : Rˣ`. -/
def hbarQ (q : Rˣ) : R :=
  1 - (↑q⁻¹ : R)

/-- **Canonical squared quantum Planck parameter:** `ℏ_q² = (1 - q⁻¹)²`. -/
def hbarQSq (q : Rˣ) : R :=
  (hbarQ q) ^ 2

/-- **Explicit-inverse 2-argument companion:** `1 - qinv` when `q⁻¹` is supplied as an element
`qinv : R` satisfying `q * qinv = 1`. -/
def hbarQOfInv (qinv : R) : R :=
  1 - qinv

/-- **Bar-odd Iwahori–Hecke structure constant (`AGENTS.md` §7a):**
`h = q - q⁻¹` (`barOddGen`), which equals `hbarQ q * (q + 1)` rather than `hbarQ q`. -/
def barOddGen (q : Rˣ) : R :=
  (q : R) - (↑q⁻¹ : R)

@[simp] theorem hbarQ_def (q : Rˣ) : hbarQ q = 1 - (↑q⁻¹ : R) := rfl
@[simp] theorem hbarQSq_def (q : Rˣ) : hbarQSq q = (hbarQ q) ^ 2 := rfl
@[simp] theorem hbarQ_eq_hbarQOfInv (q : Rˣ) : hbarQ q = hbarQOfInv (↑q⁻¹ : R) := rfl

@[simp] theorem hbarQ_one : hbarQ (1 : Rˣ) = 0 := by
  simp [hbarQ]

@[simp] theorem hbarQSq_one : hbarQSq (1 : Rˣ) = 0 := by
  simp [hbarQSq]

/-- **Division-free equivalence of `(q - 1) · q⁻¹` and `1 - q⁻¹` (`[CommRing R]`):**
`((q : R) - 1) * (↑q⁻¹ : R) = hbarQ q`. -/
theorem sub_one_mul_inv_eq_hbarQ (q : Rˣ) :
    ((q : R) - 1) * (↑q⁻¹ : R) = hbarQ q := by
  unfold hbarQ
  have h1 : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination h1

theorem inv_mul_sub_one_eq_hbarQ (q : Rˣ) :
    (↑q⁻¹ : R) * ((q : R) - 1) = hbarQ q := by
  rw [mul_comm, sub_one_mul_inv_eq_hbarQ]

/-- **Cleared quotient identity:** `hbarQ q * q = q - 1`. -/
theorem hbarQ_mul_eq_sub_one (q : Rˣ) :
    hbarQ q * (q : R) = (q : R) - 1 := by
  unfold hbarQ
  have h1 : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  linear_combination -h1

theorem mul_hbarQ_eq_sub_one (q : Rˣ) :
    (q : R) * hbarQ q = (q : R) - 1 := by
  rw [mul_comm, hbarQ_mul_eq_sub_one]

/-- Explicit-inverse cleared identity for any `q qinv : R` with `q * qinv = 1`. -/
theorem hbarQOfInv_mul_eq_sub_one {q qinv : R} (hinv : q * qinv = 1) :
    hbarQOfInv qinv * q = q - 1 := by
  unfold hbarQOfInv
  linear_combination -hinv

/-- **Cleared square identity:** `hbarQSq q * q² = (q - 1)²`. -/
theorem hbarQSq_mul_sq_eq_sub_one_sq (q : Rˣ) :
    hbarQSq q * (q : R) ^ 2 = ((q : R) - 1) ^ 2 := by
  unfold hbarQSq
  rw [← mul_pow, hbarQ_mul_eq_sub_one]

/-- **Bar-odd-covariance of `hbarQ` under `q ↦ q⁻¹` (`[CommRing R]`):**
`hbarQ q⁻¹ = -q * hbarQ q`. -/
theorem hbarQ_bar_covariant (q : Rˣ) :
    hbarQ q⁻¹ = -(q : R) * hbarQ q := by
  unfold hbarQ
  rw [inv_inv]
  have h1 : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination -h1

/-- **Bar-even-covariance of `hbarQSq` under `q ↦ q⁻¹` (`[CommRing R]`):**
`hbarQSq q⁻¹ = q² * hbarQSq q`. -/
theorem hbarQSq_bar_covariant (q : Rˣ) :
    hbarQSq q⁻¹ = (q : R) ^ 2 * hbarQSq q := by
  unfold hbarQSq
  rw [hbarQ_bar_covariant]
  ring

/-- **Bar-norm identity (`[CommRing R]`):**
`-(hbarQ q * hbarQ q⁻¹) = q * hbarQSq q`. -/
theorem neg_hbarQ_mul_bar_eq_q_mul_hbarQSq (q : Rˣ) :
    -(hbarQ q * hbarQ q⁻¹) = (q : R) * hbarQSq q := by
  rw [hbarQ_bar_covariant, hbarQSq]
  ring

/-- **Bar-symmetric chord identity (`w_q = [2]_q - 2 = q · ℏ_q²` over `[CommRing R]`):**
`q * hbarQSq q = q + q⁻¹ - 2`. -/
theorem q_mul_hbarQSq_eq_chord (q : Rˣ) :
    (q : R) * hbarQSq q = (q : R) + (↑q⁻¹ : R) - 2 := by
  unfold hbarQSq hbarQ
  have h1 : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination ((↑q⁻¹ : R) - 2) * h1

/-- **`q · ℏ_q²` is strictly bar-invariant (`[CommRing R]`):**
`q⁻¹ * hbarQSq q⁻¹ = q * hbarQSq q`. -/
theorem q_mul_hbarQSq_bar_invariant (q : Rˣ) :
    (↑q⁻¹ : R) * hbarQSq q⁻¹ = (q : R) * hbarQSq q := by
  rw [q_mul_hbarQSq_eq_chord, q_mul_hbarQSq_eq_chord, inv_inv]
  ring

/-- **Selection-rule monomial bar-invariance (`[CommRing R]`):**
`(hbarQ q⁻¹)^{2j} · (q⁻¹)^j = (hbarQ q)^{2j} · q^j` for every `j : ℕ`. -/
theorem hbarQ_pow_two_mul_bar_invariant (q : Rˣ) (j : ℕ) :
    hbarQ q⁻¹ ^ (2 * j) * (↑q⁻¹ : R) ^ j = hbarQ q ^ (2 * j) * (q : R) ^ j := by
  have hlhs : hbarQ q⁻¹ ^ (2 * j) * (↑q⁻¹ : R) ^ j = ((↑q⁻¹ : R) * hbarQSq q⁻¹) ^ j := by
    unfold hbarQSq; rw [pow_mul, mul_pow, mul_comm]
  have hrhs : hbarQ q ^ (2 * j) * (q : R) ^ j = ((q : R) * hbarQSq q) ^ j := by
    unfold hbarQSq; rw [pow_mul, mul_pow, mul_comm]
  rw [hlhs, hrhs, q_mul_hbarQSq_bar_invariant]

/-- **Cleared brane-tower denominator (`[CommRing R]`):**
`(1 - hbarQSq q) * q² = 2q - 1`. -/
theorem one_sub_hbarQSq_mul_sq (q : Rˣ) :
    (1 - hbarQSq q) * (q : R) ^ 2 = 2 * (q : R) - 1 := by
  rw [sub_mul, one_mul, hbarQSq_mul_sq_eq_sub_one_sq]
  ring

/-- **Factorization of `barOddGen` (`q - q⁻¹`) through `hbarQ` (`1 - q⁻¹`):**
`barOddGen q = hbarQ q * (q + 1)` (at `q₀ ≈ 1.11`, `q₀ + 1 ≈ 2.11`). -/
theorem barOddGen_eq_hbarQ_mul_add_one (q : Rˣ) :
    barOddGen q = hbarQ q * ((q : R) + 1) := by
  unfold barOddGen hbarQ
  have h1 : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  linear_combination h1

/-- **Exact difference between `barOddGen` (`q - q⁻¹`) and `hbarQ` (`1 - q⁻¹`):**
`barOddGen q - hbarQ q = q - 1` unconditionally in every `[CommRing R]`. -/
theorem barOddGen_sub_hbarQ (q : Rˣ) :
    barOddGen q - hbarQ q = (q : R) - 1 := by
  unfold barOddGen hbarQ
  ring

/-- **Separation theorem (`qou-6bla`):**
`barOddGen q = hbarQ q ↔ (q : R) = 1` — `q - q⁻¹` and `1 - q⁻¹` never agree away from `q = 1`. -/
theorem barOddGen_eq_hbarQ_iff (q : Rˣ) :
    barOddGen q = hbarQ q ↔ (q : R) = 1 := by
  rw [← sub_eq_zero, barOddGen_sub_hbarQ, sub_eq_zero]

end CommRing

end QOU.HbarQ
