import QOU.Nuclear.FiveTwoUnitCubic

/-!
# The 5₂ unit cubic's real root, as a named root with a selector

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoRootLabelling`**
(per-theorem transcendental strangler, milestone `qou-tnz0`; `skills/local/qou-lean-rules.md`
§7e). Every declaration keeps its old name and namespace.

`realRoot c` is a **named root of an explicit polynomial with a root selector**: it is the
root of

    unitCubic c t = t³ − 2c·t² + (2c+1)·t − 1  ∈ ℤ[c][t]

selected by `t ∈ (0,1)`. Existence is the one intermediate-value step
`exists_root_mem_Ioo` (in `QOU.Nuclear.FiveTwoUnitCubic`); everything here is ordered-ring
algebra on top of it:

* the selector is a **function**: every *positive* root equals `realRoot c` when `c ≤ 1`
  (`eq_realRoot`, from `real_root_neg_of_ne`), and when `1/2 ≤ c ≤ 3/2` the cubic is strictly
  increasing (`strictMono_unitCubic`), so the two regimes together cover every `c < 3/2`
  (`eq_realRoot'`);
* `strictMono_unitCubic` is proved by the difference quotient
  `p(b) − p(a) = (b − a)·Q(a,b)` with `Q > 0`, not by the mean value theorem: the source
  file's proof went through `HasDerivAt`, an analytic proof of an algebraic statement.

`im_div_eq_neg_im_mul_conj` is the unit-circle conjugation identity the pair's sign facts use;
it is complex arithmetic only.

-- Ref: [leitner2026] bean qou-glbl
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Set

/-! ### 1. The root in `(0,1)`, as a function -/

/-- **The root of `unitCubic c` in `(0,1)`.** Single-valued by `eq_realRoot`. -/
noncomputable def realRoot (c : ℝ) : ℝ := (exists_root_mem_Ioo c).choose

theorem realRoot_mem_Ioo (c : ℝ) : realRoot c ∈ Ioo (0 : ℝ) 1 :=
  (exists_root_mem_Ioo c).choose_spec.1

theorem realRoot_pos (c : ℝ) : 0 < realRoot c := (realRoot_mem_Ioo c).1

theorem realRoot_lt_one (c : ℝ) : realRoot c < 1 := (realRoot_mem_Ioo c).2

theorem unitCubic_realRoot (c : ℝ) : unitCubic c (realRoot c) = 0 :=
  (exists_root_mem_Ioo c).choose_spec.2

/-- **Uniqueness, and it is stronger than "unique in `(0,1)`".**

Every *positive* real root of `unitCubic c` equals `realRoot c` — no upper bound
needed, because `real_root_neg_of_ne` makes every root other than `realRoot c`
negative outright. It is what makes `realRoot` a function rather than a choice, and
what lets a local implicit-function solution be identified with it. -/
theorem eq_realRoot {c r : ℝ} (hc : c ≤ 1) (h0 : 0 < r)
    (hp : unitCubic c r = 0) : r = realRoot c := by
  by_contra hne
  have hneg := real_root_neg_of_ne hc (realRoot_pos c) (realRoot_lt_one c)
    (unitCubic_realRoot c) hp hne
  linarith

/-! ### 1b. A second uniqueness regime, covering `c = 1` on both sides

`real_root_neg_of_ne` carries `c ≤ 1`, so it cannot see a two-sided neighbourhood
of `c = 1`. On `[1/2, 3/2]` the cubic is strictly increasing, hence has exactly one
real root, with no root-structure argument. The two regimes overlap on `[1/2, 1]`,
so together they give uniqueness for every `c < 3/2`, and `c = 1` is interior. -/

/-- **`3t² − 4ct + 2c + 1 > 0` for every `t`, when `1/2 ≤ c ≤ 3/2`.**

Not the same statement as `unitCubic_deriv_ge`, which bounds it *at a root* in
`(0,1)`. Here there is no root hypothesis and no constraint on `t`. -/
theorem unitCubic_deriv_pos {c t : ℝ} (h1 : 1 / 2 ≤ c) (h2 : c ≤ 3 / 2) :
    0 < 3 * t ^ 2 - 4 * c * t + 2 * c + 1 := by
  nlinarith [sq_nonneg (3 * t - 2 * c),
    mul_nonneg (by linarith : (0 : ℝ) ≤ c - 1 / 2) (by linarith : (0 : ℝ) ≤ 3 / 2 - c)]

/-- **The difference quotient of `unitCubic c`**:
`p(b) − p(a) = (b − a)·(a² + ab + b² − 2c(a + b) + 2c + 1)`. -/
theorem unitCubic_sub (c a b : ℝ) :
    unitCubic c b - unitCubic c a
      = (b - a) * (a ^ 2 + a * b + b ^ 2 - 2 * c * (a + b) + 2 * c + 1) := by
  unfold unitCubic; ring

/-- **`unitCubic c` is strictly increasing for `1/2 ≤ c ≤ 3/2`**, hence injective,
hence has at most one real root anywhere.

Proved algebraically: the difference quotient is
`3s² − 4cs + 2c + 1 + (b − a)²/4` at the midpoint `s = (a + b)/2`, and the first part is
positive by `unitCubic_deriv_pos`. -/
theorem strictMono_unitCubic {c : ℝ} (h1 : 1 / 2 ≤ c) (h2 : c ≤ 3 / 2) :
    StrictMono (unitCubic c) := by
  intro a b hab
  have hQ : 0 < a ^ 2 + a * b + b ^ 2 - 2 * c * (a + b) + 2 * c + 1 := by
    have hm := unitCubic_deriv_pos (t := (a + b) / 2) h1 h2
    nlinarith [sq_nonneg (a - b)]
  have h := unitCubic_sub c a b
  have hpos : 0 < (b - a) * (a ^ 2 + a * b + b ^ 2 - 2 * c * (a + b) + 2 * c + 1) :=
    mul_pos (by linarith) hQ
  linarith

/-- **Uniqueness on `c < 3/2`** — the two regimes combined. -/
theorem eq_realRoot' {c r : ℝ} (hc : c < 3 / 2) (h0 : 0 < r)
    (hp : unitCubic c r = 0) : r = realRoot c := by
  rcases le_or_gt c 1 with h | h
  · exact eq_realRoot h h0 hp
  · exact (strictMono_unitCubic (c := c) (by linarith) (by linarith)).injective
      (by rw [hp, unitCubic_realRoot])

/-! ### 2. Conjugation on the unit circle -/

/-- `Im(y/x) = −Im(x·conj y)` on the unit circle. -/
theorem im_div_eq_neg_im_mul_conj {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) :
    (y / x).im = -(x * (starRingEnd ℂ) y).im := by
  have hns : Complex.normSq x = 1 := by rw [Complex.normSq_apply]; nlinarith
  simp only [Complex.div_im, Complex.mul_im, Complex.conj_re, Complex.conj_im, hns, div_one]
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
