import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `KappaWritheAsymptote`, step 1 of 2: `epsilon_tendsto_zero`

Split from `QOU.Transcendental.MassTheory.KappaWritheAsymptote` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KappaWritheAsymptote.lean`.

Archimedean step: T2 epsilon_tendsto_zero
-/

namespace QOU.Mass.KappaWrithe

open Filter Topology

/-- The interface term `ε` in shifted index form: `ε(z,h; a,b) = z^a · (z − h/2) · (z − h)^b`,
with `a = Z − 1`, `b = N − 1`.  (Grouped `z^a · (…)` so the geometric factor is explicit.) -/
noncomputable def epsilonShift (z h : ℝ) (a b : ℕ) : ℝ := z ^ a * ((z - h / 2) * (z - h) ^ b)

/-- **The interface term vanishes geometrically.**  For `|z| < 1`, `ε(z,h; a,b) → 0` as `a → ∞`
(the strand count `Z` grows).  This is the mechanism behind the `b_pred` plateau: the interface
correction dies at large `A`. -/
theorem epsilon_tendsto_zero (z h : ℝ) (hz : |z| < 1) (b : ℕ) :
    Tendsto (fun a : ℕ => epsilonShift z h a b) atTop (nhds 0) := by
  have hp : Tendsto (fun a : ℕ => z ^ a) atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_abs_lt_one hz
  have := hp.mul_const ((z - h / 2) * (z - h) ^ b)
  simpa [epsilonShift] using this

end QOU.Mass.KappaWrithe
