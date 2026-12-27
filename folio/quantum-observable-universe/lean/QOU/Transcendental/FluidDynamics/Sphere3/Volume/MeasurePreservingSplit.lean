import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Split

/-!
# The volume of a ball in the 3-sphere: `measurePreserving_split`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `measurePreserving_split`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma measurePreserving_split : MeasurePreserving split := by
  have h1 : MeasurePreserving (fun x : ℝ × EuclideanSpace ℝ (Fin 3) => (x.1, WithLp.ofLp x.2)) :=
    (MeasurePreserving.id volume).prod (PiLp.volume_preserving_ofLp (Fin 3))
  have h2 := (volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm
  have h3 := (PiLp.volume_preserving_toLp (Fin 4)).comp (h2.comp h1)
  convert h3 using 1
  funext x
  simp [split, MeasurableEquiv.piFinSuccAbove, Fin.insertNthEquiv]

end QOU.FluidDynamics.S3
