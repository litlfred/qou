import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn

/-!
# The turn of the flat angle along an integral curve

`fluxDens ξ k η` is the derivative of the flat angle of `η` in the direction of the field `ξ`,
divided by `2π`, extended by zero to the manifold. The turn of the flat angle along an integral
curve of `ξ` is the integral of `2π fluxDens` over the time (`flatTurn_orbit`).

Archimedean step: T1 the fundamental theorem of calculus
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Two angles of one curve differ by a locally constant number. -/
lemma eventually_sub_eq {θ θ' : ℝ → ℝ} {A : Set ℝ} {s : ℝ} (h : ContinuousWithinAt θ A s)
    (h' : ContinuousWithinAt θ' A s) (hs : s ∈ A)
    (he : ∀ᶠ t in 𝓝[A] s, Circle.exp (θ t) = Circle.exp (θ' t)) :
    ∃ n : ℤ, ∀ᶠ t in 𝓝[A] s, θ t = θ' t + n * (2 * Real.pi) := by
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 (he.self_of_nhdsWithin hs)
  refine ⟨n, ?_⟩
  filter_upwards [he, h.eventually (Metric.ball_mem_nhds _ one_pos),
    h'.eventually (Metric.ball_mem_nhds _ one_pos)] with t h1 h2 h3
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h1
  rw [Real.dist_eq] at h2 h3
  have h4 : |((m - n : ℤ) : ℝ) * (2 * Real.pi)| < 2 := by
    have : ((m - n : ℤ) : ℝ) * (2 * Real.pi) = (θ t - θ s) - (θ' t - θ' s) := by
      push_cast; rw [hm, hn]; ring
    rw [this]; exact (abs_sub _ _).trans_lt (by linarith)
  have h5 : m - n = 0 := by
    by_contra h6
    have h7 : (1 : ℝ) ≤ |((m - n : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs h6
    rw [abs_mul, abs_of_pos Real.two_pi_pos] at h4
    nlinarith [Real.pi_gt_three]
  rw [hm, sub_eq_zero.1 h5]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]

/-- The derivative of the flat angle in the direction of `ξ`, divided by `2π`. -/
def fluxDens (ξ : Field I M) (k : OpenPartialHomeomorph M R3) (η : ℝ → R3) : M → ℝ :=
  k.source.indicator fun x =>
    cdens (circleMap k 1 η x) * gfield η (k x) (mfderiv I 𝓘(ℝ, R3) k x (ξ x))

/-- **The turn of the flat angle along an integral curve.** -/
theorem flatTurn_orbit {ξ : Field I M} {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {η : ℝ → R3} (hη : ClosedCurve 1 η) {a : ℝ → M} (hap : PiecewiseC1 I a 1)
    (hda : ∀ s, HasMFDerivAt 𝓘(ℝ, ℝ) I a s ((1 : ℝ →L[ℝ] ℝ).smulRight (ξ (a s))))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t)) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R) :
    flatTurn k η a = 2 * Real.pi * ∫ s in (0 : ℝ)..1, fluxDens ξ k η (a s) := by
  have hac := continuousOn_of_piecewise hap
  obtain ⟨θ, t1, t2⟩ := exists_lift hk.target hη hac hd
  have hkd : ∀ s, a s ∈ k.source →
      HasDerivAt (fun t => k (a t)) (mfderiv I 𝓘(ℝ, R3) k (a s) (ξ (a s))) s := fun s hs => by
    have h1 := ((hk.mdiff hs).hasMFDerivAt.comp s (hda s)).hasFDerivAt.hasDerivAt
    refine h1.congr_deriv ?_
    exact congrArg _ (one_smul ℝ (ξ (a s)))
  have hfar : ∀ s, s ∈ Icc (0 : ℝ) 1 → (a s ∈ k.source → R ≤ nrm (k (a s))) →
      0 < Real.cos (θ s) := fun s hs h => by
    have h2 := circleMap_far (k := k) hη hρ hB0 hB hR h
    rwa [t2 s hs, Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h2
  have hderiv : ∀ s ∈ Ioo (0 : ℝ) 1,
      HasDerivAt (fun s => flat (θ s)) (2 * Real.pi * fluxDens ξ k η (a s)) s := fun s hs => by
    have hsI := Ioo_subset_Icc_self hs
    have hn : Icc (0 : ℝ) 1 ∈ 𝓝 s := Icc_mem_nhds hs.1 hs.2
    by_cases hsk : a s ∈ k.source
    · have hx : ∀ t ∈ Icc (0 : ℝ) 1, k (a s) ≠ η t := fun t ht =>
        ne_of_ne_symm hsk (hd s hsI t ht)
      obtain ⟨ϑ, L, h1, h2, h3⟩ := exists_local_angle hη hx
      have h4 : HasDerivAt (fun t => ϑ (k (a t))) (L (mfderiv I 𝓘(ℝ, R3) k (a s) (ξ (a s)))) s :=
        h2.comp_hasDerivAt s (hkd s hsk)
      have hca : ContinuousAt a s := (hda s).continuousAt
      have h5 : ∀ᶠ t in 𝓝 s, Circle.exp (θ t) = Circle.exp (ϑ (k (a t))) := by
        filter_upwards [hn, (hkd s hsk).continuousAt.eventually h1,
          hca.eventually (k.open_source.mem_nhds hsk)] with t c1 c2 c3
        rw [← t2 t c1, circleMap_of_mem c3, c2]
      have hθ : ContinuousAt θ s := (t1 s hsI).continuousAt hn
      obtain ⟨n, h6⟩ := eventually_sub_eq (A := univ) hθ.continuousWithinAt
        h4.continuousAt.continuousWithinAt (mem_univ s) (by rwa [nhdsWithin_univ])
      rw [nhdsWithin_univ] at h6
      have h7 : HasDerivAt θ (L (mfderiv I 𝓘(ℝ, R3) k (a s) (ξ (a s)))) s :=
        (h4.add_const _).congr_of_eventuallyEq h6
      refine ((hasDerivAt_flat (θ s)).comp s h7).congr_deriv ?_
      rw [fluxDens, indicator_of_mem hsk, t2 s hsI, cdens_exp, h3]; ring
    · have h1 := hfar s hsI fun h => absurd h hsk
      have h2 := eventually_flat_eq (t1 s hsI) h1
      rw [nhdsWithin_eq_nhds.2 hn] at h2
      rw [fluxDens, indicator_of_notMem hsk, mul_zero]
      exact (hasDerivAt_const s (flat (θ s))).congr_of_eventuallyEq h2
  have hint : IntervalIntegrable (fun s => fluxDens ξ k η (a s)) volume 0 1 := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one,
      ← integrableOn_Icc_iff_integrableOn_Ioc]
    have h1 := integrableOn_inBall hk hη hap hd R
    have hms := measurableSet_inBall k R hac
    have h2 : ContinuousOn (fun s => cdens (circleMap k 1 η (a s))) (Icc 0 1) :=
      continuous_cdens.comp_continuousOn (continuousOn_circleMap_comp hk.target hη hac hd)
    have h3 : IntegrableOn (fun s => cdens (circleMap k 1 η (a s)) *
        lineDens 1 (fun t => k (a t)) η s) (inBall k R a) :=
      Integrable.bdd_mul h1 ((h2.mono fun s hs => hs.1).aestronglyMeasurable hms)
        ⟨4, fun s => by
          have := cdens_mem (circleMap k 1 η (a s))
          rw [Real.norm_eq_abs, abs_of_nonneg this.1]; exact this.2⟩
    have h4 := (h3.integrable_indicator hms).integrableOn (s := Icc (0 : ℝ) 1)
    refine h4.congr_fun (fun s hs => ?_) measurableSet_Icc
    by_cases hsB : s ∈ inBall k R a
    · rw [indicator_of_mem hsB, fluxDens, indicator_of_mem hsB.2.1, lineDens, gfield,
        (hkd s hsB.2.1).deriv]
    · rw [indicator_of_notMem hsB, fluxDens]
      by_cases hsk : a s ∈ k.source
      · have h5 := hfar s hs fun h => by
          by_contra h6; exact hsB ⟨hs, h, not_le.1 h6⟩
        rw [indicator_of_mem hsk, t2 s hs, cdens_exp, flatDens_eq_zero h5.le, zero_mul]
      · rw [indicator_of_notMem hsk]
  have h8 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le zero_le_one
    ((continuous_iff_continuousAt.2 fun x =>
      (hasDerivAt_flat x).continuousAt).comp_continuousOn t1) hderiv (hint.const_mul _)
  rw [flatTurn_eq t1 t2, ← intervalIntegral.integral_const_mul]
  exact h8.symm

end

end MathlibExt.KhesinClosed
