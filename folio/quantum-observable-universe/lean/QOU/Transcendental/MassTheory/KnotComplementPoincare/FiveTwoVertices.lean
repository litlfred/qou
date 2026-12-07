import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoRileyRoot

/-!
# `KnotComplementPoincare`: three ideal tetrahedra of shape `y₁`, placed

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T3 D52_vertex_spec
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementPoincare

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- The placements: affine maps carrying Milnor's chimney of shape `y₁` onto each tetrahedron
(the explicit `affinePlacement`, no choice). -/
noncomputable def g52 (i : Fin 3) : SL2C :=
  affinePlacement QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos
    (ftP1 u₀ i) (ftP2 u₀ i) (ftP_isUnit hu₀ i).ne_zero

/-- **`5₂` as a placed ideal gluing**: three tetrahedra of shape `y₁`, each with a vertex at
`∞`, vertices in `ℤ[u₀]`, face pairings words in Riley's `X`, `Y(u₀)`. -/
noncomputable def D52 : PlacedIdealGluing 3 where
  toGluing := ftGluing
  g := g52
  t := fun _ => 0
  α := fun _ => BlochWignerLobachevsky.tetAngle₁ QOU.Knot.FiveTwoVolume.fiveTwoShape
  β := fun _ => BlochWignerLobachevsky.tetAngle₂ QOU.Knot.FiveTwoVolume.fiveTwoShape
  γ := fun _ => BlochWignerLobachevsky.tetAngle₃ QOU.Knot.FiveTwoVolume.fiveTwoShape
  pair := pairW52 u₀
  V := ftV u₀

/-- **The vertices of the `5₂` tetrahedra are the ideal vertices of the placed chimneys**
(`exists_affine_placement` at the shape `y₁ = 1 − u₀`; the vertex algebra is
`QOU.Core.RileyPoincareWords.ftV_eq`). -/
theorem D52_vertex_spec (i : Fin 3) (m : Fin 4) :
    ∃ κ : ℂ, κ ≠ 0 ∧ D52.V i m = κ • D52.stdVertex i m := by
  obtain ⟨κ, hκ, h⟩ := exists_affine_placement
    QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos (ftP1 u₀ i) (ftP2 u₀ i) (ftP_isUnit hu₀ i).ne_zero m
  refine ⟨κ, hκ, ?_⟩
  have hy : (1 - u₀) = QOU.Knot.FiveTwoVolume.fiveTwoShape := by unfold u₀; ring
  show ftV u₀ i m = _
  rw [ftV_eq hu₀ i m, hy]
  exact h

end QOU.Archimedean.KnotComplementPoincare
