import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 1 of 13: `PolygonalLink.single_k`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.single_k
-/

set_option autoImplicit false

/-!
# Euclidean-`ℝ³` unknot Δ-equivalence wrappers (`UnknotReal`)

Specialises `BraidKnotOctonion.Topology.PL.Unknot` to `Polygon ℝ R3` and `DeltaEquiv` via
`QOU.Transcendental.BraidKnotOctonion.PLPerturb`.
-/

namespace QOU.MathlibExt.PL

open Set

section general

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

def PolygonalLink.single (P : Polygon ℝ E) (hP : P.IsSimple) : PolygonalLink ℝ E where
  k := 1
  comp := fun _ => P
  simple := fun _ => hP
  disjoint := fun i j hij => absurd (Subsingleton.elim i j) hij

@[simp] lemma PolygonalLink.single_k (P : Polygon ℝ E) (hP : P.IsSimple) :
    (PolygonalLink.single P hP).k = 1 := rfl
end general
end QOU.MathlibExt.PL
