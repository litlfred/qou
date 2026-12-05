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

Archimedean step: T3 per_li2m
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

/-! ## The complex-volume split: area/CS sector = `ker D₂`, volume sector = `f₂`

`Li₂(ζ₆) = π²/36 + i·Vol(4₁)/2` (classical: `Re Li₂(e^{iθ}) = π²/6 − θ(2π − θ)/4`,
`Im Li₂(e^{iθ}) = Cl₂(θ)`, `Vol(4₁) = 2·Cl₂(π/3)`; proved as a series in `Li2ZetaSixSeries.hasSum_li2_zeta6`). Its two real
components are the periods of two elements of weight two, one in each sector. -/

/-- The Chern–Simons (area) sector of weight two: pure `L²`, no new primitive. -/
theorem D₂_li2m_eq_zero_iff (c r : ℚ) : D₂ (li2m c r) = 0 ↔ c = 0 := by
  rw [D₂_li2m]
  constructor
  · intro h; exact (MvPolynomial.C_eq_zero).mp h
  · rintro rfl; simp

/-- Motivic real part of `Li₂(ζ₆)`: `(1/36)·L²`. -/
noncomputable def li2Zeta6Re : MotAlg := li2m 0 (1 / 36)

/-- Motivic imaginary part of `Li₂(ζ₆)`: `(1/2)·f₂`. -/
noncomputable def li2Zeta6Im : MotAlg := li2m (1 / 2) 0

theorem per_li2Zeta6Re : per li2Zeta6Re = Real.pi ^ 2 / 36 := by
  rw [li2Zeta6Re, per_li2m]; push_cast; ring

theorem per_li2Zeta6Im : per li2Zeta6Im = QOU.Knot.FigureEightVolume.VOL_4_1 / 2 := by
  rw [li2Zeta6Im, per_li2m]; push_cast; ring

/-- The real part sits in the area/CS sector (`D₂ = 0`). -/
theorem D₂_li2Zeta6Re : D₂ li2Zeta6Re = 0 := (D₂_li2m_eq_zero_iff 0 _).2 rfl

/-- The imaginary part carries the new primitive (`D₂ = 1/2`). -/
theorem D₂_li2Zeta6Im : D₂ li2Zeta6Im = MvPolynomial.C (1 / 2 : ℚ) := D₂_li2m _ _

/-- **Under the conjecture, a period in `ℚ·π²` is pure area/CS.** If `per ξ = r·π²` then
`D₂ ξ = 0`: no volume enters. (A Chern–Simons-type number, defined mod `π²`, therefore carries
no `f₂` content.) -/
theorem D₂_eq_zero_of_per_eq_rat_pi_sq (h : Fig8PeriodConjecture) {ξ : MotAlg} {r : ℚ}
    (he : per ξ = (r : ℝ) * Real.pi ^ 2) : D₂ ξ = 0 := by
  have h2 : per ξ = per (li2m 0 r) := by rw [he, per_li2m]; push_cast; ring
  rw [D₂_eq_of_per_eq h h2, D₂_li2m]; simp

/-- The area/CS sector has period in `ℚ·π²` (unconditional; the converse is
`D₂_eq_zero_of_per_eq_rat_pi_sq`, under the conjecture). -/
theorem per_li2m_of_c_zero (r : ℚ) : per (li2m 0 r) = (r : ℝ) * Real.pi ^ 2 := by
  rw [per_li2m]; push_cast; ring

end QOU.Archimedean.Fig8Motive
