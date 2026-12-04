import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.QStep
import QOU.Core.SingleCrossingAlwaysBinds

/-!
# No single-crossing interface can unbind at the substrate anchor: the archimedean step

The algebraic part of this module lives in `QOU.Core.SingleCrossingAlwaysBinds` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `single_crossing_binds` (kept with it, because their statements or proofs are analytic or use it: `markovZ_sub_heckeH`, `h_lt_markovZ`, `interface_mem_Ioo`, `unbinding_needs_large_q`, `common_factor_cancels_in_ratio`, `reciprocal_factors_scale_ratio`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 single_crossing_binds
-/

namespace QOU.QBeta

open Real

/-- **The gap between `z` and `h` is exactly `1/(q(q²+1))`.** The `q⁴` terms
cancel identically:

    z - h = q³/(q²+1) - (q²-1)/q = [q⁴ - (q⁴ - 1)] / [q(q²+1)] = 1/[q(q²+1)].

So the bottom of the admissible family sits a computable distance above `0`, for
every `q > 0` — there is no `q` at which the family degenerates. -/
theorem markovZ_sub_heckeH {q : ℝ} (hq : 0 < q) :
    markovZ q - heckeH q = 1 / (q * (q ^ 2 + 1)) := by
  have h1 : (q:ℝ) ^ 2 + 1 ≠ 0 := by positivity
  have hq' : (q:ℝ) ≠ 0 := ne_of_gt hq
  rw [markovZ, heckeH]
  field_simp
  ring

/-- **`h < z` for every `q > 0`, unconditionally**, by the exact gap above. This
keeps the whole admissible family strictly positive, so `log μ` is defined on all
of it. -/
theorem h_lt_markovZ {q : ℝ} (hq : 0 < q) : heckeH q < markovZ q := by
  have hgap : 0 < markovZ q - heckeH q := by
    rw [markovZ_sub_heckeH hq]; positivity
  linarith

/-- **The admissible interface family lies in `(0, 1)`.** `d` runs over
`[-h, 0]`: `d = 0` is `σ`, `d = -h` is `σ⁻¹`. -/
theorem interface_mem_Ioo {q d : ℝ} (hq : 0 < q)
    (hlo : -heckeH q ≤ d) (hhi : d ≤ 0) (hz : q ^ 3 < q ^ 2 + 1) :
    0 < markovZ q + d ∧ markovZ q + d < 1 := by
  refine ⟨?_, ?_⟩
  · have := h_lt_markovZ hq
    linarith
  · have := markovZ_lt_one hq hz
    linarith

/-- **Every admissible single-crossing interface BINDS.** With `B = -α·log μ` and
`α > 0`, `μ < 1` gives `B > 0`. No choice of `d` avoids it. -/
theorem single_crossing_binds {q d α : ℝ} (hq : 0 < q) (hα : 0 < α)
    (hlo : -heckeH q ≤ d) (hhi : d ≤ 0) (hz : q ^ 3 < q ^ 2 + 1) :
    0 < -α * Real.log (markovZ q + d) := by
  obtain ⟨hpos, hlt⟩ := interface_mem_Ioo hq hlo hhi hz
  have hlog : Real.log (markovZ q + d) < 0 := Real.log_neg hpos hlt
  nlinarith

/-- **Contrapositive: unbinding needs a large `q`.** If some admissible single
crossing fails to bind, then `q² + 1 ≤ q³` — i.e. `q` is at least the real root
of `q³ = q² + 1` (`≈ 1.46557`). The substrate anchor `q₀ ≈ 1.10998` is 24 % below
that, so this is not a near-miss. -/
theorem unbinding_needs_large_q {q d : ℝ} (hq : 0 < q)
    (hlo : -heckeH q ≤ d) (hhi : d ≤ 0) (hub : 1 ≤ markovZ q + d) :
    q ^ 2 + 1 ≤ q ^ 3 := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨_, hlt⟩ := interface_mem_Ioo hq hlo hhi hcon
  linarith

/-- **A T-blind grading cannot discriminate the channels.** If both channels are
scaled by the same factor `c ≠ 0`, their ratio is unchanged — so no common
grading can change which channel is closer to the unbinding threshold.

This is the writhe: the normalisation `(1-h)^(e/2)` depends on the exponent sum,
which is a property of the *word*, not of the Wedderburn block, so both channels
receive it identically and it cancels here. -/
theorem common_factor_cancels_in_ratio {a b c : ℝ} (hc : c ≠ 0) (hb : b ≠ 0) :
    (a * c) / (b * c) = a / b := by
  field_simp

/-- **A reciprocal (T-odd) grading does move the ratio.** If the two channels
receive `t` and `t⁻¹`, the ratio is multiplied by `t²` — strictly monotone in `t`,
so the channels can be reordered.

This is the ribbon twist: `θ_λ = q^{c(λ)}` with `c(λ') = -c(λ)`
(`QOU.BraidKnot.KeystoneModularTwist`), so at `n = 2` the symmetric block gets
`q^{f}` and the antisymmetric block `q^{-f}`. -/
theorem reciprocal_factors_scale_ratio {a b t : ℝ} (ht : t ≠ 0) (hb : b ≠ 0) :
    (a * t) / (b * t⁻¹) = (a / b) * t ^ 2 := by
  field_simp

end QOU.QBeta
