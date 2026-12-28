import QOU.Transcendental.MathlibExt.HelicityManifold.IntegralDerivZero

/-!
# Integration by parts for the curl, on an open set of `ℝ³`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T3 `setIntegral_curl_pair`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open MathlibExt.ArnoldSphere MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- `∫ (curl a · b - a · curl b) = 0`, for `C¹` fields on the open set `U`, if `b` is zero outside a
compact subset of `U`. -/
theorem setIntegral_curl_pair {U K : Set V3} (hU : IsOpen U) (hK : IsCompact K) (hKU : K ⊆ U)
    {a b : V3 → V3} (ha : ContDiffOn ℝ 1 a U) (hb : ContDiffOn ℝ 1 b U) (h0 : ∀ x ∉ K, b x = 0) :
    ∫ x in U, ((∑ i, curlE a x i * b x i) - ∑ i, a x i * curlE b x i) = 0 := by
  have hc : ∀ i j, ContDiffOn ℝ 1 (fun x => a x i * b x j) U := fun i j =>
    ((contDiffOn_piLp 2).1 ha i).mul ((contDiffOn_piLp 2).1 hb j)
  have hz : ∀ i j, ∀ x ∉ K, a x i * b x j = 0 := fun i j x hx => by simp [h0 x hx]
  -- the components of `a × b`
  let F : Fin 3 → V3 → ℝ := ![fun x => a x 1 * b x 2 - a x 2 * b x 1,
    fun x => a x 2 * b x 0 - a x 0 * b x 2, fun x => a x 0 * b x 1 - a x 1 * b x 0]
  have hF : ∀ k, ContDiffOn ℝ 1 (F k) U := fun k => by
    fin_cases k
    exacts [(hc 1 2).sub (hc 2 1), (hc 2 0).sub (hc 0 2), (hc 0 1).sub (hc 1 0)]
  have hF0 : ∀ k, ∀ x ∉ K, F k x = 0 := fun k x hx => by
    fin_cases k
    exacts [by simp [F, h0 x hx], by simp [F, h0 x hx], by simp [F, h0 x hx]]
  have hI : ∀ k, IntegrableOn (fun x => fderiv ℝ (F k) x (ee k)) U := fun k => by
    have hz : ∀ x ∉ K, F k =ᶠ[𝓝 x] fun _ => 0 := fun x hx =>
      (hK.isClosed.isOpen_compl.eventually_mem hx).mono (hF0 k)
    have h1 : ContDiff ℝ 1 (F k) := contDiff_iff_contDiffAt.2 fun x => by
      by_cases hx : x ∈ K
      · exact (hF k).contDiffAt (hU.mem_nhds (hKU hx))
      · exact contDiffAt_const.congr_of_eventuallyEq (hz x hx)
    have h2 : Continuous fun x => fderiv ℝ (F k) x (ee k) :=
      (h1.continuous_fderiv one_ne_zero).clm_apply continuous_const
    exact (h2.integrable_of_hasCompactSupport
      ((HasCompactSupport.intro hK (hF0 k)).fderiv_apply (𝕜 := ℝ) (ee k))).integrableOn
  have hsum : ∫ x in U, ∑ k, fderiv ℝ (F k) x (ee k) = 0 := by
    rw [integral_finset_sum _ fun k _ => hI k]
    exact Finset.sum_eq_zero fun k _ => setIntegral_fderiv_eq_zero hU hK hKU (hF k) (hF0 k) _
  rw [← hsum]
  refine setIntegral_congr_fun hU.measurableSet fun x hx => ?_
  have da : DifferentiableAt ℝ a x := (ha.contDiffAt (hU.mem_nhds hx)).differentiableAt one_ne_zero
  have db : DifferentiableAt ℝ b x := (hb.contDiffAt (hU.mem_nhds hx)).differentiableAt one_ne_zero
  have dai : ∀ i, HasFDerivAt (fun y => a y i) (fderiv ℝ (fun y => a y i) x) x := fun i =>
    ((((contDiffOn_piLp 2).1 ha i).contDiffAt (hU.mem_nhds hx)).differentiableAt
      one_ne_zero).hasFDerivAt
  have dbi : ∀ i, HasFDerivAt (fun y => b y i) (fderiv ℝ (fun y => b y i) x) x := fun i =>
    ((((contDiffOn_piLp 2).1 hb i).contDiffAt (hU.mem_nhds hx)).differentiableAt
      one_ne_zero).hasFDerivAt
  have hm : ∀ i j i' j' v, fderiv ℝ (fun y => a y i * b y j - a y i' * b y j') x v =
      a x i * fderiv ℝ b x v j + b x j * fderiv ℝ a x v i -
        (a x i' * fderiv ℝ b x v j' + b x j' * fderiv ℝ a x v i') := fun i j i' j' v => by
    have h := (((dai i).mul (dbi j)).sub ((dai i').mul (dbi j'))).fderiv
    refine (congrArg (fun T => T v) h).trans ?_
    simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.smul_apply, smul_eq_mul, fderiv_coord da, fderiv_coord db]
  rw [Fin.sum_univ_three, Fin.sum_univ_three, Fin.sum_univ_three]
  have e0 := hm 1 2 2 1 (ee 0)
  have e1 := hm 2 0 0 2 (ee 1)
  have e2 := hm 0 1 1 0 (ee 2)
  change _ = fderiv ℝ (fun y => a y 1 * b y 2 - a y 2 * b y 1) x (ee 0) +
    fderiv ℝ (fun y => a y 2 * b y 0 - a y 0 * b y 2) x (ee 1) +
    fderiv ℝ (fun y => a y 0 * b y 1 - a y 1 * b y 0) x (ee 2)
  rw [e0, e1, e2]
  change (pd a 1 2 x - pd a 2 1 x) * b x 0 + (pd a 2 0 x - pd a 0 2 x) * b x 1 +
    (pd a 0 1 x - pd a 1 0 x) * b x 2 - (a x 0 * (pd b 1 2 x - pd b 2 1 x) +
    a x 1 * (pd b 2 0 x - pd b 0 2 x) + a x 2 * (pd b 0 1 x - pd b 1 0 x)) = _
  unfold pd
  ring

end MathlibExt.HelicityManifold
