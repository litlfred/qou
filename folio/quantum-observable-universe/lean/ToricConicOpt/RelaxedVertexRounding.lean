/-
  Rounding a one-constraint selection LP to its integer optimum, by slopes.

  Setting.  Finitely many candidate words `k`, each with a cost `c k` and a
  character value `x k`; a word is *feasible* when `x k ≥ 0`.  The integer
  program picks the cheapest feasible word.  Its LP relaxation mixes words;
  when the cheapest word overall is infeasible, an optimal mixture sits on an
  edge `[a, b]` with `x a < 0 < x b` at the point where the mixed character is
  `0`, and its denominator-cleared value over `(x b − x a) > 0` is

      crossValNum a b = c a · x b − c b · x a = c a · (x b − x a) − x a · slopeNum a b,
      slopeNum a b    = c b − c a.

  Such an edge has ONE feasible endpoint, `b`, so "round the relaxed optimum to
  the feasible vertex of its face" is a canonical rule, not a choice.  This
  file proves the two facts that make the rule return the integer optimum over
  any strictly ordered commutative ring:

  * `crossVal_le_iff_slope_le` — for a fixed infeasible `a`, the edge to `b`
    beats the edge to `j` iff its cross-multiplied slope is smaller (`x a < 0`).
  * `slope_le_of_margin` — a margin condition under which the cheapest feasible
    word `b` has the smallest slope against EVERY feasible `j` that costs at
    least `δ` more and has character at most a common bound `X`.

  Generic over a strictly ordered commutative ring (`[CommRing K] [LinearOrder K]
  [IsStrictOrderedRing K]`).
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.Optimization.RelaxedVertexRounding

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Numerator `c b − c a` of the slope along the edge `a → b` (denominator `x b − x a`). -/
def slopeNum (ca cb : K) : K := cb - ca

/-- Cleared numerator `c a · x b − c b · x a` of the zero-character mixture on `[a, b]`
(denominator `x b − x a`). -/
def crossValNum (ca xa cb xb : K) : K := ca * xb - cb * xa

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem crossVal_eq (ca xa cb xb : K) :
    crossValNum ca xa cb xb = ca * (xb - xa) - xa * slopeNum ca cb := by
  unfold crossValNum slopeNum
  ring

/-- The cleared mixture weights: `λ_num = x b` on `a` and `d − λ_num = −x a` on `b`
with positive denominator `d = x b − x a` lie strictly in `(0, d)`, kill the
character, and have cleared cost `crossValNum`. -/
theorem mixture (ca xa cb xb : K) (ha : xa < 0) (hb : 0 < xb) :
    let d := xb - xa
    0 < xb ∧ xb < d ∧ xb * xa + (d - xb) * xb = 0
      ∧ xb * ca + (d - xb) * cb = crossValNum ca xa cb xb := by
  intro d
  refine ⟨hb, by linarith, by ring, ?_⟩
  unfold crossValNum
  ring

/-- **For a fixed infeasible `a`, a smaller slope means a cheaper mixture**
(stated cleared of the positive denominators `x b − x a > 0` and `x j − x a > 0`). -/
theorem crossVal_le_iff_slope_le {ca xa cb xb cj xj : K}
    (ha : xa < 0) (_hb : 0 < xb) (_hj : 0 < xj) :
    crossValNum ca xa cb xb * (xj - xa) ≤ crossValNum ca xa cj xj * (xb - xa)
      ↔ slopeNum ca cb * (xj - xa) ≤ slopeNum ca cj * (xb - xa) := by
  have hdiff :
      crossValNum ca xa cj xj * (xb - xa) - crossValNum ca xa cb xb * (xj - xa)
        = (-xa) * (slopeNum ca cj * (xb - xa) - slopeNum ca cb * (xj - xa)) := by
    unfold crossValNum slopeNum
    ring
  have hpos : 0 < -xa := by linarith
  constructor
  · intro h
    have h0 : 0 ≤ (-xa) * (slopeNum ca cj * (xb - xa) - slopeNum ca cb * (xj - xa)) := by
      rw [← hdiff]
      linarith
    have h1 : 0 ≤ slopeNum ca cj * (xb - xa) - slopeNum ca cb * (xj - xa) :=
      nonneg_of_mul_nonneg_right h0 hpos
    linarith
  · intro h
    have h1 : 0 ≤ slopeNum ca cj * (xb - xa) - slopeNum ca cb * (xj - xa) := by linarith
    have h0 : 0 ≤ (-xa) * (slopeNum ca cj * (xb - xa) - slopeNum ca cb * (xj - xa)) :=
      mul_nonneg hpos.le h1
    linarith

/-- **The margin condition** (cleared of denominators `x b − x a > 0`, `x j − x a > 0`). -/
theorem slope_le_of_margin {ca xa cb xb cj xj X δ : K}
    (ha : xa < 0) (hb : 0 < xb) (_hj : 0 < xj) (hjX : xj ≤ X)
    (hcab : ca < cb) (hcj : cb + δ ≤ cj)
    (hmargin : (cb - ca) * (X - xb) ≤ δ * (xb - xa)) :
    slopeNum ca cb * (xj - xa) ≤ slopeNum ca cj * (xb - xa) := by
  unfold slopeNum
  have hdb : 0 < xb - xa := by linarith
  have h1 : (cb - ca) * (xj - xa) ≤ (cb - ca) * (X - xa) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have h2 : (cb - ca + δ) * (xb - xa) ≤ (cj - ca) * (xb - xa) :=
    mul_le_mul_of_nonneg_right (by linarith) hdb.le
  nlinarith

/-- **Rounding returns the integer optimum.** -/
theorem crossVal_le_of_margin {ca xa cb xb cj xj X δ : K}
    (ha : xa < 0) (hb : 0 < xb) (hj : 0 < xj) (hjX : xj ≤ X)
    (hcab : ca < cb) (hcj : cb + δ ≤ cj)
    (hmargin : (cb - ca) * (X - xb) ≤ δ * (xb - xa)) :
    crossValNum ca xa cb xb * (xj - xa) ≤ crossValNum ca xa cj xj * (xb - xa) :=
  (crossVal_le_iff_slope_le ha hb hj).mpr
    (slope_le_of_margin ha hb hj hjX hcab hcj hmargin)

end QOU.Optimization.RelaxedVertexRounding
