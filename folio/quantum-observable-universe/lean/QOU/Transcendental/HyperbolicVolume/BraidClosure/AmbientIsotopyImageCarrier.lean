import QOU.Transcendental.HyperbolicVolume.Unknot
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic
import QOU.BraidsAndKnots.ConnectedSum.EachGeneratorOnce
import BraidKnotOctonion.Topology.PL.BraidClosureSplit
import QOU.Transcendental.MathlibExt.TriangleCircle

/-!
# Closures of braid words that are not hyperbolic: `AmbientIsotopy.image_carrier`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `AmbientIsotopy.image_carrier`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- A polygonal link in `ℝ³ ⊂ S³`, as a subset of the three-sphere. -/
noncomputable def linkInSphere (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Set HyperbolicVolume.S3 := chart '' L.carrier

/-- An ambient isotopy carries the point set of the one link onto the point set of the other. -/
theorem AmbientIsotopy.image_carrier {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (I : AmbientIsotopy L L') :
    I.H 1 '' L.carrier = L'.carrier := by
  have key : ∀ i, I.H 1 '' (L.comp i).carrier = (L'.comp (I.e i)).carrier := fun i => by
    obtain ⟨φ, hφ, h⟩ := I.finish i
    rw [← Polygon.range_param, ← Polygon.range_param, ← range_comp]
    have : (I.H 1 : (Fin 3 → ℝ) → (Fin 3 → ℝ)) ∘ (L.comp i).param = (L'.comp (I.e i)).param ∘ φ := funext h
    rw [this, hφ.surjective.range_comp]
  rw [PolygonalLink.carrier, image_iUnion, PolygonalLink.carrier, ← I.e.surjective.iUnion_comp]
  exact iUnion_congr key

end QOU.HyperbolicVolume
