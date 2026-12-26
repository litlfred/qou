import MathlibExt.UqSl2TensorHighestWeights
import BraidKnotOctonion.TwoRowSYTBallot
import QOU.Core.WenzlWeightsAreYLambda
import QOU.Nuclear.QDimNormalisation

/-!
# Simple multiplicities of `V^{⊗n}` on the Hecke and trace sides

`UqSl2Mod.TensorInvariants.mult` is the multiplicity of the simple `U_q(sl₂)` module of
highest weight `n − 2d` in `V^{⊗n}`, and `mult_eq_ballot` (reflection formula) gives it as
`C(n,d) − C(n,d−1)`. This file reads that number on the two other sides.

* Hecke side (`mult_eq_numSYT`): it is the number of standard Young tableaux of the two-row
  shape `(n − d, d)`, the Hecke block paired with that simple module under quantum
  Schur–Weyl duality.
* Trace side (`markov_trace_tensor_power`): the convention-D Markov trace weights the summand
  by the Ocneanu weight of `(n − d, d)` at `z_D = q³/(q² + 1)`, which is
  `[n − 2d + 1]_q / [2]_q^n` (`ocneanuWeight_twoRow_eq_yw`). Summed against the actual
  multiplicities, the weights give `1`.

No `sorry`, no axiom, no fitted input. The inputs are `0 < t` and `t ≠ 1` (`q = t²` real).

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-- Ref: [goodman-delaharpe-jones1989] Goodman, de la Harpe, Jones, "Coxeter graphs and towers
--   of algebras", §2.8
-/

namespace QOU.BraidsAndKnots.TensorPowerHighestWeights

open UqSl2Mod.TensorInvariants QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.TwoRowSYTBallot

variable {t s : ℝ}

/-- **Module side = Hecke side, for every simple summand.** The multiplicity of the simple
module of highest weight `n − 2d` in `V^{⊗n}` is the number of standard Young tableaux of the
two-row shape `(n − d, d)`. -/
theorem mult_eq_numSYT (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) {n d : ℕ}
    (hd : 2 * d ≤ n) :
    (mult hts ht n d : ℤ) =
      numStandardYoungTableaux (twoRow (n - d) d (by omega)) := by
  rw [mult_eq_ballot hts ht ht1 hd, numSYT_twoRow_eq_ballot,
    show n - d + d = n by omega]

/-- **The convention-D Markov trace is normalised on `V^{⊗n}`.** Weighting the multiplicity of
each simple summand (highest weight `n − 2d`) by the Ocneanu weight of the shape `(n − d, d)`
at `z_D = q³/(q² + 1)`, `q = t²`, gives total `1`. Indices `2d > n` carry no shape and are
set to `0`. -/
theorem markov_trace_tensor_power (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) (n : ℕ) :
    ∑ d ∈ Finset.range (n + 1),
      (if h : 2 * d ≤ n then
        (mult hts ht n d : ℝ) *
          ocneanuWeight (t * t) ((t * t) ^ 3 / ((t * t) ^ 2 + 1))
            (twoRow (n - d) d (by omega))
      else 0) = 1 := by
  set q := t * t with hq
  have hq0 : 0 < q := by positivity
  have hq1 : q ≠ 1 := by
    intro h
    have : (t - 1) * (t + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · exact ht1 (by linarith)
    · linarith
  have hq' : q - q⁻¹ ≠ 0 := by
    intro h
    have hq2 : q * q = 1 := by
      have h' := mul_inv_cancel₀ hq0.ne'
      rw [← sub_eq_zero.mp h] at h'
      exact h'
    have : (q - 1) * (q + 1) = 0 := by linear_combination hq2
    rcases mul_eq_zero.mp this with h' | h'
    · exact hq1 (by linarith)
    · linarith
  have hs : q + q⁻¹ ≠ 0 := by positivity
  have hL := QOU.QBeta.TwoRowNormalisation.levelSum_eq_one q hq0.ne' hq' hs n
  rw [QOU.QBeta.TwoRowNormalisation.levelSum] at hL
  refine (Finset.sum_congr rfl fun d hd => ?_).trans hL
  by_cases h2 : 2 * d ≤ n
  · rw [dif_pos h2, QOU.Core.WenzlWeightsAreYLambda.ocneanuWeight_twoRow_eq_yw q hq0 hq1,
      show n - d + d = n by omega, show n - d - d + 1 = n + 1 - 2 * d by omega]
    congr 1
    rw [← QOU.QBeta.QDimNormalisation.ballot_cast]
    exact_mod_cast mult_eq_ballot hts ht ht1 h2
  · rw [dif_neg h2]
    rcases Nat.lt_or_ge (n + 1) (2 * d) with h3 | h3
    · rw [show n + 1 - 2 * d = 0 by omega, QOU.QBeta.TwoRowNormalisation.yw_zero, mul_zero]
    · rw [QOU.QBeta.TwoRowNormalisation.ballot_eq_zero_of_two_mul_eq_succ n d (by omega),
        zero_mul]

end QOU.BraidsAndKnots.TensorPowerHighestWeights
