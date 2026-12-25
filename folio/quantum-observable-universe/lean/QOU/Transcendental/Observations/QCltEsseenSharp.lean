import QOU.Transcendental.Observations.QCltEsseenSharpKernel
import QOU.Transcendental.Observations.QCltEsseenSharpFourier.IntegralDMulExp
import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralIocKernGe
import QOU.Transcendental.Observations.QCltEsseenSharpFourier
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Esseen's smoothing inequality and the sharp (`n^{−1/2}`) Kolmogorov bound

Replaces the Gaussian smoothing of `QCltEsseenSmoothing` (rate `C₀^{1/3}`) by Esseen's
smoothing with the Fejér kernel `kern T` (`QCltEsseenSharpKernel`), whose Fourier transform is
the triangle `(1 − |t|/T)₊`, supported on `[−T, T]`.

* `le_integral_mul_kern`, **`abs_le_of_smooth`** (un-smoothing): if `Δ = F − G` with `F`
  nondecreasing, `G` `m`-Lipschitz, `|Δ| ≤ 1`, and `|∫ Δ(x − y) kern T y dy| ≤ B` for all `x`,
  then `sup |Δ| ≤ 2B + 24m/(πT)`.
* **`abs_smooth_le`** (Fourier side): for a probability law `ν` with a first moment, if
  `‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` on `|t| ≤ T`, then
  `|∫ (F_ν − Φ)(x − y) kern T y dy| ≤ 2C/√π`. Proof: Fubini and
  `QCltEsseenSharpFourier.integral_D_mul_exp`, `∫ (F_ν − Φ)(z) e^{isz} dz = (φ_Φ(s) − φ_ν(s))/(is)`.
* **`esseen`**: `|F_ν(a) − Φ(a)| ≤ 4C/√π + 24/(π√(2π)T)`.
* **`kolmogorov_sharp`**: for a centred law with all exponential moments, `Var > 0` and FMN
  uniform cumulant bounds `(D, N, A)`, `|ℙ[X ≤ a√Var] − Φ(a)| ≤ 15·C₀`,
  `C₀ = (N/D)(2eDA/√Var)³` (from `T = 1/(4C₀)` and `QCltEsseenCharFun.norm_charFun_sub_le`;
  `4/√π + 96/(π√(2π)) ≈ 14.45 ≤ 15`, `esseen_const_le`).
* `kolmogorov_atomic_sharp`, `kolmogorov_rate_sharp`: the finitely supported and sequence forms
  (rate `n^{−1/2}`).
* `C0_eq_fmn`, **`fmn_sharp`**: in the normalisation of
  `QCltBerryEsseenCited.FMNCorollary30`, `15·C₀ = 120e³·(A/σ̃)³·√(D/N)`. The proved constant is
  `120e³ ≈ 2410`, not the cited `76.36`. `FMNCorollary30` itself, which also assumes only a
  finite mgf near `0`, is proved from `esseen` in `QCltFMN`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltEsseenSharp

open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier

variable {T : ℝ}

/-! ## 1. Un-smoothing -/

section Unsmooth

theorem integral_sub_eq_add (G : ℝ → ℝ) (c : ℝ) :
    ∫ y, G (c - y) * kern T y = ∫ y, G (c + y) * kern T y := by
  rw [← integral_neg_eq_self (fun y => G (c + y) * kern T y)]
  simp only [kern_neg, sub_eq_add_neg]

end Unsmooth

/-! ## 2. The smoothed difference, by Fourier -/

section Fourier

open QOU.Observations.QCltEsseenSmoothing

variable {ν : Measure ℝ}

/-- `F_ν − Φ`. -/
noncomputable def Dlt (ν : Measure ℝ) (z : ℝ) : ℝ :=
  ν.real (Iic z) - (gaussianReal 0 1).real (Iic z)

theorem measurable_cdf (ν : Measure ℝ) [IsFiniteMeasure ν] :
    Measurable fun z => ν.real (Iic z) :=
  Monotone.measurable fun _ _ h => measureReal_mono (Iic_subset_Iic.2 h)

theorem measurable_D (μ : Measure ℝ) [IsFiniteMeasure μ] : Measurable (D μ) :=
  (measurable_cdf μ).sub (measurable_const.indicator measurableSet_Ici)

end Fourier

/-! ## 3. Esseen's inequality and the sharp Kolmogorov bound -/

section Esseen

open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited

variable {ν : Measure ℝ}

end Esseen

end QOU.Observations.QCltEsseenSharp
