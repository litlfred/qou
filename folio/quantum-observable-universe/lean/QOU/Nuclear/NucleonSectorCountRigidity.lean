import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The nucleon sector cannot change the strong n–p count

Human statement (audit `docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md`,
section "Strong unit from the sector"). On the weight space `W_p` (one `d` strand) of `V^{⊗3}`,
the nucleon word `V³` has determinant 1, eigenvalue 1 on the q-symmetric line, and on the
`(2,1)` block a pair `λ, λ⁻¹` with `λ + λ⁻¹ = t − 1`, where `t = tr_{W_p} V³` and
`q⁶ t = −P(q)` (`NPSplittingSignOrientation.polyP`).

This file proves the identity `t = 3 − h⁴ [3]_q`, written with denominators cleared:
`q⁶ (3 − t) = (q² − 1)⁴ (q⁴ + q² + 1)`. So `t ≤ 3`, with equality only at `q² = 1`, and the
real part `(t − 1)/2` of `λ` lies in `[1 − h⁴[3]/2, 1]`. Every per-state reading of `V³` in the
sector is `1` up to fourth order in `h`: the sector fixes the classical count at 2 and cannot
supply the factor the strong n–p size needs. The gap sits in the energy unit.

Comm ring and ordered comm ring only; no ℝ, no measured value.
-/

namespace QOU.Nuclear.NucleonSectorCount

variable {R : Type*}

/-- `P(q)` of the nucleon trace, `q⁶ · tr_{W_p} V³ = −P(q)`. -/
def polyP [CommRing R] (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- `P(q) + 3q⁶ = (q² − 1)⁴ (q⁴ + q² + 1)`. -/
theorem polyP_add_three (q : R) [CommRing R] :
    polyP q + 3 * q ^ 6 = (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  unfold polyP; ring

/-- Cleared form of `t = 3 − h⁴ [3]_q`: if `q⁶ t + P(q) = 0` then
`q⁶ (3 − t) = (q² − 1)⁴ (q⁴ + q² + 1)`. -/
theorem three_sub_trace [CommRing R] (q t : R) (ht : q ^ 6 * t + polyP q = 0) :
    q ^ 6 * (3 - t) = (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  have h := polyP_add_three q
  linear_combination h - ht

/-- `t ≤ 3` for every `q > 0` (ordered comm ring). -/
theorem trace_le_three [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q t : R) (hq : 0 < q) (ht : q ^ 6 * t + polyP q = 0) : t ≤ 3 := by
  have h := three_sub_trace q t ht
  have hpos : 0 < q ^ 6 := by positivity
  have hrhs : 0 ≤ (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by positivity
  nlinarith

/-- The real part `(t − 1)/2` of the `(2,1)`-block eigenvalue is at most 1, in cleared form
`t − 1 ≤ 2`: no sector state reads `V³` above the q-symmetric line. -/
theorem block_real_part_le_one [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q t : R) (hq : 0 < q) (ht : q ^ 6 * t + polyP q = 0) : t - 1 ≤ 2 := by
  have := trace_le_three q t hq ht
  linarith

/-- At `q = 1` the trace is 3 (`V³` is the identity on the sector). -/
theorem trace_classical [CommRing R] (t : R) (ht : (1 : R) ^ 6 * t + polyP (1 : R) = 0) :
    t = 3 := by
  have h := three_sub_trace (1 : R) t ht
  simp at h
  linear_combination -h

end QOU.Nuclear.NucleonSectorCount
