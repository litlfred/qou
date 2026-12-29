import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.OneCellEdgeShareRule — the one-cell-edge share rule (hypothesis class only, NO instance claimed)

Conjecture carrier for the reading audited in
`docs/audits/2026-12-06-bridge-share-from-vertex-cell-multiplicity.md` (variant L1): an edge that lies in
at most one tetrahedron carries the Markov share `zD = q³/(q²+1)` of its pair weight, and an edge that lies in
two or more carries the bulk share `half = 1/2`.

The class states the rule and nothing else. It does not derive the jump from `half` to `zD`; the audit and the
Stokes-walk / Markov-share notes (PR 12136, PR 12113) give no trace-rule account of it, so it stays a Reading.
What is proved here is the algebra around the jump: the rule is a function of the cell count alone, it agrees
with the bulk value from two cells on, `zD = half` exactly at `q = 1`, and the jump factors as
`2 (zD - half)(q² + 1) = (q - 1)(2q² + q + 1)`.

Generic commutative ring (§7c): `zD` and `half` are parameters tied to `q` by the hypotheses
`zD (q² + 1) = q³` and `2 half = 1`, so no inverse, no ordering, no `Real`, no `field_simp` is needed.

No `sorry`, no axiom, no empirical input.
-/

set_option linter.unusedSectionVars false

namespace QOU.Core

variable {R : Type*} [CommRing R]

/-- Hypothesis: an edge contained in `cells` tetrahedra carries the share `zD` when `cells ≤ 1` and the bulk
share `half` when `cells ≥ 2`. -/
class OneCellEdgeShareRule (zD half : R) (cells : ℕ) (share : R) : Prop where
  share_of_le_one : cells ≤ 1 → share = zD
  share_of_two_le : 2 ≤ cells → share = half

/-- The rule is a function of the cell count: the two clauses cover every count. -/
theorem OneCellEdgeShareRule.share_eq_ite {zD half : R} {cells : ℕ} {share : R}
    (h : OneCellEdgeShareRule zD half cells share) [Decidable (cells ≤ 1)] :
    share = if cells ≤ 1 then zD else half := by
  by_cases hc : cells ≤ 1
  · rw [if_pos hc]; exact h.share_of_le_one hc
  · rw [if_neg hc]; exact h.share_of_two_le (by omega)

/-- The `ite` expression satisfies the rule, so the class is consistent (not vacuous). -/
theorem oneCellEdgeShareRule_ite (zD half : R) (cells : ℕ) :
    OneCellEdgeShareRule zD half cells (if cells ≤ 1 then zD else half) where
  share_of_le_one hc := by rw [if_pos hc]
  share_of_two_le hc := by rw [if_neg (by omega)]

/-- Two shares satisfying the rule for the same cell count are equal. -/
theorem OneCellEdgeShareRule.share_unique {zD half : R} {cells : ℕ} {s t : R}
    (hs : OneCellEdgeShareRule zD half cells s) (ht : OneCellEdgeShareRule zD half cells t) : s = t := by
  rw [hs.share_eq_ite, ht.share_eq_ite]

/-- Bulk edges (two or more cells) are unaffected: the rule changes only the edges in at most one cell. -/
theorem OneCellEdgeShareRule.eq_bulk {zD half : R} {cells : ℕ} {share : R}
    (h : OneCellEdgeShareRule zD half cells share) (hc : 2 ≤ cells) : share = half :=
  h.share_of_two_le hc

/-- The jump identity: if `zD (q² + 1) = q³` and `2 half = 1` then
`2 (zD - half)(q² + 1) = (q - 1)(2q² + q + 1)`. -/
theorem jump_mul {zD half q : R} (hz : zD * (q ^ 2 + 1) = q ^ 3) (hh : 2 * half = 1) :
    2 * (zD - half) * (q ^ 2 + 1) = (q - 1) * (2 * q ^ 2 + q + 1) := by
  linear_combination 2 * hz - (q ^ 2 + 1) * hh

/-- `zD = half` exactly when `(q - 1)(2q² + q + 1) = 0`, in a domain with `2 ≠ 0` and `q² + 1 ≠ 0`. -/
theorem zD_eq_half_iff [IsDomain R] {zD half q : R} (hz : zD * (q ^ 2 + 1) = q ^ 3) (hh : 2 * half = 1)
    (h2 : (2 : R) ≠ 0) (hq : q ^ 2 + 1 ≠ 0) :
    zD = half ↔ (q - 1) * (2 * q ^ 2 + q + 1) = 0 := by
  rw [← jump_mul hz hh]
  constructor
  · intro h; rw [h]; ring
  · intro h
    rcases mul_eq_zero.mp h with h3 | h3
    · rcases mul_eq_zero.mp h3 with h4 | h4
      · exact absurd h4 h2
      · exact sub_eq_zero.mp h4
    · exact absurd h3 hq

/-- At `q = 1` the Markov weight equals the bulk share, so the jump vanishes and the rule is constant. -/
theorem zD_one [IsDomain R] {zD half : R} (hz : zD * ((1 : R) ^ 2 + 1) = 1 ^ 3) (hh : 2 * half = 1)
    (h2 : (2 : R) ≠ 0) : zD = half := by
  have : 2 * (zD - half) = 0 := by linear_combination hz - hh
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h h2
  · exact sub_eq_zero.mp h

/-- At `q = 1` the rule gives the bulk share for every cell count. -/
theorem OneCellEdgeShareRule.share_at_q_one [IsDomain R] {zD half : R} {cells : ℕ} {share : R}
    (h : OneCellEdgeShareRule zD half cells share) (hz : zD * ((1 : R) ^ 2 + 1) = 1 ^ 3)
    (hh : 2 * half = 1) (h2 : (2 : R) ≠ 0) [Decidable (cells ≤ 1)] : share = half := by
  rw [h.share_eq_ite]
  split_ifs
  · exact zD_one hz hh h2
  · rfl

end QOU.Core
