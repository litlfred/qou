import QOU.StandardModel.HeckeH3Model
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.PhotonDiscussionChecks

/-!
# PhotonDiscussionChecks: the archimedean step

The algebraic part of this module lives in `QOU.Core.PhotonDiscussionChecks` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `logMean_mul_log_sub` (kept with it: its definition `logMean`). Every declaration whose statement and proof are algebraic lives in Core; `eosc_div_e0_order_zero`, `eosc_eq_e0_div_hbar` and `hbar_mul` are there, over the units of a commutative ring.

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

end Scalars

end QOU.PhotonDiscussionChecks
