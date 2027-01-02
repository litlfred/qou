import QOU.Nuclear.SpectralMeasureUnit

/-!
# The generator-mode unit is a choice of scale

Work item `qou-e2gh`. `GeneratorModeUnit` asks that the pair current unit `I₀²` give spectral mode 2 the weight
`m_e`: `I₀² · w₂ = m_e`.

* `exists_unique_modeUnit`: for each mode `j` and every `m_e` there is exactly one unit with `I₀² · w_j = m_e`.
* `exists_unique_generatorModeUnit`: the case `j = 2`. So the premise can always be met, by exactly one `I₀²`, and
  it restricts neither `q` nor `m_e`.
* `modeUnit_shift`: the units of modes `j` and `j + n` differ by the factor `qⁿ`, so the scale of the pair weight is
  fixed by the choice of `j`.
* `ladder_exists`: with `I₀² = m_e`, the equivalent ladder form `Δ² (q − 1) = q³ Γ₀` is solved by one `Γ₀` for
  each `Δ`, so it does not restrict `q` either.

As long as nothing else fixes `I₀²`, the premise defines it. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.GeneratorModeUnitChoice

open QOU.Nuclear.LinearSpectralMeasureReduction QOU.Nuclear.SpectralMeasureUnit

variable {K : Type*} [CommRing K]

/-- The weight of each mode is a unit when `ρ` and `1 − ρ` are. -/
theorem isUnit_modeWeight {ρ : K} (hρ : IsUnit ρ) (h1 : IsUnit (1 - ρ)) (j : ℕ) :
    IsUnit (diracModeWeight ρ j) := by
  unfold diracModeWeight
  exact h1.mul (hρ.pow j)

/-- For each mode `j` and every `m_e`, exactly one unit gives mode `j` the weight `m_e`. -/
theorem exists_unique_modeUnit {ρ : K} (hρ : IsUnit ρ) (h1 : IsUnit (1 - ρ)) (j : ℕ) (me : K) :
    ∃! I : K, I * diracModeWeight ρ j = me := by
  obtain ⟨w, hw⟩ := isUnit_modeWeight hρ h1 j
  refine ⟨me * ↑w⁻¹, ?_, ?_⟩
  · show me * ↑w⁻¹ * diracModeWeight ρ j = me
    rw [← hw, mul_assoc, Units.inv_mul, mul_one]
  · intro I hI
    rw [← hI, ← hw, mul_assoc, Units.mul_inv, mul_one]

/-- **The premise is always met by exactly one unit.** -/
theorem exists_unique_generatorModeUnit {q : K} (hq : IsUnit q) (h1 : IsUnit (1 - Ring.inverse q))
    (me : K) : ∃! I : K, GeneratorModeUnit K q I me := by
  have hρ : IsUnit (Ring.inverse q) :=
    IsUnit.of_mul_eq_one q (Ring.inverse_mul_cancel q hq)
  obtain ⟨I, hI, huniq⟩ := exists_unique_modeUnit hρ h1 2 me
  exact ⟨I, ⟨hI⟩, fun J hJ => huniq J hJ.unit_eq⟩

/-- The units of modes `j` and `j + n` differ by the factor `qⁿ`. -/
theorem modeUnit_shift {q ρ I J me : K} (hqρ : q * ρ = 1) (h1 : IsUnit (1 - ρ)) (j n : ℕ)
    (hI : I * diracModeWeight ρ j = me) (hJ : J * diracModeWeight ρ (j + n) = me) :
    J = q ^ n * I := by
  have hρ : IsUnit ρ := IsUnit.of_mul_eq_one q (by rw [mul_comm]; exact hqρ)
  refine (isUnit_modeWeight hρ h1 (j + n)).mul_right_cancel ?_
  have hn : q ^ n * ρ ^ n = 1 := by rw [← mul_pow, hqρ, one_pow]
  have hw : diracModeWeight ρ (j + n) = diracModeWeight ρ j * ρ ^ n := by
    unfold diracModeWeight; rw [pow_add]; ring
  rw [hJ, hw, ← hI]
  linear_combination (-(I * diracModeWeight ρ j)) * hn

/-- On the linear ladder the equivalent form is solved by exactly one offset `Γ₀` for each gap `Δ`. -/
theorem ladder_exists {q : K} (hq : IsUnit q) (Δ : K) :
    ∃! Γ₀ : K, Δ ^ 2 * (q - 1) = q ^ 3 * Γ₀ := by
  obtain ⟨u, hu⟩ := hq.pow 3
  refine ⟨↑u⁻¹ * (Δ ^ 2 * (q - 1)), ?_, ?_⟩
  · show Δ ^ 2 * (q - 1) = q ^ 3 * (↑u⁻¹ * (Δ ^ 2 * (q - 1)))
    rw [← hu, ← mul_assoc, Units.mul_inv, one_mul]
  · intro G hG
    rw [hG, ← hu, ← mul_assoc, Units.inv_mul, one_mul]

end QOU.Nuclear.GeneratorModeUnitChoice
