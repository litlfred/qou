/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# Isospin slope of the binding difference: the pair/like contrast requirement

Core Lean only, no Mathlib. Companion of `NucleonSU4TwoCoupling`, issue 12526 and
`docs/audits/2026-12-06-beta-difference-then-scale.md`. No measured value enters any statement.

## Proved

Flipping one neutron site to a proton in a bond sum changes only the edges at that site. With
`nP` proton and `nN` neutron neighbours, pair weight `bp` (unlike) and like weight `bl`, the
edge change is `(bp - bl) * (nN - nP)` (`edge_flip_delta`). The isospin slope of the strong
difference is therefore linear in the contrast `bp - bl`, and vanishes for every neighbour
count exactly when `bp = bl` (`slope_vanishes_iff`). A scale on the difference cannot supply a
slope the contrast does not carry (`scale_of_contrast`): a required slope multiple `r` is the
same as a required contrast multiple `r`.

## Classes (no instance)

`ContrastReading` asserts that the pair/like contrast is the difference of the two SU(4)
two-coupling weights `w10 - w01`. Under it the equal-weight (pure Casimir) limit has zero slope
(`casimir_limit_no_slope`), the proved content behind the measured fact that the Casimir
column carries no isospin slope. `ContrastRequirement` states what a derivation must supply:
the contrast is `r` times the model's contrast, `r` a hypothesis parameter, never a number.
-/

namespace QOU.Nuclear.BetaDifferenceIsospinSlope

/-- Edge energy at the flipped site: `nP` proton and `nN` neutron neighbours, weights `bp`
(unlike pair) and `bl` (like pair). Site is a neutron before the flip, a proton after. -/
def edgeBefore (bp bl nP nN : Int) : Int := bp * nP + bl * nN
def edgeAfter (bp bl nP nN : Int) : Int := bl * nP + bp * nN

/-- The change of the edge sum under one neutron-to-proton flip. -/
theorem edge_flip_delta (bp bl nP nN : Int) :
    edgeAfter bp bl nP nN - edgeBefore bp bl nP nN = (bp - bl) * (nN - nP) := by
  unfold edgeAfter edgeBefore; grind

/-- The slope is zero for every neighbour count iff the contrast is zero. -/
theorem slope_vanishes_iff (bp bl : Int) :
    (∀ nP nN : Int, edgeAfter bp bl nP nN - edgeBefore bp bl nP nN = 0) ↔ bp = bl := by
  constructor
  · intro h
    have := h 0 1
    rw [edge_flip_delta] at this
    grind
  · intro h nP nN
    rw [edge_flip_delta]; grind

/-- A required slope multiple `r` equals a required contrast multiple `r`. -/
theorem scale_of_contrast (r bp bl bp' bl' nP nN : Int) (h : bp' - bl' = r * (bp - bl)) :
    edgeAfter bp' bl' nP nN - edgeBefore bp' bl' nP nN
      = r * (edgeAfter bp bl nP nN - edgeBefore bp bl nP nN) := by
  rw [edge_flip_delta, edge_flip_delta, h]; grind

/-- Reading (no instance): the pair/like contrast is the difference of the two SU(4)
two-coupling weights. -/
def ContrastReading (bp bl w10 w01 : Int) : Prop := bp - bl = w10 - w01

/-- Requirement (no instance): the derived contrast is `r` times the model's. -/
def ContrastRequirement (r bp bl bpM blM : Int) : Prop := bp - bl = r * (bpM - blM)

/-- Under the reading, the pure Casimir limit `w10 = w01` has zero isospin slope. -/
theorem casimir_limit_no_slope (bp bl w : Int) (h : ContrastReading bp bl w w) (nP nN : Int) :
    edgeAfter bp bl nP nN - edgeBefore bp bl nP nN = 0 := by
  unfold ContrastReading at h
  rw [edge_flip_delta]; grind

end QOU.Nuclear.BetaDifferenceIsospinSlope
