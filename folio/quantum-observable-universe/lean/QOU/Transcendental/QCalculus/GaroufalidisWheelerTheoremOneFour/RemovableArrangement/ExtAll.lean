/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableArrangement.ExtSpread

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ext_all`

Removal of the false poles of a function on a hyperplane arrangement.

Archimedean step: T3 `ext_all`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

variable {S : E → ℂ} {l : K → E →L[ℂ] ℂ} {c : K → ℂ} {TruePole : K → Prop} {Ω : Set E}

/-- **Removal of apparent singularities.** A function analytic off a locally finite family of hyperplanes, which extends at some point
of every hyperplane that is not marked, extends at every point off the marked hyperplanes. -/
theorem ext_all [Countable K] [DecidableEq K] (integrand : Arrangement Ω l c TruePole) (hS : ∀ p ∈ Ω, p ∉ planeUnion l c → MultiAnalytic S p)
    (hbase : ∀ k, ¬ TruePole k → ∀ x ∈ Ω, l k x = c k → (∀ k', l k' x = c k' → k' = k) →
      ∃ y, l k y = c k ∧ (∀ k', l k' y = c k' → k' = k) ∧ ExtendsAt S (planeUnion l c) y ∧ ∀ t : ℂ, x + t • (y - x) ∈ Ω)
    {x : E} (hxΩ : x ∈ Ω) (hx : ∀ k, l k x = c k → ¬ TruePole k) : ExtendsAt S (planeUnion l c) x := by
  have hone : ∀ k, ¬ TruePole k → ∀ x ∈ Ω, l k x = c k → (∀ k', l k' x = c k' → k' = k) → ExtendsAt S (planeUnion l c) x := fun k hk x hx h1 h2 => by
    obtain ⟨y, h3, h4, h5, h6⟩ := hbase k hk x hx h1 h2
    exact ext_spread integrand hS hk h1 h2 h3 h4 h5 h6
  set F := (integrand.fin x hxΩ).toFinset with hF
  have hFm : ∀ k, k ∈ F ↔ l k x = c k := fun k => by simp [hF]
  have hFt : ∀ k ∈ F, ¬ TruePole k := fun k hk => hx k ((hFm k).1 hk)
  obtain ⟨v, hv⟩ := exists_dir F fun k hk => integrand.ne k (hFt k hk)
  obtain ⟨u, hu⟩ := exists_dir F.offDiag (φ := fun q => (l q.2 v) • l q.1 - (l q.1 v) • l q.2) (by
    rintro ⟨k, k'⟩ hq h0
    obtain ⟨h1, h2, h3⟩ := Finset.mem_offDiag.1 hq
    simp only at h1 h2 h3 h0
    refine integrand.np x hxΩ k k' ((hFm k).1 h1) ((hFm k').1 h2) (hFt k h1) (hFt k' h2) h3 ((l k' v)⁻¹ * l k v) ?_
    rw [mul_smul, ← sub_eq_zero.1 h0, smul_smul, inv_mul_cancel₀ (hv k' h2), one_smul])
  obtain ⟨ρ, hρ, hU⟩ := eventually_nhds_iff_ball.1 ((integrand.loc x hxΩ).and (integrand.open'.mem_nhds hxΩ))
  have hbF : ∀ q ∈ ball x ρ, ∀ k, l k q = c k → k ∈ F := fun q hq k hk => (hFm k).2 ((hU q hq).1 k hk)
  have hSb : ∀ q ∈ ball x ρ, q ∉ planeUnion l c → MultiAnalytic S q := fun q hq hb => hS q (hU q hq).2 hb
  have hn : 0 < ‖v‖ + 1 := by positivity
  set r := ρ / (4 * (‖v‖ + 1)) with hr
  have hr0 : 0 < r := by positivity
  have hrv : r * ‖v‖ < ρ / 4 := by
    rw [hr, div_mul_eq_mul_div, div_lt_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hball : ∀ p ∈ ball x (ρ / 2), ∀ ζ : ℂ, ‖ζ‖ ≤ r → p + ζ • v ∈ ball x ρ := fun p hp ζ hζ => by
    rw [mem_ball, dist_eq_norm] at *
    rw [show p + ζ • v - x = (p - x) + ζ • v by abel]
    have := norm_add_le (p - x) (ζ • v)
    rw [norm_smul] at this
    have := mul_le_mul_of_nonneg_right hζ (norm_nonneg v)
    linarith
  have hR : MultiAnalytic (circleMean S v r) x := circleMean_ana hr0 fun ζ hζ => by
    have hζ' : ‖ζ‖ = r := by simpa using hζ
    refine hSb _ (hball x (mem_ball_self (by positivity)) ζ hζ'.le) ?_
    rintro ⟨k, hk⟩
    have h1 := hbF _ (hball x (mem_ball_self (by positivity)) ζ hζ'.le) k hk
    rw [map_add, map_smul, (hFm k).1 h1, add_eq_left, smul_eq_mul] at hk
    rcases mul_eq_zero.1 hk with h | h
    · rw [h, norm_zero] at hζ'; exact hr0.ne hζ'
    · exact hv k h1 h
  -- the nearby points at which all the circles stay off the hyperplanes
  let O : Set E := {p | p ∈ ball x (ρ / 2) ∧ ∀ k ∈ F, ‖(l k p - c k) / l k v‖ < r}
  have hO : O ∈ 𝓝 x := by
    refine Filter.inter_mem (ball_mem_nhds _ (by positivity)) ((Filter.eventually_all_finset F).2 fun k hk => ?_)
    have : ContinuousAt (fun p => ‖(l k p - c k) / l k v‖) x := by fun_prop
    exact this.eventually (gt_mem_nhds (by simpa [(hFm k).1 hk] using hr0))
  have hzk : ∀ p, ∀ k ∈ F, ∀ ζ : ℂ, l k (p + ζ • v) = c k ↔ ζ = -((l k p - c k) / l k v) := fun p k hk ζ => by
    have := hv k hk
    rw [map_add, map_smul, smul_eq_mul]
    constructor
    · intro h; field_simp; linear_combination h
    · rintro rfl; field_simp; ring
  have hgen : ∀ p ∈ O, p ∉ planeUnion l c → (∀ q ∈ F.offDiag, (l q.1 p - c q.1) * l q.2 v - (l q.2 p - c q.2) * l q.1 v ≠ 0) → circleMean S v r p = S p := by
    rintro p ⟨hp1, hp2⟩ hpb hd
    refine circleMean_eq (Bad := planeUnion l c) hr0 ?_ ?_ ?_ hpb ?_
    · rintro _ hb ⟨ζ, hζ, rfl⟩
      exact hSb _ (hball p hp1 ζ (by simpa using hζ)) hb
    · intro ζ hζ
      have hq := hball p hp1 ζ (by simpa using hζ)
      by_cases hb : p + ζ • v ∈ planeUnion l c
      · obtain ⟨k, hk⟩ := hb
        have hkF := hbF _ hq k hk
        refine hone k (hFt k hkF) _ (hU _ hq).2 hk fun k' hk' => ?_
        by_contra hne
        have hkF' := hbF _ hq k' hk'
        have h1 := (hzk p k hkF ζ).1 hk
        have h2 := (hzk p k' hkF' ζ).1 hk'
        have e1 := hv k hkF
        have e2 := hv k' hkF'
        refine hd (k', k) (Finset.mem_offDiag.2 ⟨hkF', hkF, hne⟩) ?_
        rw [h1, neg_inj, div_eq_div_iff e1 e2] at h2
        simp only; linear_combination -h2
      · exact .of_ana (hSb _ hq hb)
    · intro ζ hζ
      have hopen : ∀ᶠ t in 𝓝 ζ, p + t • v ∈ ball x ρ := by
        have : ContinuousAt (fun t : ℂ => p + t • v) ζ := by fun_prop
        exact this.eventually (isOpen_ball.mem_nhds (hball p hp1 ζ (by simpa using hζ)))
      have hfin : ∀ᶠ t in 𝓝[≠] ζ, ∀ k ∈ F, t ≠ -((l k p - c k) / l k v) := by
        refine (Filter.eventually_all_finset F).2 fun k _ => ?_
        by_cases h4 : ζ = -((l k p - c k) / l k v)
        · rw [← h4]; exact self_mem_nhdsWithin
        · have h5 : ∀ᶠ t' in 𝓝 ζ, t' ≠ -((l k p - c k) / l k v) := isOpen_ne.mem_nhds h4
          exact h5.filter_mono nhdsWithin_le_nhds
      filter_upwards [hopen.filter_mono nhdsWithin_le_nhds, hfin] with t h1 h2
      rintro ⟨k, hk⟩
      have hkF := hbF _ h1 k hk
      exact h2 k hkF ((hzk p k hkF t).1 hk)
    · rintro ζ hζ ⟨k, hk⟩
      have hζ' : ‖ζ‖ = r := by simpa using hζ
      have hkF := hbF _ (hball p hp1 ζ hζ'.le) k hk
      have := hp2 k hkF
      rw [(hzk p k hkF ζ).1 hk, norm_neg] at hζ'
      linarith
  refine ⟨circleMean S v r, hR, ?_⟩
  filter_upwards [eventually_mem_nhds_iff.2 hO, hR.eventually, ball_mem_nhds x hρ] with p hpO hpR hpb hpB
  have hline : Tendsto (fun t : ℂ => p + t • u) (𝓝[≠] 0) (𝓝 p) := by
    have : ContinuousAt (fun t : ℂ => p + t • u) 0 := by fun_prop
    have := this.tendsto
    simp only [zero_smul, add_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h1 := hpR.continuousAt.tendsto.comp hline
  have h2 := (hSb p hpb hpB).continuousAt.tendsto.comp hline
  refine (tendsto_nhds_unique (h1.congr' ?_) h2).symm
  have hB : ∀ᶠ q in 𝓝 p, q ∉ planeUnion l c := by
    filter_upwards [integrand.loc p (hU p hpb).2] with q hq
    rintro ⟨k, hk⟩; exact hpB ⟨k, hq k hk⟩
  have hd : ∀ᶠ t in 𝓝[≠] (0:ℂ), ∀ q ∈ F.offDiag,
      (l q.1 (p + t • u) - c q.1) * l q.2 v - (l q.2 (p + t • u) - c q.2) * l q.1 v ≠ 0 := by
    refine (Filter.eventually_all_finset _).2 fun q hq => ?_
    have hq' : l q.2 v * l q.1 u - l q.1 v * l q.2 u ≠ 0 := by simpa using hu q hq
    set a := (l q.1 p - c q.1) * l q.2 v - (l q.2 p - c q.2) * l q.1 v
    have e1 : ∀ t : ℂ, (l q.1 (p + t • u) - c q.1) * l q.2 v - (l q.2 (p + t • u) - c q.2) * l q.1 v =
        a + t * (l q.2 v * l q.1 u - l q.1 v * l q.2 u) := fun t => by
      simp only [map_add, map_smul, smul_eq_mul, a]; ring
    simp only [e1]
    by_cases h0 : a = 0
    · filter_upwards [self_mem_nhdsWithin] with t ht
      rw [h0, zero_add]; exact mul_ne_zero ht hq'
    · refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      have : ContinuousAt (fun t : ℂ => a + t * (l q.2 v * l q.1 u - l q.1 v * l q.2 u)) 0 := by fun_prop
      exact this.eventually_ne (by simpa using h0)
  filter_upwards [hline.eventually hpO, hline.eventually hB, hd] with t h3 h4 h5
  exact hgen _ h3 h4 h5

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
