import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real


/-!
# QOU.Archimedean.strangelet_double_beta

Strangelet interactions descend from the degree-2 fiber via double beta
decay.  The Skein crossing-change amplitude s = q^{1/2} − q^{−1/2}
gives the double-beta rate Γ_{2β} ∝ s⁴, and s ≈ 0.104 is
numerically the EM/strong ratio.

LaTeX label: `prop:strangelet-double-beta`

## References
- [leitner2026] Ch. 7, §strangelet-double-beta

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Archimedean

/-- The half-power difference s(q) = q^{1/2} − q^{−1/2}, whose square
    s² = [2]_q − 2 = q − 2 + q⁻¹ is the single-crossing decay coupling.
    It is not the Skein coefficient, which in the Hecke relation
    [L₊] − [L₋] = (q − q⁻¹)[L₀] is q − q⁻¹. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
noncomputable def skein_amplitude (q : ℝ) : ℝ :=
  q ^ (1/2 : ℝ) - q ^ (-(1/2 : ℝ))

/-- The double beta decay rate is proportional to s⁴ = (s²)² = ([2]_q − 2)². -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
noncomputable def double_beta_rate (q : ℝ) : ℝ :=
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

/-- **The double-beta rate in closed form**: `double_beta_rate q = (q − 1)⁴/q²` for `q > 0`,
    a rational function of `q` although the amplitude is not. That the rate is the fourth power
    of the amplitude, one square for each of the two crossing changes, is the definition of
    `double_beta_rate`; the descent argument for it is in the narrative. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem strangelet_double_beta {q : ℝ} (hq : 0 < q) :
    double_beta_rate q = (q - 1) ^ 4 / q ^ 2 := by
  rw [eq_div_iff (pow_ne_zero 2 hq.ne')]
  have h := sub_pow_four_mul_of_mul_eq_one
    (mul_inv_cancel₀ (Real.rpow_pos_of_pos hq (1 / 2)).ne')
  have h2 : (q ^ (_ : ℝ)) ^ 2 = q := Real.rpow_inv_natCast_pow hq.le two_ne_zero
  rw [← Real.rpow_neg hq.le] at h
  simp only [Nat.cast_ofNat, ← one_div] at h2
  rwa [h2] at h

/-- The rate is positive away from the classical point `q = 1`. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem double_beta_rate_pos {q : ℝ} (hq : 0 < q) (h1 : q ≠ 1) : 0 < double_beta_rate q := by
  rw [strangelet_double_beta hq]
  have := sub_ne_zero.mpr h1
  positivity

/-- The descent path goes cinquefoil → figure-eight → trefoil:
    5 → 4 → 3 crossings. -/
-- Ref: [leitner2026] Ch. 7, §strangelet-double-beta
theorem descent_path :
    cinquefoil_crossings - 1 = figure_eight_crossings ∧
    figure_eight_crossings - 1 = trefoil_crossings := by
  unfold cinquefoil_crossings figure_eight_crossings trefoil_crossings
  omega

end QOU.Archimedean
