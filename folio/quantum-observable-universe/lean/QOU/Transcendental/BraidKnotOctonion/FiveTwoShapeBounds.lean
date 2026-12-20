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
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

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

/-! ## §2 — The shape's real and imaginary parts

Both are projections of the explicit `ofRealRoot` witness, so they are definitional. -/

@[simp] theorem fiveTwoShape_re : fiveTwoShape.re = (2 - realRoot) / 2 := by
  simp [fiveTwoShape, saddle, QOU.QBeta.FiveTwoComplexPentagon.SaddleRoots.ofRealRoot]

@[simp] theorem fiveTwoShape_im :
    fiveTwoShape.im = Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) / 2 := by
  simp [fiveTwoShape, saddle, QOU.QBeta.FiveTwoComplexPentagon.SaddleRoots.ofRealRoot]

/-! ## §2b — The bridge to the Core root data

`QOU.Core.FiveTwoShapeRoot` restates the shape through its cubic and a formal square root
`s` of `3t² − 4t + 8`, over any ordered commutative ring. This is the one place where that
root is realised: `s := Real.sqrt (…)`, with `s ^ 2 = …` from `Real.sq_sqrt`. With
`fiveTwoShape_re`/`fiveTwoShape_im`, `y₁ = (2 − t)/2 + (s/2)·i` for this data. -/

/-- **The bridge**: the 5₂ root data realised in `ℝ`, `t := realRoot`,
`s := √(3t² − 4t + 8)`. -/
noncomputable def fiveTwoRootData : QOU.Core.FiveTwoShapeRoot.RootData ℝ where
  t := realRoot
  s := Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8)
  cubic := realRoot_cubic
  t_pos := realRoot_pos
  t_lt_one := realRoot_lt_one
  s_nonneg := Real.sqrt_nonneg _
  s_sq := Real.sq_sqrt (by nlinarith [sq_nonneg (3 * realRoot - 2)])

/-! ## §3 — Numeric brackets

Everything below follows from §1 and §2 by monotonicity. The margins are deliberately
loose: the consumer (`VOL_4_1 < VOL_5_2`) has 34 % headroom, so there is no reason to
chase digits — and chasing them is what made item 2 of `qou-f8lit` infeasible. -/

/-- `31/40 < Re(y₁) < 4/5`. -/
theorem fiveTwoShape_re_bounds :
    (31 / 40 : ℝ) < fiveTwoShape.re ∧ fiveTwoShape.re < (4 / 5 : ℝ) := by
  rw [fiveTwoShape_re]
  constructor
  · linarith [realRoot_lt]
  · linarith [realRoot_gt]

/-- The radicand is bracketed, which is what the `Im` bound needs. -/
theorem radicand_bounds :
    (34 / 5 : ℝ) < 3 * realRoot ^ 2 - 4 * realRoot + 8 ∧
      3 * realRoot ^ 2 - 4 * realRoot + 8 < (69 / 10 : ℝ) := by
  have hlo := realRoot_gt
  have hhi := realRoot_lt
  constructor <;> nlinarith [sq_nonneg realRoot, sq_nonneg (realRoot - 2 / 5),
    sq_nonneg (realRoot - 9 / 20)]

/-- `13/10 < Im(y₁) < 132/100`. Strictly positive, and bounded away from `0` by an
explicit rational — which `fiveTwoShape_im_pos` alone does not give. -/
theorem fiveTwoShape_im_bounds :
    (13 / 10 : ℝ) < fiveTwoShape.im ∧ fiveTwoShape.im < (33 / 25 : ℝ) := by
  have h := fiveTwoRootData.s_bounds
  dsimp only [fiveTwoRootData] at h
  rw [fiveTwoShape_im]
  exact ⟨by linarith [h.1], by linarith [h.2]⟩

/-- **`normSq y₁ > 1`, i.e. `|y₁| > 1`** — recorded because it closes the obvious
shortcut: the `Li₂` power series does **not** converge at `y₁`, which is why the corpus
uses the extended `cLiTwoExt`, and why a naive dilogarithm partial sum cannot be used to
bound `VOL_5_2`. Anyone reaching for one will find it diverges. -/
theorem fiveTwoShape_normSq_gt_one : (1 : ℝ) < Complex.normSq fiveTwoShape := by
  have hre := fiveTwoShape_re_bounds.1
  have him := fiveTwoShape_im_bounds.1
  have hre0 : (0 : ℝ) < fiveTwoShape.re := lt_trans (by norm_num) hre
  have him0 : (0 : ℝ) < fiveTwoShape.im := lt_trans (by norm_num) him
  rw [Complex.normSq_apply]
  nlinarith [hre, him, hre0, him0]

end QOU.Knot.FiveTwoShapeBounds
