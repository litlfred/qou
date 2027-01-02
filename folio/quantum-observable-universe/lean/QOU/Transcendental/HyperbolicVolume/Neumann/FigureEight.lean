import QOU.Core.FigureEightSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeExact
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.ExistsSurgery
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.RogersRegular

/-!
# The Chern–Simons invariant of the figure-eight knot is zero

The complement of the figure-eight knot is `ℍ³/Γ` for Riley's group `Γ`, and it is made of two regular ideal tetrahedra. The theorem
`figureEight_chernSimons` says that every value of its Chern–Simons invariant is an integer multiple of `π²`. The invariant is defined modulo `π²`, so it is
zero. The proof does not use the mirror image of the knot.

The steps are:

1. `QOU.Core.FigureEightComplement`: the two curves of the cusp (`isSymplecticBasis_cusp`), an order of the vertices (`figOrder`), a system of signs
   (`figSigns`), and the solution `p = (1, 0)`, `q = (0, -1)` of the gluing equations (`isSolution_fig`).
2. `Surgery.exists_ofPlaced`: placed ideal tetrahedra with the conditions of Poincaré's theorem are a complete manifold in Neumann's sense.
3. `figureEight_exists_surgery`: this for the figure-eight knot.
4. `rogers_regular_re`: the Rogers dilogarithm at `e^{iπ/3}` has real part `π²/12`.
5. `figureEight_chernSimons`, in this file. The constant is `(2/6 + 1/3 + 1/2) π²` and the dilogarithms give `π²/6`, so the value is `π²` modulo `π²`.

Archimedean step: T3 figureEight_chernSimons

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf
-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.FigureEightComplement QOU.Archimedean.KnotComplementVolume QOU.Archimedean.ThurstonVolumeAdditivity

/-- **The Chern–Simons invariant of the figure-eight knot is `0`** modulo `π²`. -/
theorem figureEight_chernSimons {x : ℝ} (hx : IsChernSimons rileyGroup₄₁ x) : ∃ k : ℤ, x = k * Real.pi ^ 2 := by
  obtain ⟨M, h1, h2, h3, l1, l2⟩ := figureEight_exists_surgery
  rw [← h1] at hx
  obtain ⟨k, hk⟩ := M.exists_eq_of_signs figOrder figSigns (isSolution_fig ℂ) figP_parity figQ_parity (c := 1) (e := 1)
    (by rw [figOrder_number]; rfl) (by rw [figSigns_number]; rfl) hx
  have hr := rogers_regular_re regularShape_im_pos (by
    have e : regularShape = exp (Real.pi / 3 * I) := by unfold regularShape; push_cast; rfl
    apply Complex.ext
    · have : regularShape.re = 1 / 2 := by rw [regularShape, exp_ofReal_mul_I_re, Real.cos_pi_div_three]
      rw [star_def, conj_re, sub_re, one_re, this]; norm_num
    · rw [star_def, conj_im, sub_im, one_im, zero_sub])
  have hS : (simplicialSum (fun i => (figP i : ℂ)) (fun i => (figQ i : ℂ)) M.tiling.shape).re = Real.pi ^ 2 / 6 := by
    have : simplicialSum (fun i => (figP i : ℂ)) (fun i => (figQ i : ℂ)) M.tiling.shape = 2 * rogers regularShape := by
      rw [h2, simplicialSum, Fin.sum_univ_two, l1, l2]
      simp only [figP, figQ, Matrix.cons_val]
      push_cast
      ring
    rw [this, show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, re_ofReal_mul, hr]
    ring
  refine ⟨1 + k, ?_⟩
  rw [hk, hS]
  simp only [h3, zero_im, sum_const_zero, mul_zero, sub_zero]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
