import QOU.Core.Fig8Shadow
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.GpcDischargesProtonPinQ0TranscendentalAndCds1
import QOU.Transcendental.MassTheory.Fig8PeriodConjecture
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

/-!
# The shadow of a relation between `π` and `Vol(4₁)` on `q₀`

Owner remark (2026-12-04): "if Vol(4₁) were not transcendental (independent of π), we would
see a shadow in the physics." This file makes the mathematical half of that remark exact.

* `isAlgebraic_q0_over_of_isAlgebraic_vol_over`: over **any** intermediate field
  `ℚ ⊆ F ⊆ K`, along the rational proton-pin lock of `GrothendieckPeriodDischarge`
  (`r_p = 2·V/(1 − q₀⁻¹)²·P(q₀)/Q(q₀) − 12`, with the same non-degeneracy hypothesis),
  `V` algebraic over `F` forces `q₀` algebraic over `F`. This is the relative version of
  `isAlgebraic_q0_of_isAlgebraic_vol` (which is the case `F = ℚ`).
* `q0_algebraic_over_pi_of_not_fig8PeriodConjecture`: if `π` and `Vol(4₁)` are **not**
  algebraically independent over `ℚ` (the negation of `Fig8PeriodConjecture`) and `π` is
  transcendental (Lindemann, the cited class `PiTranscendental`), then every `q₀` locked to
  `Vol(4₁)` by such a rational pin is algebraic over `ℚ(π)`.

So a failure of the 4₁ period conjecture would make the anchor `q₀` a root of a nonzero
polynomial with coefficients in `ℚ(π)`. This is a statement about numbers, not a measurement:
no empirical value enters, and the pin data `r_p, P, Q` are hypotheses.
-/

namespace QOU.Transcendental.MassTheory.Fig8Shadow

open Polynomial IntermediateField


section Shadow

open QOU.Archimedean.Fig8Motive

/-- **The shadow.** If `π` and `Vol(4₁)` are not algebraically independent over `ℚ`, then (with
Lindemann) every `q₀` locked to `Vol(4₁)` by a non-degenerate rational pin is algebraic over
`ℚ(π)`. -/
theorem q0_algebraic_over_pi_of_not_fig8PeriodConjecture [hπ : PiTranscendental]
    (hnot : ¬ Fig8PeriodConjecture)
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ : ℝ}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hnondeg :
      Polynomial.C (algebraMap ℚ ℝ (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ ℝ) -
        Polynomial.C (2 * QOU.Knot.FigureEightVolume.VOL_4_1) * X ^ 2
          * P.map (algebraMap ℚ ℝ) ≠ 0)
    (hpin : algebraMap ℚ ℝ r_p =
      2 * (QOU.Knot.FigureEightVolume.VOL_4_1 / (1 - q₀⁻¹) ^ 2)
        * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12) :
    IsAlgebraic ℚ⟮Real.pi⟯ q₀ := by
  have hhalf : ¬ Fig8OpenHalf := by
    intro h
    exact hnot ((fig8PeriodConjecture_iff_open_half).2 h)
  have hVsub : IsAlgebraic (Algebra.adjoin ℚ (Set.range fun _ : Unit => Real.pi))
      QOU.Knot.FigureEightVolume.VOL_4_1 := by
    unfold Fig8OpenHalf Transcendental at hhalf
    exact not_not.mp hhalf
  have hle : (Algebra.adjoin ℚ (Set.range fun _ : Unit => Real.pi)) ≤
      (ℚ⟮Real.pi⟯).toSubalgebra := by
    rw [Algebra.adjoin_le_iff]
    rintro _ ⟨_, rfl⟩
    exact mem_adjoin_simple_self ℚ Real.pi
  have hVF : IsAlgebraic ℚ⟮Real.pi⟯ QOU.Knot.FigureEightVolume.VOL_4_1 :=
    hVsub.tower_top_of_subalgebra_le hle
  exact isAlgebraic_q0_over_of_isAlgebraic_vol_over ℚ⟮Real.pi⟯ hq0_ne0 hq0_ne1 hQ hnondeg hpin hVF

end Shadow

end QOU.Transcendental.MassTheory.Fig8Shadow
