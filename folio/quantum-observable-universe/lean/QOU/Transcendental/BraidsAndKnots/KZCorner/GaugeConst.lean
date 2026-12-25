import QOU.Transcendental.BraidsAndKnots.KZCorner.AnalyticAtInverseMul
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 8 of 9: `gauge_const`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_const
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **One-variable asymptotic uniqueness.** A germ `U` holomorphic at `0` which equals
`t^X C t^{−X}` along a real segment `(0, δ)` is the constant `C`, and `C` commutes with `X`. -/
theorem gauge_const {X : R} (hX : ∀ k : ℕ, 0 < k → Function.Injective (indicial X k))
    {U : ℂ → R} (hU : AnalyticAt ℂ U 0) {C : R} {δ : ℝ} (hδ : 0 < δ)
    (h : ∀ t : ℝ, 0 < t → t < δ → U t = cpowA X t * C * cpowA (-X) t) :
    C = U 0 ∧ Commute X (U 0) := by
  set g : ℂ → R := fun z => z • deriv U z - (X * U z - U z * X) with hg
  have hgan : AnalyticAt ℂ g 0 :=
    (analyticAt_id.smul hU.deriv).sub ((analyticAt_const.mul hU).sub (hU.mul analyticAt_const))
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hU.eventually_analyticAt
  have hgt : ∀ t : ℝ, 0 < t → t < δ → t < r → g t = 0 := by
    intro t ht htδ htr
    have hslit : (t : ℂ) ∈ Complex.slitPlane := Complex.ofReal_mem_slitPlane.mpr ht
    have h1 := hasDerivAt_comp_ofReal (hasDerivAt_conj X C hslit)
    have hev : (fun s : ℝ => U s) =ᶠ[𝓝 t] fun s : ℝ => cpowA X s * C * cpowA (-X) s := by
      filter_upwards [Ioo_mem_nhds ht htδ] with s hs
      exact h s hs.1 hs.2
    have hUt : AnalyticAt ℂ U t := hball (ofReal_mem_ball ht htr)
    have h2 := hasDerivAt_comp_ofReal hUt.differentiableAt.hasDerivAt
    have hd := h2.unique (h1.congr_of_eventuallyEq hev)
    have ht0 : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht.ne'
    simp only [hg, hd, smul_smul, mul_inv_cancel₀ ht0, one_smul, h t ht htδ, sub_self]
  have hfreq : ∃ᶠ z in 𝓝[≠] (0 : ℂ), g z = 0 := by
    have hT : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[>] 0) (𝓝[≠] 0) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
      · have := (Complex.continuous_ofReal.tendsto (0 : ℝ)).mono_left
          (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
        simpa using this
      · filter_upwards [self_mem_nhdsWithin] with t ht
        exact Complex.ofReal_ne_zero.mpr (ne_of_gt ht)
    apply hT.frequently
    apply Eventually.frequently
    filter_upwards [Ioo_mem_nhdsGT (lt_min hδ hr)] with t ht
    exact hgt t ht.1 (ht.2.trans_le (min_le_left _ _)) (ht.2.trans_le (min_le_right _ _))
  have hev0 : ∀ᶠ z in 𝓝 (0 : ℂ), g z = 0 := hgan.frequently_zero_iff_eventually_zero.mp hfreq
  have hKe : ∀ᶠ z in 𝓝 (0 : ℂ),
      z • deriv U z + U z * X = (fun _ : ℂ => X) z * U z := by
    filter_upwards [hev0] with z hz
    have e : z • deriv U z = X * U z - U z * X := sub_eq_zero.mp hz
    rw [e]; abel
  have hcomm : U 0 * X = X * U 0 := by simpa using hKe.self_of_nhds
  have hHe : ∀ᶠ z in 𝓝 (0 : ℂ),
      z • deriv (fun _ : ℂ => U 0) z + U 0 * X = (fun _ : ℂ => X) z * U 0 :=
    Eventually.of_forall fun z => by simp [hcomm]
  have hUe : U =ᶠ[𝓝 0] fun _ => U 0 :=
    eventuallyEq_of_gauge hX hU analyticAt_const continuousAt_const rfl hKe hHe rfl
  have hXU : Commute X (U 0) := hcomm.symm
  refine ⟨?_, hXU⟩
  obtain ⟨ε, hε, hεb⟩ := Metric.mem_nhds_iff.mp hUe
  set t : ℝ := min ε δ / 2 with htdef
  have ht : 0 < t := by positivity
  have htε : t < ε := by have := min_le_left ε δ; simp only [htdef]; linarith
  have htδ : t < δ := by have := min_le_right ε δ; simp only [htdef]; linarith
  have hU0t : U 0 = cpowA X t * C * cpowA (-X) t := (hεb (ofReal_mem_ball ht htε)).symm.trans
    (h t ht htδ)
  have hPU : Commute (cpowA X t) (U 0) := commute_cpowA hXU t
  have e1 := cpowA_neg_mul_cpowA X (t : ℂ)
  calc C = (cpowA (-X) t * cpowA X t) * C * (cpowA (-X) t * cpowA X t) := by
        rw [e1, one_mul, mul_one]
    _ = cpowA (-X) t * (cpowA X t * C * cpowA (-X) t) * cpowA X t := by simp only [mul_assoc]
    _ = cpowA (-X) t * cpowA X t * U 0 := by rw [← hU0t, mul_assoc, ← hPU.eq, ← mul_assoc]
    _ = U 0 := by rw [e1, one_mul]

end QOU.KZ.KZCorner
