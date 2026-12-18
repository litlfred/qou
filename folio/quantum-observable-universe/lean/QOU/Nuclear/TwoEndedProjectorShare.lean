import QOU.Nuclear.ProjectorBondShare

/-!
# Two-ended projector share: production's ½ is `2·tr P₀` at `q = 1`, within the P1 + P2 budget

Bean `qou-h1e0` (W6). Audit `docs/audits/2026-12-18-two-ended-projector-share.md`.

`PortBudgetClash` shows that a bond share `½` at bulk degree `12` needs the per-nucleon budget `6`
(the W6 reading), while the placement premises P1 + P2 give the budget `3`. `BulkEdgeShare` shows that the
per-end occupancy `s` of a bulk bond satisfies `4·s ≤ 1`. Both statements are about one end of a bond.

The reading here (`BondEnergyCountsBothEnds`, no instance) says that a bond's energy share is the sum of the
occupancies at its two ends. Under it:

* `two_ended_budget`: if every end has occupancy `s` and a nucleon has degree `d`, then the per-nucleon
  budget of bond shares is `d·(2s) = 2·(d·s)`. So the P1 + P2 budget `3` per end is the bond budget `6`.
  W6 and P1 + P2 count the same thing: one counts per bond, the other per end.
* `two_ended_projector_share`: with the projector occupancy `(q²+1)²·s = q²` at each end, the bond share
  `u = 2s` satisfies `(q²+1)²·u = 2q²`.
* `two_ended_share_le_half`: then `2·u ≤ 1` for every `q`, with equality iff `q² = 1`. So production's
  bond share `½` is the classical limit of the two-ended projector share, and the bound holds at every `q`.

Ring-first, over an ordered commutative ring; no measured value.
-/

namespace QOU.Nuclear.TwoEndedProjectorShare

open QOU.Nuclear.ProjectorBondShare

/-- **Primary conjecture (no instance).** A bond's energy share is the sum of the occupancies at its two
ends. -/
class BondEnergyCountsBothEnds {R : Type*} [CommRing R] (sA sB u : R) : Prop where
  share : u = sA + sB

section Ring

variable {R : Type*} [CommRing R]

/-- Per-end budget `d·s` and the bond budget `d·(2s)`: the bond budget is twice the per-end budget. -/
theorem two_ended_budget {d s u : R} [h : BondEnergyCountsBothEnds s s u] : d * u = 2 * (d * s) := by
  rw [h.share]; ring

/-- At the P1 + P2 budget `12·s = 3`, the two-ended bond budget is `6` (the W6 count). -/
theorem two_ended_budget_six {s u : R} [BondEnergyCountsBothEnds s s u] (h3 : 12 * s = 3) :
    12 * u = 6 := by
  rw [two_ended_budget (d := (12 : R)) (s := s), h3]; ring

/-- The two-ended projector share: `(q²+1)²·u = 2q²`. -/
theorem two_ended_projector_share {q s u : R} [h : BondEnergyCountsBothEnds s s u]
    (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) : (q ^ 2 + 1) ^ 2 * u = 2 * q ^ 2 := by
  rw [h.share]; linear_combination 2 * hs

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The two-ended projector share is at most `½` for every `q`. -/
theorem two_ended_share_le_half {q s u : R} [BondEnergyCountsBothEnds s s u]
    (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) : 2 * u ≤ 1 := by
  have h := projector_share_port_bound hs
  have hu := two_ended_projector_share (s := s) (u := u) hs
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have key : (q ^ 2 + 1) ^ 2 * (1 - 2 * u) = (q ^ 2 - 1) ^ 2 := by linear_combination (-2) * hu
  by_contra hc
  push_neg at hc
  have : (q ^ 2 + 1) ^ 2 * (1 - 2 * u) < 0 := mul_neg_of_pos_of_neg hpos (by linarith)
  nlinarith [sq_nonneg (q ^ 2 - 1)]

/-- Equality `2·u = 1` (production's `½`) holds exactly at the classical point `q² = 1`. -/
theorem two_ended_share_eq_half_iff {q s u : R} [BondEnergyCountsBothEnds s s u]
    (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) : 2 * u = 1 ↔ q ^ 2 = 1 := by
  have hu := two_ended_projector_share (s := s) (u := u) hs
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have key : (q ^ 2 + 1) ^ 2 * (1 - 2 * u) = (q ^ 2 - 1) ^ 2 := by linear_combination (-2) * hu
  constructor
  · intro h
    have h0 : (q ^ 2 - 1) ^ 2 = 0 := by rw [← key, show 1 - 2 * u = 0 by linarith, mul_zero]
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0
    linarith
  · intro h
    have h0 : (q ^ 2 + 1) ^ 2 * (1 - 2 * u) = 0 := by rw [key, h]; ring
    rcases mul_eq_zero.mp h0 with h1 | h1
    · exact absurd h1 (ne_of_gt hpos)
    · linarith

end Ordered

end QOU.Nuclear.TwoEndedProjectorShare
