import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul

/-!
# The velocity of the base point of a path in `SL(2, ℂ)`

If `g⁻¹ g' = (h, e; f, -h)`, then the base point `g • origin` has the velocity `Dg (e + f̄, 2 Re h)`, where `Dg` is the derivative of the
motion at the origin, and the horizontal plane is `ℂ`.

Archimedean step: T1 hasDerivAt_smul_origin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

theorem origin_mem : origin ∈ upperHalfSpace := show (0 : ℝ) < 1 from one_pos

/-- The velocity at the identity. -/
theorem hasDerivAt_smul_origin_one {K : ℝ → SL2C} {K' : Fin 2 → Fin 2 → ℂ} {t : ℝ} (h1 : K t = 1) (hK : ∀ i j, HasDerivAt (fun x => K x i j) (K' i j) t) :
    HasDerivAt (fun x => K x • origin) ![(K' 0 1).re + (K' 1 0).re, (K' 0 1).im - (K' 1 0).im, -(2 * (K' 1 1).re)] t := by
  have hr : ∀ i j, HasDerivAt (fun x => (K x i j).re) (K' i j).re t := fun i j => Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (hK i j)
  have hi : ∀ i j, HasDerivAt (fun x => (K x i j).im) (K' i j).im t := fun i j => Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (hK i j)
  have e00 : K t 0 0 = 1 := by rw [h1]; rfl
  have e01 : K t 0 1 = 0 := by rw [h1]; rfl
  have e10 : K t 1 0 = 0 := by rw [h1]; rfl
  have e11 : K t 1 1 = 1 := by rw [h1]; rfl
  have hn : HasDerivAt (fun x => rowNorm (K x)) (2 * (K' 1 1).re) t := by
    refine ((((hr 1 0).pow 2).add ((hi 1 0).pow 2)).add ((hr 1 1).pow 2) |>.add ((hi 1 1).pow 2)).congr_deriv ?_
    simp [e10, e11]
  have hn1 : rowNorm (K t) = 1 := by simp [rowNorm, e10, e11]
  have hninv : HasDerivAt (fun x => (rowNorm (K x))⁻¹) (-(2 * (K' 1 1).re)) t := by
    refine (hn.inv (by rw [hn1]; exact one_ne_zero)).congr_deriv ?_
    rw [hn1]; simp
  simp only [smul_origin]
  refine hasDerivAt_pi.2 fun m => ?_
  fin_cases m
  · refine (hninv.mul ((((hr 0 0).mul (hr 1 0)).add ((hi 0 0).mul (hi 1 0))).add ((hr 0 1).mul (hr 1 1)) |>.add ((hi 0 1).mul (hi 1 1)))).congr_deriv ?_
    simp [hn1, e00, e01, e10, e11]; ring
  · refine (hninv.mul ((((hi 0 0).mul (hr 1 0)).sub ((hr 0 0).mul (hi 1 0))).add ((hi 0 1).mul (hr 1 1)) |>.sub ((hr 0 1).mul (hi 1 1)))).congr_deriv ?_
    simp [hn1, e00, e01, e10, e11]; ring
  · refine (hninv.mul_const 1).congr_deriv ?_
    simp

/-- **The velocity of the base point.** -/
theorem hasDerivAt_smul_origin {G : ℝ → SL2C} {G' : Fin 2 → Fin 2 → ℂ} {t : ℝ} (hG : ∀ i j, HasDerivAt (fun x => G x i j) (G' i j) t) :
    HasDerivAt (fun x => G x • origin) (fderiv ℝ (fun p : Fin 3 → ℝ => G t • p) origin ![(formE (G t) G').re + (formF (G t) G').re,
      (formE (G t) G').im - (formF (G t) G').im, 2 * (formH (G t) G').re]) t := by
  obtain ⟨i0, i1, i2, i3⟩ := inv_entries (G t)
  let K' : Fin 2 → Fin 2 → ℂ := fun i j => (G t)⁻¹ i 0 * G' 0 j + (G t)⁻¹ i 1 * G' 1 j
  have hK : ∀ i j, HasDerivAt (fun x => ((G t)⁻¹ * G x) i j) (K' i j) t := fun i j => by
    simp only [mul_entry]
    exact ((hG 0 j).const_mul _).add ((hG 1 j).const_mul _)
  have htr : G' 0 0 * G t 1 1 + G t 0 0 * G' 1 1 - (G' 0 1 * G t 1 0 + G t 0 1 * G' 1 0) = 0 := by
    refine ((((hG 0 0).mul (hG 1 1)).sub ((hG 0 1).mul (hG 1 0))).congr_of_eventuallyEq (Filter.Eventually.of_forall fun x => ?_)).unique
      (hasDerivAt_const t (1 : ℂ))
    exact (sl_det (G x)).symm
  have h1 := hasDerivAt_smul_origin_one (K := fun x => (G t)⁻¹ * G x) (inv_mul_cancel (G t)) hK
  have e01 : K' 0 1 = formE (G t) G' := by simp only [K', i0, i1, formE]; ring
  have e10 : K' 1 0 = formF (G t) G' := by simp only [K', i2, i3, formF]; ring
  have e11 : K' 1 1 = -formH (G t) G' := by simp only [K', i2, i3, formH]; linear_combination htr
  rw [e01, e10, e11, Complex.neg_re, mul_neg, neg_neg] at h1
  have hfix : ((G t)⁻¹ * G t) • origin = origin := by rw [inv_mul_cancel, one_smul]
  have hd : HasFDerivAt (fun p : Fin 3 → ℝ => G t • p) (fderiv ℝ (fun p : Fin 3 → ℝ => G t • p) origin) (((G t)⁻¹ * G t) • origin) := by
    rw [hfix]
    obtain ⟨L, hL, -⟩ := hasFDerivAt_poincareExt (G t) origin origin_mem
    exact ((hL.congr_of_eventuallyEq (by
      filter_upwards [(isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds origin_mem] with q hq
        using mobiusSMul_of_mem hq)).differentiableAt).hasFDerivAt
  refine (hd.comp_hasDerivAt t h1).congr_of_eventuallyEq (Filter.Eventually.of_forall fun x => ?_)
  show G x • origin = G t • (((G t)⁻¹ * G x) • origin)
  rw [← mul_smul, mul_inv_cancel_left]

end QOU.HyperbolicVolume.Neumann
