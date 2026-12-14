import Mathlib.Tactic

/-!
# `QOU.StandardModel.ElectroweakVacuumCount` — admissible planar matchings of the carrier object

Towards `dim Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) = 2` in `Karoubi (TLCat K δ)` at generic `q`
(owner card 2026-12-14, "Yes, as a separate PR"; plan `docs/audits/2026-12-14-vacuum-hom-plan.md`).

A morphism `𝟙 ⟶ p_{a₁} ⊗ ⋯ ⊗ p_{a_k}` is a planar matching of `a₁ + ⋯ + a_k` points followed by
the Jones–Wenzl projectors. A cap joining two points of one block is killed by that block's
projector, so only matchings with no arc inside a block survive (*admissible* matchings). This
file counts them, combinatorially: for the blocks `(1, 3, 5, 7)` there are exactly two, for
`(3, 5, 7)` none.

`admissibleCount fuel l` counts the planar perfect matchings of the points labelled by `l` in which
no arc joins two equal labels: the first point is matched to a later point at odd offset with a
different label, splitting the rest into an inside and an outside that are matched separately.

## Not proved here
That the admissible matchings, composed with the projectors, form a basis of the Hom space (the
spanning half uses the planar-matching basis of `TLRect` and the projector's cap-killing; the
independence half a nondegenerate Gram pairing at generic `q`). Those are the next milestones.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakVacuumCount

/-- Planar perfect matchings of the labelled points with no arc between equal labels; `fuel`
bounds the recursion depth (any `fuel ≥ l.length` gives the true count). -/
def admissibleCount : ℕ → List ℕ → ℕ
  | 0, _ => 0
  | _ + 1, [] => 1
  | f + 1, a :: t =>
      ((List.range t.length).map fun j =>
        if j % 2 = 0 ∧ t.getD j a ≠ a then
          admissibleCount f (t.take j) * admissibleCount f (t.drop (j + 1))
        else 0).sum

/-- The labels of blocks of sizes `bs`: block `i` contributes `bs[i]` points labelled `i`. -/
def blockLabels (bs : List ℕ) : List ℕ :=
  ((List.range bs.length).map fun i => List.replicate (bs.getD i 0) i).flatten

/-- **Two admissible matchings** for the carrier object `V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` (16 points). -/
theorem carrier_admissible_two : admissibleCount 16 (blockLabels [1, 3, 5, 7]) = 2 := by
  decide

/-- **None** without the Hopf carrier: `V₃ ⊗ V₅ ⊗ V₇` (15 points, odd). -/
theorem three_carrier_admissible_zero : admissibleCount 15 (blockLabels [3, 5, 7]) = 0 := by
  decide

/-- Sanity: `V₁ ⊗ V₁` has one (the cup), `V₁^{⊗4}` has two (the Catalan number `C₂`). -/
theorem admissible_small :
    admissibleCount 2 (blockLabels [1, 1]) = 1 ∧ admissibleCount 4 (blockLabels [1, 1, 1, 1]) = 2 := by
  decide

end QOU.StandardModel.ElectroweakVacuumCount
