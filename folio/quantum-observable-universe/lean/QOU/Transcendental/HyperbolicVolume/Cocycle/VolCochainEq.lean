import QOU.Transcendental.HyperbolicVolume.Cocycle.RangeStrEq
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `volCochain_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `volCochain_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-! ### The signed volume -/

/-- The signed volume of the geodesic simplex on four points. -/
noncomputable def sVol (v : Fin 4 → H3) : ℝ :=
  ((SignType.sign (det4 (liftH ∘ v)) : SignType) : ℝ) * (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal

/-- **The straight volume cochain**: the signed volume of the straightening of `σ`. -/
noncomputable def volCochain (σ : C(Bary (Fin 4), H3)) : ℝ := sVol (verts σ)

theorem volCochain_eq (σ : C(Bary (Fin 4), H3)) :
    volCochain σ = ((SignType.sign (det4 (liftH ∘ verts σ)) : SignType) : ℝ)
      * (H3.vol (range (str σ))).toReal := by
  rw [volCochain, sVol, range_str_eq]

end QOU.HyperbolicVolume
