import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs

/-!
# The truncated tetrahedron as a sum of signed cones: `ae_bd`

A step of `Pointwise.lean`.

Archimedean step: T3 ae_bd
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem ae_bd (hs : ∀ i j, 0 < s i j) (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q) :
    ∀ᵐ p ∂H3.vol, ∀ a b c d : Pt, coneSign ![pts K s a, pts K s b, pts K s c, pts K s d] p =
      bd (apex K s q p) a b c d := by
  have hW : ∀ k : Option Pt, 0 < lin y (k.elim q (pts K s)) := by
    rintro (_ | i | x)
    · exact hq
    · exact hy i
    · simp only [Option.elim, pts, Sum.elim_inr, edgePt, lin_add, lin_smul]
      exact add_pos (hy _) (mul_pos (hs _ _) (hy _))
  filter_upwards [ae_coneSign_cocycle hW] with p hp a b c d
  have := hp none (some a) (some b) (some c) (some d)
  simp only [Option.elim] at this
  simp only [bd, apex]
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
