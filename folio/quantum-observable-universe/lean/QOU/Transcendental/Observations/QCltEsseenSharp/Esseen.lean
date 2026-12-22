import QOU.Transcendental.Observations.QCltEsseenSharp.PhiSubLeSharp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `esseen`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **Esseen's smoothing inequality, Gaussian target.** Let `ν` be a probability law on `ℝ`
with a first moment, `T > 0`, `C ≥ 0`, and `‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` for
`|t| ≤ T`. Then `|ν(−∞, a] − Φ(a)| ≤ 4C/√π + 24/(π√(2π) T)` for every `a`. -/
theorem esseen [IsProbabilityMeasure ν] (hν : Integrable id ν) (hT : 0 < T) {C : ℝ}
    (hC : 0 ≤ C) (hψ : ∀ t : ℝ, |t| ≤ T →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (a : ℝ) : |ν.real (Iic a) - (gaussianReal 0 1).real (Iic a)|
      ≤ 4 * C / √π + 24 * (√(2 * π))⁻¹ / (π * T) := by
  have hb : ∀ z, |Dlt ν z| ≤ 1 := fun z => by
    rw [Dlt, abs_le]
    constructor <;> linarith [measureReal_nonneg (μ := ν) (s := Iic z),
      measureReal_le_one (μ := ν) (s := Iic z),
      measureReal_nonneg (μ := gaussianReal 0 1) (s := Iic z),
      measureReal_le_one (μ := gaussianReal 0 1) (s := Iic z)]
  have hup : ∀ x s, 0 ≤ s → Dlt ν x - (√(2 * π))⁻¹ * s ≤ Dlt ν (x + s) := fun x s hs => by
    have h1 : ν.real (Iic x) ≤ ν.real (Iic (x + s)) :=
      measureReal_mono (Iic_subset_Iic.2 (by linarith))
    have h2 := Phi_sub_le_sharp (show x ≤ x + s by linarith)
    rw [add_sub_cancel_left] at h2
    simp only [Dlt]; linarith
  have := abs_le_of_smooth hT measurable_Dlt hb (by positivity) hup
    (abs_smooth_le hT hν hC hψ) a
  refine this.trans (le_of_eq ?_)
  ring

end Esseen
end QOU.Observations.QCltEsseenSharp
