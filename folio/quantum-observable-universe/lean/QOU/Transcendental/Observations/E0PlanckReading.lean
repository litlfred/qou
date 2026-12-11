import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import QOU.Core.E0PlanckReading

/-!
# E0PlanckReading: the archimedean step

The algebraic part of this module lives in `QOU.Core.E0PlanckReading` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `e0_resolvent` (kept with it, because their statements or proofs are analytic or use it: `planckTime_sq_grav`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 e0_resolvent
-/
set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0PlanckReading

/-- With `c = 1/(q−1)`, `ℏ = (q−1)/q` and `G = c²/ℏ²`, `ℏG/c⁵ = q(q−1)²`. -/
theorem planckTime_sq_grav {q : ℝ} (hq : 1 < q) :
    let c := 1 / (q - 1); let hb := (q - 1) / q; let G := c ^ 2 / hb ^ 2
    hb * G / c ^ 5 = q * (q - 1) ^ 2 := by
  intro c hb G
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  simp only [c, hb, G]
  field_simp

/-- `Σ_{k≥0} (q⁻¹)^(k+2) = 1/(q(q−1))` for `q > 1`. -/
theorem e0_resolvent {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => (q⁻¹) ^ (k + 2)) (1 / (q * (q - 1))) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ q⁻¹ := inv_nonneg.mpr hq0.le
  have hr1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left ((q⁻¹) ^ 2)
  have hfun : (fun k : ℕ => (q⁻¹) ^ (k + 2)) = fun k => (q⁻¹) ^ 2 * (q⁻¹) ^ k := by
    funext k; ring
  rw [hfun]
  convert hg using 1
  have h1 : q - 1 ≠ 0 := by linarith
  field_simp

end QOU.Transcendental.Observations.E0PlanckReading
