import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.DegreeTransp

/-!
# The composition law for two pairs of curves: `degree_ratio`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `degree_ratio`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma degree_ratio {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f f' : E3 → ℍ[ℝ]} (uf : ∀ x, IsUI (f x))
    {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x) (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x)
    {x y W : pathGroup f} {x' y' W' : pathGroup f'} (hx : x * (pathTransport V pV hV x')⁻¹ ∈ loopGroup f) (hy : y * (pathTransport V pV hV y')⁻¹ ∈ loopGroup f) {m n : ℤ}
    (hW : W * (x ^ m * y ^ n)⁻¹ ∈ loopGroup f) (hW' : W' * (x' ^ m * y' ^ n)⁻¹ ∈ loopGroup f') :
    D (closeUp (W * (pathTransport V pV hV W')⁻¹).1) = D (closeUp (W * (x ^ m * y ^ n)⁻¹).1) - D (closeUp (W' * (x' ^ m * y' ^ n)⁻¹).1) +
      (m * D (closeUp (x * (pathTransport V pV hV x')⁻¹).1) + n * D (closeUp (y * (pathTransport V pV hV y')⁻¹).1)) := by
  obtain ⟨nT, eT⟩ := degree_transp hD pV hV hW'
  rw [← eT]
  have cd := isCommDeg_pathGroup hD uf
  generalize pathTransport V pV hV = S at *
  generalize hd : (fun W : pathGroup f => D (closeUp W.1)) = d at cd
  have e : ∀ W : pathGroup f, D (closeUp W.1) = d W := fun W => congrFun hd W
  rw [e, e, e, e, e]
  exact cd.ratio_law S hx hy hW nT

end QOU.TripleLinking
