import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The projector share: `tr P₀ = 1/[2]²`, a partition of unity that respects the port bound

Bean `qou-h1e0` (W6). Audit `docs/audits/2026-12-18-projector-bond-share.md`.

The ruled bond is `e = [2]·P₀`, where `P₀` (j = 0) and `P₁` (j = 1) are the two orthogonal
idempotents of the two-strand Temperley–Lieb algebra. Under the convention-D Markov trace,
`tr P₀ = 1/[2]²` and `tr P₁ = [3]/[2]²`. We write `s` and `t` for these traces and state everything
without division, as `(q²+1)²·s = q²` and `(q²+1)²·t = q⁴ + q² + 1`.

* `projector_shares_sum_one`: `s + t = 1`. The two channel shares split the whole bond.
* `projector_share_port_bound`: `4·s ≤ 1` for every `q`. This is the saturated port share of
  `BulkEdgeShare` (`4·s ≤ 1`).
* `projector_share_port_eq_iff`: equality holds exactly when `q² = 1`.
* `cupcap_share_breaks_port_bound`: the unnormalised share `tr e = 1/[2]`, stated as
  `(q²+1)·u = q`, has `4·u > 1` whenever `q² + 1 < 4q`. This includes every `q` near `1`.

Ring-first, over an ordered commutative ring; no measured value.
-/

namespace QOU.Nuclear.ProjectorBondShare

/-- **Primary conjecture (no instance).** A bond's share is the Markov trace of its `j = 0` channel
projector `P₀ = e/[2]`: the probability that the bonded pair sits in the bond channel. With the
convention-D trace this value satisfies `(q²+1)²·s = q²` (`TurnbackTraceShare.idempotent_trace_mul`). -/
class BondShareIsProjectorTrace {R A : Type*} [CommRing R] [Ring A] (tr : A → R) (P₀ : A) (s : R) :
    Prop where
  share : s = tr P₀

/-- Under the reading, a share inherits any identity of `tr P₀`. -/
theorem share_of_projector_trace {R A : Type*} [CommRing R] [Ring A] {tr : A → R} {P₀ : A} {s : R}
    {q : R} [h : BondShareIsProjectorTrace tr P₀ s] (hP : (q ^ 2 + 1) ^ 2 * tr P₀ = q ^ 2) :
    (q ^ 2 + 1) ^ 2 * s = q ^ 2 := by
  rw [h.share]; exact hP

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The `j = 0` and `j = 1` channel shares sum to one. -/
theorem projector_shares_sum_one {q s t : R} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2)
    (ht : (q ^ 2 + 1) ^ 2 * t = q ^ 4 + q ^ 2 + 1) : s + t = 1 := by
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have h : (q ^ 2 + 1) ^ 2 * (s + t - 1) = 0 := by linear_combination hs + ht
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h (ne_of_gt hpos)
  · linear_combination h

/-- The projector share respects the port bound `4·s ≤ 1` for every `q`. -/
theorem projector_share_port_bound {q s : R} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) :
    4 * s ≤ 1 := by
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have key : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) = (q ^ 2 - 1) ^ 2 := by linear_combination (-4) * hs
  have hsq : (0 : R) ≤ (q ^ 2 - 1) ^ 2 := sq_nonneg _
  by_contra hc
  push_neg at hc
  have : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) < 0 := mul_neg_of_pos_of_neg hpos (by linarith)
  linarith

/-- Equality in the port bound holds exactly at `q² = 1`, the classical point. -/
theorem projector_share_port_eq_iff {q s : R} (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) :
    4 * s = 1 ↔ q ^ 2 = 1 := by
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have key : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) = (q ^ 2 - 1) ^ 2 := by linear_combination (-4) * hs
  constructor
  · intro h
    have : (q ^ 2 - 1) ^ 2 = 0 := by rw [← key, show 1 - 4 * s = 0 by linarith, mul_zero]
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this
    linarith
  · intro h
    have h0 : (q ^ 2 + 1) ^ 2 * (1 - 4 * s) = 0 := by rw [key, h]; ring
    rcases mul_eq_zero.mp h0 with h1 | h1
    · exact absurd h1 (ne_of_gt hpos)
    · linarith

/-- The unnormalised cup–cap share `tr e = 1/[2]` breaks the port bound whenever
`q² + 1 < 4q`, which holds on a neighbourhood of `q = 1`. -/
theorem cupcap_share_breaks_port_bound {q u : R} (hu : (q ^ 2 + 1) * u = q)
    (hq : q ^ 2 + 1 < 4 * q) : 1 < 4 * u := by
  have hpos : (0 : R) < q ^ 2 + 1 := by positivity
  have key : (q ^ 2 + 1) * (4 * u - 1) = 4 * q - (q ^ 2 + 1) := by linear_combination 4 * hu
  have : 0 < (q ^ 2 + 1) * (4 * u - 1) := by rw [key]; linarith
  have := (pos_iff_pos_of_mul_pos this).mp hpos
  linarith

/-- **Bundled statement** for `prop:projector-share-port-bound`: (1) the two channel shares sum to
one; (2) the projector share respects the port bound, with equality exactly at `q² = 1`; (3) the
unnormalised cup–cap share breaks the bound whenever `q² + 1 < 4q`. -/
theorem projector_share_port_bound_package {q s t u : R}
    (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) (ht : (q ^ 2 + 1) ^ 2 * t = q ^ 4 + q ^ 2 + 1)
    (hu : (q ^ 2 + 1) * u = q) :
    s + t = 1 ∧ (4 * s ≤ 1 ∧ (4 * s = 1 ↔ q ^ 2 = 1)) ∧ (q ^ 2 + 1 < 4 * q → 1 < 4 * u) :=
  ⟨projector_shares_sum_one hs ht,
    ⟨projector_share_port_bound hs, projector_share_port_eq_iff hs⟩,
    fun hq => cupcap_share_breaks_port_bound hu hq⟩

end QOU.Nuclear.ProjectorBondShare
