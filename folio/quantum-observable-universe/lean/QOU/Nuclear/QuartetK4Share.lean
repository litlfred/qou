import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# The quartet weight W4 is not a port share: a no-go, and the cell-term reading

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-quartet-k4-share.md`; probe
`computations/probes/quartet_count_shape/` (W4 preregistered in commit 67daac2207, not blind, disclosed).

Reading W4 says that the 6 bonds inside a complete spin–isospin quartet carry the K₄ port share `1`
(`cap3Strand 3 = 1`, the isolated-⁴He value) while every other contact keeps production's `½`. Per
complete quartet that adds `w₄` with `2·w₄ = (4 + 2·w)·b` (`b` the unlike pair weight, `w·b` the like one).

This file asks whether W4 can come out of the port budget that production already uses: P1 + P2 give each
nucleon end occupancies summing to at most `3`, and the two-ended reading (`BondEnergyCountsBothEnds`)
counts a bond's energy at both of its ends. The answer is no, in three steps.

* `total_end_share_le` (double counting): under the per-nucleon budget, the total end occupancy of a
  nucleus is at most `3·A`. So the bond network's total share is bounded by the nucleon count.
* `bulk_production_saturates`, `w4_breaks_bulk_budget`: a bulk nucleon (degree 12) already uses all 3
  of its ports under production (`12·¼ = 3`). With W4 its 3 quartet ends would carry `½` each and its 9
  other ends `¼`, which sums to `15/4 > 3`.
* `reallocation_gain_le`, `quartet_reallocation_lt_w4`: moving ports between the bonds of a bulk nucleon
  changes its energy by at most `(1 − w)·b` (all ports on unlike bonds against production's `(2 + w)·b`
  at the 8 unlike / 4 like bulk mix). Over a quartet that is at most `4·(1 − w)·b`, which is strictly
  below `w₄` whenever `5·w > 2`.

So W4 is energy beyond the bond network. `QuartetCellTerm` (class, **no instance**) states it as a cell
term: each complete quartet carries a cell energy equal to half the pair energy of its six bonds. This
matches the 2026-12-11 finding that the ⁴He gap is a cell term outside the bond network.

The Coulomb radius laws H and L2 used by the rows are restated as classes (`CoulombRadiusLawH`,
`CoulombRadiusLawL2`, **no instance**), division-free: `t³·A² = 9` stands for `t = (3/A)^{2/3}` and
`u³·A = 1` for `u = A^{−1/3}`. Both end at `q₀²` for the lightest nuclei (`lawH_at_three`,
`lawL2_at_one`).

Ring-first; no measured value enters any statement.
-/

namespace QOU.Nuclear.QuartetK4Share

open Finset

section Budget

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Double counting.** If the end occupancies owned by each nucleon sum to at most `3` (P1 + P2), then
the total end occupancy is at most `3·|V|`. Under the two-ended reading this total is the total bond share. -/
theorem total_end_share_le {V ι : Type*} [Fintype V] [Fintype ι] [DecidableEq V]
    (owner : ι → V) (s : ι → R)
    (h : ∀ v, ∑ i ∈ univ.filter (fun i => owner i = v), s i ≤ 3) :
    ∑ i, s i ≤ 3 * (Fintype.card V : R) := by
  rw [← Finset.sum_fiberwise univ owner s]
  calc ∑ v, ∑ i ∈ univ.filter (fun i => owner i = v), s i ≤ ∑ _v : V, (3 : R) :=
        Finset.sum_le_sum (fun v _ => h v)
    _ = 3 * (Fintype.card V : R) := by simp [mul_comm]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- A bulk nucleon has 12 ends at production's per-end occupancy `sb` with `4·sb = 1` (bond share `½`
counted at both ends). They use the whole budget: `12·sb = 3`. -/
theorem bulk_production_saturates {sb : R} (hb : 4 * sb = 1) : 12 * sb = 3 := by
  linear_combination 3 * hb

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- W4 at a bulk nucleon: 3 quartet ends at `sq` with `2·sq = 1` (bond share `1` at both ends) and 9
other ends at `sb`. The end sum is `15/4`, written division-free. -/
theorem w4_bulk_end_sum {sb sq : R} (hb : 4 * sb = 1) (hq : 2 * sq = 1) :
    4 * (9 * sb + 3 * sq) = 15 := by
  linear_combination 9 * hb + 6 * hq

/-- **No-go 1.** W4 at a bulk nucleon exceeds the P1 + P2 budget `3`. -/
theorem w4_breaks_bulk_budget {sb sq : R} (hb : 4 * sb = 1) (hq : 2 * sq = 1) :
    ¬ (9 * sb + 3 * sq ≤ 3) := by
  intro h
  have := w4_bulk_end_sum hb hq
  linarith

/-- **Reallocation bound.** At one nucleon, with nonnegative end occupancies summing to at most `3` and
every bond weight at most `b`, the energy `∑ wₑ·sₑ` is at most `3·b`. -/
theorem reallocation_gain_le {ι : Type*} (S : Finset ι) (s w : ι → R) {b : R}
    (hs : ∀ i ∈ S, 0 ≤ s i) (hw : ∀ i ∈ S, w i ≤ b) (hb : 0 ≤ b) (hsum : ∑ i ∈ S, s i ≤ 3) :
    ∑ i ∈ S, w i * s i ≤ 3 * b := by
  calc ∑ i ∈ S, w i * s i ≤ ∑ i ∈ S, b * s i :=
        Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (hw i hi) (hs i hi))
    _ = b * ∑ i ∈ S, s i := by rw [Finset.mul_sum]
    _ ≤ b * 3 := mul_le_mul_of_nonneg_left hsum hb
    _ = 3 * b := by ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Production's energy at a bulk nucleon of the `N = Z` Wigner colouring: 8 unlike ends and 4 like
ends, each at `¼`: `4·E = (8 + 4w)·b`, i.e. `E = (2 + w)·b`. The reallocation gain `3b − E` is then
`(1 − w)·b`, written division-free. -/
theorem bulk_production_energy {b w E : R} (hE : 4 * E = (8 + 4 * w) * b) :
    4 * (3 * b - E) = 4 * ((1 - w) * b) := by
  linear_combination (-1 : R) * hE

/-- **No-go 2.** Over the 4 nucleons of a quartet, reallocating ports gains at most `4·(1 − w)·b`,
which is strictly less than `w₄` (`2·w₄ = (4 + 2w)·b`) whenever `5·w > 2` and `b > 0`. -/
theorem quartet_reallocation_lt_w4 {b w w4 : R} (hb : 0 < b) (hw : 2 < 5 * w)
    (h4 : 2 * w4 = (4 + 2 * w) * b) : 4 * ((1 - w) * b) < w4 := by
  have key : 2 * (w4 - 4 * ((1 - w) * b)) = 2 * ((5 * w - 2) * b) := by
    linear_combination h4
  have hpos : 0 < (5 * w - 2) * b := mul_pos (by linarith) hb
  linarith

end Budget

section Readings

variable {R : Type*} [CommRing R]

/-- **Conjecture (no instance).** Each complete spin–isospin quartet carries a cell energy `cell` equal to
half the pair energy of its six bonds (4 unlike at `b`, 2 like at `w·b`). This is reading W4 stated as
energy beyond the bond network, which the two no-go theorems above require. -/
class QuartetCellTerm (b w cell : R) : Prop where
  half_edges : 2 * cell = (4 + 2 * w) * b

/-- Under `QuartetCellTerm`, the cell equals the K₄-share increment: share `1` instead of `½` on the six
bonds adds `½·(4b + 2wb)`. -/
theorem cell_eq_k4_increment {b w cell : R} [h : QuartetCellTerm b w cell] :
    2 * cell = 4 * b + 2 * (w * b) := by
  rw [h.half_edges]; ring

/-- **Conjecture (no instance).** Law H (one density, rms moment): `c² = cf² + (Q − cf²)·t` with
`t³·A² = 9` (`t = (3/A)^{2/3}`) and `Q = q₀⁴`. -/
class CoulombRadiusLawH (A t c cf Q : R) : Prop where
  root : t ^ 3 * A ^ 2 = 9
  law : c ^ 2 = cf ^ 2 + (Q - cf ^ 2) * t

/-- **Conjecture (no instance).** Law L2 (linear skin): `c = cf + (Q − cf)·u` with `u³·A = 1`
(`u = A^{−1/3}`) and `Q = q₀²`. -/
class CoulombRadiusLawL2 (A u c cf Q : R) : Prop where
  root : u ^ 3 * A = 1
  law : c = cf + (Q - cf) * u

/-- Law H at the root `t = 1` (that is `A = 3`) gives `c² = q₀⁴`. -/
theorem lawH_at_three {A t c cf Q : R} [h : CoulombRadiusLawH A t c cf Q] (ht : t = 1) : c ^ 2 = Q := by
  rw [h.law, ht]; ring

/-- Law L2 at the root `u = 1` (that is `A = 1`) gives `c = q₀²`. -/
theorem lawL2_at_one {A u c cf Q : R} [h : CoulombRadiusLawL2 A u c cf Q] (hu : u = 1) : c = Q := by
  rw [h.law, hu]; ring

end Readings

end QOU.Nuclear.QuartetK4Share
