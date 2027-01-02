import QOU.Transcendental.MathlibExt.QAlien.Meromorphic.EventuallyNonResonant

/-!
# The summation at a fixed point is meromorphic in the direction

Archimedean step: T1 meromorphicAt_direction
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- The value at `a` of the summation in the direction `d`, as a function of `d`, is meromorphic,
and it is analytic where `d` is not resonant and `a` is not on the spiral `[-d; q]`. -/
theorem meromorphicAt_direction {q : ℂ} (hq : 1 < ‖q‖) {S : ℂ → ℂ → A.E →L[ℂ] A.E}
    (hS : ∀ d, d ≠ 0 → NonResonant q d A A → A.IsSummation q d (S d)) {a : ℂ} (ha : a ≠ 0)
    {c₀ : ℂ} (hc₀ : c₀ ≠ 0) :
    MeromorphicAt (fun d => S d a) c₀ ∧
      (NonResonant q c₀ A A → OffSpiral q c₀ a → AnalyticAt ℂ (fun d => S d a) c₀) := by
  obtain ⟨Θ, h⟩ := exists_isTheta hq
  obtain ⟨D, hD, hcD, h0, p, Y, hp, hY, hR, hpr, hpe⟩ := A.exists_rescaled_family hq h hc₀
  let t : ℂ → ℂ := fun d => Θ (a / d)
  let R : ℂ → A.E →L[ℂ] A.E := fun d =>
    1 + A.σ.w (t d) * ((1 + (p d)⁻¹ • Y d a) - 1) * A.σ.w (t d)⁻¹
  have hSR : ∀ d ∈ D, p d ≠ 0 → NonResonant q d A A → OffSpiral q d a → S d a = R d :=
    fun d hd hpd hr ho => by
      have hd0 : d ≠ 0 := fun h => h0 (h ▸ hd)
      exact (hS d hd0 hr).unique h hd0 hr ((hR d hd hpd).isSummation h hd0) ha ho
  have ht : AnalyticAt ℂ t c₀ := (h.analyticAt (div_ne_zero ha hc₀)).comp
    (analyticAt_const.div analyticAt_id hc₀)
  have hpa : AnalyticAt ℂ p c₀ := hp.analyticAt (hD.mem_nhds hcD)
  have hYa : AnalyticAt ℂ (fun d => Y d a) c₀ := (hY.left a ha).analyticAt (hD.mem_nhds hcD)
  have hDe : ∀ᶠ d in 𝓝 c₀, d ∈ D := hD.mem_nhds hcD
  constructor
  · have hw : MeromorphicAt (fun d => A.σ.w (t d)) c₀ := by
      simp only [w, dg]
      exact meromorphicAt_sum fun μ _ => (ht.meromorphicAt.zpow μ).smul
        (MeromorphicAt.const _ _)
    have hw' : MeromorphicAt (fun d => A.σ.w (t d)⁻¹) c₀ := by
      simp only [w, dg]
      exact meromorphicAt_sum fun μ _ => (ht.meromorphicAt.inv.zpow μ).smul
        (MeromorphicAt.const _ _)
    have hRm : MeromorphicAt R c₀ := by
      refine (MeromorphicAt.const _ _).add (meromorphicAt_mul (meromorphicAt_mul hw ?_) hw')
      exact ((MeromorphicAt.const _ _).add (hpa.meromorphicAt.inv.smul hYa.meromorphicAt)).sub
        (MeromorphicAt.const _ _)
    refine hRm.congr ?_
    filter_upwards [hDe.filter_mono nhdsWithin_le_nhds, hpe, eventually_nonResonant h A A hc₀,
      h.eventually_offSpiral_dir hc₀ ha] with d h1 h2 h3 h4
    exact (hSR d h1 h2 h3 h4).symm
  · intro hr ho
    have hp0 : p c₀ ≠ 0 := fun h1 => hpr c₀ hcD h1 hr
    have ht0 : t c₀ ≠ 0 := (h.ne_iff hc₀ ha).2 ho
    have hwa : ∀ {u : ℂ → ℂ}, AnalyticAt ℂ u c₀ → u c₀ ≠ 0 →
        AnalyticAt ℂ (fun d => A.σ.w (u d)) c₀ := fun hu hu0 => by
      simp only [w, dg]
      exact Finset.analyticAt_fun_sum _ fun μ _ => (hu.fun_zpow hu0).smul analyticAt_const
    have hRa : AnalyticAt ℂ R c₀ := by
      refine analyticAt_const.add (((hwa ht ht0).mul ((analyticAt_const.add
        ((hpa.inv hp0).smul hYa)).sub analyticAt_const)).mul (hwa (ht.inv ht0) (inv_ne_zero ht0)))
    refine hRa.congr ?_
    have hnr : ∀ᶠ d in 𝓝 c₀, NonResonant q d A A :=
      eventually_nhdsWithin_iff.1 (eventually_nonResonant h A A hc₀) |>.mono fun d hd =>
        (eq_or_ne d c₀).elim (fun h => h ▸ hr) hd
    filter_upwards [hDe, hpa.continuousAt.eventually_ne hp0, hnr,
      ht.continuousAt.eventually_ne ht0] with d h1 h2 h3 h4
    exact (hSR d h1 h2 h3 ((h.ne_iff (fun h => h0 (h ▸ h1)) ha).1 h4)).symm

end QModule

end MathlibExt.QAlien
