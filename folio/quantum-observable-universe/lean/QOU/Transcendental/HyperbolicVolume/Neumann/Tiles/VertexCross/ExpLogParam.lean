import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Core.GluingEdgePotential

/-!
# The cross ratio of the vertices of a tetrahedron: `exp_logParam`

Archimedean step: T3 exp_logParam
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.MobiusDivisionRing QOU.Archimedean.IdealPoincare

open QOU.Archimedean.HyperbolicManifoldVolume QOU.HyperbolicVolume.Angled _root_.BlochWignerLobachevsky Equiv

variable {n : ℕ}

/-- The shape parameters at the three edge pairs. -/
noncomputable def shapes (z : Fin n → ℂ) (x : Fin n × Fin 3) : ℂ := ![z x.1, 1 / (1 - z x.1), (z x.1 - 1) / z x.1] x.2

theorem exp_logParam {z : Fin n → ℂ} (hz : ∀ i, 0 < (z i).im) (x : Fin n × Fin 3) : exp (logParam z x) = shapes z x := by
  obtain ⟨i, c⟩ := x
  have h0 : z i ≠ 0 := fun h => by have := hz i; rw [h] at this; simp at this
  have h1 : 1 - z i ≠ 0 := fun h => by have := hz i; rw [← sub_eq_zero.1 h] at this; simp at this
  fin_cases c
  · exact exp_log h0
  · show exp (-log (1 - z i)) = 1 / (1 - z i)
    rw [Complex.exp_neg, exp_log h1, one_div]
  · show exp (log (1 - z i) - log (z i) + Real.pi * I) = (z i - 1) / z i
    rw [Complex.exp_add, Complex.exp_sub, exp_log h0, exp_log h1, exp_pi_mul_I]
    ring

end QOU.HyperbolicVolume.Neumann
