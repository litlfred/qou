import Mathlib.Data.List.Basic
import Mathlib.Tactic.Basic
import QOU.InformationTheory.JetHorizon

/-!
# QOU.Aeon — Aeon (connected component of the observable subcategory)

An aeon is a connected component of the observable subcategory
Bun°(P(V)), where A_0 ≠ 0.  Maximal collection of observable
configurations connected by flow maps without crossing a jet horizon.

LaTeX label: `def:aeon`

Formalization: extracted from jet-horizon.lean for content-block co-location.
Source declaration: `QOU.Aeon` in jet-horizon.lean

## References
- [penrose2010] R. Penrose, "Cycles of Time", Bodley Head 2010.
- [leitner2026] §9/aeon
-/

namespace QOU




/-- Two aeons are adjacent if their boundaries share a common
    jet horizon: ∂𝒜₁ ∩ ∂𝒜₂ ≠ ∅. -/
def Aeon.adjacent (a₁ a₂ : Aeon) : Prop :=
  ∃ h, h ∈ a₁.boundary ∧ h ∈ a₂.boundary

end QOU
