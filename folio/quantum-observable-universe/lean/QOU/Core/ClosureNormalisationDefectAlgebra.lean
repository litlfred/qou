import HeckeTemperleyLieb.MarkovTraceMultiplicative
import Mathlib.Tactic
import QOU.Core.RingInverse

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.ClosureNormalisationDefect`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.ClosureNormalisationDefect`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Mass.ClosureNormalisationDefect

section LoopValue

variable {K : Type*} [CommRing K]

/-- The canonical (Wenzl) loop value `δ = [2]_q = q + q⁻¹`, with `q⁻¹` read as `Ring.inverse q`. -/
noncomputable def loopValue (q : K) : K := q + Ring.inverse q

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- `Ring.inverse q ≥ 0` for `q > 0`: the inverse of a positive unit is positive, and a non-unit's
`Ring.inverse` is `0`. -/
theorem inverse_nonneg_of_pos {q : K} (hq : 0 < q) : 0 ≤ Ring.inverse q := by
  by_cases hu : IsUnit q
  · exact (QOU.Core.RingInverse.inverse_pos_of_pos hq hu).le
  · rw [Ring.inverse_non_unit _ hu]

/-- **The substrate never sits at the exceptional point.** For `q > 1` the loop value exceeds one —
`q + q⁻¹ > 1` — so `freeEnergy_closureNorm_additive_iff`'s escape hatch is closed and the `log δ`
term is always present. At `q₀` it is `log 2.01089686671 = 0.6985808249` per juxtaposition. -/
theorem loopValue_ne_one {q : K} (hq : 1 < q) : loopValue q ≠ 1 := by
  have h := inverse_nonneg_of_pos (lt_trans one_pos hq)
  unfold loopValue
  intro h'
  linarith

end LoopValue

/-! ### `A` components, not two

The section this corrects (`MarkovTraceMultiplicative`, *"Extensivity: `n` disjoint components
multiply"*) states the two-fold case and cites an induction that is not there. With the loop factor
in hand the `A`-fold statement is worth having, because the deficit **grows with `A`** rather than
being a one-off constant.

Joining `A` components with strand counts `n_i = k_i + 1` gives `∑ n_i` strands, so the normaliser
goes from `∏ δ^{n_i − 1} = δ^{∑ k_i}` to `δ^{∑ k_i + (A − 1)}` — the composite is short by
`δ^{A−1}`, and the free energy by `(A − 1)·log δ`. Writing `A = m + 1` keeps the exponent a natural
number. At `q₀`, `⁴He` (`m = 3`) is short by `3 · 0.6985808249 = 2.0957424747`. -/
variable {ι : Type*}

end QOU.Mass.ClosureNormalisationDefect

