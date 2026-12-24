/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.CircleMeanEq
import Mathlib.Analysis.Analytic.Uniqueness

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ext_closure`

Removal of singularities along a locally finite union of hyperplanes, near a point where the function is known to extend.

Archimedean step: T3 `ext_closure`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

/-- a union of affine hyperplanes -/
def planeUnion (l : K → E →L[ℂ] ℂ) (c : K → ℂ) : Set E := {p | ∃ k, l k p = c k}

theorem ext_closure {S : E → ℂ} {l : K → E →L[ℂ] ℂ} {c : K → ℂ} {x : E} {k₀ : K} (hx : l k₀ x = c k₀) (hl : l k₀ ≠ 0)
    (hN : ∀ᶠ p in 𝓝 x, ∀ k, l k p = c k → k = k₀) (hS : ∀ᶠ p in 𝓝 x, p ∉ planeUnion l c → MultiAnalytic S p)
    (hf : ∃ᶠ x' in 𝓝 x, l k₀ x' = c k₀ ∧ ExtendsAt S (planeUnion l c) x') : ExtendsAt S (planeUnion l c) x := by
  obtain ⟨v, hv⟩ : ∃ v, l k₀ v = 1 := by
    obtain ⟨w, hw⟩ := DFunLike.ne_iff.1 hl
    exact ⟨(l k₀ w)⁻¹ • w, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ (by simpa using hw)]⟩
  obtain ⟨ρ, hρ, hU⟩ := eventually_nhds_iff_ball.1 (hN.and hS)
  have hbad : ∀ q ∈ ball x ρ, (q ∈ planeUnion l c ↔ l k₀ q = c k₀) := fun q hq =>
    ⟨fun ⟨k, hk⟩ => by have := (hU q hq).1 k hk; rwa [this] at hk, fun h => ⟨k₀, h⟩⟩
  have hn : 0 < ‖v‖ + 1 := by positivity
  set r := ρ / (4 * (‖v‖ + 1)) with hr
  have hr0 : 0 < r := by positivity
  have hrv : r * ‖v‖ < ρ / 4 := by
    rw [hr, div_mul_eq_mul_div, div_lt_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  -- the mean over a circle is analytic at points whose distance to the hyperplane is less than `r`
  have hana : ∀ q : E, dist q x < ρ / 2 → ∀ s : ℂ, ‖s‖ < r → l k₀ q = c k₀ → MultiAnalytic (circleMean S v r) (q + s • v) ∧ (s ≠ 0 → MultiAnalytic S (q + s • v)) ∧
      ∀ ζ : ℂ, ‖ζ‖ ≤ r → q + s • v + ζ • v ∈ ball x ρ ∧ (q + s • v + ζ • v ∈ planeUnion l c ↔ ζ = -s) := fun q hq s hs hqH => by
    have h1 : ∀ ζ : ℂ, ‖ζ‖ ≤ r → q + s • v + ζ • v ∈ ball x ρ ∧ (q + s • v + ζ • v ∈ planeUnion l c ↔ ζ = -s) := fun ζ hζ => by
      have h2 : q + s • v + ζ • v ∈ ball x ρ := by
        rw [mem_ball, dist_eq_norm, show q + s • v + ζ • v - x = (q - x) + (s • v + ζ • v) by abel]
        rw [dist_eq_norm] at hq
        have := norm_add_le (q - x) (s • v + ζ • v)
        have := norm_add_le (s • v) (ζ • v)
        rw [norm_smul, norm_smul] at this
        have := mul_le_mul_of_nonneg_right hs.le (norm_nonneg v)
        have := mul_le_mul_of_nonneg_right hζ (norm_nonneg v)
        linarith
      refine ⟨h2, ?_⟩
      rw [hbad _ h2, map_add, map_add, map_smul, map_smul, hv, hqH, smul_eq_mul, smul_eq_mul, mul_one, mul_one, add_assoc, add_eq_left,
        add_comm, add_eq_zero_iff_eq_neg]
    refine ⟨circleMean_ana hr0 fun ζ hζ => ?_, fun hs0 => ?_, h1⟩
    · have hζ' : ‖ζ‖ = r := by simpa using hζ
      have h2 := h1 ζ hζ'.le
      refine (hU _ h2.1).2 fun hb => ?_
      have := h2.2.1 hb
      rw [this, norm_neg] at hζ'; linarith
    · have h2 := h1 0 (by simpa using hr0.le)
      rw [zero_smul, add_zero] at h2
      exact (hU _ h2.1).2 fun hb => hs0 (by simpa using (h2.2.1 hb).symm)
  obtain ⟨x', ⟨hx'H, hx'E⟩, hx'd⟩ := (hf.and_eventually (ball_mem_nhds x (by positivity : 0 < ρ / 8))).exists
  refine ⟨circleMean S v r, by simpa using (hana x (by simpa using hρ) 0 (by simpa using hr0) hx).1, ?_⟩
  have hg : ∀ᶠ p in 𝓝 x, ‖l k₀ p - c k₀‖ < r := by
    have : ContinuousAt (fun p => ‖l k₀ p - c k₀‖) x := by fun_prop
    exact this.eventually (gt_mem_nhds (by simpa [hx] using hr0))
  filter_upwards [hg, ball_mem_nhds x (by positivity : 0 < ρ / 8)] with p hp hpx hpB
  set s := l k₀ p - c k₀
  set h := p - s • v with rawIntegrand
  have hhH : l k₀ h = c k₀ := by rw [rawIntegrand, map_sub, map_smul, hv, smul_eq_mul, mul_one]; simp [s]
  have hs0 : s ≠ 0 := fun h0 => hpB ⟨k₀, sub_eq_zero.1 h0⟩
  have hhd : dist h x < ρ / 2 := by
    rw [mem_ball, dist_eq_norm] at hpx
    rw [dist_eq_norm, rawIntegrand, show p - s • v - x = (p - x) - s • v by abel]
    have := norm_sub_le (p - x) (s • v)
    rw [norm_smul] at this
    have := mul_le_mul_of_nonneg_right hp.le (norm_nonneg v)
    linarith
  let H : ℂ → E := fun t => h + t • (x' - h)
  have hH : ∀ t, l k₀ (H t) = c k₀ := fun t => by 
    have h2 : l k₀ (x' - h) = 0 := by rw [(l k₀).map_sub x' h, hhH, hx'H, sub_self]
    simp only [H]; rw [(l k₀).map_add h, map_smul, h2, smul_zero, add_zero, hhH]
  have hHc : Continuous H := by fun_prop
  have hHa : ∀ t, AnalyticAt ℂ (fun t => H t + s • v) t := fun t =>
    (analyticAt_const.add (analyticAt_id.smul analyticAt_const)).add analyticAt_const
  have hpre : IsPreconnected {t | dist (H t) x < ρ / 2} := by
    refine Convex.isPreconnected ?_
    intro a ha b hb α β hα hβ hαβ
    simp only [mem_setOf_eq] at *
    have e1 : H (α • a + β • b) = α • H a + β • H b := by
      simp only [H]
      have : h = α • h + β • h := by rw [← add_smul, hαβ, one_smul]
      nth_rw 1 [this]
      rw [smul_add, smul_add, add_smul, smul_assoc, smul_assoc]; abel
    rw [e1]
    exact (convex_ball x (ρ / 2)) ha hb hα hβ hαβ
  have h0 : (0:ℂ) ∈ {t | dist (H t) x < ρ / 2} := by simpa [H] using hhd
  have h1 : (1:ℂ) ∈ {t | dist (H t) x < ρ / 2} := by
    simp only [H, mem_setOf_eq, one_smul, add_sub_cancel]; linarith
  have hD : AnalyticOnNhd ℂ (fun t => circleMean S v r (H t + s • v) - S (H t + s • v)) {t | dist (H t) x < ρ / 2} := fun t ht =>
    ((hana _ ht s hp (hH t)).1.along (hHa t) rfl).sub (((hana _ ht s hp (hH t)).2.1 hs0).along (hHa t) rfl)
  have hz := hD.eqOn_zero_of_preconnected_of_eventuallyEq_zero hpre h1 ?_ h0
  · have : H 0 + s • v = p := by simp [H, rawIntegrand]
    simp only [this, Pi.zero_apply] at hz
    exact (sub_eq_zero.1 hz).symm
  · have hE : ∀ᶠ t in 𝓝 (1:ℂ), ExtendsAt S (planeUnion l c) (H t) :=
      hHc.continuousAt.eventually (by simpa [H] using hx'E.eventually)
    filter_upwards [hE, (isOpen_lt (hHc.dist continuous_const) continuous_const).mem_nhds h1] with t ht1 ht2
    have hq := (hana _ ht2 s hp (hH t)).2.2
    refine sub_eq_zero.2 (circleMean_eq (Bad := planeUnion l c) hr0 ?_ ?_ ?_ ?_ ?_)
    · rintro _ hb ⟨ζ, hζ, rfl⟩
      exact (hU _ (hq ζ (by simpa using hζ)).1).2 hb
    · intro ζ hζ
      have hζ' : ‖ζ‖ ≤ r := by simpa using hζ
      by_cases h2 : ζ = -s
      · rw [h2, neg_smul, add_neg_cancel_right]; exact ht1
      · exact .of_ana ((hU _ (hq ζ hζ').1).2 fun hb => h2 ((hq ζ hζ').2.1 hb))
    · intro ζ hζ
      have hopen : ∀ᶠ t' in 𝓝 ζ, H t + s • v + t' • v ∈ ball x ρ := by
        have : ContinuousAt (fun t' : ℂ => H t + s • v + t' • v) ζ := by fun_prop
        exact this.eventually (isOpen_ball.mem_nhds (hq ζ (by simpa using hζ)).1)
      have e2 : ∀ t' : ℂ, H t + s • v + t' • v ∈ ball x ρ → (H t + s • v + t' • v ∈ planeUnion l c → t' = -s) := fun t' ht' hb => by
        have h3 := (hbad _ ht').1 hb
        rw [map_add, map_add, map_smul, map_smul, hv, hH, smul_eq_mul, smul_eq_mul, mul_one, mul_one, add_assoc, add_eq_left] at h3
        linear_combination h3
      have hne : ∀ᶠ t' in 𝓝[≠] ζ, t' ≠ -s := by
        by_cases h4 : ζ = -s
        · rw [← h4]; exact self_mem_nhdsWithin
        · have h5 : ∀ᶠ t' in 𝓝 ζ, t' ≠ -s := isOpen_ne.mem_nhds h4
          exact h5.filter_mono nhdsWithin_le_nhds
      filter_upwards [hopen.filter_mono nhdsWithin_le_nhds, hne] with t' h5 h6 h7 using h6 (e2 t' h5 h7)
    · intro hb
      have h2 := hq 0 (by simpa using hr0.le)
      rw [zero_smul, add_zero] at h2
      exact hs0 (by simpa using (h2.2.1 hb).symm)
    · intro ζ hζ hb
      have hζ' : ‖ζ‖ = r := by simpa using hζ
      have := (hq ζ hζ'.le).2.1 hb
      rw [this, norm_neg] at hζ'; linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
