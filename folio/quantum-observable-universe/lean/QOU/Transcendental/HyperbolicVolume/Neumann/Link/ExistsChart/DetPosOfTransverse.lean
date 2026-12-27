import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.HyperbolicVolume.Neumann.BoostDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.LocalInverse
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.ExistsChart.SameFrameFderivSmul

/-!
# `det_pos_of_transverse`

The differential of the coordinates `(ξ, w)` along the curve has a positive determinant.

Archimedean step: T1 det_pos_of_transverse
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The differential of the coordinates `(ξ, w)` along the curve has a positive determinant. -/
theorem det_pos_of_transverse {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) {x₀ : ℝ} (ht : 0 < (formH (F x₀) (pathDeriv F x₀)).re)
    (ht' : formE (F x₀) (pathDeriv F x₀) + star (formF (F x₀) (pathDeriv F x₀)) = 0) {g : SL2C} (hg : SameFrame g (F x₀)) {w : (Fin 3 → ℝ) → ℂ}
    (hw : DifferentiableAt ℝ w (F x₀ • origin)) (hwc : ∀ᶠ x in 𝓝 x₀, w (F x • origin) = 0)
    (hor : 0 < (star (deriv (fun t => w ((g * boost₂ t) • origin)) 0) * deriv (fun t => w ((g * boost₃ t) • origin)) 0).im)
    {N : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} (hN0 : ∀ v, HasDerivAt (fun x => F x • origin) v x₀ → N v 0 = 1)
    (hN1 : ∀ v, N v 1 = (fderiv ℝ w (F x₀ • origin) v).re) (hN2 : ∀ v, N v 2 = (fderiv ℝ w (F x₀ • origin) v).im) : 0 < N.det := by
  let L := fderiv ℝ (fun q : Fin 3 → ℝ => g • q) origin
  have hgo : g • origin = F x₀ • origin := by
    rcases hg with rfl | rfl
    exacts [rfl, neg_smul_origin _]
  have hLd : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L origin := by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt g origin origin_mem
    exact ((hM.congr_of_eventuallyEq (by
      filter_upwards [(isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds origin_mem] with q hq
        using mobiusSMul_of_mem hq)).differentiableAt).hasFDerivAt
  have hL : 0 < L.det := det_fderiv_smul_pos g origin_mem
  set a := 2 * (formH (F x₀) (pathDeriv F x₀)).re with ha
  have ha0 : 0 < a := by positivity
  have hc : HasDerivAt (fun x => F x • origin) (a • L (Pi.single 2 1)) x₀ := by
    have h1 := hasDerivAt_smul_origin (G := F) (G' := pathDeriv F x₀) (t := x₀) fun i j => ((hF i j).differentiable (by norm_num) x₀).hasDerivAt
    rw [← hg.fderiv_smul origin_mem] at h1
    refine h1.congr_deriv ?_
    rw [← map_smul]
    refine congrArg L ?_
    have e1 := congrArg Complex.re ht'
    have e2 := congrArg Complex.im ht'
    simp at e1 e2
    funext m
    fin_cases m
    · simpa using e1
    · simpa using by linarith
    · simp [ha]
  set M := fderiv ℝ w (F x₀ • origin) with hM
  have hboost : ∀ {B : ℝ → SL2C} {v : Fin 3 → ℝ}, HasDerivAt (fun t => B t • origin) v 0 → B 0 • origin = origin →
      deriv (fun t => w ((g * B t) • origin)) 0 = M (L v) := fun {B v} hB h0 => by
    have h1 : HasDerivAt (fun t => g • (B t • origin)) (L v) 0 := by
      have h2 : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L (B 0 • origin) := by rw [h0]; exact hLd
      exact h2.comp_hasDerivAt (0 : ℝ) hB
    have h3 : HasFDerivAt w M (g • (B 0 • origin)) := by rw [h0, hgo]; exact hw.hasFDerivAt
    simp only [mul_smul]
    exact (h3.comp_hasDerivAt (0 : ℝ) h1).deriv
  have hb0 : boost₂ 0 • origin = origin ∧ boost₃ 0 • origin = origin := by
    constructor <;> rw [smul_origin] <;> funext m <;> fin_cases m <;>
      simp [boost₂, boost₃, QOU.Core.PoincareOrigin.rowNorm, QOU.Core.PoincareOrigin.originNum, slMk_entries, origin]
  rw [hboost hasDerivAt_boost.1 hb0.1, hboost hasDerivAt_boost.2 hb0.2] at hor
  have hk : a * N (L (Pi.single 2 1)) 0 = 1 := by
    have := hN0 _ hc
    rwa [map_smul] at this
  have hz : M (L (Pi.single 2 1)) = 0 := by
    have h1 : HasDerivAt (fun x => w (F x • origin)) (M (a • L (Pi.single 2 1))) x₀ := hw.hasFDerivAt.comp_hasDerivAt x₀ hc
    have h2 := h1.unique ((hasDerivAt_const x₀ (0 : ℂ)).congr_of_eventuallyEq hwc)
    rw [map_smul] at h2
    exact (smul_eq_zero.1 h2).resolve_left ha0.ne'
  have hk0 : 0 < N (L (Pi.single 2 1)) 0 := by
    by_contra h0
    push_neg at h0
    nlinarith [mul_nonneg ha0.le (neg_nonneg.2 h0)]
  have hdet : (N.comp L).det = N.det * L.det := LinearMap.det_comp _ _
  have hpos : 0 < (N.comp L).det := by
    rw [det_fin_three_apply]
    simp only [ContinuousLinearMap.comp_apply, hN1, hN2, hz, Complex.zero_re, Complex.zero_im]
    have h1 : (star (M (L (Pi.single 0 1))) * M (L (Pi.single 1 1))).im = (M (L (Pi.single 0 1))).re * (M (L (Pi.single 1 1))).im -
        (M (L (Pi.single 1 1))).re * (M (L (Pi.single 0 1))).im := by simp; ring
    rw [h1] at hor
    have := mul_pos hk0 hor
    linarith
  rw [hdet] at hpos
  exact pos_of_mul_pos_left hpos hL.le

end QOU.HyperbolicVolume.Neumann
