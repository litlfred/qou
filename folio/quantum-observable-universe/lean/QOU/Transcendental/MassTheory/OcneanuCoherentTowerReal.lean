import QOU.MassTheory.OcneanuCoherentTower
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The infinite tower sum of the level-`n` trace binding

`Σ_{n ≥ 1} r^n Δ⁽ⁿ⁾ = Δ · r/(1 − r)` for `0 ≤ r < 1` (e.g. `r = ℏ_q²`), where
`Δ⁽ⁿ⁾ = levelBinding U x y n` is constant (`levelBinding_eq`,
`QOU/MassTheory/OcneanuCoherentTower.lean`). The finite partial sums are algebraic
(`tower_partial_sum`); only the limit is here.

Archimedean step: T3 tower_sum_closed   geometric step
-/

namespace QOU.MassTheory.OcneanuCoherentTower

open Finset QOU.SchurWeyl QOU.Mathlib QOU.Archimedean.CoherentBranching
open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.Hecke
  QOU.SchurWeyl.HeckeInclusion

/-- **Closed tower sum.** For `0 ≤ r < 1` (e.g. `r = ℏ_q²`), `Σ_{n ≥ 1} r^n Δ⁽ⁿ⁾ = Δ · r/(1 − r)`. -/
theorem tower_sum_closed {q qi z : ℝ} (U : MarkovTraceFamily ℝ q qi z) {m m' : ℕ}
    (x : Hecke ℝ q qi m) (y : Hecke ℝ q qi m') {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) :
    ∑' n : ℕ, r ^ (n + 1) * levelBinding U x y (n + 1)
      = (U.tr m x - U.tr m' y) * (r / (1 - r)) := by
  simp_rw [levelBinding_eq, pow_succ]
  rw [show (fun n : ℕ => r ^ n * r * (U.tr m x - U.tr m' y))
      = fun n => (r * (U.tr m x - U.tr m' y)) * r ^ n from funext fun n => by ring,
    tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
  field_simp [(by linarith : (1 : ℝ) - r ≠ 0)]

end QOU.MassTheory.OcneanuCoherentTower
