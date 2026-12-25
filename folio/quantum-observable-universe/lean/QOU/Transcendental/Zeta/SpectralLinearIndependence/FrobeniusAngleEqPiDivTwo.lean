import QOU.Transcendental.Zeta.SpectralLinearIndependence.RhLiMertens
import QOU.Transcendental.Zeta.SpectralLinearIndependence
import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module

/-!
# `SpectralLinearIndependence`, step 5 of 5: `frobeniusAngle_eq_pi_div_two`

Split from `QOU.Transcendental.Zeta.SpectralLinearIndependence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SpectralLinearIndependence.lean`, which holds step 1.

Archimedean step: T2 frobeniusAngle_eq_pi_div_two
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- A Frobenius angle `θ ∈ [0, π]` with `cos θ = a / (2√q)` and trace `a = 0` is `π/2`. -/
theorem frobeniusAngle_eq_pi_div_two {θ : ℝ} (hθ : θ ∈ Set.Icc 0 Real.pi)
    (hcos : Real.cos θ = 0) : θ = Real.pi / 2 :=
  Real.injOn_cos hθ ⟨by positivity, by linarith [Real.pi_pos]⟩
    (hcos.trans Real.cos_pi_div_two.symm)

end QOU.Transcendental.Zeta.SpectralLinearIndependence
