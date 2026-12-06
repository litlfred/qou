import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp

/-!
# Orientation projector facts (N43 readings (a), (e))

For an involution `R` (`R*R = 1`, orientation reversal) in a `ℚ`-style algebra, `P± = (1 ± R)/2` are
complementary idempotents, and averaging the weights `1` (forward) and `0` (backward) gives `1/2`.
Scope (a): shows the `1/2` of reading (a) IS the two-orientation average of reading (e) by
construction, and that nothing in the projector algebra fixes the weight; it does not derive it.
-/
set_option autoImplicit false

namespace QOU.Nuclear.OrientationProjector
variable {F A : Type*} [Field F] [Ring A] [Algebra F A]

def Pplus (h2 : (2 : F) ≠ 0) (R : A) : A := (2 : F)⁻¹ • (1 + R)
def Pminus (h2 : (2 : F) ≠ 0) (R : A) : A := (2 : F)⁻¹ • (1 - R)

theorem plus_add_minus (h2 : (2 : F) ≠ 0) (R : A) : Pplus h2 R + Pminus h2 R = 1 := by
  unfold Pplus Pminus
  rw [← smul_add]
  have : (1 + R) + (1 - R) = (2 : F) • (1 : A) := by
    rw [two_smul]; abel
  rw [this, smul_smul, inv_mul_cancel₀ h2, one_smul]

theorem plus_idem (h2 : (2 : F) ≠ 0) (R : A) (hR : R * R = 1) :
    Pplus h2 R * Pplus h2 R = Pplus h2 R := by
  unfold Pplus
  rw [smul_mul_smul_comm]
  have : (1 + R) * (1 + R) = (2 : F) • (1 + R) := by
    have e : (1 + R) * (1 + R) = 1 + R + R + R * R := by noncomm_ring
    rw [e, hR, two_smul F (1 + R)]; abel
  rw [this, smul_smul]
  have : (2 : F)⁻¹ * (2 : F)⁻¹ * 2 = (2 : F)⁻¹ := by field_simp
  rw [this]

/-- Averaging forward weight `1` and backward weight `0` gives `1/2`; any other split is a different weight. -/
theorem average_half (h2 : (2 : F) ≠ 0) : ((1 : F) + 0) / 2 = (2 : F)⁻¹ := by
  rw [add_zero, div_eq_mul_inv, one_mul]

end QOU.Nuclear.OrientationProjector
