import Mathlib.Tactic

/-!
# The ½ in the quartet cell is the classical limit of the closed cup–cap loop

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-quartet-loop-half.md`; preregistration
`computations/probes/quartet_count_shape/PREREGISTRATION-loop-half.md`.

A bulk bond end sees the projector `P₀` of the cup–cap `e = [2]·P₀`, occupancy `tr P₀ = 1/[2]²`, and a bond counts
both ends: `u_b = 2/[2]²` (`(q²+1)²·u_b = 2q²`). Reading L (`QuartetBondsCloseLoop`, **no instance**): inside a
complete quartet the cup–caps close, and an end sees `e`, occupancy `tr e = 1/[2]`, so `u_Q = 2/[2]`
(`(q²+1)·u_Q = 2q`). Then:

* `quartet_share_eq_loop_mul`: `u_Q = [2]·u_b` (written `q·u_Q = (q²+1)·u_b`): the quartet share is the bulk share
  times the loop value `[2]`.
* `loop_increment`: the increment `Δ = u_Q − u_b` satisfies `(q²+1)²·Δ = 2q·(q² − q + 1)`.
* `loop_increment_half_defect`: `(q²+1)²·(1 − 2Δ) = (q − 1)⁴`.
* `loop_increment_le_half`, `loop_increment_eq_half_iff`: over an ordered ring, `2Δ ≤ 1` for every `q`, with
  equality exactly at `q = 1`.

So the quartet cell's `½` (`QuartetCellTerm`: `2·cell = (4 + 2w)·b`, the share going from `½` to `1`) is the
classical value of the closed-loop increment. Why the loop closes only in a complete quartet (all four
spin–isospin strands present) is the content of the reading, not derived. Ring-first; no measured value.
-/

namespace QOU.Nuclear.QuartetLoopHalf

/-- **Reading L (no instance).** Bulk bond share `u_b = 2/[2]²` (two ends at `tr P₀`) and quartet bond share
`u_Q = 2/[2]` (two ends at `tr e`, the cup–cap closed inside a complete quartet), division-free. -/
class QuartetBondsCloseLoop {R : Type*} [CommRing R] (q ub uQ : R) : Prop where
  bulk : (q ^ 2 + 1) ^ 2 * ub = 2 * q ^ 2
  quartet : (q ^ 2 + 1) * uQ = 2 * q

section Ring

variable {R : Type*} [CommRing R]

/-- The quartet share is the bulk share times the loop value `[2] = (q²+1)/q`, as `(q²+1)·q·u_Q = (q²+1)²·u_b`. -/
theorem quartet_share_eq_loop_mul {q ub uQ : R} [h : QuartetBondsCloseLoop q ub uQ] :
    (q ^ 2 + 1) * (q * uQ) = (q ^ 2 + 1) ^ 2 * ub := by
  linear_combination q * h.quartet - h.bulk

/-- The closed-loop increment: `(q²+1)²·(u_Q − u_b) = 2q(q² − q + 1)`. -/
theorem loop_increment {q ub uQ : R} [h : QuartetBondsCloseLoop q ub uQ] :
    (q ^ 2 + 1) ^ 2 * (uQ - ub) = 2 * q * (q ^ 2 - q + 1) := by
  linear_combination (q ^ 2 + 1) * h.quartet - h.bulk

/-- The defect from `½`: `(q²+1)²·(1 − 2(u_Q − u_b)) = (q − 1)⁴`. -/
theorem loop_increment_half_defect {q ub uQ : R} [QuartetBondsCloseLoop q ub uQ] :
    (q ^ 2 + 1) ^ 2 * (1 - 2 * (uQ - ub)) = (q - 1) ^ 4 := by
  have h := loop_increment (q := q) (ub := ub) (uQ := uQ)
  linear_combination (-2) * h

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The closed-loop increment is at most `½` for every `q`. -/
theorem loop_increment_le_half {q ub uQ : R} [QuartetBondsCloseLoop q ub uQ] :
    2 * (uQ - ub) ≤ 1 := by
  have key := loop_increment_half_defect (q := q) (ub := ub) (uQ := uQ)
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have h4 : (0 : R) ≤ (q - 1) ^ 4 := by positivity
  by_contra hc
  push_neg at hc
  have : (q ^ 2 + 1) ^ 2 * (1 - 2 * (uQ - ub)) < 0 := mul_neg_of_pos_of_neg hpos (by linarith)
  linarith

/-- Equality `2Δ = 1` (the classical quartet cell) holds exactly at `q = 1`. -/
theorem loop_increment_eq_half_iff {q ub uQ : R} [QuartetBondsCloseLoop q ub uQ] :
    2 * (uQ - ub) = 1 ↔ q = 1 := by
  have key := loop_increment_half_defect (q := q) (ub := ub) (uQ := uQ)
  constructor
  · intro h
    have h0 : (q - 1) ^ 4 = 0 := by rw [← key, show 1 - 2 * (uQ - ub) = 0 by linarith, mul_zero]
    have := pow_eq_zero_iff (n := 4) (by norm_num) |>.mp h0
    linarith
  · intro hq
    subst hq
    have hpos : (0 : R) < ((1 : R) ^ 2 + 1) ^ 2 := by positivity
    have : ((1 : R) ^ 2 + 1) ^ 2 * (1 - 2 * (uQ - ub)) = 0 := by rw [key]; ring
    have := (mul_eq_zero.mp this).resolve_left (ne_of_gt hpos)
    linarith

end Ordered

end QOU.Nuclear.QuartetLoopHalf
