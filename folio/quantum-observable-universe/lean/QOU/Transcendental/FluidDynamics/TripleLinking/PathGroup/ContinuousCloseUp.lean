import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `continuous_closeUp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `continuous_closeUp`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A family of paths whose ends agree closes up to a continuous family. -/
lemma continuous_closeUp {Y : Type*} [TopologicalSpace Y] {K : Y × (ℝ × E3) → UQ} (hK : Continuous K) (h : ∀ y x, K (y, (0, x)) = K (y, (1, x))) :
    Continuous fun p : Y × E3 => (K (p.1, (Int.fract (p.2 2), p.2)) : ℍ[ℝ]) := by
  refine continuous_subtype_val.comp ?_
  exact ContinuousOn.comp_fract (β := Y × E3) (s := fun p => p.2 2) (f := fun p t => K (p.1, (t, p.2)))
    (hK.comp (f := fun q : (Y × E3) × ℝ => (q.1.1, (q.2, q.1.2))) (by fun_prop)).continuousOn (by fun_prop) fun p => h _ _

end QOU.TripleLinking
