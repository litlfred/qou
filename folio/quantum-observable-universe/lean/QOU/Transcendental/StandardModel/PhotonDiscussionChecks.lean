import QOU.StandardModel.HeckeH3Model
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.PhotonDiscussionChecks

/-!
# PhotonDiscussionChecks: the archimedean step

The algebraic part of this module lives in `QOU.Core.PhotonDiscussionChecks` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `logMean_mul_log_sub` (kept with it, because their statements or proofs are analytic or use it: `logMean`, `eosc_div_e0_order_zero`, `eosc_eq_e0_div_hbar`, `hbar_mul`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 logMean_mul_log_sub
-/
namespace QOU.PhotonDiscussionChecks

open QOU.Mass.BorromeanPhotonFactorisation

section Bracket

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {h : R} {a b : A}

end Bracket

section Model

open QOU.HeckeH3Model

end Model

section Scalars

/-- The logarithmic mean of two positive reals. -/
noncomputable def logMean (x y : ℝ) : ℝ := (y - x) / (Real.log y - Real.log x)

/-- **Exact discrete chain rule for the logarithmic mean.** -/
theorem logMean_mul_log_sub {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hxy : x ≠ y) :
    logMean x y * (Real.log y - Real.log x) = y - x := by
  have hne : Real.log y - Real.log x ≠ 0 := by
    intro h0
    apply hxy
    have : Real.log y = Real.log x := by linarith
    exact (Real.log_injOn_pos (Set.mem_Ioi.mpr hy) (Set.mem_Ioi.mpr hx) this).symm
  unfold logMean
  field_simp

/-- **The chart ratio is the quotient of two definitions.**
    `m/(q − 1)² = (m/(q(q − 1))) · q/(q − 1)` for `q ≠ 0, 1`, over any field. -/
theorem eosc_div_e0_order_zero {K : Type*} [Field K] {q : K} (hq : q ≠ 0) (hq1 : q - 1 ≠ 0)
    (m : K) :
    m / (q - 1) ^ 2 = (m / (q * (q - 1))) * (q / (q - 1)) := by
  field_simp

/-- The same with `ℏ_q = 1 − q⁻¹`: `E_osc = E₀⁽⁰⁾ / ℏ_q`. -/
theorem eosc_eq_e0_div_hbar {K : Type*} [Field K] {q : K} (hq : q ≠ 0) (hq1 : q - 1 ≠ 0)
    (m : K) :
    m / (q - 1) ^ 2 = (m / (q * (q - 1))) / (1 - q⁻¹) := by
  have h1 : (1 : K) - q⁻¹ = (q - 1) / q := by field_simp
  rw [h1]
  field_simp

/-- **`ℏ_q = 1 − q⁻¹` is a coordinate of the multiplicative formal group.**
    Multiplying Aether deformation parameters adds their `ℏ` by the formal group law
    `F(s, t) = s + t − s t` of `Ĝ_m`: `ℏ_{q q'} = ℏ_q + ℏ_{q'} − ℏ_q ℏ_{q'}`. -/
theorem hbar_mul {K : Type*} [Field K] (q q' : K) :
    1 - (q * q')⁻¹ = (1 - q⁻¹) + (1 - q'⁻¹) - (1 - q⁻¹) * (1 - q'⁻¹) := by
  rw [mul_inv]; ring

end Scalars

end QOU.PhotonDiscussionChecks
