import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContDiffAt

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `IsEigen.comp_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- **The eigenvalue equation is invariant** under matrices of determinant `1` or `-1`, reflections
included. -/
theorem IsEigen.comp_smul {l : ℝ} {f : ℍ → ℝ} (hf : IsEigen l f) (g : GL (Fin 2) ℝ)
    (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) : IsEigen l fun z => f (g • z) := by
  let H : ℂ → ℂ := fun z => num g z / denom g z
  let d : ℂ → ℂ := fun z => (g 0 0 * denom g z - num g z * g 1 0) / denom g z ^ 2
  have hn : Differentiable ℂ (num g) := by unfold num; fun_prop
  have hdn : Differentiable ℂ (denom g) := by unfold denom; fun_prop
  have hden : ∀ z : ℂ, 0 < z.im → denom g z ≠ 0 := fun z hz => denom_ne_zero g ⟨z, hz⟩
  have hev : ∀ z : ℍ, ∀ᶠ w in nhds (z : ℂ), 0 < w.im := fun z => isOpen_im_pos.mem_nhds z.im_pos
  have hH : ∀ z : ℂ, 0 < z.im → HasDerivAt H (d z) z := by
    intro z hz
    have h1 : HasDerivAt (num g) (g 0 0 : ℂ) z := by
      have := ((hasDerivAt_id z).const_mul (g 0 0 : ℂ)).add_const (g 0 1 : ℂ)
      rw [mul_one] at this; exact this
    have h2 : HasDerivAt (denom g) (g 1 0 : ℂ) z := by
      have := ((hasDerivAt_id z).const_mul (g 1 0 : ℂ)).add_const (g 1 1 : ℂ)
      rw [mul_one] at this; exact this
    exact h1.div h2 (hden z hz)
  have hd : ∀ z : ℍ, DifferentiableAt ℂ d z := fun z =>
    DifferentiableAt.div (by fun_prop) (by fun_prop) (pow_ne_zero 2 (hden z z.im_pos))
  have hnd : ∀ z : ℍ, Complex.normSq (d z) = (Complex.normSq (denom g z) ^ 2)⁻¹ := by
    intro z
    have h1 : (g 0 0 * denom g z - num g z * g 1 0 : ℂ) =
        ((g 0 0 * g 1 1 - g 0 1 * g 1 0 : ℝ) : ℂ) := by
      simp only [num, denom]; push_cast; ring
    simp only [d]
    rw [h1, map_div₀, map_pow, Complex.normSq_ofReal, ← sq, ← sq_abs, hg, one_pow, one_div]
  have hHc : ∀ z : ℍ, ContDiffAt ℝ 2 H z := by
    intro z
    have h1 : ContDiffAt ℂ 2 H z := by
      refine ContDiffAt.div ?_ ?_ (hden z z.im_pos)
      · unfold num; fun_prop
      · unfold denom; fun_prop
    exact h1.restrict_scalars ℝ
  set F : ℂ → ℝ := fun z => f (ofComplex z) with hFdef
  have hFz : ∀ z : ℂ, 0 < z.im → f (g • ofComplex z) = F (σ g (H z)) := by
    intro z hz
    let w : ℍ := ⟨z, hz⟩
    have : σ g (H z) = ((g • w : ℍ) : ℂ) := (coe_smul g w).symm
    rw [this, hFdef]
    dsimp only
    rw [ofComplex_apply, ofComplex_apply_of_im_pos hz]
  -- the two cases of the sign of the determinant
  have main : ∀ z : ℍ, ContDiffAt ℝ 2 (fun w : ℂ => f (g • ofComplex w)) z ∧
      InnerProductSpace.laplacian (fun w : ℂ => f (g • ofComplex w)) (z : ℂ) =
        (Complex.normSq (denom g z) ^ 2)⁻¹ *
          InnerProductSpace.laplacian F ((g • z : ℍ) : ℂ) := by
    intro z
    have hFg := hf.contDiffAt (g • z)
    have hsm : σ g (H z) = ((g • z : ℍ) : ℂ) := (coe_smul g z).symm
    by_cases h0 : 0 < g.det.val
    · have hσ : ∀ w, σ g w = w := by intro w; simp only [σ, if_pos h0]; rfl
      rw [hσ] at hsm
      have h1 : (fun w : ℂ => f (g • ofComplex w)) =ᶠ[nhds (z : ℂ)] F ∘ H := by
        filter_upwards [hev z] with w hw
        rw [hFz w hw, hσ]; rfl
      have h2 : ContDiffAt ℝ 2 F (H z) := by rw [hsm]; exact hFg
      refine ⟨(h2.comp _ (hHc z)).congr_of_eventuallyEq h1, ?_⟩
      rw [(InnerProductSpace.laplacian_congr_nhds h1).self_of_nhds,
        laplacian_comp h2 (hHc z) ((hev z).mono hH) (hd z).hasDerivAt, hnd, hsm]
    · have hσ : ∀ w, σ g w = Complex.conjCLE w := by intro w; simp only [σ, if_neg h0]; rfl
      rw [hσ] at hsm
      have h1 : (fun w : ℂ => f (g • ofComplex w)) =ᶠ[nhds (z : ℂ)] (F ∘ Complex.conjCLE) ∘ H := by
        filter_upwards [hev z] with w hw
        rw [hFz w hw, hσ]; rfl
      have h2 : ContDiffAt ℝ 2 F (Complex.conjCLE (H z)) := by rw [hsm]; exact hFg
      have h3 : ContDiffAt ℝ 2 (F ∘ Complex.conjCLE) (H z) :=
        h2.comp _ Complex.conjCLE.contDiff.contDiffAt
      refine ⟨(h3.comp _ (hHc z)).congr_of_eventuallyEq h1, ?_⟩
      rw [(InnerProductSpace.laplacian_congr_nhds h1).self_of_nhds,
        laplacian_comp h3 (hHc z) ((hev z).mono hH) (hd z).hasDerivAt, hnd,
        laplacian_comp_conj h2, hsm]
  refine ⟨fun z hz => (main ⟨z, hz⟩).1.contDiffWithinAt, fun z => ?_⟩
  have h1 := hf.2 (g • z)
  have h2 : g.det.val = g 0 0 * g 1 1 - g 0 1 * g 1 0 := by
    rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two]
  rw [im_smul_eq_div_normSq, h2, hg, one_mul] at h1
  rw [(main z).2, ← h1]
  have := Complex.normSq_pos.2 (hden z z.im_pos)
  field_simp
  rfl

end MathlibExt.UpperHalfPlaneWall
