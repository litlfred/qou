import MathlibExt.SL2GroupClebschGordan
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: definitions

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)

/-- `q` identifies `G` with the unitary elements of `SL₂(ℂ)`, that is with `SU(2)`. -/
structure IsSU2 : Prop where
  mem : ∀ x, q x ∈ SL2.unitary ℂ
  surj : ∀ g ∈ SL2.unitary ℂ, ∃ x, q x = g
  inj : Function.Injective q
  cont_a : Continuous fun x => (q x).a
  cont_b : Continuous fun x => (q x).b

end QOU.SU2
