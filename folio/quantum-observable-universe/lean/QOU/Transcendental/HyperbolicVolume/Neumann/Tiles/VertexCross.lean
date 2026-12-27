import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Core.GluingEdgePotential
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross.ShapeArg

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
