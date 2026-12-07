import QOU.MassTheory.ChainTraceFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import QOU.Core.ChainTraceFactorRealAlgebra
import Mathlib.Tactic
import QOU.Core.FreeEnergyReadingIsSignedAlgebra

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.FreeEnergyReadingIsSigned`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.FreeEnergyReadingIsSigned`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Mass.FreeEnergySigned

open QOU.Mass.ChainTraceFactor

/-- The `(1,1)` block's summand of `tr_2(sigma + d)`: weight times factor. -/
noncomputable def minusSummand (q d : ℝ) : ℝ := wMinus q * (-q⁻¹ + d)

theorem qint3_pos {q : ℝ} (hq : q ≠ 0) : 0 < qint3 q := by
  unfold qint3
  have : (0:ℝ) < (q ^ 2)⁻¹ := by positivity
  nlinarith [sq_nonneg q]

/-- The `(1,1)` Wenzl weight is strictly positive, so it cannot flip a sign. -/
theorem wMinus_pos {q : ℝ} (hq : q ≠ 0) : 0 < wMinus q := by
  unfold wMinus
  have := qint3_pos hq
  positivity

theorem minusSummand_neg {q d : ℝ} (hq : 0 < q) (hd : d ≤ 0) :
    minusSummand q d < 0 :=
  mul_neg_of_pos_of_neg (wMinus_pos hq.ne') (minusFactor_neg hq hd)

/-- The three interface letters the algebra supplies — `0`, `-h`, and `d_pn` —
are all non-positive for `1 ≤ q` with `δ ≤ 2`, so the theorem above applies to
every one of them. (`-h/2` is the `δ = 0` case of `d_pn`.) -/
theorem admissible_letters_nonpos {q : ℝ} (hq : 1 ≤ q) (hd2 : deltaPN q ≤ 2) :
    (0:ℝ) ≤ 0 ∧ -(heckeH q) ≤ 0 ∧ dPN q ≤ 0 := by
  have hh := heckeH_nonneg hq
  have hd := deltaPN_nonneg hq
  refine ⟨le_refl 0, by linarith, ?_⟩
  unfold dPN
  nlinarith

/-- **The state sum is positive overall and signed term by term.** That pairing
is the whole finding: `L = -log(z + d)` is a real number, so nothing computed
from it moves, and yet the object under the logarithm is not a partition
function. -/
theorem stateSum_pos_but_signed {q d : ℝ} (hq : 0 < q) (hd : d ≤ 0)
    (hz : 0 < markovZ q + d) :
    0 < twoStrandTrace q d ∧ minusSummand q d < 0 :=
  ⟨by rw [twoStrandTrace_eq q d hq.ne']; exact hz, minusSummand_neg hq hd⟩

/-- The `pp` instance, with the positivity discharged from the arc's own lemma:
`tr_2(sigma) = z > 0`, while its `(1,1)` summand is negative. -/
theorem pp_pos_but_signed {q : ℝ} (hq : 0 < q) :
    0 < twoStrandTrace q 0 ∧ minusSummand q 0 < 0 :=
  stateSum_pos_but_signed hq (le_refl 0) (by simpa using markovZ_pos hq)

/-- The `nn` instance: `tr_2(sigma⁻¹) = z - h > 0`, `(1,1)` summand negative. -/
theorem nn_pos_but_signed {q : ℝ} (hq : 1 ≤ q) :
    0 < twoStrandTrace q (-(heckeH q)) ∧ minusSummand q (-(heckeH q)) < 0 := by
  have hq0 : 0 < q := by linarith
  exact stateSum_pos_but_signed hq0 (by linarith [heckeH_nonneg hq])
    (by simpa using mirror_pos hq0)

/-- The `pn` instance, the letter the binding arc turns on. -/
theorem pn_pos_but_signed {q : ℝ} (hq : 1 ≤ q) (hd2 : deltaPN q ≤ 2) :
    0 < twoStrandTrace q (dPN q) ∧ minusSummand q (dPN q) < 0 := by
  have hq0 : 0 < q := by linarith
  obtain ⟨_, _, hpn⟩ := admissible_letters_nonpos hq hd2
  exact stateSum_pos_but_signed hq0 hpn (pn_factor_pos hq)

/-- The unweighted block sum, whose `pn` value is the probe's `h·δ/2`. Recorded
because it is what makes the `pn` letter the near-null vector of the unweighted
sum — it survives in `z + d` only because `w_+ ≠ w_-`. -/
theorem blockSum_eq (q d : ℝ) : (q + d) + (-q⁻¹ + d) = heckeH q + 2 * d := by
  unfold heckeH; ring

theorem pn_blockSum_eq_h_delta_half (q : ℝ) :
    (q + dPN q) + (-q⁻¹ + dPN q) = heckeH q * deltaPN q / 2 := by
  rw [blockSum_eq]
  unfold dPN
  ring

end QOU.Mass.FreeEnergySigned

