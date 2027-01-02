import QOU.Core.FigureEightCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.OfPlaced
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.FigureEightTiling

/-!
# The complement of the figure-eight knot as a complete surgery

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight`.

Archimedean step: T3 figureEight_exists_surgery
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing QOU.Core.FigureEightComplement
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.KnotComplementVolume
open QOU.Archimedean.ThurstonVolumeAdditivity _root_.BlochWignerLobachevsky

/-- **The cusp of the figure-eight knot complement** with its two curves. -/
def figCusps : Cusps figGluing_wellFormed Unit where
  cusp _ := ()
  cusp_rot _ := rfl
  cusp_cross _ := rfl
  l _ := cuspL
  m _ := cuspM
  cusp_l _ := rfl
  cusp_m _ := rfl
  basis := isSymplecticBasis_cusp

/-- **The complement of the figure-eight knot**, with Riley's group and two regular ideal tetrahedra, is a complete hyperbolic manifold in Neumann's
sense. The three log-parameters of each tetrahedron are `πi/3`. -/
theorem figureEight_exists_surgery : ∃ M : Surgery figCusps, M.Γ = rileyGroup₄₁ ∧ M.tiling.shape = (fun _ => regularShape) ∧ (∀ j, M.lam j = 0) ∧
    log regularShape = Real.pi / 3 * I ∧ log (1 - regularShape) = -(Real.pi / 3 * I) := by
  have hpi := Real.pi_pos
  have l1 : log regularShape = Real.pi / 3 * I := by
    rw [regularShape, log_exp (by rw [im_ofReal_mul, I_im]; linarith) (by rw [im_ofReal_mul, I_im]; linarith)]
    push_cast; ring
  have e1 : 1 - regularShape = exp ((-(Real.pi / 3) : ℝ) * I) := by
    unfold regularShape
    apply Complex.ext
    · rw [sub_re, one_re, exp_ofReal_mul_I_re, exp_ofReal_mul_I_re, Real.cos_neg, Real.cos_pi_div_three]; norm_num
    · rw [sub_im, one_im, exp_ofReal_mul_I_im, exp_ofReal_mul_I_im, Real.sin_neg, zero_sub]
  have l2 : log (1 - regularShape) = -(Real.pi / 3 * I) := by
    rw [e1, log_exp (by rw [im_ofReal_mul, I_im]; linarith) (by rw [im_ofReal_mul, I_im]; linarith)]
    push_cast; ring
  have lp : logParam (fun _ : Fin 2 => regularShape) = fun _ => (Real.pi / 3 * I : ℂ) := by
    funext ⟨i, c⟩
    fin_cases c
    · exact l1
    · show -log (1 - regularShape) = _
      rw [l2, neg_neg]
    · show log (1 - regularShape) - log regularShape + Real.pi * I = _
      rw [l1, l2]; ring
  have ev : ∀ (C : (linkSides figGluing_wellFormed).Curve) (a : ℂ), C.eval (linkCochain (n := 2) fun _ => (1 : ℤ)) = 0 →
      C.eval (linkCochain (n := 2) fun _ => a) = 0 := fun C a h0 => by
    have : (linkCochain (n := 2) fun _ => a) = fun e => a * ((linkCochain (n := 2) (fun _ => (1 : ℤ)) e : ℤ) : ℂ) := by
      funext e; simp [linkCochain]
    rw [this, C.eval_mul, C.eval_cast, h0]; simp
  obtain ⟨M, h1, h2, h3⟩ := Surgery.exists_ofPlaced D41 D41_conditions figCusps (z := fun _ => regularShape) (fun _ => regularShape_im_pos)
    (fun _ => congrFun shapeAngles_regularShape 0) (fun _ => congrFun shapeAngles_regularShape 1) (fun _ => congrFun shapeAngles_regularShape 2)
    (fun φ hφ => by
      rw [lp]
      show QOU.Core.IdealGluingCycles.cycleSum figGluing _ φ (Function.minimalPeriod figGluing.next φ) = _
      rw [cycleSum_eq_sum_range, minimalPeriod_figGluing hφ, sum_const, card_range]
      simp only [nsmul_eq_mul]
      push_cast; ring)
    (fun _ => by rw [lp]; exact ev cuspL _ (by decide +kernel)) fun _ => by rw [lp]; exact ev cuspM _ (by decide +kernel)
  exact ⟨M, h1.trans (pairGroup₄₁ omega_sq_add), h2, h3, l1, l2⟩

end QOU.HyperbolicVolume.Neumann
