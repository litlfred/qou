import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Edge share as a Markov power of completed cells (hypothesis class only, NO instance)

Conjecture carrier for the reading audited in `docs/audits/2026-12-05-edge-share-by-triangle-count.md`
(issue 12150): every edge of a complex with `nEdges` edges and `nTri` triangles carries the share
`zD ^ min 1 (nTri / nEdges)` of its pair weight, where `zD = q^3 / (q^2 + 1)` is the Markov weight.
Archimedean on purpose: the exponent `nTri / nEdges` is a real, so `Real.rpow` is required (§7c).

STATUS: UNCOMPILED. No Lean toolchain was available in the session that wrote this file, so it has
not been checked with `lean`-direct. A Conditional row needs it compiled first. The audit found the
rule is not independent of the Coulomb convention in use (see addendum 3), so this class asserts a
SHAPE, not a derived value, and has no instance.
-/

namespace QOU.Nuclear

/-- Hypothesis: the bond share of a complex with `nEdges` edges and `nTri` triangles is the Markov
weight `zD` raised to the number of completed cells per edge, capped at one. -/
class EdgeShareIsMarkovPowerOfCells (zD : ℝ) (nEdges nTri : ℕ) (share : ℝ) : Prop where
  share_eq : share = zD ^ (min (1 : ℝ) ((nTri : ℝ) / (nEdges : ℝ)))

/-- The cap: with at most as many triangles as edges the exponent is the cell-per-edge ratio itself. -/
theorem exponent_eq_ratio_of_le {nEdges nTri : ℕ} (h : nTri ≤ nEdges) :
    min (1 : ℝ) ((nTri : ℝ) / (nEdges : ℝ)) = (nTri : ℝ) / (nEdges : ℝ) := by
  rcases Nat.eq_zero_or_pos nEdges with h0 | hpos
  · subst h0; have : nTri = 0 := Nat.le_zero.mp h; subst this; simp
  · apply min_eq_right
    rw [div_le_one (by exact_mod_cast hpos)]
    exact_mod_cast h

end QOU.Nuclear
