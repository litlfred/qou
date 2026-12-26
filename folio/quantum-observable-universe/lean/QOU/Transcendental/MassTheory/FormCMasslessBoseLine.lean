import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.Corpus
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# Form C's two-loop slot as the thermal sum of a Dirac zero-mode line

Bean `qou-amvo`. Audit `docs/audits/2026-12-13-formc-two-loop-coefficient.md`. Owner card tap
2026-12-13 12:48Z: *"Massless Bose line, E = |p|"*. Owner, 12:50Z: *"why we need dispersion? we are
essentially in a QOU modified pilot wave theory... photon is the tangent of the wave"*.

The linear dispersion is **not assumed** here. It is derived from the zero-mode condition of the
corpus Dirac operator `D_∇ = q⁻¹ ∇_H + 1 · ∇_V` (`QOU.Core.DiracHorizontalVerticalWeights`,
horizontal weight `w = q⁻¹`, Reeb weight `1`). A mode `e^{i k·x} e^{−E τ}` in Reeb (thermal) time
`τ` lies in the kernel of `D²` exactly when `E² = w²|k|²`. A mode that decays in thermal time has
`E ≥ 0`, so `E = w|k|` (`energy_eq`): the dispersion is first order **because `D` is first order**.
This is the "tangent of the wave": the massless line is the characteristic direction of `D`.

The weight `w` then drops out. Integrating with the plane's own invariant measure `w² d²k` (the
volume of the dual metric in which `|k|_D = w|k|`), the KMS-shifted Bose sum is `2π · Δ_{B₃}(q)` for
every `w > 0` (`deltaB3_eq_diracLine`). So `δ = ζ(3) − Li₃(q⁻²)` is derived from the class fields
(`delta_eq_deltaB3`), with no normalisation chosen.

`DiracZeroModeLine` is inhabited at the corpus weight `w = q⁻¹` and `δ = Δ_{B₃}`
(`diracZeroModeLine_corpus`), so its fields are consistent. What it does not supply is the physical
identification of Form C's two-loop slot with this line's sum (the `H-rate` / `H-fact` side). That
is the remaining premise, so `c₂` stays conditional (`bringSchwinger_iff_formCPinned`). No measured
value enters.

The file is split one archimedean step per module under `FormCMasslessBoseLine/`
(`WeightedTerm`, `DiracLineSum`, `EnergyEq`, `DeltaEqDeltaB3`, `Corpus`); the algebraic step
`E² = w²k² ⇒ E = wk` is `QOU.Core.ZeroModeFirstOrder.energy_eq_of_zero_mode`. Names are unchanged.

Archimedean step: T2 bringSchwinger_iff_formCPinned
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

/-- **Form C at the derived slot.** Under the premise, the Bring–Schwinger two-loop class at
`δ` is exactly `FormCPinned q α`. -/
theorem bringSchwinger_iff_formCPinned {q delta w α : ℝ} {energy : ℝ × ℝ → ℝ}
    [DiracZeroModeLine q delta w energy] :
    AlphaEmTwoLoopBlochSchwinger.AlphaEmTwoLoopBlochSchwingerClass q delta α ↔
      QOU.Archimedean.AlphaEmFormCConditionalContent.FormCPinned q α := by
  rw [delta_eq_deltaB3 (q := q) (delta := delta) (w := w) (energy := energy)]
  rfl

end FormCMasslessBoseLine
end QOU.Archimedean
