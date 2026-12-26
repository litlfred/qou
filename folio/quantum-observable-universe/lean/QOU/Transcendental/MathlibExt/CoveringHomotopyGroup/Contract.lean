import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup.ScaleMem

/-!
# CoveringHomotopyGroup: `Cube.contract`

* `Cube.contract`: the contraction of a cube to a corner, followed by a map.
* `Cube.scaleCoord`: the segment from a point of the cube to the face where the coordinate `j`
  vanishes.
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

/-- The contraction of a cube to a corner, followed by a map. -/
def Cube.contract (f : C(I^N, X)) : C(I × (I^N), X) :=
  ⟨fun w => f (fun i => w.1 * w.2 i), f.continuous.comp (continuous_pi fun i =>
    continuous_unitInterval_mul continuous_fst ((continuous_apply i).comp continuous_snd))⟩

/-- The segment from a point of the cube to the face where the coordinate `j` vanishes. -/
def Cube.scaleCoord [DecidableEq N] (y : I^N) (j : N) : C(I, I^N) :=
  ⟨fun t => Function.update y j (t * y j),
    continuous_const.update j (continuous_unitInterval_mul continuous_id continuous_const)⟩
