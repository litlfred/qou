/-
# The two q-integer conventions in this corpus, and where they stand to each other

A symbolic audit of every local `[n]_q` definition
(`computations/audits/q_integer_duplication_audit.py`, bean `qou-c041`) finds
**two** conventions in use under the same function names:

* **symmetric**  `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`  — 126 definitions
* **classical**  `[n]_q = (qⁿ − 1)/(q − 1)`       — 30 definitions

(plus one √q-normalised and one symmetric-in-`q²`). This file states the
relation between them over a generic commutative ring `[CommRing K]`, so that a
reader who meets `q_int` in an unfamiliar producer can tell what is at stake.

The results are three. The classical bracket is a **geometric sum**, hence
division-free and total. The symmetric one requires `q` and `q − q⁻¹` to be
units (`q d : Kˣ` with `(d : K) = q − q⁻¹`) and is undefined where `q = 1`.
And — the point — **the two never agree anywhere both are defined**: they differ
by `(1−q)·q⁻¹` at `n = 2`, which vanishes only when `q = 1`, contradicting
invertibility of `d = q − q⁻¹`.

No empirical input; nothing depends on `q₀`.
-/
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.Substrate.QIntegerConventions

variable {K : Type*} [CommRing K]

/-- The **classical** (Gaussian) `q`-integer, written as the geometric sum
`1 + q + ⋯ + qⁿ⁻¹`.  Division-free, so it is total: defined at every `q`,
including `q = 1` where it equals `n`. -/
def qClas (n : ℕ) (q : K) : K := ∑ i ∈ Finset.range n, q ^ i

/-- The **symmetric** `q`-integer `(qⁿ − q⁻ⁿ)·d⁻¹` for units `q d : Kˣ`
witnessing `(d : K) = q − q⁻¹`. -/
def qSymm (n : ℕ) (q d : Kˣ) : K := ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * (↑d⁻¹ : K)

/-- The classical bracket satisfies its defining quotient wherever `q ≠ 1`. -/
theorem qClas_mul_sub_one (n : ℕ) (q : K) :
    qClas n q * (q - 1) = q ^ n - 1 := by
  simpa [qClas] using geom_sum_mul q n

/-- `[2]` classically is `1 + q`. -/
theorem qClas_two (q : K) : qClas 2 q = 1 + q := by
  simp [qClas, Finset.sum_range_succ]

/-- `[2]` symmetrically is `(q² + 1)·q⁻¹` — equal to `q + q⁻¹`. -/
theorem qSymm_two (q d : Kˣ) (hd : (d : K) = (q : K) - (↑q⁻¹ : K)) :
    qSymm 2 q d = ((q : K) ^ 2 + 1) * (↑q⁻¹ : K) := by
  unfold qSymm
  have hfac : ((q : K) ^ 2 - (↑q⁻¹ : K) ^ 2) = ((q : K) + (↑q⁻¹ : K)) * (d : K) := by
    rw [hd]; ring
  rw [hfac, mul_assoc, d.mul_inv, mul_one]
  linear_combination (-(q : K)) * q.mul_inv

/-- **The bridge.**  The symmetric bracket at `q` is the classical bracket at
`q²`, normalised by `q^(n-1)`.  Stated at `n = 2` and `n = 3` over any
`[CommRing K]`. -/
theorem bridge_two (q d : Kˣ) (hd : (d : K) = (q : K) - (↑q⁻¹ : K)) :
    (q : K) * qSymm 2 q d = qClas 2 ((q : K) ^ 2) := by
  rw [qSymm_two q d hd, qClas_two]
  linear_combination (((q : K) ^ 2 + 1)) * q.mul_inv

theorem bridge_three (q d : Kˣ) (hd : (d : K) = (q : K) - (↑q⁻¹ : K)) :
    (q : K) ^ 2 * qSymm 3 q d = qClas 3 ((q : K) ^ 2) := by
  unfold qSymm qClas
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero]
  have hfac : ((q : K) ^ 3 - (↑q⁻¹ : K) ^ 3) =
      ((q : K) ^ 2 + (q : K) * (↑q⁻¹ : K) + (↑q⁻¹ : K) ^ 2) * (d : K) := by
    rw [hd]; ring
  rw [hfac, mul_assoc, d.mul_inv, mul_one]
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  linear_combination ((q : K) ^ 2 + (q : K) * (↑q⁻¹ : K) + 1) * hqi

/-- **The two conventions differ by `(1 − q)·q⁻¹` at `n = 2`.** -/
theorem qSymm_sub_qClas_two (q d : Kˣ) (hd : (d : K) = (q : K) - (↑q⁻¹ : K)) :
    qSymm 2 q d - qClas 2 (q : K) = (1 - (q : K)) * (↑q⁻¹ : K) := by
  rw [qSymm_two q d hd, qClas_two]
  linear_combination ((q : K) + 1) * q.mul_inv

/-- **They never agree where both are defined.**  Over any nontrivial
commutative ring, `d = q − q⁻¹` being a unit already forces `q ≠ 1`, and the
difference `(1 − q)·q⁻¹` is then nonzero. -/
theorem conventions_never_agree [Nontrivial K] (q d : Kˣ)
    (hd : (d : K) = (q : K) - (↑q⁻¹ : K)) :
    qSymm 2 q d ≠ qClas 2 (q : K) := by
  intro hcon
  have hdiff : qSymm 2 q d - qClas 2 (q : K) = 0 := sub_eq_zero.mpr hcon
  rw [qSymm_sub_qClas_two q d hd] at hdiff
  have h1q : (1 : K) - (q : K) = 0 := by
    calc (1 : K) - (q : K)
        = (1 - (q : K)) * ((↑q⁻¹ : K) * (q : K)) := by rw [q.inv_mul, mul_one]
      _ = ((1 - (q : K)) * (↑q⁻¹ : K)) * (q : K) := by ring
      _ = 0 := by rw [hdiff, zero_mul]
  have hq1 : (q : K) = 1 := (sub_eq_zero.mp h1q).symm
  have hqi1 : (↑q⁻¹ : K) = 1 := by
    calc (↑q⁻¹ : K) = 1 * (↑q⁻¹ : K) := (one_mul _).symm
      _ = (q : K) * (↑q⁻¹ : K) := by rw [hq1]
      _ = 1 := q.mul_inv
  have hd0 : (d : K) = 0 := by rw [hd, hq1, hqi1, sub_self]
  have h01 : (0 : K) = 1 := by
    calc (0 : K) = 0 * (↑d⁻¹ : K) := (zero_mul _).symm
      _ = (d : K) * (↑d⁻¹ : K) := by rw [hd0]
      _ = 1 := d.mul_inv
  exact zero_ne_one h01

/-- At `q = 1` the classical bracket is `n` — the value the symmetric one only
approaches. -/
theorem qClas_at_one (n : ℕ) : qClas n (1 : K) = n := by
  simp [qClas]

end QOU.Substrate.QIntegerConventions
