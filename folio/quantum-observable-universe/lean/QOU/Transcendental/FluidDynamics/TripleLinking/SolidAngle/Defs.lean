import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Core.TripleLinking.CharacteristicMap
import QOU.Transcendental.MathlibExt.GaussLinking.CurveInteger

/-!
# The solid angle form along a map: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The solid angle form `det (z, u, v) / (4π|z|³)` of `ℝ³ ∖ {0}`. -/
noncomputable def solidForm (z u v : E3) : ℝ := bsK z ⬝ᵥ (u ⨯₃ v)

/-- The derivative of `bsK` at `z`. -/
noncomputable def dK (z : E3) : E3 →L[ℝ] E3 := fderiv ℝ bsK z

end QOU.TripleLinking

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

/-- The pull-back of the solid angle form under `Φ`. -/
noncomputable def pull (Φ : L → E3) (P u v : L) : ℝ := solidForm (Φ P) (fderiv ℝ Φ P u) (fderiv ℝ Φ P v)

/-- The derivative of `pull Φ P v w` in the direction `u`. -/
noncomputable def dpull (Φ : L → E3) (P u v w : L) : ℝ :=
  dK (Φ P) (fderiv ℝ Φ P u) ⬝ᵥ (fderiv ℝ Φ P v ⨯₃ fderiv ℝ Φ P w) +
    (bsK (Φ P) ⬝ᵥ (fderiv ℝ (fderiv ℝ Φ) P u v ⨯₃ fderiv ℝ Φ P w) +
      bsK (Φ P) ⬝ᵥ (fderiv ℝ Φ P v ⨯₃ fderiv ℝ (fderiv ℝ Φ) P u w))

end QOU.TripleLinking
