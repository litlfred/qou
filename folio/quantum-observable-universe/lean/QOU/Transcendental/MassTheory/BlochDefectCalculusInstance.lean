import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly

/-!
# The Li₃ expansion near 1, unconditionally

Bean `qou-l4t2`. `BlochDefectCalculus` proves the six calculus facts of the defect series
`F(x) = ζ(3) − Li₃(e^{−x})`; `BlochDefectJetAssembly` turns them into the exact expansion. This file
joins the two:

* `defectCalculus`: the structure `DefectCalculus F₁ F₂` is inhabited, with
  `F₁(x) = Li₂(e^{−x})` and `F₂(x) = log(1 − e^{−x})`;
* `blochDefectJetExpansion`: for every `0 < ħ < π`, with `x = 2ħ`,
  `ζ(3) − Li₃(e^{−2ħ}) − [ζ(2)x + (x²/2)(log x − 3/2) − x³/12] = Σ_{k ≥ 4} B_{k−2}/((k−2)·k!) xᵏ`,
  an exact identity (`HasSum`), not an estimate. The class `BlochDefectJetExpansion ħ`, formerly a
  cited hypothesis, now has an instance on the whole range.
-/

namespace QOU.Archimedean
namespace BlochDefectCalculus

open Real Set BlochDefectJetAssembly BlochDefectExactJet

/-- **The six calculus facts hold.** -/
theorem defectCalculus : DefectCalculus F1 F2 where
  d0 x hx := by rw [deltaB3_exp_half_fun]; exact hasDerivAt_F0 hx.1
  d1 x hx := hasDerivAt_F1 hx.1
  d2 x hx := hasDerivAt_F2 hx.1
  l0 := by rw [deltaB3_exp_half_fun]; exact tendsto_F0
  l1 := tendsto_F1
  l2 := tendsto_F2_sub_log

/-- **The exact Li₃ expansion near 1**, for every `0 < ħ < π`. -/
theorem blochDefectJetExpansion (ħ : ℝ) (h0 : 0 < ħ) (hπ : ħ < π) :
    BlochDefectJetExpansion ħ :=
  blochDefectJetExpansion_of defectCalculus ħ h0 hπ

end BlochDefectCalculus
end QOU.Archimedean
