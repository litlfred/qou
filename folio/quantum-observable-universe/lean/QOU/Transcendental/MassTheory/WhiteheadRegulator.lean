import QOU.MassTheory.WhiteheadBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan

/-!
# The regulator of the Whitehead class is `4G = Vol(L5a1)`

`WhiteheadBloch.whiteheadClass i = 4[i]` lies in `B(ℂ)` (pre-Archimedean, proved there).
Under the Bloch–Wigner regulator,

  `D(4[i]) = 4 D(e^{iπ/2}) = 4 Cl₂(π/2) = 4G`,

which is the corpus's `WhiteheadVolume.vol_L5a1` (`regulator_whiteheadClass_eq_vol`).
So the Whitehead class is a nonzero element of `B(ℂ)`, with no `⊗ ℚ`. A single
evaluation of `D`, no limit, no `[Coev E]` instance, no numerical value.

The identification of `4[i]` with the class of the Whitehead complement uses the
octahedral decomposition, which is cited, not formalised.

-- Ref: [thurston1978] The geometry and topology of three-manifolds
-- Ref: [zagier1986] DOI 10.1007/BFb0084581

Archimedean step: T3 `I_eq_exp`. The remaining 3 statement(s) of this file are one per module in the `WhiteheadRegulator/` chain; import `QOU.Transcendental.MassTheory.WhiteheadRegulator.RegulatorWhiteheadClassPos` for all of them.

-/

namespace QOU.Archimedean.WhiteheadRegulator

open Complex QOU.Archimedean QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.FiveTermProof QOU.MathlibExt _root_.ClausenFunctionMathlibFiller

noncomputable section

theorem I_eq_exp : I = exp ((Real.pi / 2 : ℝ) * I) := by
  rw [Complex.ofReal_div, Complex.ofReal_ofNat, Complex.exp_pi_div_two_mul_I]

theorem whiteheadClass_I_mem_blochGroup :
    whiteheadClass I ∈ PreArchimedeanBloch.BlochGroup ℂ :=
  whiteheadClass_mem_blochGroup Complex.I_sq (isUnit_iff_ne_zero.mpr two_ne_zero)


end
end QOU.Archimedean.WhiteheadRegulator
