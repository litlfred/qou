import QOU.Transcendental.MathlibExt.HelicityManifold.IntegralCurlPair
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# A curl is orthogonal to the gradients with compact support, on an open set of `ℝ³`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T3 `setIntegral_grad_curl`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open MathlibExt.ArnoldSphere MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- `∫ curl a · ∇h = 0`, for a `C¹` field `a` and a `C²` function `h` on the open set `U`, if `h` is
zero outside a compact subset of `U`. -/
theorem setIntegral_grad_curl {U K : Set V3} (hU : IsOpen U) (hK : IsCompact K) (hKU : K ⊆ U)
    {a : V3 → V3} {h : V3 → ℝ} (ha : ContDiffOn ℝ 1 a U) (hh : ContDiffOn ℝ 2 h U)
    (h0 : ∀ x ∉ K, h x = 0) :
    ∫ x in U, ∑ i, curlE a x i * fderiv ℝ h x (ee i) = 0 := by
  let b : V3 → V3 := fun x => !₂[fderiv ℝ h x (ee 0), fderiv ℝ h x (ee 1), fderiv ℝ h x (ee 2)]
  have hbi : ∀ i x, b x i = fderiv ℝ h x (ee i) := fun i x => by fin_cases i <;> rfl
  have hD : ContDiffOn ℝ 1 (fderiv ℝ h) U := hh.fderiv_of_isOpen hU (by norm_num)
  have hb : ContDiffOn ℝ 1 b U := (contDiffOn_piLp 2).2 fun i =>
    (hD.clm_apply contDiffOn_const).congr fun x _ => hbi i x
  have hb0 : ∀ x ∉ K, b x = 0 := fun x hx => by
    have h1 : h =ᶠ[𝓝 x] fun _ => 0 := (hK.isClosed.isOpen_compl.eventually_mem hx).mono h0
    ext i
    rw [hbi, h1.fderiv_eq]
    simp
  rw [← setIntegral_curl_pair hU hK hKU ha hb hb0]
  refine setIntegral_congr_fun hU.measurableSet fun x hx => ?_
  have hx2 : ContDiffAt ℝ 2 h x := hh.contDiffAt (hU.mem_nhds hx)
  have db : DifferentiableAt ℝ b x := (hb.contDiffAt (hU.mem_nhds hx)).differentiableAt one_ne_zero
  have dD : DifferentiableAt ℝ (fderiv ℝ h) x :=
    (hD.contDiffAt (hU.mem_nhds hx)).differentiableAt one_ne_zero
  have hpd : ∀ j k, pd b j k x = fderiv ℝ (fderiv ℝ h) x (ee j) (ee k) := fun j k => by
    rw [pd, ← fderiv_coord db k]
    simp only [hbi]
    have h2 := (dD.hasFDerivAt.clm_apply (hasFDerivAt_const (ee k : V3) x)).fderiv
    rw [h2]
    simp
  have hsym : ∀ j k, pd b j k x = pd b k j x := fun j k => by
    rw [hpd, hpd]
    exact (hx2.isSymmSndFDerivAt (by simp)).eq _ _
  have hc : ∀ i, curlE b x i = 0 := fun i => by
    fin_cases i
    exacts [sub_eq_zero.2 (hsym 1 2), sub_eq_zero.2 (hsym 2 0), sub_eq_zero.2 (hsym 0 1)]
  simp only [hc, hbi, mul_zero, Finset.sum_const_zero, sub_zero]

end MathlibExt.HelicityManifold
