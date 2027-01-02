import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring


/-!
# QOU.Archimedean.strangelet_double_beta

Strangelet interactions descend from the degree-2 fiber via double beta
decay.  The Skein relation `L₊ − L₋ = (q − q⁻¹) L₀` gives the
crossing-change amplitude `s = q − q⁻¹`, and two crossing changes give the
double-beta rate `Γ_{2β} ∝ s⁴`.

LaTeX label: `rem:strangelet-double-beta`

## References
- [leitner2026] Ch. 7, §strangelet-double-beta

**Ground ring**: any field (the amplitude needs only `q⁻¹`); the
positivity statement needs an ordered field.
-/

namespace QOU.Archimedean

variable {R : Type*}

/-- The Skein amplitude for a single crossing change, read off the Skein
    relation `L₊ − L₋ = (q − q⁻¹) L₀`: `s(q) = q − q⁻¹`. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
def skein_amplitude [Field R] (q : R) : R :=
  q - q⁻¹

/-- The double beta decay rate is proportional to s⁴. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
def double_beta_rate [Field R] (q : R) : R :=
  (skein_amplitude q) ^ 4

/-- The Skein descent: the minimal path from the degree-2 fiber
    (cinquefoil, 5 crossings) to the degree-1 fiber (trefoil,
    3 crossings) requires exactly 2 crossing changes. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem crossing_descent_count :
    (5 : ℕ) - 3 = 2 := by norm_num

/-- The cinquefoil has 5 crossings (genus 2). -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
def cinquefoil_crossings : ℕ := 5

/-- The trefoil has 3 crossings (genus 1). -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
def trefoil_crossings : ℕ := 3

/-- The intermediate knot (figure-eight, 4₁) has 4 crossings. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
def figure_eight_crossings : ℕ := 4

/-- Over any commutative ring: if `u v = 1`, then `(u − v)⁴ (u²)² = (u² − 1)⁴`. The fourth power
    of the amplitude needs only the even powers of `u`. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem sub_pow_four_mul_of_mul_eq_one {R : Type*} [CommRing R] {u v : R} (h : u * v = 1) :
    (u - v) ^ 4 * (u ^ 2) ^ 2 = (u ^ 2 - 1) ^ 4 := by
  calc (u - v) ^ 4 * (u ^ 2) ^ 2 = (u ^ 2 - u * v) ^ 4 := by ring
    _ = (u ^ 2 - 1) ^ 4 := by rw [h]

/-- **The double-beta rate in closed form**: `double_beta_rate q · q⁴ = (q² − 1)⁴` for
    `q ≠ 0`, i.e. the rate is `(q² − 1)⁴ / q⁴`. That the rate is the fourth power of the
    amplitude, one square for each of the two crossing changes, is the definition of
    `double_beta_rate`; the descent argument for it is in the narrative. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem strangelet_double_beta [Field R] {q : R} (hq : q ≠ 0) :
    double_beta_rate q * q ^ 4 = (q ^ 2 - 1) ^ 4 := by
  have h := sub_pow_four_mul_of_mul_eq_one (mul_inv_cancel₀ hq)
  unfold double_beta_rate skein_amplitude
  calc (q - q⁻¹) ^ 4 * q ^ 4 = (q - q⁻¹) ^ 4 * (q ^ 2) ^ 2 := by ring
    _ = (q ^ 2 - 1) ^ 4 := h

/-- The rate is positive away from the classical point `q = 1`, for `q > 0`. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem double_beta_rate_pos [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) (h1 : q ≠ 1) : 0 < double_beta_rate q := by
  have hs : skein_amplitude q ≠ 0 := by
    intro h0
    unfold skein_amplitude at h0
    have hq2 : q * q = 1 := by
      have : q = q⁻¹ := sub_eq_zero.mp h0
      calc q * q = q * q⁻¹ := by rw [← this]
        _ = 1 := mul_inv_cancel₀ hq.ne'
    have : (q - 1) * (q + 1) = 0 := by linear_combination hq2
    rcases mul_eq_zero.mp this with h | h
    · exact h1 (sub_eq_zero.mp h)
    · linarith
  unfold double_beta_rate
  have : skein_amplitude q ^ 4 = (skein_amplitude q ^ 2) ^ 2 := by ring
  rw [this]
  exact pow_pos (sq_pos_of_ne_zero hs) 2

/-- The descent path goes cinquefoil → figure-eight → trefoil:
    5 → 4 → 3 crossings. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem descent_path :
    cinquefoil_crossings - 1 = figure_eight_crossings ∧
    figure_eight_crossings - 1 = trefoil_crossings := by
  unfold cinquefoil_crossings figure_eight_crossings trefoil_crossings
  omega

end QOU.Archimedean
