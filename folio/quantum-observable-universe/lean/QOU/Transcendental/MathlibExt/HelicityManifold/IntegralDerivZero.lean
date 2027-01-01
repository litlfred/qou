import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl.FderivCoord

/-!
# A derivative of a function with compact support has integral zero, on an open set

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T3 `setIntegral_fderiv_eq_zero`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.HelicityManifold

/-- A function that is `C¹` on the open set `U` and zero outside a compact subset of `U` is `C¹` on
the whole space, and the integral of each of its derivatives over `U` is zero. -/
theorem setIntegral_fderiv_eq_zero {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] [FiniteDimensional ℝ E] {μ : Measure E}
    [μ.IsAddHaarMeasure] {U K : Set E} (hU : IsOpen U) (hK : IsCompact K) (hKU : K ⊆ U)
    {F : E → ℝ} (hF : ContDiffOn ℝ 1 F U) (h0 : ∀ x ∉ K, F x = 0) (v : E) :
    ∫ x in U, fderiv ℝ F x v ∂μ = 0 := by
  have hz : ∀ x ∉ K, F =ᶠ[𝓝 x] fun _ => 0 := fun x hx =>
    (hK.isClosed.isOpen_compl.eventually_mem hx).mono h0
  have hF1 : ContDiff ℝ 1 F := contDiff_iff_contDiffAt.2 fun x => by
    by_cases hx : x ∈ K
    · exact hF.contDiffAt (hU.mem_nhds (hKU hx))
    · exact contDiffAt_const.congr_of_eventuallyEq (hz x hx)
  have hs : HasCompactSupport F := HasCompactSupport.intro hK h0
  have hD : Continuous fun x => fderiv ℝ F x v :=
    (hF1.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hDs : HasCompactSupport fun x => fderiv ℝ F x v := hs.fderiv_apply (𝕜 := ℝ) v
  have h1 := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (μ := μ) (f := fun _ => (1 : ℝ))
    (g := F) (v := v) (by simp) (by simpa using hD.integrable_of_hasCompactSupport hDs)
    (by simpa using hF1.continuous.integrable_of_hasCompactSupport hs) (fun x _ => differentiableAt_const _)
    (fun x _ => hF1.differentiable one_ne_zero x)
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero]
  · simpa using h1
  · intro x hx
    rw [(hz x fun h => hx (hKU h)).fderiv_eq]
    simp

end MathlibExt.HelicityManifold
