import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.ClosedLinkMirrorShare

/-!
# The closed-edge share as the Markov trace of the turnback

Thread "Derive deuteron unlike-share from spin-isospin" (owner, 2026-12-13: "try derive",
"or something like 1/[2]?"). Preregistration
`computations/probes/bulk_share_turnback_trace/PREREGISTRATION.md`.

Let `σ` be a Hecke generator in an `R`-algebra `A`, with `σ² = (q − u)·σ + 1` and `q·u = 1`, and let
`tr : A → R` be a Markov trace, recorded only through `tr (x − y) = tr x − tr y`,
`tr (algebraMap r) = r` (so `tr 1 = 1`) and `tr σ = z`, where `z` is the convention-D
weight, `z·(q² + 1) = q³`. The turnback is `E = q − σ`. Proved here, with no measured value and over a
generic commutative ring:

* `turnback_sq`: `E² = (q + u)·E`, so `E / [2]` is an idempotent;
* `trace_turnback`: `tr E = q − z`;
* `trace_turnback_mul`: `tr E · (q² + 1) = q`, i.e. `tr E = 1/[2]`;
* `trace_open_add_closed`: `tr σ + tr E = q`;
* `idempotent_trace_mul`: `tr (E/[2]) = 1/[2]²` (classically `1/4`, the port-count share);
* `turnback_value_bar_invariant`: the value `1/[2]` is fixed by `q ↔ u`;
* `zD_not_bar_invariant`: the convention-D weight `z_D` is not (for `0 < q ≠ 1`);
* `closedLinkMirror_of_turnback`: the closed share `tr E` is an instance of
  `ClosedLinkShareIsFramedAndMirrorInvariant` (assumption A7, PR 12776), with `a = b = 0`.

**What is not derived.** That a closed (bulk) edge carries `E` while an open edge carries `σ` is a
reading: the primary conjecture `ClosedEdgeCarriesTurnback`, with no instance. It replaces the number
`1/2` by a choice of element. The port count (`BulkEdgeShare.bulk_share_le_quarter`, 4s ≤ 1 under K₄
saturation) is untouched: `1/[2]` contradicts it as `1/2` does.
-/

namespace QOU.Nuclear.TurnbackTraceShare

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The turnback `E = q − σ`. -/
def turnback (q : R) (σ : A) : A := algebraMap R A q - σ

/-- `E² = (q + u)·E` from the Hecke relation `σ² = (q − u)·σ + 1` and `q·u = 1`. -/
theorem turnback_sq {q u : R} {σ : A} (hqu : q * u = 1)
    (hH : σ * σ = algebraMap R A (q - u) * σ + 1) :
    turnback q σ * turnback q σ = algebraMap R A (q + u) * turnback q σ := by
  have hc : σ * algebraMap R A q = algebraMap R A q * σ := (Algebra.commutes q σ).symm
  have h1 : algebraMap R A q * algebraMap R A q = algebraMap R A (q + u) * algebraMap R A q - 1 := by
    rw [← map_mul, ← map_mul, ← map_one (algebraMap R A), ← map_sub]
    congr 1
    linear_combination -hqu
  unfold turnback
  rw [map_sub] at hH
  rw [map_add]
  calc (algebraMap R A q - σ) * (algebraMap R A q - σ)
        = algebraMap R A q * algebraMap R A q - algebraMap R A q * σ - σ * algebraMap R A q
            + σ * σ := by noncomm_ring
    _ = (algebraMap R A q + algebraMap R A u) * (algebraMap R A q - σ) := by
        rw [hc, hH, h1, map_add]; noncomm_ring

variable (tr : A → R)

/-- The trace of the turnback is `q − tr σ`. -/
theorem trace_turnback {q : R} {σ : A} (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r) : tr (turnback q σ) = q - tr σ := by
  unfold turnback
  rw [hsub, halg]

/-- Open plus closed: `tr σ + tr E = q`. -/
theorem trace_open_add_closed {q : R} {σ : A} (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r) : tr σ + tr (turnback q σ) = q := by
  rw [trace_turnback tr hsub halg]; ring

/-- Convention D: `tr E · (q² + 1) = q`, i.e. `tr E = q/(q² + 1) = 1/[2]`. -/
theorem trace_turnback_mul {q z : R} {σ : A} (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r) (hz : tr σ = z)
    (hD : z * (q ^ 2 + 1) = q ^ 3) : tr (turnback q σ) * (q ^ 2 + 1) = q := by
  rw [trace_turnback tr hsub halg, hz]
  linear_combination -hD

end Algebra

section Values

variable {R : Type*} [CommRing R]

/-- The normalised idempotent `e = E/[2]` has trace `1/[2]²`: if `(q + u)·x = t` with
`t·(q²+1) = q` and `q·u = 1`, then `x·(q²+1)² = q²`. Classically (`q = 1`) this is `1/4`, the
port-count share, while `t = tr E` is `1/2`: the two differ by the loop value `[2]`. -/
theorem idempotent_trace_mul {q u t x : R} (hqu : q * u = 1) (ht : t * (q ^ 2 + 1) = q)
    (hx : (q + u) * x = t) : x * (q ^ 2 + 1) ^ 2 = q ^ 2 := by
  linear_combination q * (q ^ 2 + 1) * hx + q * ht - x * (q ^ 2 + 1) * hqu

/-- The value `1/[2]` is bar-invariant: if `w·(q²+1) = q` and `w'·(u²+1) = u` with `q·u = 1`,
then `w'·(q²+1) = w·(q²+1)`. -/
theorem turnback_value_bar_invariant {q u w w' : R} (hqu : q * u = 1)
    (hw : w * (q ^ 2 + 1) = q) (hw' : w' * (u ^ 2 + 1) = u) :
    w' * (q ^ 2 + 1) = w * (q ^ 2 + 1) := by
  linear_combination q ^ 2 * hw' - hw + (q - w' * (1 + q * u)) * hqu

/-- The convention-D weight is not bar-invariant: `z·(q²+1) = q³` and `z·(u²+1) = u³` with `q·u = 1`
force `q⁴ = 1`. -/
theorem zD_bar_forces_q_four {q u z : R} (hqu : q * u = 1)
    (h : z * (q ^ 2 + 1) = q ^ 3) (h' : z * (u ^ 2 + 1) = u ^ 3) : q ^ 4 = 1 := by
  linear_combination (-q) * h + q ^ 3 * h' + (-(z * q * (q * u + 1)) + (q ^ 2 * u ^ 2 + q * u + 1)) * hqu

end Values

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `0 < q ≠ 1` the open weight `z_D` is not fixed by the mirror `q ↔ u`. -/
theorem zD_not_bar_invariant {q u z : R} (hq : 0 < q) (hq1 : q ≠ 1) (hqu : q * u = 1)
    (h : z * (q ^ 2 + 1) = q ^ 3) : ¬ z * (u ^ 2 + 1) = u ^ 3 := by
  intro h'
  have h4 := zD_bar_forces_q_four hqu h h'
  have hpos : 0 < q ^ 2 + 1 := by positivity
  have h2 : q ^ 2 = 1 := by
    have : (q ^ 2 - 1) * (q ^ 2 + 1) = 0 := by linear_combination h4
    rcases mul_eq_zero.mp this with h0 | h0
    · linear_combination h0
    · exact absurd h0 (ne_of_gt hpos)
  have : q = 1 := by
    have := (pow_left_inj₀ hq.le zero_le_one (by norm_num : (2 : ℕ) ≠ 0)).mp (by rw [h2, one_pow])
    exact this
  exact hq1 this

/-- The closed share `tr E`, identified with the inverse quantum dimension `w` by
`w·(q²+1) = q`, is a balanced framed share: an instance of assumption A7 (`a = b = 0`). -/
theorem closedLinkMirror_of_value {s q u w : R} (hs : s * (q ^ 2 + 1) = q)
    (hw : w * (q ^ 2 + 1) = q) :
    ClosedLinkMirrorShare.ClosedLinkShareIsFramedAndMirrorInvariant s q u w := by
  have hpos : (q ^ 2 + 1 : R) ≠ 0 := ne_of_gt (by positivity)
  have hsw : s = w := mul_right_cancel₀ hpos (hs.trans hw.symm)
  exact ⟨⟨0, 0, by simp [hsw], by simp [hsw]⟩⟩

variable {A : Type*} [Ring A] [Algebra R A]

/-- **Primary conjecture (no instance).** A closed (bulk) edge carries the turnback `E = q − σ`:
its share is `tr E`. An open edge carries `σ`, with share `tr σ = z_D` (`OneCellEdgeShareRule`).
This is the reading; it is not derived. -/
class ClosedEdgeCarriesTurnback (tr : A → R) (q : R) (σ : A) (s : R) : Prop where
  closed : s = tr (turnback q σ)

/-- Under the reading, the closed share is `1/[2]` (convention D) and satisfies A7. -/
theorem closedLinkMirror_of_turnback (tr : A → R) {q u z w s : R} {σ : A}
    (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r) (hz : tr σ = z) (hD : z * (q ^ 2 + 1) = q ^ 3)
    (hw : w * (q ^ 2 + 1) = q) [h : ClosedEdgeCarriesTurnback tr q σ s] :
    ClosedLinkMirrorShare.ClosedLinkShareIsFramedAndMirrorInvariant s q u w := by
  have hs : s * (q ^ 2 + 1) = q := by rw [h.closed]; exact trace_turnback_mul tr hsub halg hz hD
  exact closedLinkMirror_of_value hs hw

end Ordered

end QOU.Nuclear.TurnbackTraceShare
