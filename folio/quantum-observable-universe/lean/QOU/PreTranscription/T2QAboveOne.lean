import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two mass relations put `q` above `1` (row F35)

`p` is the inverse of `q`. The Borromean observable `f` is given by its cleared equation
`f * (p ^ 4 * (1 + p ^ 2)) = cleared p`, which has no division.

* `cleared_eq`: that equation is the closed form of the trace times the normaliser.
* `six_factor`: `cleared p - 6 p ^ 4 (1 + p ^ 2)` has the factor `p ^ 2 - 1`.
* `six_le`: for `1 ≤ p ≤ 3 / 2` the observable is at least `6`.
* `one_lt_of_relations`: the lepton and the proton relation with two inequalities give `1 < q`.
* `q_above_one`: all of these together.

No measured value: the two inequalities are hypotheses.
-/

namespace QOU.PreTranscription.T2QAboveOne

section Ring

variable {R : Type*} [CommRing R]

/-- The numerator of the Borromean observable in `p = q⁻¹`. -/
def cleared (p : R) : R :=
  -1 + 2 * p ^ 2 + 5 * p ^ 6 + 5 * p ^ 10 + 2 * p ^ 14 - p ^ 16

/-- With `t` the closed form of the trace, `t (h ^ 2 + 4) = 4 + h ^ 2 - 3 h ^ 4 - h ^ 6` for
`h = q - p`, the product of `t` and the normaliser satisfies the cleared equation, up to the factor
`q + p` that both sides share. -/
theorem cleared_eq {q p t : R} (hqp : q * p = 1)
    (ht : t * ((q - p) ^ 2 + 4)
      = 4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6) :
    t * ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) * (p ^ 4 * (1 + p ^ 2)) = cleared p := by
  have a : p ^ 2 * ((q - p) ^ 2 + 4) = (1 + p ^ 2) ^ 2 := by
    linear_combination (q * p + 1 + 2 * p ^ 2 - 4 * p ^ 2) * hqp
  have b : p * (q - p) = 1 - p ^ 2 := by linear_combination hqp
  have c : p ^ 6 * (4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6)
      = 4 * p ^ 6 + p ^ 4 * (1 - p ^ 2) ^ 2 - 3 * p ^ 2 * (1 - p ^ 2) ^ 4 - (1 - p ^ 2) ^ 6 := by
    rw [← b]; ring
  have d : t * (1 + p ^ 2) ^ 2 * p ^ 4
      = 4 * p ^ 6 + p ^ 4 * (1 - p ^ 2) ^ 2 - 3 * p ^ 2 * (1 - p ^ 2) ^ 4 - (1 - p ^ 2) ^ 6 := by
    rw [← c, ← ht, ← a]; ring
  calc _ = t * (1 + p ^ 2) ^ 2 * p ^ 4 * (1 + p ^ 2 + p ^ 4) := by ring
    _ = _ := by rw [d]; simp only [cleared]; ring

theorem six_factor (p : R) :
    cleared p - 6 * (p ^ 4 * (1 + p ^ 2)) = (p ^ 2 - 1) *
      (1 - p ^ 2 + 5 * p ^ 4 + 6 * p ^ 6 + 6 * p ^ 8 + p ^ 10 + p ^ 12 - p ^ 14) := by
  simp only [cleared]; ring

end Ring

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

theorem six_le {p f : F} (h1 : 1 ≤ p) (h2 : 2 * p ≤ 3)
    (hf : f * (p ^ 4 * (1 + p ^ 2)) = cleared p) : 6 ≤ f := by
  have hy1 : 1 ≤ p ^ 2 := one_le_pow₀ h1
  have hy2 : 4 * p ^ 2 ≤ 9 := by nlinarith
  set y := p ^ 2 with hy
  have hc : 0 < 6 + y + y ^ 2 - y ^ 3 := by
    nlinarith [mul_nonneg (sq_nonneg y) (sub_nonneg.2 hy2),
      mul_nonneg (sub_nonneg.2 hy1) (sub_nonneg.2 hy2)]
  have hQ : 0 < 1 - y + 5 * y ^ 2 + 6 * y ^ 3 + 6 * y ^ 4 + y ^ 5 + y ^ 6 - y ^ 7 := by
    have h0 : 0 < y := lt_of_lt_of_le one_pos hy1
    have e1 : 0 < y ^ 4 * (6 + y + y ^ 2 - y ^ 3) := mul_pos (by positivity) hc
    have e2 : 0 ≤ y * (y - 1) := mul_nonneg h0.le (sub_nonneg.2 hy1)
    have e3 : 0 < y ^ 3 := by positivity
    nlinarith [sq_nonneg y]
  have hd : 0 < p ^ 4 * (1 + p ^ 2) := by
    have : 0 < p := lt_of_lt_of_le one_pos h1
    positivity
  have key : 0 ≤ (f - 6) * (p ^ 4 * (1 + p ^ 2)) := by
    have e : (f - 6) * (p ^ 4 * (1 + p ^ 2)) = (y - 1) *
        (1 - y + 5 * y ^ 2 + 6 * y ^ 3 + 6 * y ^ 4 + y ^ 5 + y ^ 6 - y ^ 7) := by
      rw [hy]; linear_combination hf + six_factor p
    rw [e]; exact mul_nonneg (sub_nonneg.2 hy1) hQ.le
  exact sub_nonneg.1 (nonneg_of_mul_nonneg_left key hd)

/-- `M` and `m` are the masses of muon and proton in units of the electron mass, `v` the volume. -/
theorem one_lt_of_relations {q p f v M m : F} (hqp : q * p = 1)
    (hf : f * (p ^ 4 * (1 + p ^ 2)) = cleared p) (hv : 0 < v)
    (hlepton : M * (1 - p) ^ 2 = v) (hproton : m = 2 * M * |f| - 12)
    (hM : 4 * v ≤ M) (hm : m + 12 < 12 * M) : 1 < q := by
  have M0 : 0 < M := lt_of_lt_of_le (by linarith) hM
  have hp : 4 * (1 - p) ^ 2 ≤ 1 := by
    by_contra h
    nlinarith [mul_pos M0 (sub_pos.2 (not_le.1 h))]
  have hf6 : f < 6 := by
    by_contra h
    have h6 : 6 ≤ |f| := (not_lt.1 h).trans (le_abs_self f)
    nlinarith [mul_nonneg M0.le (sub_nonneg.2 h6)]
  have hp3 : 2 * p ≤ 3 := by
    by_contra h
    nlinarith [not_le.1 h]
  have hp1 : 1 ≤ 2 * p := by
    by_contra h
    nlinarith [not_le.1 h]
  have p0 : 0 < p := by linarith
  have hlt : p < 1 := by
    by_contra h
    exact absurd (six_le (not_lt.1 h) hp3 hf) (not_le.2 hf6)
  by_contra h
  have := mul_le_mul_of_nonneg_right (not_lt.1 h) p0.le
  rw [hqp, one_mul] at this
  exact absurd hlt (not_lt.2 this)

/-- Row F35: the cleared form of the Borromean observable, its bound by `6` for `1 ≤ p ≤ 3 / 2`, and
the conclusion `1 < q` from the two mass relations and two inequalities. -/
theorem q_above_one :
    (∀ q p t : F, q * p = 1 →
      t * ((q - p) ^ 2 + 4) = 4 + (q - p) ^ 2 - 3 * (q - p) ^ 4 - (q - p) ^ 6 →
      t * ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) * (p ^ 4 * (1 + p ^ 2)) = cleared p) ∧
    (∀ p f : F, 1 ≤ p → 2 * p ≤ 3 → f * (p ^ 4 * (1 + p ^ 2)) = cleared p → 6 ≤ f) ∧
    ∀ q p f v M m : F, q * p = 1 → f * (p ^ 4 * (1 + p ^ 2)) = cleared p → 0 < v →
      M * (1 - p) ^ 2 = v → m = 2 * M * |f| - 12 → 4 * v ≤ M → m + 12 < 12 * M → 1 < q :=
  ⟨fun _ _ _ => cleared_eq, fun _ _ => six_le, fun _ _ _ _ _ _ => one_lt_of_relations⟩

end QOU.PreTranscription.T2QAboveOne
