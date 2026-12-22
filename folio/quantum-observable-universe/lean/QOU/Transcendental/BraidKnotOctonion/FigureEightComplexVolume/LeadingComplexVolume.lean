import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.NzPoly₄₁Even
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# The leading complex volume of the figure-eight knot, all parts together

LaTeX: `\label{prop:figure-eight-leading-complex-volume}`

The five items for `V₄₁ u = Vol(4₁) + i(√3/4)u²`, collected from the modules of
`FigureEightComplexVolume/`.

Archimedean step: T3 `leading_complex_volume`
-/

namespace QOU.Knot.FigureEightComplexVolume

/-- **The leading complex volume of `4₁`**: its value at `0`; evenness and the absence of a
cubic term; its imaginary part, with the sign criteria and the vanishing on the diagonals;
the opposite sides of the diagonals; and the bound `κ (Re u)²`. -/
theorem leading_complex_volume :
    ((V₄₁ 0).re = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) ∧ (V₄₁ 0).im = 0) ∧
    ((∀ u, V₄₁ (-u) = V₄₁ u) ∧ nzPoly₄₁.coeff 3 = 0) ∧
    (∀ u : ℂ, (V₄₁ u).im = cuspModulus * (u.re ^ 2 - u.im ^ 2) ∧
      (0 < (V₄₁ u).im ↔ |u.im| < |u.re|) ∧ ((V₄₁ u).im < 0 ↔ |u.re| < |u.im|) ∧
      ((V₄₁ u).im = 0 ↔ |u.re| = |u.im|)) ∧
    (∀ u₁ u₂ : ℂ, 0 < (V₄₁ u₁).im → (V₄₁ u₂).im < 0 →
      |u₁.im| < |u₁.re| ∧ |u₂.re| < |u₂.im|) ∧
    ((∀ u : ℂ, (V₄₁ u).im ≤ cuspModulus * u.re ^ 2) ∧
      ∀ (r S : ℝ), cuspModulus * r ^ 2 < S → ∀ u : ℂ, u.re = r → (V₄₁ u).im ≠ S) := by
  have hpos : ∀ u : ℂ, 0 < (V₄₁ u).im ↔ |u.im| < |u.re| := fun u => by
    rw [imV₄₁_pos_iff, sq_lt_sq]
  have hneg : ∀ u : ℂ, (V₄₁ u).im < 0 ↔ |u.re| < |u.im| := fun u => by
    rw [imV₄₁_neg_iff, sq_lt_sq]
  refine ⟨⟨V₄₁_zero_re, V₄₁_zero_im⟩, ⟨V₄₁_even, nzPoly₄₁_no_u3⟩,
    fun u => ⟨imV₄₁ u, hpos u, hneg u, ?_⟩, fun u₁ u₂ h₁ h₂ => ⟨(hpos u₁).1 h₁, (hneg u₂).1 h₂⟩,
    imV₄₁_le_cuspModulus_reSq, fun _ _ h u hu => imV₄₁_leading_unreachable_of_lt h u hu⟩
  constructor
  · intro h
    exact le_antisymm (not_lt.1 fun hlt => ((hpos u).2 hlt).ne' h)
      (not_lt.1 fun hlt => ((hneg u).2 hlt).ne h)
  · intro h
    exact imV₄₁_zero_on_diagonal (sq_eq_sq_iff_abs_eq_abs _ _ |>.2 h)

end QOU.Knot.FigureEightComplexVolume
