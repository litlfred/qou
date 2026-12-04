import QOU.Core.WeightTwoMotivicLayer
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# The period map on the weight ≤ 2 motivic layer, and the 4₁ period conjecture

Real normalisation: `per : ℚ[L, f₂] → ℝ`, `L ↦ π`, `f₂ ↦ Vol(4₁)` (the real periods of the
motivic `2πi` and of the new weight-two primitive; the identification of the second with
`Vol(4₁)` is the cited Suslin–Borel/Bloch–Wigner dictionary, `Fig8PeriodConjecture`'s
`regulator_eq`).

* `per_injective_iff`: `per` is injective **iff** `Fig8PeriodConjecture`. So the 4₁ period
  conjecture is literally "the period map of this motivic layer has no kernel".
* `per_li2m`: `per (c·f₂ + r·L²) = c·Vol + r·π²`.
* `D₂_eq_of_per_eq`: under the conjecture, equal periods force equal motivic data; in
  particular the new-primitive coefficient `D₂` is visible in the real number.
* `kernel_of_not_conjecture`: if the conjecture fails, `per` has a nonzero kernel element, and
  by `Fig8SmallStatements` it has some finite total degree.
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial QOU.Core.WeightTwoMotivicLayer

/-- The real period map on `ℚ[L, f₂]`. -/
noncomputable def per : MotAlg →ₐ[ℚ] ℝ := aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1)

theorem per_L : per L = Real.pi := by simp [per, L, piWith]

theorem per_f₂ : per f₂ = QOU.Knot.FigureEightVolume.VOL_4_1 := by simp [per, f₂, piWith]

theorem per_li2m (c r : ℚ) :
    per (li2m c r) = (c : ℝ) * QOU.Knot.FigureEightVolume.VOL_4_1 + (r : ℝ) * Real.pi ^ 2 := by
  simp [li2m, map_add, map_mul, per_f₂, per_L, eq_ratCast]

/-- **The conjecture is injectivity of the period map.** -/
theorem per_injective_iff : Function.Injective per ↔ Fig8PeriodConjecture := Iff.rfl

/-- Under the conjecture, the motivic element is determined by its period. -/
theorem eq_of_per_eq (h : Fig8PeriodConjecture) {ξ η : MotAlg} (he : per ξ = per η) : ξ = η :=
  h he

/-- Under the conjecture, the new-primitive coefficient is visible in the real number. -/
theorem D₂_eq_of_per_eq (h : Fig8PeriodConjecture) {ξ η : MotAlg} (he : per ξ = per η) :
    D₂ ξ = D₂ η := by
  rw [eq_of_per_eq h he]

/-- If the conjecture fails, the period map has a nonzero kernel element. -/
theorem kernel_of_not_conjecture (h : ¬ Fig8PeriodConjecture) :
    ∃ ξ : MotAlg, ξ ≠ 0 ∧ per ξ = 0 := by
  unfold Fig8PeriodConjecture at h
  rw [algebraicIndependent_iff] at h
  push_neg at h
  obtain ⟨p, hp, hne⟩ := h
  exact ⟨p, hne, hp⟩

end QOU.Archimedean.Fig8Motive
