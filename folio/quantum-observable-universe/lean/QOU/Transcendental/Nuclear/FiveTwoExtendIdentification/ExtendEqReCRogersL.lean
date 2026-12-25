import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersLOfMem
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification

/-!
# `FiveTwoExtendIdentification`, step 9 of 9: `extend_eq_re_cRogersL`

Split from `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extend_eq_re_cRogersL
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend

open FiveTwoRogersReflection

/-- **`qou-rstq` item 4, all three regimes at once.**

    extend (π²/6) rogersL x = Re (cLiTwoExt x + log x · log(1−x) / 2)

for every real `x ≠ 0, 1`. The corpus's **piecewise** extension and `Re` of the
**analytic** Rogers `L` are the same function.

`extended_sum` is stated for the left side; the level-7 bridge computes with the
right. This is the identification that lets them talk to each other, and it
covers **all six arguments** `extended_sum` uses — none of which is `0` or `1`.

The three regimes needed three different things:
* `x < 0` — Landen's identity (`landenCombo_ofReal_eq_zero`);
* `0 < x < 1` — nothing, the series converges;
* `x > 1` — the inversion identity **on the cut** (`re_inversion_identity`),
  which in turn needed integrability of `cLiTwoExt`'s integrand at `x > 1` and
  the branch-point value `cLiTwoExt 1 = π²/6`. -/
theorem extend_eq_re_cRogersL {x : ℝ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) :
    extend (Real.pi ^ 2 / 6) rogersL x = (cRogersL ((x : ℝ) : ℂ)).re := by
  rcases lt_trichotomy x 0 with h | h | h
  · exact extend_eq_re_cRogersL_of_neg h
  · exact absurd h hx0
  · rcases lt_trichotomy x 1 with h1 | h1 | h1
    · exact extend_eq_re_cRogersL_of_mem h h1
    · exact absurd h1 hx1
    · exact extend_eq_re_cRogersL_of_one_lt h1

end QOU.QBeta.FiveTwoExtendIdentification
