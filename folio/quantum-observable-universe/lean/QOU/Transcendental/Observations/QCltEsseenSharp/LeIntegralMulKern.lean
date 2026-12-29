import QOU.Transcendental.Observations.QCltEsseenSharp.IntegrableMulKern

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `le_integral_mul_kern`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Unsmooth

/-- **The un-smoothing step.** If `|G| ≤ M`, `G(x₀) ≥ 0` and `G(x₀ + s) ≥ G(x₀) − m s` for
`s ≥ 0`, then at `x = x₀ + M/(2m)`, `∫ G(x − y) kern T y dy ≥ G(x₀) − M/2 − 12m/(πT)`. -/
theorem le_integral_mul_kern (hT : 0 < T) {G : ℝ → ℝ} (hG : Measurable G) {M m : ℝ}
    (hM0 : 0 < M) (hm : 0 < m) (hM : ∀ z, |G z| ≤ M) {x₀ : ℝ} (h0 : 0 ≤ G x₀)
    (hinc : ∀ s, 0 ≤ s → G x₀ - m * s ≤ G (x₀ + s)) :
    G x₀ - M / 2 - 12 * m / (π * T) ≤ ∫ y, G (x₀ + M / (2 * m) - y) * kern T y := by
  set h := M / (2 * m) with hh
  have hh0 : 0 < h := by positivity
  set c := x₀ + h
  have hπ := Real.pi_pos
  have i1 : Integrable (fun y => G (c - y) * kern T y) := by
    simpa [sub_eq_add_neg] using integrable_mul_kern hT hG hM c (-1)
  have i2 : Integrable (fun y => G (c + y) * kern T y) := by
    simpa using integrable_mul_kern hT hG hM c 1
  have hk := integrable_kern hT
  have hsum : 2 * ∫ y, G (c - y) * kern T y
      = ∫ y, (G (c - y) + G (c + y)) * kern T y := by
    rw [two_mul]
    nth_rewrite 2 [integral_sub_eq_add G c]
    rw [← integral_add i1 i2]
    simp only [add_mul]
  have hlow : ∫ y, (-(2 * M) * kern T y + (2 * G x₀ + M) * (Ioc (-h) h).indicator (kern T) y)
      ≤ ∫ y, (G (c - y) + G (c + y)) * kern T y := by
    refine integral_mono ((hk.const_mul _).add
      ((hk.indicator measurableSet_Ioc).const_mul _)) (by simpa only [add_mul] using! i1.add i2)
      fun y => ?_
    have hk0 := kern_nonneg hT y
    have a1 := abs_le.1 (hM (c - y))
    have a2 := abs_le.1 (hM (c + y))
    by_cases hy : y ∈ Ioc (-h) h
    · rw [indicator_of_mem hy]
      have b1 := hinc (h - y) (by linarith [hy.2])
      have b2 := hinc (h + y) (by linarith [hy.1])
      have e1 : x₀ + (h - y) = c - y := by ring
      have e2 : x₀ + (h + y) = c + y := by ring
      rw [e1] at b1; rw [e2] at b2
      have : m * (h - y) + m * (h + y) = M := by rw [hh]; field_simp; ring
      nlinarith
    · rw [indicator_of_notMem hy]
      nlinarith
  rw [integral_add (hk.const_mul _) ((hk.indicator measurableSet_Ioc).const_mul _),
    integral_const_mul, integral_const_mul, integral_kern hT,
    integral_indicator measurableSet_Ioc] at hlow
  have hI := integral_Ioc_kern_ge hT hh0
  have hτ : 4 / (π * T * h) = 8 * m / (π * T * M) := by rw [hh]; field_simp; ring
  have hG0 : G x₀ ≤ M := (abs_le.1 (hM x₀)).2
  have hfac : 0 ≤ 2 * G x₀ + M := by linarith
  have h3 : (2 * G x₀ + M) * (1 - 4 / (π * T * h))
      ≤ (2 * G x₀ + M) * ∫ y in Ioc (-h) h, kern T y := mul_le_mul_of_nonneg_left hI hfac
  have h4 : (2 * G x₀ + M) * (8 * m / (π * T * M)) ≤ 3 * M * (8 * m / (π * T * M)) :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  have h5 : 3 * M * (8 * m / (π * T * M)) = 24 * m / (π * T) := by field_simp; ring
  rw [hτ] at h3
  set τ := 8 * m / (π * T * M)
  have h3' : (2 * G x₀ + M) - (2 * G x₀ + M) * τ
      ≤ (2 * G x₀ + M) * ∫ y in Ioc (-h) h, kern T y := by
    linarith [h3, show (2 * G x₀ + M) * (1 - τ) = (2 * G x₀ + M) - (2 * G x₀ + M) * τ by ring]
  have h6 : 24 * m / (π * T) = 2 * (12 * m / (π * T)) := by ring
  linarith

end Unsmooth
end QOU.Observations.QCltEsseenSharp
