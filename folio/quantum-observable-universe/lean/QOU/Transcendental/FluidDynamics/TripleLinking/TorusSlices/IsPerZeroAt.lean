import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `isPer_zeroAt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `isPer_zeroAt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isPer_zeroAt {A : Type*} {G : E3 → A} (h : IsPer G) (i : Fin 3) : IsPer fun x => G (zeroAt i x) := fun x j => by
  rcases eq_or_ne j i with rfl | hj
  · show G (zeroAt j _) = _
    congr 1; ext k
    rcases eq_or_ne k j with rfl | hk
    · simp [zeroAt]
    · simp [zeroAt, hk]
  · have : zeroAt i (x + Pi.single j 1) = zeroAt i x + Pi.single j 1 := by
      ext k
      rcases eq_or_ne k i with rfl | hk
      · simp [zeroAt, hj.symm]
      · simp [zeroAt, hk]
    show G (zeroAt i _) = _
    rw [this, h]

end QOU.TripleLinking
