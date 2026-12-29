import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Core.GluingEdgePotential
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross.ExpLogParam

/-!
# The cross ratio of the vertices of a tetrahedron: `shape_arg`

Archimedean step: T3 shape_arg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.MobiusDivisionRing QOU.Archimedean.IdealPoincare

open QOU.Archimedean.HyperbolicManifoldVolume QOU.HyperbolicVolume.Angled _root_.BlochWignerLobachevsky Equiv

variable {n : ℕ}

theorem shape_arg {z : Fin n → ℂ} (hz : ∀ i, 0 < (z i).im) : shape (fun x => arg (shapes z x)) = shapes z := by
  funext x
  obtain ⟨i, c⟩ := x
  have key : ∀ w : ℂ, 0 < w.im → ((Real.sin (arg (1 / (1 - w))) / Real.sin (arg ((w - 1) / w)) : ℝ) : ℂ) * exp (arg w * I) = w := fun w hw => by
    rw [(shape_triangle hw).2.2]
    exact norm_mul_exp_arg_mul_I w
  have h0 : z i ≠ 0 := fun h => by have := hz i; rw [h] at this; simp at this
  have h1 : 1 - z i ≠ 0 := fun h => by have := hz i; rw [← sub_eq_zero.1 h] at this; simp at this
  have h2 : z i - 1 ≠ 0 := fun h => h1 (by linear_combination -h)
  have e1 : 1 - 1 / (1 - z i) = -z i / (1 - z i) := by field_simp; ring
  have e2 : (1 / (1 - z i) - 1) / (1 / (1 - z i)) = z i := by field_simp; ring
  have e3 : 1 / (1 - 1 / (1 - z i)) = (z i - 1) / z i := by rw [e1, one_div_div, div_neg, ← neg_div, neg_sub]
  have e4 : 1 / (1 - (z i - 1) / z i) = z i := by field_simp; ring
  have e5 : ((z i - 1) / z i - 1) / ((z i - 1) / z i) = 1 / (1 - z i) := by
    rw [show (z i - 1) / z i - 1 = -1 / z i by field_simp; ring, div_div_div_cancel_right₀ h0, show z i - 1 = -(1 - z i) by ring, neg_div_neg_eq]
  have p := (shape_triangle (hz i)).1
  fin_cases c
  · exact key _ (hz i)
  · have := key _ p.1
    rw [e3, e2] at this
    exact this
  · have := key _ p.2
    rw [e4, e5] at this
    exact this

end QOU.HyperbolicVolume.Neumann
