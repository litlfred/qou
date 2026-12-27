import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Core.GluingEdgePotential

/-!
# The cross ratio of the vertices of a tetrahedron

For the four ideal vertices of a placed tetrahedron with the shape `z`, the cross ratio at the edge `a, b` is `exp` of the log-parameter of the edge.

Archimedean step: T3 vertex_cross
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

/-- **The cross ratio of the vertices.** -/
theorem vertex_cross {z : Fin n → ℂ} (hz : ∀ i, 0 < (z i).im) (i : Fin n) (g : SL2C) (t : ℝ) :
    let W := fun a b => bracket (stdVertexOf g t (tetAngle₁ (z i)) (tetAngle₃ (z i)) a) (stdVertexOf g t (tetAngle₁ (z i)) (tetAngle₃ (z i)) b)
    (∀ a b, a ≠ b → W a b ≠ 0) ∧ ∀ σ : Perm (Fin 4), Perm.sign σ = 1 →
      exp (logParam z (edgeKey (edgeFlag (i, σ)))) * (W (σ 1) (σ 2) * W (σ 0) (σ 3)) = W (σ 1) (σ 3) * W (σ 0) (σ 2) := by
  have h0 : z i ≠ 0 := fun h => by have := hz i; rw [h] at this; simp at this
  have p := shape_triangle (hz i)
  have pos : ∀ {w : ℂ}, 0 < w.im → 0 < arg w := fun {w} hw => (arg_nonneg_iff.2 hw.le).lt_of_ne fun h => hw.ne' (arg_eq_zero_iff.1 h.symm).2
  have e : tetAngle₃ (z i) = arg (shapes z (i, 2)) := by
    show arg (1 - 1 / z i) = arg ((z i - 1) / z i)
    rw [sub_div, div_self h0]
  have h := shape_bracket (p := fun x => arg (shapes z x)) (i := i) (fun c => by
    fin_cases c
    · exact pos (hz i)
    · exact pos p.1.1
    · exact pos p.1.2) p.2.1 g t
  rw [shape_arg hz] at h
  have e0 : tetAngle₁ (z i) = arg (shapes z (i, 0)) := rfl
  simp only [e, e0]
  refine ⟨h.1, fun σ hσ => ?_⟩
  have c : ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → σ 2 = rotFace (σ 0) (σ 3) ∧ σ 1 = rotFace (σ 0) (rotFace (σ 0) (σ 3)) ∧ σ 0 ≠ σ 3 ∧
      edgeLabel (σ 2) (σ 3) = edgeLabel (σ 0) (σ 1) := by decide
  obtain ⟨c1, c2, c3, c4⟩ := c σ hσ
  have h1 := h.2 (σ 0) (σ 3) c3
  rw [← c1] at h1
  have c2' : rotFace (σ 0) (σ 2) = σ 1 := by rw [c1, ← c2]
  rw [c2'] at h1
  rw [exp_logParam hz]
  have h2 : shapes z (edgeKey (edgeFlag (i, σ))) = shapes z (i, edgeLabel (σ 0) (σ 1)) := by rw [← c4]; rfl
  rw [h2]
  have sw : ∀ u v : Fin 2 → ℂ, bracket u v = -bracket v u := fun u v => by unfold bracket; ring
  simp only at h1 ⊢
  rw [sw (stdVertexOf _ _ _ _ (σ 1)) (stdVertexOf _ _ _ _ (σ 2))]
  linear_combination -h1

end QOU.HyperbolicVolume.Neumann
