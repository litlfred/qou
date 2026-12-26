import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs

/-!
# The composition law for two pairs of curves: `closeUp_quot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `closeUp_quot`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma closeUp_quot {f f' : E3 → ℍ[ℝ]} {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) (W : pathGroup f) (W' : pathGroup f') (x : E3) :
    closeUp (W * (pathTransport V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ]) * closeUp W'.1 x = closeUp W.1 x * V x := by
  have e : (W * (pathTransport V pV hV W')⁻¹).1 (Int.fract (x 2), x) = W.1 (Int.fract (x 2), x) * (V x * W'.1 (Int.fract (x 2), x) * (V x)⁻¹)⁻¹ := rfl
  have g := congrArg (fun q : UQ => (q : ℍ[ℝ])) (quot_cancel (W.1 (Int.fract (x 2), x)) (V x) (W'.1 (Int.fract (x 2), x)))
  simp only [closeUp, e]
  exact g

end QOU.TripleLinking
