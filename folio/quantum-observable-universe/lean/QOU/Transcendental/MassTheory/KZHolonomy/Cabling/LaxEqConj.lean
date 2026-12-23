import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.EventuallyEqOfGauge

/-!
# Rigidity of the Lax equation at a non-resonant regular singular point

Let `D = M 0` be non-resonant and `H` the gauge of `ExistsGauge`. If an analytic germ `Y` satisfies
`z Y' = M Y − Y M` for small real `z > 0`, and `Y 0` commutes with `D`, then `Y H = H (Y 0)` near `0`. The gauge
`H` does not depend on `Y`: a whole family of solutions is conjugated to its values at `0` at once.

This is the analytic core of the cabling theorem: there `z` is the size of the clusters of points
and `Y` is the monodromy of the KZ system read at clusters of size `z`.

Archimedean step: T3 `lax_eq_conj`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Finset QOU.KZ.FuchsianFormal QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **Rigidity of the Lax equation** at a non-resonant singular point. -/
theorem lax_eq_conj {M H Y : ℂ → R} (hM : AnalyticAt ℂ M 0) (hD : NonResonant (M 0))
    (hH : AnalyticAt ℂ H 0) (hH0 : H 0 = 1)
    (hHe : ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv H z + H z * M 0 = M z * H z)
    (hY : AnalyticAt ℂ Y 0) (hcomm : Commute (Y 0) (M 0))
    (hYe : ∀ᶠ e : ℝ in 𝓝[>] 0, (e : ℂ) • deriv Y e = M e * Y e - Y e * M e) :
    ∀ᶠ z in 𝓝 (0 : ℂ), Y z * H z = H z * Y 0 := by
  -- an analytic germ that vanishes at small positive reals vanishes near `0`
  have eventually_eq_zero_of_pos : ∀ {F : ℂ → R}, AnalyticAt ℂ F 0 → (∀ᶠ e : ℝ in 𝓝[>] 0, F e = 0) →
      ∀ᶠ z in 𝓝 (0 : ℂ), F z = 0 := by
    intro F hF h
    refine hF.frequently_zero_iff_eventually_zero.1 ?_
    have ht : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝[>] 0) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · exact (Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero).mono_left
          nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with e he
        simpa using (ne_of_gt he)
    exact ht.frequently h.frequently
  have hYe' : ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv Y z = M z * Y z - Y z * M z := by
    have hF : AnalyticAt ℂ (fun z => z • deriv Y z - (M z * Y z - Y z * M z)) 0 :=
      (analyticAt_id.smul hY.deriv).sub ((hM.mul hY).sub (hY.mul hM))
    exact (eventually_eq_zero_of_pos hF (hYe.mono fun e he => sub_eq_zero.2 he)).mono
      fun z hz => sub_eq_zero.1 hz
  refine eventuallyEq_of_gauge (A := M 0) (fun k hk => (hD k hk).1) (M := M)
    (hY.mul hH) (hH.mul analyticAt_const) hM.continuousAt rfl ?_ ?_ (by simp [hH0])
  · filter_upwards [hYe', hHe, hY.eventually_analyticAt, hH.eventually_analyticAt] with z h1 h2 h3 h4
    have hd := (h3.differentiableAt.hasDerivAt.mul h4.differentiableAt.hasDerivAt).deriv
    calc z • deriv (fun z => Y z * H z) z + Y z * H z * M 0
        = (z • deriv Y z) * H z + Y z * (z • deriv H z + H z * M 0) := by
          rw [show deriv (fun z => Y z * H z) z = _ from hd]
          simp only [smul_add, smul_mul_assoc, mul_smul_comm, mul_add, mul_assoc, add_assoc]
      _ = M z * (Y z * H z) := by rw [h1, h2]; noncomm_ring
  · filter_upwards [hHe, hH.eventually_analyticAt] with z h2 h4
    have hd := (h4.differentiableAt.hasDerivAt.mul_const (Y 0)).deriv
    calc z • deriv (fun z => H z * Y 0) z + H z * Y 0 * M 0
        = (z • deriv H z + H z * M 0) * Y 0 := by
          rw [hd, add_mul, smul_mul_assoc, mul_assoc, mul_assoc, hcomm.eq]
      _ = M z * (H z * Y 0) := by rw [h2, mul_assoc]

end KZHolonomy.Cabling
