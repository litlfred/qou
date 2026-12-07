import QOU.Core.WeightTwoPeriodEval
import QOU.Core.WeightTwoMotivicLayer
import QOU.Core.Fig8Li2Zeta6Motivic
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# The period map on the weight ≤ 2 motivic layer, and the 4₁ period conjecture

Real normalisation: `per : ℚ[L, f₂] → ℝ`, `L ↦ π`, `f₂ ↦ Vol(4₁)` (the real periods of the
motivic `2πi` and of the new weight-two primitive; the identification of the second with
`Vol(4₁)` is the cited Suslin–Borel/Bloch–Wigner dictionary, `Fig8PeriodConjecture`'s
`regulator_eq`).

Only the real instance is stated here (`per_L_f₂`, `per_li2m`, `per_injective_iff`). Everything
that is formal in an evaluation `ev : ℚ[L, f₂] → A` lives in
`QOU.Core.WeightTwoPeriodEval` and applies to `per` with `per_L_f₂`:

* `ev_li2m`: `ev (c·f₂ + r·L²) = c·v + r·ℓ²` (so `per (c·f₂ + r·L²) = c·Vol + r·π²`);
* `ev_li2Zeta6Re`, `ev_li2Zeta6Im`: `per li2Zeta6Re = π²/36`, `per li2Zeta6Im = Vol(4₁)/2`;
* `eq_of_ev_eq`, `D₂_eq_of_ev_eq`, `D₂_eq_zero_of_ev_eq_rat_sq`: under injectivity (the
  conjecture, `per_injective_iff`) equal periods force equal motivic data, and a period in
  `ℚ·π²` is pure area/CS (`D₂ = 0`);
* `ev_li2m_of_c_zero`: the area/CS sector has period in `ℚ·π²`;
* `exists_kernel_of_not_injective`: if the conjecture fails, `per` has a nonzero kernel element
  (and by `Fig8SmallStatements` one of some finite total degree).

Archimedean step: T3 per_li2m
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial QOU.Core.WeightTwoMotivicLayer

/-- The real period map on `ℚ[L, f₂]`. -/
noncomputable def per : MotAlg →ₐ[ℚ] ℝ := aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1)

/-- The two generators' periods: `per L = π`, `per f₂ = Vol(4₁)`. -/
theorem per_L_f₂ : per L = Real.pi ∧ per f₂ = QOU.Knot.FigureEightVolume.VOL_4_1 :=
  ⟨by simp [per, L, piWith], by simp [per, f₂, piWith]⟩

theorem per_li2m (c r : ℚ) :
    per (li2m c r) = (c : ℝ) * QOU.Knot.FigureEightVolume.VOL_4_1 + (r : ℝ) * Real.pi ^ 2 := by
  simpa using QOU.Core.WeightTwoPeriodEval.ev_li2m per per_L_f₂.1 per_L_f₂.2 c r

/-- **The conjecture is injectivity of the period map.** -/
theorem per_injective_iff : Function.Injective per ↔ Fig8PeriodConjecture := Iff.rfl

end QOU.Archimedean.Fig8Motive
