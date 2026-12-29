import QOU.Transcendental.MathlibExt.HelicityManifold.IntegralGradCurl
import QOU.Transcendental.MathlibExt.HelicityManifold.StripVolume
import QOU.Transcendental.MathlibExt.HelicityManifold.SmallNearWall
import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral

/-!
# A curl that is tangent to the wall of a half space is orthogonal to gradients

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`. The
function `h` need not be zero on the wall: it is multiplied by functions of the first coordinate
that are zero near the wall. The error is an integral over a slab of width `2/n` of a function with
the bound `C n ε`, because the first component of the curl is zero on the wall.

Archimedean step: T3 `setIntegral_grad_half`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open MathlibExt.ArnoldSphere MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- `∫ Y · ∇h = 0` over the open half space, for a field `Y` that is a curl in the half space, that
is continuous up to the wall and tangent to it, and for a function `h` with compact support that may
meet the wall. -/
theorem setIntegral_grad_half {T K : Set V3} (hT : ∃ O, IsOpen O ∧ T = O ∩ {u | 0 ≤ u 0})
    (hK : IsCompact K) (hKT : K ⊆ T) {a Y G : V3 → V3} {h : V3 → ℝ}
    (ha : ContDiffOn ℝ 1 a T) (hh : ContDiffOn ℝ 2 h T) (h0 : ∀ x ∉ K, h x = 0)
    (hY : ContinuousOn Y T) (hYa : ∀ u ∈ T, 0 < u 0 → Y u = curlE a u)
    (hY0 : ∀ u ∈ T, u 0 = 0 → Y u 0 = 0) (hG : ContinuousOn G T) (hG0 : ∀ x ∉ K, G x = 0)
    (hGh : ∀ u ∈ T, 0 < u 0 → ∀ i, G u i = fderiv ℝ h u (ee i)) :
    ∫ u in T, ∑ i, Y u i * G u i = 0 := by
  obtain ⟨O, hO, rfl⟩ := hT
  have hw : IsOpen {u : V3 | 0 < u 0} := isOpen_lt continuous_const (by fun_prop)
  let U : Set V3 := O ∩ {u | 0 < u 0}
  have hU : IsOpen U := hO.inter hw
  have hUT : U ⊆ O ∩ {u | 0 ≤ u 0} := fun u hu =>
    ⟨hu.1, show (0 : ℝ) ≤ u 0 from le_of_lt hu.2⟩
  have hTm : MeasurableSet (O ∩ {u : V3 | 0 ≤ u 0}) :=
    hO.measurableSet.inter (isClosed_le continuous_const (by fun_prop)).measurableSet
  -- the wall has measure zero
  have hae : (O ∩ {u : V3 | 0 ≤ u 0} : Set V3) =ᵐ[volume] U := ae_eq_wall O
  let P : V3 → ℝ := fun u => ∑ i, Y u i * G u i
  have hYi : ∀ i, ContinuousOn (fun u => Y u i) (O ∩ {u | 0 ≤ u 0}) := fun i =>
    (EuclideanSpace.proj i : V3 →L[ℝ] ℝ).continuous.comp_continuousOn hY
  have hGi : ∀ i, ContinuousOn (fun u => G u i) (O ∩ {u | 0 ≤ u 0}) := fun i =>
    (EuclideanSpace.proj i : V3 →L[ℝ] ℝ).continuous.comp_continuousOn hG
  have hP : ContinuousOn P K :=
    (continuousOn_finset_sum _ fun i _ => (hYi i).mul (hGi i)).mono hKT
  have hP0 : ∀ u ∉ K, P u = 0 := fun u hu => by simp [P, hG0 u hu]
  let W : V3 → ℝ := fun u => h u * Y u 0
  have hW : ContinuousOn W K := ((hh.continuousOn).mul (hYi 0)).mono hKT
  have hW0 : ∀ u ∉ K, W u = 0 := fun u hu => by simp [W, h0 u hu]
  -- the integral with a cutoff
  have key : ∀ n : ℕ, (∫ u in U, cut n (u 0) * P u) + ∫ u in U, deriv (cut n) (u 0) * W u = 0 :=
    fun n => by
    let hn : V3 → ℝ := fun u => cut n (u 0) * h u
    let Kn : Set V3 := K ∩ {u | (1 : ℝ) / (n + 1) ≤ u 0}
    have hpn : (0 : ℝ) < 1 / (n + 1) := by positivity
    have hKn : IsCompact Kn := hK.inter_right (isClosed_le continuous_const (by fun_prop))
    have hKnU : Kn ⊆ U := fun u hu => ⟨(hKT hu.1).1, hpn.trans_le hu.2⟩
    have hc : ContDiff ℝ 2 fun u : V3 => cut n (u 0) :=
      (contDiff_cut n).comp (EuclideanSpace.proj (0 : Fin 3) : V3 →L[ℝ] ℝ).contDiff
    have hn2 : ContDiffOn ℝ 2 hn U := hc.contDiffOn.mul (hh.mono hUT)
    have hn0 : ∀ u ∉ Kn, hn u = 0 := fun u hu => by
      by_cases huK : u ∈ K
      · have : u 0 < 1 / (n + 1) := not_le.1 fun h => hu ⟨huK, h⟩
        have h1 : cut n (u 0) = 0 := by
          refine Real.smoothTransition.zero_of_nonpos ?_
          have h2 := this.le
          rw [le_div_iff₀ (by positivity)] at h2
          linarith
        simp only [hn, h1, zero_mul]
      · simp only [hn, h0 u huK, mul_zero]
    have hz := setIntegral_grad_curl hU hKn hKnU (ha.mono hUT) hn2 hn0
    have e : EqOn (fun u => ∑ i, curlE a u i * fderiv ℝ hn u (ee i))
        (fun u => cut n (u 0) * P u + deriv (cut n) (u 0) * W u) U := fun u hu => by
      have d1 : HasFDerivAt (fun u : V3 => cut n (u 0))
          (deriv (cut n) (u 0) • (EuclideanSpace.proj (0 : Fin 3) : V3 →L[ℝ] ℝ)) u :=
        (((contDiff_cut n).differentiable (by norm_num)) _).hasDerivAt.comp_hasFDerivAt u
          (EuclideanSpace.proj (0 : Fin 3) : V3 →L[ℝ] ℝ).hasFDerivAt
      have d2 : HasFDerivAt h (fderiv ℝ h u) u :=
        (((hh.mono hUT).contDiffAt (hU.mem_nhds hu)).differentiableAt (by norm_num)).hasFDerivAt
      have d3 : ∀ i, fderiv ℝ hn u (ee i) =
          cut n (u 0) * G u i + h u * (deriv (cut n) (u 0) * (ee i : V3) 0) := fun i => by
        refine (congrArg (fun T => T (ee i)) (d1.mul d2).fderiv).trans ?_
        rw [hGh u (hUT hu) hu.2]
        rfl
      simp only [d3, ← hYa u (hUT hu) hu.2, P, W, Fin.sum_univ_three]
      have t0 : (ee 0 : V3) 0 = 1 := by simp [ee]
      have t1 : (ee 1 : V3) 0 = 0 := by simp [ee]
      have t2 : (ee 2 : V3) 0 = 0 := by simp [ee]
      rw [t0, t1, t2]
      ring
    rw [setIntegral_congr_fun hU.measurableSet e, integral_add] at hz
    · exact hz
    · exact integrableOn_cut hK ((contDiff_cut n).continuous) hP hP0
    · exact integrableOn_cut hK
        ((contDiff_cut n).continuous_deriv (by norm_num)) hW hW0
  have l1 : Tendsto (fun n => ∫ u in U, cut n (u 0) * P u) atTop (𝓝 (∫ u in U, P u)) :=
    tendsto_cut_integral hK hU.measurableSet (fun u hu => hu.2) hP hP0
  have l2 : Tendsto (fun n => ∫ u in U, deriv (cut n) (u 0) * W u) atTop (𝓝 0) :=
    tendsto_deriv_cut_integral hK hU.measurableSet (fun u hu => hu.2) (fun u hu => (hKT hu).2) hW
      hW0 fun u hu h => by simp only [W, hY0 u (hKT hu) h, mul_zero]
  have l3 := tendsto_nhds_unique (tendsto_const_nhds.congr fun n => (key n).symm) (l1.add l2)
  rw [setIntegral_congr_set hae]
  simpa using l3.symm

end MathlibExt.HelicityManifold
