import QOU.Transcendental.MathlibExt.ArgumentPrinciple.CircleIntegralLogDerivEqZeroOfAnalyticOnNhd
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 5 of 9: `residue_logDeriv_eq_order`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 residue_logDeriv_eq_order
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Residue of the logarithmic derivative = order** (the local argument
principle). For `f` meromorphic at `w` with finite order `n = ord_w f`, and all
sufficiently small circles `C(w,r)` avoiding other zeros/poles, the small-circle
average of `f'/f` recovers the integer order:
`(2πi)⁻¹ ∮_{C(w,r)} logDeriv f = n`.

Reason: near `w`, `f(z) = (z-w)^n·g(z)` with `g` analytic and nonvanishing
(`meromorphicOrderAt_eq_int_iff`), so `logDeriv f = n/(z-w) + logDeriv g`; the
analytic `logDeriv g` integrates to `0` (Cauchy), and `∮ (z-w)⁻¹ = 2πi`
(`circleIntegral_sub_center_inv_smul_of_differentiable_on_off_countable`), leaving
`n`. Mathlib has BOTH ingredients but not this composition.

**PROVED (sorry-free).** The factorization core is now discharged from the standard
argument-principle hypotheses: `f` meromorphic at `w`, analytic and nonvanishing on
the punctured open neighborhood `U \ {w}` of the closed disc. These are exactly the
hypotheses a real argument-principle setup provides; the earlier pointwise-`hsmall`
formulation was too weak to build an OPEN-neighborhood factor (an open `U ⊇
closedBall w r` necessarily reaches points outside the disc, where a pointwise-order
hypothesis says nothing), so it is replaced here by the honest `AnalyticOnNhd`/
no-other-zeros pair. -/
theorem residue_logDeriv_eq_order {f : ℂ → ℂ} {w : ℂ} {r : ℝ} {n : ℤ} {U : Set ℂ}
    (hf : MeromorphicAt f w) (hr : 0 < r)
    (hU_open : IsOpen U) (hball_sub : Metric.closedBall w r ⊆ U)
    (horder : meromorphicOrderAt f w = (n : WithTop ℤ))
    (hfU : AnalyticOnNhd ℂ f (U \ {w}))
    (hfne : ∀ z ∈ U, z ≠ w → f z ≠ 0) :
    (2 * (Real.pi : ℂ) * Complex.I)⁻¹ * (∮ z in C(w, r), logDeriv f z) = (n : ℂ) := by
  -- === The analytic core: global factorization `f = (·-w)^n·g` on `U`, now PROVED. ===
  -- From `meromorphicOrderAt f w = n` (`meromorphicOrderAt_eq_int_iff` supplies the
  -- germ `f = (·-w)^n • g₀` in `𝓝[≠] w`) together with `hfU` (analytic away from `w`)
  -- and `hfne` (no other zeros), build the single nonvanishing analytic factor
  -- `g := (·-w)^(-n)·f` off `w`, patched to `g₀ w` at `w`. It agrees with the germ
  -- `g₀` on a full neighborhood of `w` (removable singularity), giving analyticity at
  -- `w`; away from `w` it is a product of analytic nonvanishing factors.
  obtain ⟨g, hg_an, hg_ne, hf_eq⟩ :
      ∃ (g : ℂ → ℂ), AnalyticOnNhd ℂ g U ∧ (∀ z ∈ U, g z ≠ 0) ∧
        Set.EqOn f (fun z => (z - w) ^ n * g z) (U \ {w}) := by
    obtain ⟨g₀, hg₀_an, hg₀_ne, hg₀_eq⟩ := (meromorphicOrderAt_eq_int_iff hf).mp horder
    set G : ℂ → ℂ := Function.update (fun z => (z - w) ^ (-n) * f z) w (g₀ w) with hG
    have hGaway : ∀ z, z ≠ w → G z = (z - w) ^ (-n) * f z := by
      intro z hz; rw [hG, Function.update_of_ne hz]
    have hGw : G w = g₀ w := by rw [hG, Function.update_self]
    refine ⟨G, ?_, ?_, ?_⟩
    · -- `AnalyticOnNhd ℂ G U`
      intro z hz
      by_cases hzw : z = w
      · -- at `w`: `G =ᶠ[𝓝 w] g₀`, and `g₀` is analytic at `w`
        have hpunc : G =ᶠ[𝓝[≠] w] g₀ := by
          filter_upwards [hg₀_eq, self_mem_nhdsWithin] with x hx hxne
          have hxw : x ≠ w := hxne
          rw [hGaway x hxw, hx]
          show (x - w) ^ (-n) * ((x - w) ^ n * g₀ x) = g₀ x
          rw [← mul_assoc, ← zpow_add₀ (sub_ne_zero.2 hxw), neg_add_cancel, zpow_zero, one_mul]
        have hEq : G =ᶠ[𝓝 w] g₀ := eventuallyEq_nhds_of_eventuallyEq_nhdsNE hpunc hGw
        rw [hzw]
        exact (analyticAt_congr hEq).mpr hg₀_an
      · -- away from `w`: product of analytic factors
        have hUz : z ∈ U \ {w} := ⟨hz, by simpa using hzw⟩
        have hfz : AnalyticAt ℂ f z := hfU z hUz
        have hne_nhds : G =ᶠ[𝓝 z] (fun x => (x - w) ^ (-n) * f x) := by
          have hmem : {w}ᶜ ∈ 𝓝 z := isClosed_singleton.isOpen_compl.mem_nhds (by simpa using hzw)
          filter_upwards [hmem] with x hx
          exact hGaway x (by simpa using hx)
        rw [analyticAt_congr hne_nhds]
        have hbase : AnalyticAt ℂ (fun x : ℂ => x - w) z := analyticAt_id.sub analyticAt_const
        exact (AnalyticAt.fun_zpow hbase (sub_ne_zero.2 hzw)).mul hfz
    · -- nonvanishing on `U`
      intro z hz
      by_cases hzw : z = w
      · rw [hzw, hGw]; exact hg₀_ne
      · rw [hGaway z hzw]
        exact mul_ne_zero (zpow_ne_zero _ (sub_ne_zero.2 hzw)) (hfne z hz hzw)
    · -- factorization on `U \ {w}`
      intro z hz
      have hzw : z ≠ w := by simpa using hz.2
      show f z = (z - w) ^ n * G z
      rw [hGaway z hzw, ← mul_assoc, ← zpow_add₀ (sub_ne_zero.2 hzw), add_neg_cancel, zpow_zero,
        one_mul]
  -- === Everything below is sorry-free: the three bricks assembled. ===
  have hg_an_cb : AnalyticOnNhd ℂ g (Metric.closedBall w r) := hg_an.mono hball_sub
  have hg_ne_cb : ∀ z ∈ Metric.closedBall w r, g z ≠ 0 := fun z hz => hg_ne z (hball_sub hz)
  have hopen : IsOpen (U \ {w}) := hU_open.sdiff isClosed_singleton
  have hsphere_ne : ∀ z ∈ Metric.sphere w r, z ≠ w := by
    intro z hz h
    rw [h, Metric.mem_sphere, dist_self] at hz
    exact hr.ne' hz.symm
  -- The integrand splits on the sphere: `logDeriv f = n·(z-w)⁻¹ + logDeriv g`.
  have hEqOn : Set.EqOn (logDeriv f)
      (fun z => (n : ℂ) * (z - w)⁻¹ + logDeriv g z) (Metric.sphere w r) := by
    intro z hz
    have hzU : z ∈ U := hball_sub (Metric.sphere_subset_closedBall hz)
    have hzw : z ≠ w := hsphere_ne z hz
    have hmem : z ∈ U \ {w} := ⟨hzU, by simpa using hzw⟩
    have hev : f =ᶠ[nhds z] fun ζ => (ζ - w) ^ n * g ζ :=
      hf_eq.eventuallyEq_of_mem (hopen.mem_nhds hmem)
    have hgz : DifferentiableAt ℂ g z := (hg_an z hzU).differentiableAt
    have hgnz : g z ≠ 0 := hg_ne z hzU
    have step : logDeriv f z = logDeriv (fun ζ => (ζ - w) ^ n * g ζ) z := by
      unfold logDeriv
      rw [Pi.div_apply, Pi.div_apply, hev.deriv_eq, hev.eq_of_nhds]
    rw [step]
    exact logDeriv_zpow_sub_mul_split hzw hgz hgnz
  -- Both pieces are circle-integrable (continuous on the sphere).
  have hInt1 : CircleIntegrable (fun z => (n : ℂ) * (z - w)⁻¹) w r := by
    apply ContinuousOn.circleIntegrable hr.le
    apply continuousOn_const.mul
    apply ContinuousOn.inv₀ (continuousOn_id.sub continuousOn_const)
    intro z hz
    exact sub_ne_zero.2 (hsphere_ne z hz)
  have hlogA : AnalyticOnNhd ℂ (logDeriv g) (Metric.closedBall w r) := by
    have hd := (hg_an_cb.deriv).div hg_an_cb hg_ne_cb
    exact hd
  have hInt2 : CircleIntegrable (logDeriv g) w r :=
    ContinuousOn.circleIntegrable hr.le
      (hlogA.continuousOn.mono Metric.sphere_subset_closedBall)
  -- Compute the split integral: Cauchy term gives `n·2πi`, Goursat term gives `0`.
  have hint : (∮ z in C(w, r), ((n : ℂ) * (z - w)⁻¹ + logDeriv g z))
      = (n : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
    rw [circleIntegral.integral_add hInt1 hInt2,
      circleIntegral.integral_const_mul, circleIntegral.integral_sub_center_inv w hr.ne',
      circleIntegral_logDeriv_eq_zero_of_analyticOnNhd hr.le hg_an_cb hg_ne_cb, add_zero]
  rw [circleIntegral.integral_congr hr.le hEqOn, hint,
    mul_comm (n : ℂ) (2 * (Real.pi : ℂ) * Complex.I), ← mul_assoc,
    inv_mul_cancel₀ two_pi_I_ne_zero', one_mul]

end ArgumentPrinciple
