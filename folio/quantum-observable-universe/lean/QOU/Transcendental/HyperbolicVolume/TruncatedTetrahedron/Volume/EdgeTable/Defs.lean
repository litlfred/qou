import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeCore
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli

/-!
# The six edge lengths at a critical point: definitions

Definitions for `EdgeTable.lean`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

/-- Eight angles with sum `2π`, in two groups of four. -/
def Split (a b : Fin 4 → ℝ) : Prop :=
  (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧ (∀ i j, a i + b j < π) ∧ ∑ i, a i + ∑ j, b j = 2 * π

/-- The condition for a critical point of the phase function. -/
def Crit (a b : Fin 4 → ℝ) : Prop := ∏ i, sin (a i) = ∏ j, sin (b j)

/-- Twice the colour of an edge, times `π`. -/
def dbl (a b : Fin 4 → ℝ) : Fin 6 → ℝ :=
  ![a 2 + a 3 + (b 0 + b 1),
    a 1 + a 3 + (b 0 + b 2),
    a 1 + a 2 + (b 1 + b 2),
    a 0 + a 1 + (b 0 + b 1),
    a 0 + a 2 + (b 0 + b 2),
    a 0 + a 3 + (b 1 + b 2)]

/-- `log sin`. -/
noncomputable def ls (t : ℝ) : ℝ := log (sin t)

end QOU.HyperbolicVolume.TruncatedTetrahedron
