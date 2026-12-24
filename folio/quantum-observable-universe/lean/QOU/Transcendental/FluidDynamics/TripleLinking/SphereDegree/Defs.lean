import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Quaternion
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Topology.Algebra.Module.Star
import QOU.Core.TripleLinking.MaurerCartan
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree

/-!
# The degree of maps of the 3-torus into the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The partial derivative in the direction of a coordinate. -/
noncomputable def pDer {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (f : E3 → F) (i : Fin 3) (x : E3) : F :=
  fderiv ℝ f x (Pi.single i 1)

/-- A map with period `1` in each variable. -/
def IsPer {A : Type*} (f : E3 → A) : Prop := ∀ (x : E3) (i : Fin 3), f (x + Pi.single i 1) = f x

/-- The left logarithmic derivative `f̄ ∂ᵢf`. -/
noncomputable def logL (f : E3 → ℍ[ℝ]) (i : Fin 3) (x : E3) : ℍ[ℝ] := star (f x) * pDer f i x

/-- The right logarithmic derivative `(∂ᵢg) ḡ`. -/
noncomputable def logR (g : E3 → ℍ[ℝ]) (i : Fin 3) (x : E3) : ℍ[ℝ] := pDer g i x * star (g x)

/-- The pulled back volume form of the 3-sphere. -/
noncomputable def volPull (f : E3 → ℍ[ℝ]) (x : E3) : ℝ := vol3 (logL f 0 x) (logL f 1 x) (logL f 2 x)

/-- The degree of a map of the 3-torus to the unit quaternions. -/
noncomputable def sphDeg (f : E3 → ℍ[ℝ]) : ℝ := (2 * π ^ 2)⁻¹ * ∫ x in Icc (0 : E3) 1, volPull f x

/-- The conjugation as a continuous linear map. -/
noncomputable def conjL : ℍ[ℝ] →L[ℝ] ℍ[ℝ] := 
  ⟨⟨⟨star, star_add⟩, fun c q => by ext <;> simp⟩, continuous_star⟩

end QOU.TripleLinking
