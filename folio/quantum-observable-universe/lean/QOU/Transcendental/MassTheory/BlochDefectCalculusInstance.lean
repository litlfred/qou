import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet
import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasSumRealPolylogExpNegBernoulli
import QOU.Transcendental.MassTheory.BlochDefectExactJet

/-!
# The Li₃ expansion near 1, unconditionally

Bean `qou-l4t2`. The class `BlochDefectJetExpansion ħ` (`BlochDefectExactJet`), formerly a cited
hypothesis, has an instance for every `0 < ħ < π`: with `x = 2ħ`,
`ζ(3) − Li₃(e^{−2ħ}) − [ζ(2)x + (x²/2)(log x − 3/2) − x³/12] = Σ_{k ≥ 4} B_{k−2}/((k−2)·k!) xᵏ`,
an exact identity (`HasSum`), not an estimate.

It is the weight-3 case of the all-weight Bernoulli jet
`Polylog.BernoulliJet.hasSum_realPolylog_exp_neg_bernoulli`, reindexed by `k = m + 3`. The
Li₃-only calculus route that used to prove it is in the Recycle Bin
(`fsh-guts/retired-lean/mass-theory/`; owner card 2026-12-07, "Retire, derive from general jet").

Archimedean step: T3 blochDefectJetExpansion
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BlochDefectCalculus

open Real Polylog Polylog.BernoulliJet BlochDefectExactJet
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- **The exact Li₃ expansion near 1**, for every `0 < ħ < π`: the weight-3 Bernoulli jet. -/
theorem blochDefectJetExpansion (ħ : ℝ) (h0 : 0 < ħ) (hπ : ħ < π) :
    BlochDefectJetExpansion ħ := by
  refine ⟨h0, hπ, ?_⟩
  set x := 2 * ħ with hxdef
  have hx : 0 < x := by positivity
  have hx2 : x < 2 * π := by rw [hxdef]; linarith
  -- `deltaB3 (e^ħ) = ζ(3) − Li₃(e^{−x})`
  have hq : (Real.exp ħ ^ 2)⁻¹ = Real.exp (-x) := by
    rw [← Real.exp_nat_mul, ← Real.exp_neg, hxdef]; push_cast; ring_nf
  have hy : |Real.exp (-x)| ≤ 1 := by
    rw [abs_of_pos (Real.exp_pos _)]; exact Real.exp_le_one_iff.mpr (by linarith)
  have hD : deltaB3 (Real.exp ħ) = zetaR 3 - realPolylog 3 (Real.exp (-x)) := by
    rw [zetaR_eq_tsum (by norm_num), realPolylog_eq_tsum_realTerm,
      ← (summable_one_div_succ_pow (s := 3) (by norm_num)).tsum_sub
        (summable_realTerm_of_abs_le hy (by norm_num)), deltaB3, hq]
    congr 1; funext n
    simp only [realTerm]
    ring
  have hz2 : zetaR 2 = π ^ 2 / 6 := by
    rw [zetaR, show ((2 : ℕ) : ℂ) = 2 by norm_num, riemannZeta_two]
    rw [show (π : ℂ) ^ 2 / 6 = ((π ^ 2 / 6 : ℝ) : ℂ) by push_cast; ring, Complex.ofReal_re]
  have hH : (harmonic 2 : ℝ) = 3 / 2 := by
    rw [harmonic]; norm_num [Finset.sum_range_succ]
  -- the weight-3 Bernoulli jet, negated
  have hB := (hasSum_realPolylog_exp_neg_bernoulli (s := 3) (by norm_num) hx hx2).neg
  have h3 : HasSum (fun m : ℕ => (jetCoeff (m + 3) : ℝ) * x ^ (m + 3))
      (deltaB3 (Real.exp ħ) - mainPart x + (jetCoeff 3 : ℝ) * x ^ 3) := by
    convert hB using 1
    · funext m
      rw [jetCoeff, show m + 3 - 2 = m + 1 by omega]
      push_cast
      ring
    · have e : ∑ k ∈ Finset.range (3 - 1), zetaR (3 - k) * (-x) ^ k / (k.factorial : ℝ)
          = zetaR 3 - zetaR 2 * x := by
        simp [Finset.sum_range_succ]; ring
      rw [hD, mainPart, hH, e, hz2]
      norm_num
      ring
  -- drop the `k = 3` term, then pad `k < 4` with zeros
  have h4 := (hasSum_nat_add_iff' 1).mpr h3
  simp only [Finset.sum_range_one, zero_add, add_sub_cancel_right] at h4
  refine (hasSum_nat_add_iff' 4).mp ?_
  have hz : ∑ i ∈ Finset.range 4, jetTerm x i = 0 := by
    simp [Finset.sum_range_succ, jetTerm]
  rw [hz, sub_zero]
  convert h4 using 1
  funext m
  rw [jetTerm, if_pos (by omega)]

end BlochDefectCalculus
end QOU.Archimedean
