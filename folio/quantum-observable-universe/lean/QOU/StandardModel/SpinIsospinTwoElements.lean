import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The two spin-isospin elements in use, compared exactly

The magnetic row reads the spin-up `q`-deformed proton element `G_mag = 3 - 4/T` and the axial row
reads the classical element `G_ax = 5/3`, where `T = [3]_q = q² + 1 + q⁻²`. Both are stated here
with denominators cleared: `T · G_mag = 3T - 4` and `3 · G_ax = 5`.

* `elements_eq_iff`: they are equal exactly when `T = 3`.
* `three_eq_iff`: `T = 3` exactly when `q² = 1`.
* `elements_band_iff`: for `T ≥ 3` they agree within the relative band `1/9` exactly when `31 T ≤ 108`.
* `two_elements_compared`: both statements for `T = [3]_q` at an invertible `q`, where `T ≥ 3` is proved.

No measured value enters. Read together: exact equality of the two elements in use fails at every
`q > 1`, and the band of `prop:shared-g-within-large-nc-band` is a condition on `q`.
-/

namespace QOU.StandardModel.SpinIsospinTwoElements

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The cleared difference of the two elements: `3T (G_mag - G_ax) = 4 (T - 3)`. -/
theorem cleared_gap {T Gm Ga : K} (hm : T * Gm = 3 * T - 4) (ha : 3 * Ga = 5) :
    3 * T * (Gm - Ga) = 4 * (T - 3) := by
  linear_combination 3 * hm - T * ha

/-- The element of the magnetic row equals the element of the axial row exactly when `[3]_q = 3`. -/
theorem elements_eq_iff {T Gm Ga : K} (hm : T * Gm = 3 * T - 4) (ha : 3 * Ga = 5) :
    Gm = Ga ↔ T = 3 := by
  have h := cleared_gap hm ha
  constructor
  · intro e
    rw [e, sub_self, mul_zero] at h
    linarith
  · intro e
    have h0 : 3 * T * (Gm - Ga) = 0 := by rw [h, e]; ring
    rcases mul_eq_zero.mp h0 with h1 | h1
    · linarith
    · linarith

/-- `[3]_q = 3` exactly when `q² = 1`. -/
theorem three_eq_iff {q qi : K} (hq : q * qi = 1) : q ^ 2 + 1 + qi ^ 2 = 3 ↔ q ^ 2 = 1 := by
  have key : q ^ 2 * (q ^ 2 + 1 + qi ^ 2 - 3) = (q ^ 2 - 1) ^ 2 := by
    linear_combination (q * qi + 1) * hq
  have hq0 : q ^ 2 ≠ 0 := by
    intro h
    have hz : q = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp h
    rw [hz, zero_mul] at hq
    exact zero_ne_one hq
  constructor
  · intro h
    rw [h, sub_self, mul_zero] at key
    have := pow_eq_zero_iff (two_ne_zero) |>.mp key.symm
    linarith
  · intro h
    rw [h, sub_self, zero_pow two_ne_zero] at key
    have h1 := (one_mul (1 + 1 + qi ^ 2 - 3)).symm.trans key
    rw [h]; linarith

/-- For `[3]_q ≥ 3` the two elements agree within the relative band `1/N_c² = 1/9` exactly when
`31 [3]_q ≤ 108`. -/
theorem elements_band_iff {T Gm Ga : K} (hT : 3 ≤ T) (hm : T * Gm = 3 * T - 4)
    (ha : 3 * Ga = 5) : 9 * |Gm - Ga| ≤ |Ga| ↔ 31 * T ≤ 108 := by
  have h := cleared_gap hm ha
  have hT0 : 0 < 3 * T := by linarith
  have hg : 0 ≤ Gm - Ga := by
    by_contra hn
    have := mul_neg_of_pos_of_neg hT0 (not_le.mp hn)
    linarith
  have ha0 : 0 ≤ Ga := by linarith
  rw [abs_of_nonneg hg, abs_of_nonneg ha0]
  have e1 : 3 * T * (9 * (Gm - Ga)) = 36 * (T - 3) := by linear_combination 9 * h
  have e2 : 3 * T * Ga = 5 * T := by linear_combination T * ha
  rw [← mul_le_mul_iff_right₀ hT0, e1, e2]
  constructor <;> intro hh <;> linarith

/-- `[3]_q ≥ 3` at every invertible `q`, because `[3]_q - 3 = (q - q⁻¹)²`. -/
theorem three_le {q qi : K} (hq : q * qi = 1) : 3 ≤ q ^ 2 + 1 + qi ^ 2 := by
  have h : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by linear_combination 2 * hq
  have := sq_nonneg (q - qi)
  linarith

/-- The two elements in use, compared: equal exactly when `q² = 1`, and within the relative band
`1/9` exactly when `31 [3]_q ≤ 108`. -/
theorem two_elements_compared {q qi Gm Ga : K} (hq : q * qi = 1)
    (hm : (q ^ 2 + 1 + qi ^ 2) * Gm = 3 * (q ^ 2 + 1 + qi ^ 2) - 4) (ha : 3 * Ga = 5) :
    (Gm = Ga ↔ q ^ 2 = 1) ∧
      (9 * |Gm - Ga| ≤ |Ga| ↔ 31 * (q ^ 2 + 1 + qi ^ 2) ≤ 108) :=
  ⟨(elements_eq_iff hm ha).trans (three_eq_iff hq), elements_band_iff (three_le hq) hm ha⟩

end QOU.StandardModel.SpinIsospinTwoElements
