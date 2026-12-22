/-
  Certified numeric brackets on the 5₂ shape `y₁`.

  Bean `qou-f8lit`, steps (i)–(ii) of the route to `VOL_4_1 < VOL_5_2`.

  ═══ WHY THIS IS NEEDED AT ALL ═══

  `fiveTwoShape` is built from `realRoot := Classical.choose
  SaddleRoots.exists_real_root` — obtained from the intermediate value theorem, so it is
  **non-constructive by construction**.  Grepped before writing this: the only recorded
  fact about it anywhere in the corpus is `fiveTwoShape_im_pos`.  There is no bracket on
  its real part, imaginary part or modulus, so *no* numeric statement about `VOL_5_2` can
  even be started.  This file supplies the missing handle.

  It is deliberately scoped to the part that is cheap and certain.

  ⚠ **CORRECTED 2026-08-30 (`qou-52ch`).**  This paragraph used to say the route to
  `VOL_4_1 < VOL_5_2` "continues through certified `Λ` values at three angles that are
  not rational multiples of π, which needs interval arithmetic on `sin` at irrational
  arguments — machinery the corpus does not have, and its own project."  **That is
  false, and it named the wrong obstruction.**  No `Λ` value is needed at all:
  Rivin concavity gives a chord bound in which `Cl₂(π/3)` cancels from both sides, and
  the surviving angle condition `a_min > 2π/9` is polynomial — see
  `QOU.Knot.FiveTwoNinthPower`, where it reduces to `Re z < 2/3` via `z³ = z − 1`.

  What this file supplies is still the handle the route needs; only the description of
  what follows it was wrong.  One consequence bites here: `realRoot_gt : 2/5 < realRoot`
  is **not** strong enough for that condition (`−3(2/5)² + 6(2/5) − 2 < 0`), which is why
  `FiveTwoNinthPower.realRoot_gt_three_sevenths` exists.

  ═══ WHAT MAKES IT EASY ═══

  `SaddleRoots.ofRealRoot` gives the root **explicitly**, not implicitly:

      a = ((2 − t)/2 : ℝ) + (√(3t² − 4t + 8)/2 : ℝ)·I

  so the real and imaginary parts are projections, and the whole problem reduces to
  bracketing the real root `t` of `X³ − 2X² + 3X − 1`.  That cubic is strictly monotone
  (`g'(x) = 3x² − 4x + 3 = 3(x − 2/3)² + 5/3 > 0`), so the sign change
  `g(2/5) < 0 < g(9/20)` pins it.

  Rationals are used throughout rather than decimal literals: this file exists because a
  truncated decimal caused the defect in `qou-f8lit`, and reintroducing one here would be
  a poor joke.

  -- Ref: [neumann2004] Prop 2.5 (the 5₂ root data)
-/
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeIm
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!

This file is split into a chain under `FiveTwoShapeBounds/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Knot.FiveTwoShapeBounds

open QOU.Knot.FiveTwoVolume

/-! ## §1 — Bracketing the real root -/

/-- The defining cubic, as a standalone fact. -/
theorem realRoot_cubic :
    realRoot ^ 3 - 2 * realRoot ^ 2 + 3 * realRoot - 1 = 0 :=
  realRoot_spec.2.2

theorem realRoot_pos : 0 < realRoot := realRoot_spec.1

theorem realRoot_lt_one : realRoot < 1 := realRoot_spec.2.1

/-- **Lower bracket** `2/5 < t`. The cubic is strictly increasing and `g(2/5) < 0`. -/
theorem realRoot_gt : (2 / 5 : ℝ) < realRoot := by
  by_contra h
  push_neg at h
  have h0 := realRoot_pos
  nlinarith [realRoot_cubic, sq_nonneg realRoot, sq_nonneg (realRoot - 2 / 5),
    sq_nonneg (realRoot + 2 / 5)]

/-- **Upper bracket** `t < 9/20`, from `g(9/20) > 0`. -/
theorem realRoot_lt : realRoot < (9 / 20 : ℝ) := by
  by_contra h
  push_neg at h
  have h1 := realRoot_lt_one
  nlinarith [realRoot_cubic, sq_nonneg realRoot, sq_nonneg (realRoot - 9 / 20),
    sq_nonneg (realRoot + 9 / 20)]

/-- The radicand is bracketed, which is what the `Im` bound needs. -/
theorem radicand_bounds :
    (34 / 5 : ℝ) < 3 * realRoot ^ 2 - 4 * realRoot + 8 ∧
      3 * realRoot ^ 2 - 4 * realRoot + 8 < (69 / 10 : ℝ) := by
  have hlo := realRoot_gt
  have hhi := realRoot_lt
  constructor <;> nlinarith [sq_nonneg realRoot, sq_nonneg (realRoot - 2 / 5),
    sq_nonneg (realRoot - 9 / 20)]
end QOU.Knot.FiveTwoShapeBounds
