import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The two remaining normalisers are one normaliser at the two roots (row F32)

`p` is the inverse of `q`, and `t` is the closed form of the Markov trace of the Borromean word.

* `csign_eq`: `[3]_q! / q ^ 3` is `(1 + p ^ 2) (1 + p ^ 2 + p ^ 4)`.
* `csign_swap`: exchanging `q` and `p` turns `[3]_q! / q ^ 3` into `[3]_q! q ^ 3`.
* `trace_swap`: the equation for `t` does not change under this exchange.
* `abs_trace_le_one`: `|t| ≤ 1` when `25 (q - p) ^ 2 ≤ 9`.
* `not_projector`: with colour factor `1`, the proton relation has no solution when `2 M < m + 12`.

No measured value: the inequalities are hypotheses.
-/

namespace QOU.PreTranscription.T2NormaliserRoot

section Ring

variable {R : Type*} [CommRing R]

/-- `[3]_q! = (q + q⁻¹) (q ^ 2 + 1 + q⁻²)`. -/
def fact3 (q p : R) : R := (q + p) * (q ^ 2 + 1 + p ^ 2)

/-- The normaliser `[3]_q! / q ^ 3`, as a function of `q` and its inverse. -/
def csign (q p : R) : R := fact3 q p * p ^ 3

theorem csign_eq {q p : R} (h : q * p = 1) :
    csign q p = (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) := by
  have a : (q + p) * p = 1 + p ^ 2 := by linear_combination h
  have b : (q ^ 2 + 1 + p ^ 2) * p ^ 2 = 1 + p ^ 2 + p ^ 4 := by
    linear_combination (q * p + 1) * h
  calc csign q p = ((q + p) * p) * ((q ^ 2 + 1 + p ^ 2) * p ^ 2) := by
        simp only [csign, fact3]; ring
    _ = _ := by rw [a, b]

theorem csign_swap (q p : R) : csign p q = fact3 q p * q ^ 3 := by
  simp only [csign, fact3]; ring

/-- The closed form of the trace, cleared of its denominator. -/
def IsTrace (q p t : R) : Prop :=
  t * ((q - p) ^ 2 + 4) = 4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6

theorem trace_swap (q p t : R) : IsTrace p q t ↔ IsTrace q p t := by
  have e : (p - q) ^ 2 = (q - p) ^ 2 := by ring
  have e4 : (p - q) ^ 4 = (q - p) ^ 4 := by ring
  have e6 : (p - q) ^ 6 = (q - p) ^ 6 := by ring
  simp only [IsTrace, e, e4, e6]

end Ring

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

theorem abs_trace_le_one {q p t : F} (ht : IsTrace q p t) (hx : 25 * (q - p) ^ 2 ≤ 9) :
    |t| ≤ 1 := by
  obtain ⟨x, hxd⟩ : ∃ x, x = (q - p) ^ 2 := ⟨_, rfl⟩
  have x0 : 0 ≤ x := hxd ▸ sq_nonneg _
  have ht' : t * (x + 4) = 4 + x - 3 * x ^ 2 - x ^ 3 := by
    have := ht
    simp only [IsTrace] at this
    rw [hxd, this]; ring
  rw [← hxd] at hx
  have h2 : 25 * x ^ 2 ≤ 9 * x := by nlinarith [mul_nonneg (sub_nonneg.2 hx) x0]
  have h3 : 25 * x ^ 3 ≤ 9 * x ^ 2 := by nlinarith [mul_nonneg (sub_nonneg.2 hx) (sq_nonneg x)]
  have h3' : 0 ≤ x ^ 3 := pow_nonneg x0 3
  have hpos : 0 < x + 4 := by linarith
  rw [abs_le]
  constructor
  · by_contra h
    nlinarith [mul_pos (sub_pos.2 (not_le.1 h)) hpos, sq_nonneg x]
  · by_contra h
    nlinarith [mul_pos (sub_pos.2 (not_le.1 h)) hpos, sq_nonneg x]

/-- The lepton relation with `16 v ≤ M` bounds `q - p`. -/
theorem near_one {q p v M : F} (hqp : q * p = 1) (hv : 0 < v) (hlepton : M * (1 - p) ^ 2 = v)
    (hM : 16 * v ≤ M) : 25 * (q - p) ^ 2 ≤ 9 := by
  have M0 : 0 < M := lt_of_lt_of_le (by linarith) hM
  have hp : 16 * (1 - p) ^ 2 ≤ 1 := by
    by_contra h
    nlinarith [mul_pos M0 (sub_pos.2 (not_le.1 h))]
  have h1 : 3 ≤ 4 * p := by
    by_contra h
    nlinarith [not_le.1 h]
  have h2 : 4 * p ≤ 5 := by
    by_contra h
    nlinarith [not_le.1 h]
  have p0 : 0 < p := by linarith
  have q0 : 0 < q := by
    by_contra h
    nlinarith [mul_nonneg (neg_nonneg.2 (not_lt.1 h)) p0.le]
  have hq1 : 3 * q ≤ 4 := by nlinarith [mul_nonneg (sub_nonneg.2 h1) q0.le]
  have hq2 : 4 ≤ 5 * q := by nlinarith [mul_nonneg (sub_nonneg.2 h2) q0.le]
  have a : 5 * (q - p) ≤ 3 := by linarith
  have b : -3 ≤ 5 * (q - p) := by linarith
  nlinarith [mul_nonneg (sub_nonneg.2 a) (sub_nonneg.2 b)]

theorem not_projector {q p t v M m : F} (hqp : q * p = 1) (ht : IsTrace q p t) (hv : 0 < v)
    (hlepton : M * (1 - p) ^ 2 = v) (hM : 16 * v ≤ M) (hm : 2 * M < m + 12) :
    m ≠ 2 * M * |t| - 12 := fun h => by
  have M0 : 0 < M := lt_of_lt_of_le (by linarith) hM
  have h1 := abs_trace_le_one ht (near_one hqp hv hlepton hM)
  nlinarith [mul_nonneg M0.le (sub_nonneg.2 h1)]

/-- Row F32: the powers `q ^ (-3)` and `q ^ 3` of the normaliser are one normaliser at the two
roots `q` and `q⁻¹`, the trace is the same at both, and colour factor `1` is excluded. -/
theorem normaliser_root :
    (∀ q p : F, q * p = 1 → csign q p = (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) ∧
    (∀ q p : F, csign p q = fact3 q p * q ^ 3) ∧
    (∀ q p t : F, IsTrace p q t ↔ IsTrace q p t) ∧
    ∀ q p t v M m : F, q * p = 1 → IsTrace q p t → 0 < v → M * (1 - p) ^ 2 = v → 16 * v ≤ M →
      2 * M < m + 12 → m ≠ 2 * M * |t| - 12 :=
  ⟨fun _ _ => csign_eq, csign_swap, trace_swap, fun _ _ _ _ _ _ => not_projector⟩

end QOU.PreTranscription.T2NormaliserRoot
