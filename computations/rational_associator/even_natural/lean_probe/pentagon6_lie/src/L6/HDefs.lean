import L6.Grade
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace L6
/-- The three hexagon substitutions `(t₁₃, t₁₂)`, `(t₂₃, t₁₃)`, `(t₁₂, t₂₃)`. -/
def hsubs : Fin 3 → Poly × Poly := ![(P13, P12), (P23, P13), (P12, P23)]
/-- The constant `1`. -/
def oneP : Poly := [(([], []), 1)]
/-- `t₁₃ + t₂₃`. -/
def sP : Poly := P13 ++ P23
end L6
namespace L6
open QOU.BraidsAndKnots.RationalAssociator.U4NF
theorem ev_oneP {R : Type*} [Ring R] (A T : Fin 3 → R) : ev A T oneP = 1 := by
  simp [oneP, ev, evM, wordA]
end L6
