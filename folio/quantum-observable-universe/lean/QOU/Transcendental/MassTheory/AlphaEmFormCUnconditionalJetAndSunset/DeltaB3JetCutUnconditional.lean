import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# `AlphaEmFormCUnconditionalJetAndSunset`, step 1 of 3: `deltaB3_jet_cut_unconditional`

Discharges the `[BlochDefectJetExpansion ħ]` typeclass premise of `BlochDefectExactJet.deltaB3_jet_cut`
unconditionally for every `0 < ħ < π` via `BlochDefectCalculus.blochDefectJetExpansion`, and
connects the resulting unconditional geometric tail cut directly to `AlphaEmFormCConditionalContent.FormCPinned`
(`deltaReq`).

Archimedean step: T2 deltaB3_jet_cut_unconditional
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmFormCUnconditionalJetAndSunset

open Real
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **Unconditional certified cut on the weight-3 Bloch defect (`FSC-4`, Step 1):**
For every `ħ : ℝ` with `0 < ħ` and `ħ < π` and every truncation order `M : ℕ` (with **zero**
`[BlochDefectJetExpansion ħ]` typeclass hypothesis):
1. `|deltaB3 (Real.exp ħ) - mainPart (2 * ħ) - ∑_{m < M} evenTerm (2 * ħ) m|` is bounded above by
   `π² (2ħ)² / 72 * ((2ħ / (2π))²)^(M + 1) / (1 - (2ħ / (2π))²)`;
2. Whenever `0 < α` and `FormCPinned (Real.exp ħ) α` holds (`deltaB3 (Real.exp ħ) = deltaReq (Real.exp ħ) α`),
   `deltaReq (Real.exp ħ) α` obeys the identical unconditional `M`-order geometric majorant. -/
theorem deltaB3_jet_cut_unconditional (ħ : ℝ) (h0 : 0 < ħ) (hπ : ħ < π) (M : ℕ) :
    |deltaB3 (Real.exp ħ) - mainPart (2 * ħ) -
        ∑ m ∈ Finset.range M, evenTerm (2 * ħ) m| ≤
      π ^ 2 * (2 * ħ) ^ 2 / 72 * ((2 * ħ / (2 * π)) ^ 2) ^ (M + 1) /
        (1 - (2 * ħ / (2 * π)) ^ 2) ∧
    (∀ {α : ℝ}, 0 < α → FormCPinned (Real.exp ħ) α →
      |deltaReq (Real.exp ħ) α - mainPart (2 * ħ) -
          ∑ m ∈ Finset.range M, evenTerm (2 * ħ) m| ≤
        π ^ 2 * (2 * ħ) ^ 2 / 72 * ((2 * ħ / (2 * π)) ^ 2) ^ (M + 1) /
          (1 - (2 * ħ / (2 * π)) ^ 2)) := by
  have hinst : BlochDefectJetExpansion ħ :=
    QOU.Archimedean.BlochDefectCalculus.blochDefectJetExpansion ħ h0 hπ
  have hcut := @deltaB3_jet_cut ħ hinst M
  refine ⟨hcut, ?_⟩
  intro α hα hpin
  have hexp1 : 1 < Real.exp ħ := Real.one_lt_exp_iff.mpr h0
  have heq : deltaB3 (Real.exp ħ) = deltaReq (Real.exp ħ) α :=
    (formCPinned_iff hexp1 hα).mp hpin
  rw [← heq]
  exact hcut

end AlphaEmFormCUnconditionalJetAndSunset
end QOU.Archimedean
