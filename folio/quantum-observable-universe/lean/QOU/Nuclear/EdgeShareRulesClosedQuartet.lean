import QOU.Core.OneCellEdgeShareRule
import QOU.Nuclear.QuartetCellShareInvariant

/-!
# Which edge-share rules reproduce the trace of the closed tetrahedron

Work items `qou-5mph` and `qou-c2y3`. In a single tetrahedron each of the six edges lies in exactly one
completed tetrahedron, and the complex has four triangles and six edges. The six bonds of a closed quartet have
a trace `τ` that does not change under braiding (`QuartetCellShareInvariant`).

* `Reproduces`: giving each of the six edges the share `s` of a full bond reproduces that trace.
* `reproduces_iff`: over an ordered commutative ring and for `q > 0` this holds exactly when `2 s = 1`.
* `oneCell_not_reproduces`: the one-cell rule gives all six edges `z`, with `z (q² + 1) = q³`. For `q > 0` it
  reproduces the trace exactly when `q = 1` (`oneCell_reproduces_iff`).
* `uncapped_not_reproduces`: the uncapped Markov power gives `s³ = z²` (exponent `4/6`). It does not reproduce the
  trace for any `q ≥ 1`, not even at `q = 1`.
* `closed_tetrahedron_share`: the three statements together.

That a share of the binding network should reproduce this trace is a reading. What is proved is that the two
rules are not compatible with it. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.EdgeShareRulesClosedQuartet

open QOU.Core QuartetBondSumHalf QuartetCellShareInvariant

variable {R : Type*} [CommRing R]

/-- Six edges, each with the share `s` of a full bond, reproduce the trace of the six bonds of the closed
quartet. -/
def Reproduces (q qi s : R) : Prop :=
  tau (bondSum q qi) = s * tau (fun v : R × R => (6 * d q qi * v.1, 6 * d q qi * v.2))

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The closed quartet forces the share one half, for every `q > 0`. -/
theorem reproduces_iff {q qi s : R} (hq0 : 0 < q) (hq : q * qi = 1) :
    Reproduces q qi s ↔ 2 * s = 1 := by
  have hqi : 0 < qi := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.mp h)
    rw [hq] at this
    exact absurd this (not_le.mpr one_pos)
  have hd : 0 < 6 * d q qi := by unfold d; positivity
  unfold Reproduces
  rw [tau_bondSum q qi hq, tau_full]
  constructor
  · intro h
    exact mul_left_cancel₀ hd.ne' (by linear_combination -h)
  · intro h
    linear_combination (-(6 * d q qi)) * h

/-- **The one-cell rule on a single tetrahedron.** Each edge lies in one tetrahedron, so its share is `z`, and the
trace of the closed quartet is reproduced exactly when `q = 1`. -/
theorem oneCell_reproduces_iff {q qi z half s : R} (hq0 : 0 < q) (hq : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (h : OneCellEdgeShareRule z half 1 s) :
    Reproduces q qi s ↔ q = 1 := by
  rw [reproduces_iff hq0 hq, h.share_of_le_one le_rfl]
  have hpos : 0 < 2 * q ^ 2 + q + 1 := by positivity
  have hpos' : 0 < q ^ 2 + 1 := by positivity
  have key : (2 * z - 1) * (q ^ 2 + 1) = (q - 1) * (2 * q ^ 2 + q + 1) := by
    linear_combination 2 * hz
  constructor
  · intro h2
    have h0 : (q - 1) * (2 * q ^ 2 + q + 1) = 0 := by rw [← key, h2, sub_self, zero_mul]
    exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right hpos.ne')
  · intro h1
    have h0 : (2 * z - 1) * (q ^ 2 + 1) = 0 := by rw [key, h1, sub_self, zero_mul]
    exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right hpos'.ne')

/-- For `0 < q ≠ 1` the one-cell rule does not reproduce the trace of the closed quartet. -/
theorem oneCell_not_reproduces {q qi z half s : R} (hq0 : 0 < q) (hq1 : q ≠ 1) (hq : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (h : OneCellEdgeShareRule z half 1 s) : ¬ Reproduces q qi s :=
  fun hr => hq1 ((oneCell_reproduces_iff hq0 hq hz h).mp hr)

/-- **The uncapped Markov power on a single tetrahedron.** Four triangles and six edges give `s = z^(4/6)`, that is
`s³ = z²`. For every `q ≥ 1` this does not reproduce the trace of the closed quartet. -/
theorem uncapped_not_reproduces {q qi z s : R} (hq1 : 1 ≤ q) (hq : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (hs : s ^ 3 = z ^ 2) : ¬ Reproduces q qi s := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq1
  rw [reproduces_iff hq0 hq]
  intro h2
  have hpos' : 0 < q ^ 2 + 1 := by positivity
  have hz2 : 1 ≤ 2 * z := by
    by_contra hlt
    have hneg : (2 * z - 1) * (q ^ 2 + 1) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr (not_le.mp hlt)) hpos'
    have hnn : 0 ≤ (q - 1) * (2 * q ^ 2 + q + 1) :=
      mul_nonneg (sub_nonneg.mpr hq1) (by positivity)
    have key : (2 * z - 1) * (q ^ 2 + 1) = (q - 1) * (2 * q ^ 2 + q + 1) := by
      linear_combination 2 * hz
    rw [key] at hneg
    exact absurd hneg (not_lt.mpr hnn)
  have h8 : 2 * (2 * z) ^ 2 = 1 := by
    have : (2 * s) ^ 3 = 1 := by rw [h2, one_pow]
    linear_combination this - 8 * hs
  nlinarith [mul_self_nonneg (2 * z - 1)]

/-- **The trace of the closed tetrahedron and the edge share.** The six bonds have trace `6 d` and six full bonds
`12 d`; equal shares reproduce it exactly when `2 s = 1`; the one-cell share does so exactly when `q = 1`; the
uncapped Markov power does so for no `q ≥ 1`. -/
theorem closed_tetrahedron_share {q qi : R} (hq0 : 0 < q) (hq : q * qi = 1) :
    (tau (bondSum q qi) = 6 * d q qi ∧
      tau (fun v : R × R => (6 * d q qi * v.1, 6 * d q qi * v.2)) = 12 * d q qi ∧
      ∀ s : R, Reproduces q qi s ↔ 2 * s = 1) ∧
    (∀ z half s : R, z * (q ^ 2 + 1) = q ^ 3 → OneCellEdgeShareRule z half 1 s → (Reproduces q qi s ↔ q = 1)) ∧
    (1 ≤ q → ∀ z s : R, z * (q ^ 2 + 1) = q ^ 3 → s ^ 3 = z ^ 2 → ¬ Reproduces q qi s) :=
  ⟨⟨tau_bondSum q qi hq, tau_full q qi, fun _ => reproduces_iff hq0 hq⟩,
    fun _ _ _ hz h => oneCell_reproduces_iff hq0 hq hz h,
    fun hq1 _ _ hz hs => uncapped_not_reproduces hq1 hq hz hs⟩

end QOU.Nuclear.EdgeShareRulesClosedQuartet
