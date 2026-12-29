import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.LaxEqConj
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsIsFundSolDifferentiableOn
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsRadius
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.HasDerivAtPsiAtCfg
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SmulKzFormOfCfg
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.PsiAtPermMover

/-!
# The monodromy of a mover near cluster size `0`

Let `D = κ Σ_{b x = b y} Ω_xy` be non-resonant with gauge `H`. For small clusters the monodromy `Y` of a mover
satisfies `Y H = H g`, where `g = P(π) U_0(1)` is the monodromy at cluster size `0`: `Y` is holomorphic in the size
`ε` (`exists_isFundSol_differentiableOn`) and satisfies the Lax equation, because `psiAt (cfg ε) π` and
`psiAt (cfg ε) 1` solve the same linear equation in `ε`.

Archimedean step: T3 `eventually_psiAt_eq_conj`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric General QOU.KZ.FuchsianFormal

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A} (μ : Mover b ζ)

/-- **The monodromy of a mover near cluster size `0`.** -/
theorem eventually_psiAt_eq_conj (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    (hb : IsClustering b ζ) (hD : NonResonant (κ • clusterSum b Ω)) {H : ℂ → A}
    (hH : AnalyticAt ℂ H 0) (hH0 : H 0 = 1)
    (hHe : ∀ᶠ z in 𝓝 (0 : ℂ),
      z • deriv H z + H z * radCoef b ζ Ω κ 0 = radCoef b ζ Ω κ z * H z)
    (hreg : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1, μ.path e t ∈ kzRegion N)
    {U₀ : ℝ → A} (hU₀ : IsFundSol (fun t => μ.coef Ω κ t 0) U₀)
    (hcomm : Commute (P μ.perm * U₀ 1) (κ • clusterSum b Ω)) :
    ∀ᶠ e : ℝ in 𝓝[>] 0, ∃ Y : A, psiAt P Ω κ (cfg b ζ e) μ.perm = Y * psiAt P Ω κ (cfg b ζ e) 1 ∧
      Y * H e = H e * (P μ.perm * U₀ 1) := by
  obtain ⟨r, hr, hc, hd⟩ := μ.exists_radius Ω κ
  obtain ⟨U, hU, hUd⟩ := exists_isFundSol_differentiableOn hc hd
  have h0r : (0 : ℂ) ∈ closedBall (0 : ℂ) r := mem_closedBall_self hr.le
  have hcoef0 : ContinuousOn (fun t => μ.coef Ω κ t 0) (Icc 0 1) :=
    hc.comp (f := fun t : ℝ => (t, (0 : ℂ))) (by fun_prop) fun t ht => ⟨ht, h0r⟩
  have hU0 : U 0 1 = U₀ 1 := linear_eqOn_of_hasDerivWithinAt hcoef0 (hU 0 h0r).2 hU₀.2
    ((hU 0 h0r).1.trans hU₀.1.symm) ⟨zero_le_one, le_rfl⟩
  set Y : ℂ → A := fun ε => P μ.perm * U ε 1 with hYdef
  have hY : AnalyticAt ℂ Y 0 :=
    analyticAt_const.mul (hUd.analyticAt (ball_mem_nhds 0 hr))
  have hY0 : Y 0 = P μ.perm * U₀ 1 := by rw [hYdef]; simp only [hU0]
  -- the factorisation, for small `e > 0`
  have hsmall : ∀ᶠ e : ℝ in 𝓝[>] 0, (e : ℂ) ∈ closedBall (0 : ℂ) r := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    exact nhdsWithin_le_nhds (this.eventually (closedBall_mem_nhds 0 hr))
  have hfac : ∀ᶠ e : ℝ in 𝓝[>] 0,
      psiAt P Ω κ (cfg b ζ e) μ.perm = Y e * psiAt P Ω κ (cfg b ζ e) 1 := by
    filter_upwards [hreg, hsmall, self_mem_nhdsWithin] with e h1 h2 h3
    exact psiAt_perm_mover μ hΩ κ (Complex.ofReal_ne_zero.2 (ne_of_gt h3)) h1 (hU _ h2)
  -- the Lax equation
  have hlax : ∀ᶠ e : ℝ in 𝓝[>] 0,
      (e : ℂ) • deriv Y e = radCoef b ζ Ω κ e * Y e - Y e * radCoef b ζ Ω κ e := by
    have hYan : ∀ᶠ e : ℝ in 𝓝[>] 0, AnalyticAt ℂ Y e := by
      have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
        Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
      exact nhdsWithin_le_nhds (this.eventually hY.eventually_analyticAt)
    filter_upwards [eventually_eventually_nhdsWithin.2 hfac, eventually_chamber hb, hYan,
      self_mem_nhdsWithin] with e h1 h2 h3 h4
    have he : (0 : ℝ) < e := h4
    have he0 : (e : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 he.ne'
    set W := kzFormOf Ω κ (cfg b ζ e) (fun x => (ζ x : ℂ)) with hW
    have hnhds : ∀ᶠ e' : ℝ in 𝓝 e,
        psiAt P Ω κ (cfg b ζ e') μ.perm = Y e' * psiAt P Ω κ (cfg b ζ e') 1 := by
      rwa [nhdsWithin_eq_nhds.2 (Ioi_mem_nhds he)] at h1
    have d1 := hasDerivAt_psiAt_cfg hΩ hP κ h2 μ.perm
    have d0 : HasDerivAt (fun e : ℝ => Y e) (deriv Y e) e := by
      simpa [Function.comp_def] using HasDerivAt.scomp e h3.differentiableAt.hasDerivAt
        (Complex.ofRealCLM.hasDerivAt (x := e))
    have d2 := d0.mul
      (hasDerivAt_psiAt_cfg hΩ hP κ h2 (1 : Equiv.Perm (Fin N)))
    have d3 := (d1.congr_of_eventuallyEq (hnhds.mono fun _ h => h.symm)).unique d2
    rw [hnhds.self_of_nhds, ← hW] at d3
    have hu := isUnit_psiAt (P := P) hΩ κ h2 1
    have d4 : W * Y e = deriv Y e + Y e * W :=
      hu.mul_right_cancel (by rw [mul_assoc, d3, add_mul, mul_assoc (Y e)])
    rw [← smul_kzFormOf_cfg hb κ he0, ← hW, smul_mul_assoc, mul_smul_comm, d4, smul_add,
      add_sub_cancel_right]
  have hD' : NonResonant (radCoef b ζ Ω κ 0) := by rwa [(analyticAt_radCoef κ).2]
  have hfin := lax_eq_conj (analyticAt_radCoef κ).1 hD' hH hH0 hHe hY
    (by rw [hY0, (analyticAt_radCoef κ).2]; exact hcomm) hlax
  have hfin' : ∀ᶠ e : ℝ in 𝓝[>] 0, Y e * H e = H e * Y 0 := by
    have : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝 0) (𝓝 0) :=
      Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero
    exact nhdsWithin_le_nhds (this.eventually hfin)
  filter_upwards [hfac, hfin'] with e h1 h2
  exact ⟨Y e, h1, by rw [h2, hY0]⟩

end KZHolonomy.Cabling
