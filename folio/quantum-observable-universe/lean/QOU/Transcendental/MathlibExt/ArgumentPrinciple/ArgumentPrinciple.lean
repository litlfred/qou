import QOU.Transcendental.MathlibExt.ArgumentPrinciple.CircleIntegralSumSimplePoles
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 8 of 9: `argument_principle`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argument_principle
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **The argument principle.** For `f` meromorphic on the closed disc
`\overline B(c,R)`, analytic and nonvanishing off a finite set `S ⊆ B(c,R)` of
zeros/poles (`hfU`, `hfne` — the precise "no zeros or poles other than `S`, and none
on the boundary circle" hypotheses), the contour integral of `f'/f` counts the
interior divisor:
`(2πi)⁻¹ ∮_{C(c,R)} logDeriv f = Σ_{w∈S} ord_w f`,
where `S` enumerates the finitely many interior points where the divisor is nonzero.
Combined with `zeroCount_sub_poleCount_eq_sum_divisor`, the RHS is `#zeros − #poles`
with multiplicity.

**PROVED fully sorry-free** via the global Weierstrass factorization
`MeromorphicOn.extract_zeros_poles`: `f = (∏ᶠ_w (·-w)^{ord_w f}) · g` on the closed disc
with `g` analytic nonvanishing, so on the bounding circle
`logDeriv f = Σ_{w∈S} (ord_w f)·(·-w)⁻¹ + logDeriv g`. Integrating,
`∮_{C(c,R)} logDeriv f = Σ_{w∈S} (ord_w f)·2πi + 0`: each bare simple pole gives
`∮_{C(c,R)} (z-w)⁻¹ = 2πi` for every interior `w`
(`circleIntegral.integral_sub_inv_of_mem_ball` — off-centre, no deformation needed) and
the analytic remainder `logDeriv g` integrates to `0` by Cauchy–Goursat
(`circleIntegral_logDeriv_eq_zero_of_analyticOnNhd`). Multiplying by `(2πi)⁻¹` gives the
divisor sum. No contour deformation is used. -/
theorem argument_principle {f : ℂ → ℂ} {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hf : MeromorphicOn f (Metric.closedBall c R))
    (S : Finset ℂ)
    (hfU : AnalyticOnNhd ℂ f (Metric.closedBall c R \ (S : Set ℂ)))
    (hfne : ∀ z ∈ Metric.closedBall c R, z ∉ S → f z ≠ 0)
    (hS : (S : Set ℂ) =
      {z | z ∈ Metric.ball c R ∧ (MeromorphicOn.divisor f (Metric.closedBall c R)) z ≠ 0}) :
    (2 * (Real.pi : ℂ) * Complex.I)⁻¹ * (∮ z in C(c, R), logDeriv f z)
      = ((∑ w ∈ S, (MeromorphicOn.divisor f (Metric.closedBall c R)) w : ℤ) : ℂ) := by
  set U : Set ℂ := Metric.closedBall c R with hUdef
  set D : ℂ → ℤ := fun z => (MeromorphicOn.divisor f U) z with hDdef
  -- Each puncture interior.
  have hSball : ∀ w ∈ S, w ∈ Metric.ball c R := by
    intro w hw
    have : w ∈ {z | z ∈ Metric.ball c R ∧ (MeromorphicOn.divisor f U) z ≠ 0} :=
      hS ▸ Finset.mem_coe.mpr hw
    exact this.1
  -- U compact & connected.
  have hUcompact : IsCompact U := isCompact_closedBall c R
  have hUconn : IsConnected U :=
    (convex_closedBall c R).isConnected ⟨c, Metric.mem_closedBall_self hR.le⟩
  -- Divisor value 0 at analytic-nonvanishing points.
  have hD0 : ∀ z ∈ U, z ∉ S → D z = 0 := by
    intro z hzU hznS
    have haz : AnalyticAt ℂ f z := hfU z ⟨hzU, by simpa using hznS⟩
    have hne : f z ≠ 0 := hfne z hzU hznS
    have hord : meromorphicOrderAt f z = 0 := by
      rw [haz.meromorphicOrderAt_eq, analyticOrderAt_eq_zero.mpr (Or.inr hne)]; rfl
    show (MeromorphicOn.divisor f U) z = 0
    rw [hf.divisor_apply hzU, hord]; rfl
  -- Order ≠ ⊤ everywhere (from a boundary witness + connectedness).
  have horder_ne : ∀ u : U, meromorphicOrderAt f (u : ℂ) ≠ ⊤ := by
    have hz0dist : dist (c + (R : ℂ)) c = R := by
      rw [Complex.dist_eq, add_sub_cancel_left]; simp [abs_of_pos hR]
    have hz0U : (c + (R : ℂ)) ∈ U := by
      rw [hUdef, Metric.mem_closedBall, hz0dist]
    have hz0nS : (c + (R : ℂ)) ∉ S := by
      intro h; have := hSball _ h; rw [Metric.mem_ball, hz0dist] at this; exact lt_irrefl R this
    have hz0order : meromorphicOrderAt f (c + (R : ℂ)) ≠ ⊤ := by
      have haz : AnalyticAt ℂ f (c + (R : ℂ)) := hfU _ ⟨hz0U, by simpa using hz0nS⟩
      have hne : f (c + (R : ℂ)) ≠ 0 := hfne _ hz0U hz0nS
      rw [haz.meromorphicOrderAt_eq, analyticOrderAt_eq_zero.mpr (Or.inr hne)]
      simp
    exact (hf.exists_meromorphicOrderAt_ne_top_iff_forall hUconn).mp ⟨⟨_, hz0U⟩, hz0order⟩
  -- Divisor support finite.
  have hDsupp_fin : (MeromorphicOn.divisor f U).support.Finite :=
    (MeromorphicOn.divisor f U).finiteSupport hUcompact
  -- Global factorization `f = (∏ᶠ (·-u)^(ord u)) • g` on `U`.
  obtain ⟨g, hg_an, hg_ne, hfeq⟩ := hf.extract_zeros_poles horder_ne hDsupp_fin
  have hg_ne_cb : ∀ z ∈ U, g z ≠ 0 := fun z hz => hg_ne ⟨z, hz⟩
  -- The factor family is supported inside `S`.
  have hmulsub : Function.mulSupport (fun u => (fun x : ℂ => x - u) ^ (D u)) ⊆ (S : Set ℂ) := by
    intro u hu
    by_contra hnS
    apply hu
    have hDu : D u = 0 := by
      by_cases hUu : u ∈ U
      · exact hD0 u hUu hnS
      · exact (MeromorphicOn.divisor f U).apply_eq_zero_of_notMem hUu
    show (fun x : ℂ => x - u) ^ (D u) = 1
    rw [hDu]; funext x; simp
  -- Explicit Finset-product factorization.
  set P : ℂ → ℂ := fun z => ∏ u ∈ S, (z - u) ^ (D u) with hPdef
  set F : ℂ → ℂ := fun z => P z * g z with hFdef
  have hFeq : f =ᶠ[Filter.codiscreteWithin U] F := by
    have hRHS : ((∏ᶠ (u : ℂ), (fun x : ℂ => x - u) ^ (D u)) • g) = F := by
      funext z
      rw [Pi.smul_apply', smul_eq_mul, finprod_eq_prod_of_mulSupport_subset _ hmulsub,
        Finset.prod_apply]
      rfl
    rw [← hRHS]; exact hfeq
  -- Logarithmic derivative agrees on the bounding circle with the pole-sum + `logDeriv g`.
  have hEqOn : Set.EqOn (logDeriv f)
      (fun z => (∑ u ∈ S, (D u : ℂ) * (z - u)⁻¹) + logDeriv g z) (Metric.sphere c R) := by
    intro z hz
    have hzU : z ∈ U := by simpa only [hUdef] using Metric.sphere_subset_closedBall hz
    have hzdist : dist z c = R := by first | exact hz | simpa [Function.comp_def] using hz | (convert hz using 2 <;> simp [Function.comp_def])
    have hznS : z ∉ S := by
      intro h; have := hSball z h; rw [Metric.mem_ball, hzdist] at this; exact lt_irrefl R this
    have hzu : ∀ u ∈ S, z ≠ u := by
      intro u hu h; have := hSball u hu
      rw [Metric.mem_ball, ← h, hzdist] at this; exact lt_irrefl R this
    -- Differentiability / analyticity of the explicit factorization at `z`.
    have hgz : g z ≠ 0 := hg_ne_cb z hzU
    have hgdiff : DifferentiableAt ℂ g z := (hg_an z hzU).differentiableAt
    have hPeq : P = ∏ u ∈ S, (fun z : ℂ => (z - u) ^ (D u)) := by
      funext w; rw [hPdef, Finset.prod_apply]
    have hPdiff : DifferentiableAt ℂ P z := by
      rw [hPeq]
      exact DifferentiableAt.finset_prod
        (fun u hu => (differentiableAt_id.sub_const u).zpow (Or.inl (sub_ne_zero.2 (hzu u hu))))
    have hFana : AnalyticAt ℂ F z := by
      have hPana : AnalyticAt ℂ P z := by
        rw [hPeq]
        exact Finset.analyticAt_prod _
          (fun u hu => (analyticAt_id.sub analyticAt_const).zpow (sub_ne_zero.2 (hzu u hu)))
      exact hPana.mul (hg_an z hzU)
    -- `f =ᶠ[𝓝 z] F` at the boundary point `z`.
    have hfmero : MeromorphicAt f z := hf z hzU
    have hFmero : MeromorphicAt F z := hFana.meromorphicAt
    have hznotball : z ∉ Metric.ball c R := by
      rw [Metric.mem_ball, hzdist]; exact lt_irrefl R
    have hacc : AccPt z (Filter.principal U) := by
      rw [hUdef, accPt_principal_iff_nhdsWithin]
      have hbase : (nhdsWithin z (Metric.ball c R)).NeBot := by
        rw [← mem_closure_iff_nhdsWithin_neBot, closure_ball c hR.ne']
        exact hzU
      refine hbase.mono (nhdsWithin_mono z ?_)
      intro w hw
      exact ⟨Metric.ball_subset_closedBall hw, fun hwz => hznotball (hwz ▸ hw)⟩
    have hne1 : f =ᶠ[nhdsWithin z {z}ᶜ] F :=
      hfmero.eventuallyEq_nhdsNE_of_eventuallyEq_codiscreteWithin hFmero hzU hacc hFeq
    -- value equality via continuity
    have hval : f z = F z := by
      have hfcont : ContinuousAt f z :=
        (hfU z ⟨hzU, by simpa using hznS⟩).continuousAt
      have hFcont : ContinuousAt F z := hFana.continuousAt
      have h1 : Filter.Tendsto f (nhdsWithin z {z}ᶜ) (nhds (f z)) := hfcont.continuousWithinAt
      have h2 : Filter.Tendsto F (nhdsWithin z {z}ᶜ) (nhds (F z)) := hFcont.continuousWithinAt
      exact tendsto_nhds_unique h1 (h2.congr' hne1.symm)
    have hnhds : f =ᶠ[nhds z] F := eventuallyEq_nhds_of_eventuallyEq_nhdsNE hne1 hval
    have hstep : logDeriv f z = logDeriv F z := by
      unfold logDeriv
      rw [Pi.div_apply, Pi.div_apply, hnhds.deriv_eq, hnhds.eq_of_nhds]
    rw [hstep]
    -- logDeriv F z = (∑ ...) + logDeriv g z
    have hPz : P z ≠ 0 := by
      rw [hPdef]
      exact Finset.prod_ne_zero_iff.mpr (fun u hu => zpow_ne_zero _ (sub_ne_zero.2 (hzu u hu)))
    have hsplit : logDeriv F z = logDeriv P z + logDeriv g z := by
      rw [hFdef]; exact logDeriv_mul z hPz hgz hPdiff hgdiff
    rw [hsplit]
    -- logDeriv P z = ∑ u ∈ S, D u * (z - u)⁻¹
    have hlogP : logDeriv P z = ∑ u ∈ S, (D u : ℂ) * (z - u)⁻¹ := by
      rw [hPdef]
      rw [← Finset.prod_fn, logDeriv_prod (s := S) (f := fun u z => (z - u) ^ (D u)) (x := z)
        (fun u hu => zpow_ne_zero _ (sub_ne_zero.2 (hzu u hu)))
        (fun u hu => (differentiableAt_id.sub_const u).zpow (Or.inl (sub_ne_zero.2 (hzu u hu))))]
      refine Finset.sum_congr rfl (fun u hu => ?_)
      have hd : DifferentiableAt ℂ (fun x : ℂ => x - u) z := differentiableAt_id.sub_const u
      rw [logDeriv_fun_zpow hd (D u)]
      have hlz : logDeriv (fun x : ℂ => x - u) z = (z - u)⁻¹ := by
        have hd : deriv (fun x : ℂ => x - u) z = 1 := ((hasDerivAt_id z).sub_const u).deriv
        rw [logDeriv_apply, hd]; simp
      rw [hlz]
    rw [hlogP]
  -- Assemble the integral.
  have hIntSum : CircleIntegrable (fun z => ∑ u ∈ S, (D u : ℂ) * (z - u)⁻¹) c R :=
    circleIntegrable_sum_simple_poles hR.le S (fun u => (D u : ℂ)) hSball
  have hlogA : AnalyticOnNhd ℂ (logDeriv g) U := (hg_an.deriv).div hg_an hg_ne_cb
  have hIntLog : CircleIntegrable (logDeriv g) c R :=
    ContinuousOn.circleIntegrable hR.le
      (hlogA.continuousOn.mono (by simpa only [hUdef] using Metric.sphere_subset_closedBall))
  rw [circleIntegral.integral_congr hR.le hEqOn,
    circleIntegral.integral_add hIntSum hIntLog,
    circleIntegral_sum_simple_poles hR.le S (fun u => (D u : ℂ)) hSball,
    circleIntegral_logDeriv_eq_zero_of_analyticOnNhd hR.le
      (by simpa only [hUdef] using hg_an) (by simpa only [hUdef] using hg_ne_cb),
    add_zero, ← Finset.sum_mul,
    mul_comm (∑ u ∈ S, (D u : ℂ)) (2 * (Real.pi : ℂ) * Complex.I), ← mul_assoc,
    inv_mul_cancel₀ two_pi_I_ne_zero', one_mul, ← Int.cast_sum]

end ArgumentPrinciple
