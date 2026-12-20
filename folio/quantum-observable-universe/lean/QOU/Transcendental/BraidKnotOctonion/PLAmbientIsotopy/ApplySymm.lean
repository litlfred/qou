import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.Symm
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 6 of 10: `apply_symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 apply_symm
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace OrientedReparam

variable {φ : ℝ → ℝ} (h : OrientedReparam φ)
include h


lemma apply_symm (s : ℝ) : φ (h.toOrderIso.symm s) = s := h.toOrderIso.apply_symm_apply s

end OrientedReparam

/-- **A topological ambient isotopy** carrying the oriented link `L` onto `L'`. -/
structure AmbientIsotopy (L L' : PolygonalLink ℝ E) where
  /-- The homeomorphism at time `t`. -/
  H : unitInterval → E ≃ₜ E
  /-- Joint continuity in time and space. -/
  continuous : Continuous fun p : unitInterval × E => H p.1 p.2
  /-- Joint continuity of the inverses. -/
  continuous_symm : Continuous fun p : unitInterval × E => (H p.1).symm p.2
  /-- The isotopy starts at the identity. -/
  start : ∀ x, H 0 x = x
  /-- How the components correspond. -/
  e : Fin L.k ≃ Fin L'.k
  /-- At time `1`, each component goes onto its partner, preserving orientation. -/
  finish : ∀ i, ∃ φ : ℝ → ℝ, OrientedReparam φ ∧
    ∀ t, H 1 ((L.comp i).param t) = (L'.comp (e i)).param (φ t)

/-- Two oriented polygonal links are **ambient isotopic**. -/
def AmbientIsotopic (L L' : PolygonalLink ℝ E) : Prop := Nonempty (AmbientIsotopy L L')

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- The identity isotopy. -/
def AmbientIsotopy.refl (L : PolygonalLink ℝ E) : AmbientIsotopy L L where
  H := fun _ => Homeomorph.refl E
  continuous := continuous_snd
  continuous_symm := continuous_snd
  start := fun _ => rfl
  e := Equiv.refl _
  finish := fun _ => ⟨id, OrientedReparam.id, fun _ => rfl⟩


end QOU.MathlibExt.PL
