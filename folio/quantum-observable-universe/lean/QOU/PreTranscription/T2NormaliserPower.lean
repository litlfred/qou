import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Which power of `q` in the Borromean normaliser the two mass relations allow (row F32)

`p` is the inverse of `q` and `t` is the closed form of the Markov trace of the Borromean word. The
normaliser is `[3]_q!` times a power of `q`: `q ^ (-3)`, `1` or `q ^ 3`.

* `six_le_symm`: with the power `1` the observable is at least `6` for `3 / 4 ≤ p ≤ 5 / 4`.
* `inv_near_one`: the lepton relation with `16 v ≤ M` gives `3 / 4 ≤ p ≤ 5 / 4`.
* `normaliser_power`: the proton relation then excludes the power `1`; the power `q ^ (-3)` gives
  `1 < q` and the power `q ^ 3` gives `q < 1`.

No measured value: the two inequalities are hypotheses.
-/

namespace QOU.PreTranscription.T2NormaliserPower

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `[3]_q! = (q + q⁻¹) (q ^ 2 + 1 + q⁻²)`. -/
def fact3 (q p : F) : F := (q + p) * (q ^ 2 + 1 + p ^ 2)

/-- With `x = (q - p) ^ 2` and `w = q + p`, so `w ^ 2 = x + 4`, the bound `6 ≤ t w (x + 3)`. -/
theorem six_le_symm {q p t : F} (hqp : q * p = 1) (h1 : 3 ≤ 4 * p) (h2 : 4 * p ≤ 5)
    (ht : t * ((q - p) ^ 2 + 4) = 4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6) :
    6 ≤ t * fact3 q p := by
  have p0 : 0 < p := by linarith
  have q0 : 0 < q := by
    by_contra h
    nlinarith [mul_nonneg (neg_nonneg.2 (not_lt.1 h)) p0.le]
  have hq1 : 3 * q ≤ 4 := by nlinarith [mul_nonneg (sub_nonneg.2 h1) q0.le]
  have hq2 : 4 ≤ 5 * q := by nlinarith [mul_nonneg (sub_nonneg.2 h2) q0.le]
  obtain ⟨x, hx⟩ : ∃ x, x = (q - p) ^ 2 := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = q + p := ⟨_, rfl⟩
  have x0 : 0 ≤ x := hx ▸ sq_nonneg _
  have hx1 : 25 * x ≤ 9 := by
    have a : 5 * (q - p) ≤ 3 := by linarith
    have b : -3 ≤ 5 * (q - p) := by linarith
    rw [hx]; nlinarith [mul_nonneg (sub_nonneg.2 a) (sub_nonneg.2 b)]
  have w0 : 0 < w := by rw [hw]; linarith
  have hw2 : w ^ 2 = x + 4 := by rw [hw, hx]; linear_combination 4 * hqp
  have hwle : 4 * w ≤ x + 8 := by nlinarith [sq_nonneg (w - 2)]
  have ht' : t * w ^ 2 = 4 + x - 3 * x ^ 2 - x ^ 3 := by rw [hw2, hx, ht]; ring
  have hf : t * fact3 q p = t * w * (x + 3) := by
    have e : q ^ 2 + 1 + p ^ 2 = x + 3 := by rw [hx]; linear_combination 2 * hqp
    rw [fact3, e, ← hw]; ring
  have hx2 : 25 * x ^ 2 ≤ 9 * x := by nlinarith [mul_nonneg (sub_nonneg.2 hx1) x0]
  have hx3 : 25 * x ^ 3 ≤ 9 * x ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.2 hx1) (sq_nonneg x)]
  have hx4 : 25 * x ^ 4 ≤ 9 * x ^ 3 := by
    nlinarith [mul_nonneg (sub_nonneg.2 hx1) (pow_nonneg x0 3)]
  have key : 0 ≤ (t * w * (x + 3) - 6) * w := by
    have e : (t * w * (x + 3) - 6) * w
        = (4 + x - 3 * x ^ 2 - x ^ 3) * (x + 3) - 6 * w := by rw [← ht']; ring
    rw [e]; nlinarith
  rw [hf]
  exact sub_nonneg.1 (nonneg_of_mul_nonneg_left key w0)

theorem inv_near_one {p v M : F} (hv : 0 < v) (hlepton : M * (1 - p) ^ 2 = v)
    (hM : 16 * v ≤ M) : 3 ≤ 4 * p ∧ 4 * p ≤ 5 := by
  have M0 : 0 < M := lt_of_lt_of_le (by linarith) hM
  have hp : 16 * (1 - p) ^ 2 ≤ 1 := by
    by_contra h
    nlinarith [mul_pos M0 (sub_pos.2 (not_le.1 h))]
  constructor
  · by_contra h
    nlinarith [not_le.1 h]
  · by_contra h
    nlinarith [not_le.1 h]

/-- The proton relation with `m + 12 < 12 M` asks for an observable below `6`. -/
theorem lt_six {f M m : F} (hproton : m = 2 * M * |f| - 12) (M0 : 0 < M) (hm : m + 12 < 12 * M) :
    f < 6 := by
  by_contra h
  have h6 : 6 ≤ |f| := (not_lt.1 h).trans (le_abs_self f)
  nlinarith [mul_nonneg M0.le (sub_nonneg.2 h6)]

/-- Row F32. `M` and `m` are the masses of muon and proton in units of the electron mass, `v` the
volume. Under the lepton relation and two inequalities, the proton relation with the normaliser
`[3]_q!` has no solution, with `[3]_q! / q ^ 3` it gives `1 < q`, with `[3]_q! q ^ 3` it gives
`q < 1`. -/
theorem normaliser_power {q p t v M m : F} (hqp : q * p = 1)
    (ht : t * ((q - p) ^ 2 + 4) = 4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6)
    (hv : 0 < v) (hlepton : M * (1 - p) ^ 2 = v) (hM : 16 * v ≤ M) (hm : m + 12 < 12 * M) :
    6 ≤ t * fact3 q p ∧
    m ≠ 2 * M * |t * fact3 q p| - 12 ∧
    (m = 2 * M * |t * (fact3 q p * p ^ 3)| - 12 → 1 < q) ∧
    (m = 2 * M * |t * (fact3 q p * q ^ 3)| - 12 → q < 1) := by
  have M0 : 0 < M := lt_of_lt_of_le (by linarith) hM
  obtain ⟨h1, h2⟩ := inv_near_one hv hlepton hM
  have p0 : 0 < p := by linarith
  have h6 := six_le_symm hqp h1 h2 ht
  have up : ∀ r : F, 1 ≤ r → 6 ≤ t * (fact3 q p * r ^ 3) := fun r hr => by
    have : 1 ≤ r ^ 3 := one_le_pow₀ hr
    nlinarith [mul_nonneg (sub_nonneg.2 h6) (sub_nonneg.2 this)]
  refine ⟨h6, fun h => absurd h6 (not_le.2 (lt_six h M0 hm)), fun h => ?_, fun h => ?_⟩
  · have hp : p < 1 := by
      by_contra hc
      exact absurd (up p (not_lt.1 hc)) (not_le.2 (lt_six h M0 hm))
    by_contra hc
    have := mul_le_mul_of_nonneg_right (not_lt.1 hc) p0.le
    rw [hqp, one_mul] at this
    exact absurd hp (not_lt.2 this)
  · by_contra hc
    exact absurd (up q (not_lt.1 hc)) (not_le.2 (lt_six h M0 hm))

end QOU.PreTranscription.T2NormaliserPower
