import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.CircleCovering
import Mathlib.Topology.Homotopy.Lifting

/-!
# The degree of a loop in the circle, and its homotopy invariance

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4,
Mathlib gap 1).

A loop `γ` at `1` in the circle lifts along the covering `Circle.exp` (`isCoveringMap_circleExp`)
to a unique path `Γ` in `ℝ` with `Γ 0 = 0` (`loopLift`). Its end point lies in `2πℤ`, and
`degree γ` is the integer `Γ 1 / 2π`. Homotopic loops have the same degree
(`degree_eq_of_homotopic`): a homotopy rel end points lifts to a homotopy rel end points
(Mathlib's `liftPath_apply_one_eq_of_homotopicRel`), so the two lifts end at the same point.

Archimedean step: T3 degree_eq_of_homotopic (the winding number is a homotopy invariant).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval

/-- The lift of a loop at `1` in the circle to a path in `ℝ` starting at `0`. -/
noncomputable def loopLift (γ : Path (1 : Circle) 1) : C(I, ℝ) :=
  isCoveringMap_circleExp.liftPath γ.toContinuousMap 0 (by simp)

/-- The degree (winding number) of a loop at `1` in the circle. -/
noncomputable def degree (γ : Path (1 : Circle) 1) : ℤ := round (loopLift γ 1 / (2 * π))

/-- **Homotopic loops have the same degree.** -/
theorem degree_eq_of_homotopic {γ₀ γ₁ : Path (1 : Circle) 1} (h : γ₀.Homotopic γ₁) :
    degree γ₀ = degree γ₁ := by
  unfold degree loopLift
  rw [isCoveringMap_circleExp.liftPath_apply_one_eq_of_homotopicRel h 0]

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
