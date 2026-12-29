import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.GibbsLevelAverageShare — the Gibbs level-average reading of the edge share (hypothesis class, NO instance claimed)

Conjecture carrier for the reading audited in `docs/audits/2026-12-06-edge-share-gibbs-level-average.md`.
A handed edge in `cells` tetrahedra carries the uniform average of the Markov weights `zD^k` over the levels `k`
the Markov trace admits, `1 ≤ k ≤ min cells depth`. Convention D annihilates every Wedderburn shape with a third
row (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), so the admitted depth is `2`: one level (`zD`) for
`cells ≤ 1`, two levels (`(zD + zD²)/2`) for `cells ≥ 2`.

Two premises are NOT derived and are the content of the class: that the level is uniform (Gibbs-uniform, not
Boltzmann), and that the number of levels met equals the cell count. The class states the rule and nothing else.
Proved here: the bulk gap `2 (zD - bulk) = zD (1 - zD)`, that Boltzmann weighting returns `zD` at every count (so
it does not give the bulk), and that at `q = 1` with `zD = 1/2` the bulk is `3/8`, NOT `1/2`. The reading's bulk
is therefore near `1/2` only at `q₀` (where `zD ≈ 0.6127`), and has a different classical limit from
`OneCellEdgeShareRule`; that is recorded, not hidden.

Generic commutative ring (§7c); no inverse, order, `Real`, `sorry`, axiom, or empirical input.
-/

set_option linter.unusedSectionVars false

namespace QOU.Core

variable {R : Type*} [CommRing R]

/-- Hypothesis: the share is `zD` for `cells ≤ 1` and the uniform two-level average `(zD + zD²)/2` for `cells ≥ 2`,
stated division-free as `2 · share = zD + zD²`. -/
class GibbsLevelAverageShare (zD : R) (cells : ℕ) (share : R) : Prop where
  share_of_le_one : cells ≤ 1 → share = zD
  two_share_of_two_le : 2 ≤ cells → 2 * share = zD + zD ^ 2

/-- The explicit rule satisfies the class, so it is not vacuous. -/
theorem gibbsLevelAverageShare_witness (zD : R) (cells : ℕ) (b : R) (hb : 2 * b = zD + zD ^ 2) :
    GibbsLevelAverageShare zD cells (if cells ≤ 1 then zD else b) where
  share_of_le_one hc := by rw [if_pos hc]
  two_share_of_two_le hc := by rw [if_neg (by omega)]; exact hb

/-- Bulk gap: `2 (zD - bulk) = zD (1 - zD)`. -/
theorem two_mul_sub_bulk {zD b : R} (hb : 2 * b = zD + zD ^ 2) : 2 * (zD - b) = zD * (1 - zD) := by
  linear_combination -hb

/-- The Boltzmann weighting `p_k ∝ zD^k` on two levels returns `zD`: `zD² + zD³ = zD (zD + zD²)`. This is why the
reading needs the Gibbs weights uniform, not exponential. -/
theorem boltzmann_two_level (zD : R) : zD ^ 2 + zD ^ 3 = zD * (zD + zD ^ 2) := by ring

/-- At `zD = 1/2` (`q = 1`) the uniform two-level bulk is `3/8`: `2 b = 1/2 + 1/4`. So the reading has a classical
limit that is NOT the classical sharing value `1/2`; it differs from the rule `OneCellEdgeShareRule` at `q = 1`. -/
theorem bulk_at_half {b h : R} (hh : 2 * h = 1) (hb : 2 * b = h + h ^ 2) : 8 * b = 3 := by
  linear_combination 4 * hb + (2 * h + 3) * hh

/-- Multiplicity-weighted two-level share, division-free: `(m + m) · share = m zD + m zD²` with equal multiplicities `m ≠ 0` gives the uniform average. The multiplicities are the numbers of basis words of length 1 and 2 in the algebra the D trace leaves (for `TL₃` the
enumeration gives `(2, 2)`, `computations/probes/edge_share_gibbs_level_average/hilbert_level_weights_probe.py`). -/
theorem weighted_two_level_eq_uniform [IsDomain R] {zD m s : R} (hm : m ≠ 0)
    (hs : (m + m) * s = m * zD + m * zD ^ 2) : 2 * s = zD + zD ^ 2 := by
  have : m * (2 * s - (zD + zD ^ 2)) = 0 := by linear_combination hs
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hm
  · exact sub_eq_zero.mp h

end QOU.Core
