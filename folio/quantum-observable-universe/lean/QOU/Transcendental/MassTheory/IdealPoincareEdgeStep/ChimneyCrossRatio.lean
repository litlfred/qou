/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeCrossRatio
import QOU.Core.GluingPermSign
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The edge cross-ratio of a chimney is its dihedral angle

The chimney over the triangle inscribed in the unit circle with vertices
`e^{it}, e^{i(t+2γ)}, e^{i(t+2γ+2α)}` (vertex `0` at `∞`) has dihedral angles `α, β, γ`
at the edges `{0,1}, {2,3}`, `{0,2}, {1,3}`, `{0,3}, {1,2}` (`edgeLabel`). For every
even relabelling `σ`, the edge quantity of the edge `σ 0 σ 1`, seen from `σ 2` to `σ 3`
(`QOU.Core.EdgeCrossRatio.edgeQ`), is a positive multiple of `e^{iθ}`, where `θ` is the
dihedral angle at that edge:

  `sin θ · Q = 4 sin α sin β sin γ · e^{iθ}`.

So, looking down any edge of a positively oriented chimney, the turn from one face through
the edge to the other is the dihedral angle. Three computations (one per angle) and the
Klein symmetries of `edgeQ` cover all twelve even relabellings.

Archimedean (ℝ): `exp`, `sin`, `cos`, `π` — §7c.

Archimedean step: T3 edgeQ_stdV_exp

-- Ref: [milnor1982] §1 (dihedral angles of the ideal tetrahedron); [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincareEdgeStep

open QOU.Core.IdealFaceForm QOU.Core.IdealTetSideForms QOU.Core.EdgeCrossRatio
open QOU.Core.IdealGluingCombinatorics Real

/-- **The chimney's edge cross-ratios are its dihedral angles.** -/
theorem edgeQ_stdV_exp {t α β γ : ℝ} (hsum : α + β + γ = π) (σ : Equiv.Perm (Fin 4))
    (hσ : Equiv.Perm.sign σ = 1) :
    ((sin (![α, β, γ] (edgeLabel (σ 2) (σ 3))) : ℝ) : ℂ) *
        edgeQ (stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
          (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I))) (σ 0) (σ 1) (σ 2) (σ 3) =
      ((4 * sin α * sin β * sin γ : ℝ) : ℂ) *
        Complex.exp ((![α, β, γ] (edgeLabel (σ 2) (σ 3)) : ℝ) * Complex.I) := by
  set S := stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
    (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I)) with hS
  have hβ : β = π - (α + γ) := by linarith
  have hsβ : sin β = sin α * cos γ + cos α * sin γ := by rw [hβ, sin_pi_sub, sin_add]
  have hcβ : cos β = -(cos α * cos γ - sin α * sin γ) := by rw [hβ, cos_pi_sub, cos_add]
  have ht := sin_sq_add_cos_sq t
  have ha := sin_sq_add_cos_sq α
  have hg := sin_sq_add_cos_sq γ
  have hE : ∀ x : ℝ, Complex.exp (x * Complex.I) = ⟨cos x, sin x⟩ := fun x =>
    Complex.ext (Complex.exp_ofReal_mul_I_re x) (Complex.exp_ofReal_mul_I_im x)
  have c2 : cos (t + 2 * γ) = cos t * (2 * cos γ ^ 2 - 1) - sin t * (2 * sin γ * cos γ) := by
    rw [cos_add, cos_two_mul, sin_two_mul]
  have s2 : sin (t + 2 * γ) = sin t * (2 * cos γ ^ 2 - 1) + cos t * (2 * sin γ * cos γ) := by
    rw [sin_add, cos_two_mul, sin_two_mul]
  have c3 : cos (t + 2 * γ + 2 * α) =
      cos (t + 2 * γ) * (2 * cos α ^ 2 - 1) - sin (t + 2 * γ) * (2 * sin α * cos α) := by
    rw [cos_add, cos_two_mul, sin_two_mul]
  have s3 : sin (t + 2 * γ + 2 * α) =
      sin (t + 2 * γ) * (2 * cos α ^ 2 - 1) + cos (t + 2 * γ) * (2 * sin α * cos α) := by
    rw [sin_add, cos_two_mul, sin_two_mul]
  -- the three representative edges
  have hR1 : edgeQ S 0 1 2 3 = ((4 * sin β * sin γ : ℝ) : ℂ) * Complex.exp ((α : ℝ) * Complex.I) := by
    simp only [hS, edgeQ, stdV, br, hE]
    rw [c3, s3, c2, s2]
    simp only [hsβ]
    apply Complex.ext <;>
      simp [Complex.mul_re, Complex.mul_im, Complex.sin_ofReal_re, Complex.cos_ofReal_re]
    · linear_combination (4*(2*cos α^2*cos γ^4 + 2*cos α^2*cos γ^2*sin γ^2 - 3*cos α^2*cos γ^2 + cos α^2 + cos α*cos γ*sin α*sin γ - cos γ^4 - cos γ^2*sin γ^2 + cos γ^2)) * ht + (4*(2*cos α^2*cos γ^2 - cos α^2 - cos γ^2)) * hg
    · linear_combination (-4*(cos α^2*cos γ*sin γ - 2*cos α*cos γ^4*sin α - 2*cos α*cos γ^2*sin α*sin γ^2 + 3*cos α*cos γ^2*sin α - cos α*sin α - cos γ*sin γ)) * ht + (-4*cos γ*sin γ) * ha + (4*cos α*sin α*(2*cos γ^2 - 1)) * hg
  have hR2 : edgeQ S 0 2 3 1 = ((4 * sin α * sin γ : ℝ) : ℂ) * Complex.exp ((β : ℝ) * Complex.I) := by
    simp only [hS, edgeQ, stdV, br, hE]
    rw [c3, s3, c2, s2]
    simp only [hsβ, hcβ]
    apply Complex.ext <;>
      simp [Complex.mul_re, Complex.mul_im, Complex.sin_ofReal_re]
    · linear_combination (-4*(2*cos α^2*cos γ^4 + 2*cos α^2*cos γ^2*sin γ^2 - 3*cos α^2*cos γ^2 + cos α^2 + cos α*cos γ*sin α*sin γ - 2*cos γ^4 - 2*cos γ^2*sin γ^2 + 3*cos γ^2 - 1)) * ht + (-4*sin γ^2) * ha + (-4*(cos α - 1)*(cos α + 1)*(2*cos γ^2 - 1)) * hg
    · linear_combination (-4*(cos α^2*cos γ*sin γ - 2*cos α*cos γ^4*sin α - 2*cos α*cos γ^2*sin α*sin γ^2 + 3*cos α*cos γ^2*sin α - cos α*sin α - cos γ*sin γ)) * ht + (-4*cos γ*sin γ) * ha + (4*cos α*sin α*(2*cos γ^2 - 1)) * hg
  have hR3 : edgeQ S 0 3 1 2 = ((4 * sin α * sin β : ℝ) : ℂ) * Complex.exp ((γ : ℝ) * Complex.I) := by
    simp only [hS, edgeQ, stdV, br, hE]
    rw [c3, s3, c2, s2]
    simp only [hsβ]
    apply Complex.ext <;>
      simp [Complex.mul_re, Complex.mul_im, Complex.sin_ofReal_re, Complex.cos_ofReal_re]
    · linear_combination (4*(4*cos α^4*cos γ^4 + 4*cos α^4*cos γ^2*sin γ^2 - 4*cos α^4*cos γ^2 + cos α^4 + 4*cos α^2*cos γ^4*sin α^2 - 6*cos α^2*cos γ^4 + 4*cos α^2*cos γ^2*sin α^2*sin γ^2 - 4*cos α^2*cos γ^2*sin α^2 - 6*cos α^2*cos γ^2*sin γ^2 + 5*cos α^2*cos γ^2 + cos α^2*sin α^2 - cos α^2 + cos α*cos γ*sin α*sin γ + 2*cos γ^4 + 2*cos γ^2*sin γ^2 - cos γ^2)) * ht + (4*(4*cos α^2*cos γ^4 + 4*cos α^2*cos γ^2*sin γ^2 - 4*cos α^2*cos γ^2 + cos α^2 - cos γ^2)) * ha + (-8*cos γ^2*(cos α - 1)*(cos α + 1)) * hg
    · linear_combination (-4*(cos α^2*cos γ*sin γ - 2*cos α*cos γ^4*sin α - 2*cos α*cos γ^2*sin α*sin γ^2 + 3*cos α*cos γ^2*sin α - cos α*sin α - cos γ*sin γ)) * ht + (-4*cos γ*sin γ) * ha + (4*cos α*sin α*(2*cos γ^2 - 1)) * hg
  -- the twelve even relabellings, by the Klein symmetries of `edgeQ`
  have hmem := QOU.Core.GluingPermSign.even_perm_cases σ hσ
  rcases hmem with ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩ | ⟨h0, h1, h2, h3⟩
  · rw [h0, h1, h2, h3, show edgeLabel 2 3 = 0 from rfl, hR1]
    rw [show (![α, β, γ] 0 : ℝ) = α from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 3 2 = 0 from rfl, edgeQ_swap_pairs S 0 1 2 3, hR1]
    rw [show (![α, β, γ] 0 : ℝ) = α from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 0 1 = 0 from rfl, edgeQ_swap_edges S 0 1 2 3, hR1]
    rw [show (![α, β, γ] 0 : ℝ) = α from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 1 0 = 0 from rfl, edgeQ_swap_pairs S 2 3 0 1, edgeQ_swap_edges S 0 1 2 3, hR1]
    rw [show (![α, β, γ] 0 : ℝ) = α from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 3 1 = 1 from rfl, hR2]
    rw [show (![α, β, γ] 1 : ℝ) = β from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 1 3 = 1 from rfl, edgeQ_swap_pairs S 0 2 3 1, hR2]
    rw [show (![α, β, γ] 1 : ℝ) = β from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 0 2 = 1 from rfl, edgeQ_swap_edges S 0 2 3 1, hR2]
    rw [show (![α, β, γ] 1 : ℝ) = β from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 2 0 = 1 from rfl, edgeQ_swap_pairs S 3 1 0 2, edgeQ_swap_edges S 0 2 3 1, hR2]
    rw [show (![α, β, γ] 1 : ℝ) = β from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 1 2 = 2 from rfl, hR3]
    rw [show (![α, β, γ] 2 : ℝ) = γ from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 2 1 = 2 from rfl, edgeQ_swap_pairs S 0 3 1 2, hR3]
    rw [show (![α, β, γ] 2 : ℝ) = γ from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 0 3 = 2 from rfl, edgeQ_swap_edges S 0 3 1 2, hR3]
    rw [show (![α, β, γ] 2 : ℝ) = γ from rfl]
    push_cast
    ring
  · rw [h0, h1, h2, h3, show edgeLabel 3 0 = 2 from rfl, edgeQ_swap_pairs S 1 2 0 3, edgeQ_swap_edges S 0 3 1 2, hR3]
    rw [show (![α, β, γ] 2 : ℝ) = γ from rfl]
    push_cast
    ring

end QOU.Archimedean.IdealPoincareEdgeStep
