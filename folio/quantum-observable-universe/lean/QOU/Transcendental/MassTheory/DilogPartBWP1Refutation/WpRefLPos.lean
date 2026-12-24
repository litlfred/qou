import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `DilogPartBWP1Refutation`, step 1 of 24: `wpRefL_pos`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 wpRefL_pos
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}

/-- `L := log(1/x)`, positive for `x ∈ (0,1)`.  Target boundary value is `−L = log x`. -/
noncomputable def wpRefL (x : ℝ) : ℝ := Real.log (1 / x)

/-- The resonant width exponent `t_m := L / (m + e^{−m})`. -/
noncomputable def wpRefT (x : ℝ) (m : ℕ) : ℝ := wpRefL x / ((m : ℝ) + Real.exp (-(m : ℝ)))

/-- The counter-sequence `q_m := exp(t_m)`. -/
noncomputable def qSeq (x : ℝ) (m : ℕ) : ℝ := Real.exp (wpRefT x m)

/-- The endpoint gap exponent `β_m := L·e^{−m}/(m+e^{−m})`, so `x·q_m^m = exp(−β_m)`. -/
noncomputable def wpRefBeta (x : ℝ) (m : ℕ) : ℝ :=
  wpRefL x * Real.exp (-(m : ℝ)) / ((m : ℝ) + Real.exp (-(m : ℝ)))

theorem wpRefL_pos (hx0 : 0 < x) (hx1 : x < 1) : 0 < wpRefL x := by
  have h1x : 1 < 1 / x := by rw [lt_div_iff₀ hx0]; linarith
  exact Real.log_pos h1x

end QOU.Archimedean
