import QOU.Transcendental.HyperbolicVolume.Neumann.UnfoldDisjoint
import QOU.Transcendental.HyperbolicVolume.Neumann.SeparatedBalls
import QOU.Transcendental.HyperbolicVolume.Neumann.LocalDegree
import QOU.Transcendental.HyperbolicVolume.Neumann.PullbackSmul

/-!
# The degree of an invariant map counts the zeros

Let `Γ` act freely on `ℍ³` with a fundamental domain `D`, and let `G` be an invariant map to `ℝ³`, defined on an invariant open set `O`.
Let the zeros of `G` be regular, and let the points where `G` is small lie in the translates of a compact subset of `O`. Then there is an
integer `n` such that the integral of `g ∘ G · det DG` over `D` is `n ∫ g`, for every `g` with support close to `0`.

Archimedean step: T3 exists_degree
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The degree is an integer.** -/
theorem exists_degree {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {G : (Fin 3 → ℝ) → Fin 3 → ℝ} {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) (hOU : O ⊆ upperHalfSpace) (hOΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O)
    (hG : ContDiffOn ℝ 1 G O) (hGΓ : ∀ γ : Γ, ∀ p ∈ O, G (γ • p) = G p) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKO : K ⊆ O) {δ₀ : ℝ}
    (hδ₀ : 0 < δ₀) (hcpt : ∀ p ∈ O, ‖G p‖ < δ₀ → ∃ γ : Γ, γ • p ∈ K) (hreg : ∀ p ∈ O, G p = 0 → (fderiv ℝ G p).det ≠ 0) :
    ∃ δ > 0, ∃ n : ℤ, ∀ g : (Fin 3 → ℝ) → ℝ, Continuous g → (∀ y, δ ≤ ‖y‖ → g y = 0) → ∀ f : (Fin 3 → ℝ) → ℂ,
      (∀ p ∈ O, f p = (g (G p) * (fderiv ℝ G p).det : ℝ)) → (∀ p ∈ upperHalfSpace, p ∉ O → f p = 0) →
        ∫ p in D, f p = n * (∫ y, g y : ℝ) := by
  -- the zeros in `K` are finitely many
  let Z : Set (Fin 3 → ℝ) := {p ∈ K | G p = 0}
  have hZ : Z.Finite := by
    have h1 : ∀ p ∈ K, ∃ V ∈ 𝓝 p, V ∩ Z ⊆ {p} := fun p hp => by
      have hd : DifferentiableAt ℝ G p := (hG.contDiffAt (hO.mem_nhds (hKO hp))).differentiableAt one_ne_zero
      by_cases h0 : G p = 0
      · let e : (Fin 3 → ℝ) ≃L[ℝ] (Fin 3 → ℝ) := (fderiv ℝ G p).toContinuousLinearEquivOfDetNeZero (hreg p (hKO hp) h0)
        have h2 := hd.hasFDerivAt.eventually_ne (c := 0) ⟨_, fun z => e.antilipschitz.le_mul_norm_sub (x := z) (y := 0) |>.trans_eq' (by simp)
          |>.trans_eq (by simp; rfl)⟩
        rw [eventually_nhdsWithin_iff] at h2
        exact ⟨_, h2, fun q ⟨hq, hqZ⟩ => by_contra fun hne => hq hne hqZ.2⟩
      · exact ⟨_, hd.continuousAt.eventually_ne h0, fun q ⟨hq, hqZ⟩ => (hq hqZ.2).elim⟩
    choose! V hV hVZ using h1
    obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover V hV
    refine t.finite_toSet.subset fun p hp => ?_
    obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.1 (ht hp.1)
    rw [show p = q from hVZ q (htK q hq) ⟨hpq, hp⟩]; exact hq
  obtain ⟨R, hRZ, hR, hsep⟩ := exists_separated h hfree hZ fun p hp => hOU (hKO hp.1)
  have hRf : R.Finite := hZ.subset hRZ
  have hloc := (eventually_all_finite hRf).2 fun z hz =>
    exists_localDegree hO hG (hKO (hRZ hz).1) (hRZ hz).2 (hreg z (hKO (hRZ hz).1) (hRZ hz).2)
  obtain ⟨r, ⟨hr, hsepr⟩, hr0⟩ := ((hloc.and hsep).and self_mem_nhdsWithin).exists
  have hr0 : 0 < r := hr0
  choose! hrO s δ hδ hs using hr
  -- outside the translates of the balls, `G` is not small
  obtain ⟨δ₂, hδ₂, hK₂⟩ : ∃ δ₂ > 0, ∀ p ∈ K, ‖G p‖ < δ₂ → ∃ γ : Γ, ∃ x ∈ R, γ • p ∈ ball x r := by
    let W : Set (Fin 3 → ℝ) := {p | p ∈ O ∧ ∃ γ : Γ, ∃ x ∈ R, γ • p ∈ ball x r}
    have hW : IsOpen W := isOpen_iff_mem_nhds.2 fun p ⟨hp, γ, x, hx, hpx⟩ => by
      have hc : ContinuousAt (fun q => γ • q) p := by
        obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt (γ : SL2C) p (hOU hp)
        refine hM.continuousAt.congr ?_
        filter_upwards [hO.mem_nhds hp] with r hr using (mobiusSMul_of_mem (hOU hr)).symm
      filter_upwards [hO.mem_nhds hp, hc.preimage_mem_nhds (isOpen_ball.mem_nhds hpx)] with q h1 h2 using ⟨h1, γ, x, hx, h2⟩
    have hK' : IsCompact (K \ W) := hK.diff hW
    rcases (K \ W).eq_empty_or_nonempty with h0 | h0
    · refine ⟨1, one_pos, fun p hp _ => ?_⟩
      by_contra hc
      exact (h0 ▸ (⟨hp, fun h1 => hc h1.2⟩ : p ∈ K \ W) : p ∈ (∅ : Set _)).elim
    · obtain ⟨q, hq, hmin⟩ := hK'.exists_isMinOn h0 ((hG.continuousOn.mono fun p hp => hKO hp.1).norm)
      refine ⟨‖G q‖, norm_pos_iff.2 fun h1 => hq.2 ⟨hKO hq.1, ?_⟩, fun p hp hlt => ?_⟩
      · obtain ⟨γ, hγ⟩ := hR q ⟨hq.1, h1⟩
        exact ⟨γ, _, hγ, mem_ball_self hr0⟩
      · by_contra hc
        exact absurd (hmin (⟨hp, fun h1 => hc h1.2⟩ : p ∈ K \ W)) (not_le.2 hlt)
  obtain ⟨δ₁, hδ₁, hδ₁0⟩ := ((((eventually_all_finite hRf).2 fun z hz => (Ioo_mem_nhdsGT (hδ z hz) : ∀ᶠ t in 𝓝[>] (0 : ℝ), _)).and
    (Ioo_mem_nhdsGT (lt_min hδ₀ hδ₂) : ∀ᶠ t in 𝓝[>] (0 : ℝ), _))).exists
  have h01 : δ₁ < δ₀ := hδ₁0.2.trans_le (min_le_left _ _)
  have h21 : δ₁ < δ₂ := hδ₁0.2.trans_le (min_le_right _ _)
  refine ⟨δ₁, hδ₁0.1, ∑ z ∈ hRf.toFinset, s z, fun g hg hg0 f hf hf0 => ?_⟩
  have hgz : ∀ z ∈ R, ∀ y, δ z ≤ ‖y‖ → g y = 0 := fun z hz y hy => hg0 y ((hδ₁ z hz).2.le.trans hy)
  have hfi : ∀ z ∈ R, IntegrableOn f (ball z r) := fun z hz =>
    ((integrableOn_congr_fun (fun p hp => (hf p (hrO z hz hp)).symm) measurableSet_ball).1 (hs z hz g hg (hgz z hz)).1.ofReal)
  have hlt : ∀ p ∈ O, f p ≠ 0 → ‖G p‖ < δ₁ := fun p hp h0 => not_le.1 fun hc => h0 (by rw [hf p hp, hg0 _ hc]; simp)
  rw [setIntegral_eq_of_disjoint hD h (N := ⋃ z ∈ hRf.toFinset, ball z r) ?_ ?_ ?_ ?_ ?_ ?_, integral_biUnion_finset, Int.cast_sum,
    Finset.sum_mul]
  · refine Finset.sum_congr rfl fun z hz => ?_
    have hz := hRf.mem_toFinset.1 hz
    rw [setIntegral_congr_fun measurableSet_ball fun p hp => hf p (hrO z hz hp)]
    refine (integral_ofReal (𝕜 := ℂ)).trans ?_
    refine (congrArg _ (hs z hz g hg (hgz z hz)).2).trans ?_
    push_cast; rfl
  · exact fun z _ => measurableSet_ball
  · intro x hx y hy hxy
    refine Set.disjoint_left.2 fun p hp hp' => hxy ?_
    exact (hsepr x (hRf.mem_toFinset.1 hx) y (hRf.mem_toFinset.1 hy) 1 p hp (by rwa [one_smul])).1
  · exact fun z hz => hfi z (hRf.mem_toFinset.1 hz)
  · intro γ p hp
    by_cases hpO : p ∈ O
    · have h1 := det_fderiv_smul (G := G) (γ := (γ : SL2C)) hp ((hG.contDiffAt (hO.mem_nhds (hOΓ γ p hpO))).differentiableAt one_ne_zero)
        (by filter_upwards [hO.mem_nhds hpO] with q hq using hGΓ γ q hq)
      rw [hf p hpO, hf _ (hOΓ γ p hpO), hGΓ γ p hpO]
      have h2 : ((γ • p) 2) ^ 3 * (g (G p) * (fderiv ℝ G (γ • p)).det) = (p 2) ^ 3 * (g (G p) * (fderiv ℝ G p).det) := by
        linear_combination g (G p) * h1
      exact_mod_cast h2
    · have h1 : γ • p ∉ O := fun hc => hpO (by simpa using hOΓ γ⁻¹ _ hc)
      rw [hf0 p hp hpO, show f (γ • p) = 0 from hf0 _ ((mobiusSMul_mem_iff (γ : SL2C) p).2 hp) h1, mul_zero, mul_zero]
  · exact Finset.measurableSet_biUnion _ fun z _ => measurableSet_ball
  · exact iUnion₂_subset fun z hz => (hrO z (hRf.mem_toFinset.1 hz)).trans hOU
  · intro γ p hp hp'
    obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.1 hp
    obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.1 hp'
    exact (hsepr x (hRf.mem_toFinset.1 hx) y (hRf.mem_toFinset.1 hy) γ p hpx hpy).2
  · intro p hp h0
    have hpO : p ∈ O := by_contra fun hc => h0 (hf0 p hp hc)
    have h1 := hlt p hpO h0
    obtain ⟨γ, hγ⟩ := hcpt p hpO (h1.trans h01)
    obtain ⟨γ', x, hx, h2⟩ := hK₂ _ hγ (by rw [hGΓ γ p hpO]; exact h1.trans h21)
    exact ⟨γ' * γ, mem_iUnion₂.2 ⟨x, hRf.mem_toFinset.2 hx, by rwa [mul_smul]⟩⟩
  · exact (integrableOn_finset_iUnion).2 fun z hz => hfi z (hRf.mem_toFinset.1 hz)

end QOU.HyperbolicVolume.Neumann
