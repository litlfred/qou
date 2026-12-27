import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.OriginDeriv.HasDerivAtSmulOriginOne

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
