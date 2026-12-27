import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.EventuallyFarRays

/-!
# Gauss's linking integral of a small ellipse around a point of a curve

Let the closed curve `η` pass through `x₀` exactly at the times `T`, along straight pieces with the
velocities `v t`. Let `p`, `q` span a plane that contains none of these velocities. Then a small
ellipse around `x₀` in this plane has with `η` the linking integral `∑ sign det (p, q, v t)`
(`gaussInt_ellipse`). In a general projection each straight piece crosses the ellipse once.

Archimedean step: T2 gaussInt_ellipse linking integral as a crossing count
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **The linking integral of a small ellipse around a point of a curve.** -/
theorem gaussInt_ellipse {a δ : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) {x p q : E3}
    {T : Finset ℝ} {v : ℝ → E3} (hδ : 0 < δ)
    (hline : ∀ t₀ ∈ T, ∀ t, |t - t₀| ≤ δ → t ∈ Ioo 0 a ∧ η t = x + (t - t₀) • v t₀)
    (hT : ∀ t ∈ Icc 0 a, η t = x → t ∈ T) (hD : ∀ t ∈ T, det3 p q (v t) ≠ 0) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, ellipse x p q r s ≠ η t) →
      gaussInt 1 a (ellipse x p q r) η = ∑ t ∈ T, (SignType.sign (det3 p q (v t)) : ℝ) := by
  obtain ⟨N, hN1, hNB, hNT⟩ := exists_general_dir hη x p q T v hD hT
  have hX : ∀ t₀ : ℝ, ∃ s e m : ℝ, t₀ ∈ T → s ∈ Ioo (0 : ℝ) 1 ∧ 0 < e ∧ ∀ r > 0,
      (∀ s' ∈ Icc (0 : ℝ) 1, ∀ τ c : ℝ, 0 ≤ c →
        (τ • v t₀ = r • (cos (2 * π * s') • p + sin (2 * π * s') • q) + c • N ↔
          s' = s ∧ τ = r * m ∧ c = r * e)) ∧
      SignType.sign (N ⬝ᵥ (v t₀ ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p +
        cos (2 * π * s) • q)))) = SignType.sign (det3 p q (v t₀)) := fun t₀ => by
    by_cases h : t₀ ∈ T
    · obtain ⟨s, h1, e, h2, m, h3⟩ := line_crossing (hD t₀ h) (hNB t₀ h)
      exact ⟨s, e, m, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨0, 0, 0, fun h' => absurd h' h⟩
  choose S E K hSK using hX
  have hsmall : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, |r * K t₀| < δ := by
    rw [Finset.eventually_all]
    intro t₀ _
    have h1 : Tendsto (fun r : ℝ => |r * K t₀|) (𝓝 0) (𝓝 0) := by
      have : Continuous fun r : ℝ => |r * K t₀| := by fun_prop
      simpa using this.tendsto 0
    exact (h1.eventually (gt_mem_nhds hδ)).filter_mono nhdsWithin_le_nhds
  have hinj : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t₁ ∈ T, t₀ ≠ t₁ → t₀ + r * K t₀ ≠ t₁ + r * K t₁ := by
    rw [Finset.eventually_all]
    intro t₀ _
    rw [Finset.eventually_all]
    intro t₁ _
    by_cases h : t₀ = t₁
    · exact Eventually.of_forall fun _ h' => absurd h h'
    · have h1 : Tendsto (fun r : ℝ => t₀ + r * K t₀ - (t₁ + r * K t₁)) (𝓝 0) (𝓝 (t₀ - t₁)) := by
        have : Continuous fun r : ℝ => t₀ + r * K t₀ - (t₁ + r * K t₁) := by fun_prop
        simpa using this.tendsto 0
      filter_upwards [(h1.eventually_ne (sub_ne_zero.2 h)).filter_mono nhdsWithin_le_nhds]
        with r hr _ h2 using hr (sub_eq_zero.2 h2)
  filter_upwards [hsmall, hinj, eventually_far_rays hη x p q N hδ hNT, self_mem_nhdsWithin]
    with r h1 h2 h3 hr hd
  let P : ℝ → ℝ × ℝ := fun t₀ => (S t₀, t₀ + r * K t₀)
  have hr : 0 < r := hr
  have hPt : ∀ t₀ ∈ T, |t₀ + r * K t₀ - t₀| < δ := fun t₀ ht => by
    rw [add_sub_cancel_left]; exact h1 t₀ ht
  have hsol : ∀ t₀ ∈ T, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, |t - t₀| ≤ δ →
      ((∃ c : ℝ, 0 ≤ c ∧ η t = ellipse x p q r s + c • N) ↔ s = S t₀ ∧ t = t₀ + r * K t₀) := by
    intro t₀ ht s hs t htt
    obtain ⟨-, he, h4⟩ := hSK t₀ ht
    have h5 := (h4 r hr).1 s hs (t - t₀)
    rw [(hline t₀ ht t htt).2]
    constructor
    · rintro ⟨c, hc, h6⟩
      obtain ⟨h7, h8, -⟩ := (h5 c hc).1 (by
        rw [ellipse, add_assoc] at h6; exact add_left_cancel h6)
      exact ⟨h7, by linarith⟩
    · rintro ⟨h6, h7⟩
      refine ⟨r * E t₀, (mul_pos hr he).le, ?_⟩
      rw [ellipse, add_assoc, (h5 (r * E t₀) (mul_pos hr he).le).2 ⟨h6, by linarith, rfl⟩]
  have hder : ∀ t₀ ∈ T, HasDerivAt η (v t₀) (t₀ + r * K t₀) := fun t₀ ht => by
    have h4 : HasDerivAt (fun t : ℝ => x + (t - t₀) • v t₀) (v t₀) (t₀ + r * K t₀) := by
      simpa using (((hasDerivAt_id (t₀ + r * K t₀)).sub_const t₀).smul_const (v t₀)).const_add x
    refine h4.congr_of_eventuallyEq ?_
    have h5 : ∀ᶠ t in 𝓝 (t₀ + r * K t₀), |t - t₀| < δ :=
      (by fun_prop : Continuous fun t : ℝ => |t - t₀|).continuousAt.eventually
        (gt_mem_nhds (hPt t₀ ht))
    filter_upwards [h5] with t ht' using (hline t₀ ht t ht'.le).2
  have key := gaussInt_eq_sum_crossings (closedCurve_ellipse x p q r) hη hd hN1 (X := T.image P)
    (fun s hs t ht => ?_) ?_ ?_ ?_
  · rw [key, Finset.sum_image]
    · refine Finset.sum_congr rfl fun t₀ ht => ?_
      change (SignType.sign (N ⬝ᵥ (deriv η (t₀ + r * K t₀) ⨯₃ deriv (ellipse x p q r) (S t₀))) : ℝ)
        = _
      rw [(hder t₀ ht).deriv, (hasDerivAt_ellipse x p q r _).deriv,
        (((hSK t₀ ht).2.2) r hr).2]
    · intro t₀ h4 t₁ h5 h6
      by_contra h7
      exact h2 t₀ h4 t₁ h5 h7 (congrArg Prod.snd h6)
  · rw [Finset.mem_image]
    constructor
    · rintro ⟨c, hc, h4⟩
      obtain ⟨t₀, ht₀, h5⟩ := h3 s t ht c h4
      obtain ⟨h6, h7⟩ := (hsol t₀ ht₀ s hs t h5.le).1 ⟨c, hc, h4⟩
      exact ⟨t₀, ht₀, by rw [h6, h7]⟩
    · rintro ⟨t₀, ht₀, h4⟩
      have h5 : S t₀ = s := congrArg Prod.fst h4
      have h6 : t₀ + r * K t₀ = t := congrArg Prod.snd h4
      exact (hsol t₀ ht₀ s hs t (h6 ▸ (hPt t₀ ht₀).le)).2 ⟨h5.symm, h6.symm⟩
  all_goals
    intro z hz
    obtain ⟨t₀, ht₀, rfl⟩ := Finset.mem_image.1 hz
  · exact ⟨(hSK t₀ ht₀).1, (hline t₀ ht₀ _ (hPt t₀ ht₀).le).1⟩
  · exact ⟨(hasDerivAt_ellipse x p q r _).differentiableAt, (hder t₀ ht₀).differentiableAt⟩
  · change N ⬝ᵥ (deriv η (t₀ + r * K t₀) ⨯₃ deriv (ellipse x p q r) (S t₀)) ≠ 0
    rw [(hder t₀ ht₀).deriv, (hasDerivAt_ellipse x p q r _).deriv]
    intro h4
    have h5 := (((hSK t₀ ht₀).2.2) r hr).2
    rw [h4, sign_zero] at h5
    exact hD t₀ ht₀ (sign_eq_zero_iff.1 h5.symm)

end MathlibExt.KhesinClosed
