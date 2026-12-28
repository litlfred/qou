import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul
import QOU.BraidsAndKnots.NeumannFrames.OriginMem

/-!
# `hasDerivAt_smul_origin_one`

The velocity at the identity.

Archimedean step: T1 hasDerivAt_smul_origin_one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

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

end QOU.HyperbolicVolume.Neumann
