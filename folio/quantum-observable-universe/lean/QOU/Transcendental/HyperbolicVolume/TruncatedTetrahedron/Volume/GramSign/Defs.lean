import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Core.HyperbolicVolume.SixJSymbol
import QOU.Core.HyperbolicVolume.TruncatedGram
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The signs of the cofactors: definitions

Definitions for `GramSign.lean`.
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- **The angles of a truncated tetrahedron**: they are nonnegative, and at each vertex their sum is
less than `π`. -/
def IsAngles (α : Fin 6 → ℝ) : Prop :=
  (∀ e, 0 ≤ α e) ∧ ∀ i, ∑ j, α (triple i j) < π

end QOU.HyperbolicVolume.TruncatedTetrahedron
