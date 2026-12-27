import QOU.Transcendental.HyperbolicVolume.Neumann.DegreeIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityMulInv
import QOU.BraidsAndKnots.NeumannFrames.Stabilizer

/-!
# The integral of the Chern–Simons density of a smooth frame field, modulo `2π²`

Let `s` and `s'` be smooth frame fields on `ℍ³/Γ` that differ by a constant rotation in every cusp. Then the integrals of their densities
`s*(h ∧ e ∧ f)` differ by an integer times `2π²`.

**Why.** The quotient `u = s'⁻¹ s` is an invariant map to the rotation group. The density of `s'` is the density of `s`, minus the density
of `u`, plus an exact form. The integral of the exact form is zero, and the integral of the density of `u` is its degree times `2π²`.

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §3.

Archimedean step: T3 exists_integral_sub_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

/-- **The integral does not depend on the frame field, modulo `2π²`.** -/
theorem exists_integral_sub_eq {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {s s' : (Fin 3 → ℝ) → SL2C} (hs : ∀ p ∈ upperHalfSpace, ∃ β, IsLift s p β) (hs' : ∀ p ∈ upperHalfSpace, ∃ β, IsLift s' p β)
    (hb : ∀ p ∈ upperHalfSpace, s p • origin = p) (hb' : ∀ p ∈ upperHalfSpace, s' p • origin = p)
    (he : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (s (γ • p)) (γ * s p))
    (he' : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (s' (γ • p)) (γ * s' p))
    (hcusp : ∀ g : SL2C, (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) → ∃ (T : ℝ) (e : SL2C),
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame ((s' (g • ![x, y, t]))⁻¹ * s (g • ![x, y, t])) e)
    {κ κ' : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace, ∀ β, IsLift s p β → κ p = density β p)
    (hκ' : ∀ p ∈ upperHalfSpace, ∀ β, IsLift s' p β → κ' p = density β p) (hi : IntegrableOn κ D) (hi' : IntegrableOn κ' D) :
    ∃ n : ℤ, (∫ p in D, κ p) - (∫ p in D, κ' p) = n * (2 * Real.pi ^ 2 : ℝ) := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hmem : ∀ (γ : SL2C), ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff γ p).2 hp
  let u : (Fin 3 → ℝ) → SL2C := fun q => (s' q)⁻¹ * s q
  have hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p) := fun p hp => isUnitary_of_smul_origin (by
    show ((s' p)⁻¹ * s p) • origin = origin
    rw [mul_smul, hb p hp, inv_smul_eq_iff, hb' p hp])
  have hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β := fun p hp => by
    obtain ⟨β, hβ⟩ := hs p hp
    obtain ⟨β', hβ'⟩ := hs' p hp
    exact ⟨_, hβ.inv_mul hβ'⟩
  have hinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (u (γ • p)) (u p) := fun γ hγ p hp => by
    have hn : ∀ g : SL2C, (-g)⁻¹ = -g⁻¹ := fun g => inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
    have h0 : (γ * s' p)⁻¹ * (γ * s p) = u p := by simp only [u]; group
    show SameFrame ((s' (γ • p))⁻¹ * s (γ • p)) (u p)
    rcases he γ hγ p hp with e | e <;> rcases he' γ hγ p hp with e' | e' <;> rw [e, e']
    · exact .inl h0
    · exact .inr (by rw [hn, neg_mul, h0])
    · exact .inr (by rw [mul_neg, h0])
    · exact .inl (by rw [hn, neg_mul_neg, h0])
  -- outside a compact part `u` is constant
  have hcusp' : ∀ g : SL2C, ∃ (T : ℝ) (e : SL2C), (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) →
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame (u (g • ![x, y, t])) e := fun g => by
    by_cases hg : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹
    · obtain ⟨T, e, hT⟩ := hcusp g hg
      exact ⟨T, e, fun _ => hT⟩
    · exact ⟨0, 1, fun h1 => (hg h1).elim⟩
  choose T e hTe using hcusp'
  obtain ⟨K, hK, hKU, C, hC, hC1, hcase⟩ := exists_compact_cusps h hvol hfree T
  have hsmulc : ∀ (γ : SL2C), ∀ p ∈ upperHalfSpace, ContinuousAt (fun q => γ • q) p := fun γ p hp => by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt γ p hp
    refine hM.continuousAt.congr ?_
    filter_upwards [hopen.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
  have hout : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → ∃ a ∈ e '' C, ∀ᶠ q in 𝓝 p, SameFrame (u q) a := fun p hp hp' => by
    rcases hcase p hp with ⟨γ, hγ⟩ | ⟨g, hg, γ, x, y, t, h0, ht, hx⟩
    · exact (hp' γ hγ).elim
    · refine ⟨_, mem_image_of_mem _ hg, ?_⟩
      have h1 : (g⁻¹ * γ : SL2C) • p = ![x, y, t] := by
        rw [mul_smul, inv_smul_eq_iff]; exact hx
      have h2 : ContinuousAt (fun q => ((g⁻¹ * γ : SL2C) • q) 2) p := (continuous_apply 2).continuousAt.comp (hsmulc _ p hp)
      have h3 : T g < ((g⁻¹ * γ : SL2C) • p) 2 := by rw [h1]; exact ht
      filter_upwards [hopen.mem_nhds hp, continuousAt_const.eventually_lt h2 h3] with q hq h4
      have h5 : (g⁻¹ * γ : SL2C) • q ∈ upperHalfSpace := hmem _ q hq
      have h6 := hTe g (hC1 g hg) (((g⁻¹ * γ : SL2C) • q) 0) (((g⁻¹ * γ : SL2C) • q) 1) (((g⁻¹ * γ : SL2C) • q) 2) h5 h4
      have h7 : (![((g⁻¹ * γ : SL2C) • q) 0, ((g⁻¹ * γ : SL2C) • q) 1, ((g⁻¹ * γ : SL2C) • q) 2] : Fin 3 → ℝ) = (g⁻¹ * γ : SL2C) • q := by
        funext i; fin_cases i <;> rfl
      rw [h7, mul_smul, smul_inv_smul] at h6
      exact (hinv γ γ.2 q hq).symm.trans h6
  -- the density of `u`
  obtain ⟨κu, hκu⟩ := exists_of_lift hlift density density_of_lift
  obtain ⟨n, hn⟩ := exists_integral_density hD h hfree hlift hu hinv hK hKU (hC.image e) hout hκu
  -- the exact form
  choose! b hbl using hs
  choose! c hcl using hlift
  let W : (Fin 3 → ℝ) → Fin 3 → ℂ := fun p => mixedField (b p) (c p) p
  have hW : ∀ p ∈ upperHalfSpace, ∀ β v, IsLift s p β → IsLift u p v → W p = mixedField β v p := fun p hp β v hβ hv => by
    simp only [W, mixedField, mixed, logDeriv_of_lift p β (b p) (hβ.eq_or_neg (hbl p hp)), logDeriv_of_lift p v (c p) (hv.eq_or_neg (hcl p hp))]
  have hWe : ∀ p ∈ upperHalfSpace, ∀ β v, IsLift s p β → IsLift u p v → ∀ᶠ q in 𝓝 p, W q = mixedField β v q := fun p hp β v hβ hv => by
    filter_upwards [hopen.mem_nhds hp, hβ.eventually, hv.eventually] with q h1 h2 h3 using hW q h1 β v h2 h3
  have hWc : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) upperHalfSpace := fun i p hp =>
    ((contDiffAt_mixedField (hbl p hp).contDiffAt (hcl p hp).contDiffAt i).congr_of_eventuallyEq
      ((hWe p hp _ _ (hbl p hp) (hcl p hp)).mono fun q hq => congrFun hq i)).contDiffWithinAt
  have hWinv : IsInvariantField Γ W := fun γ hγ p hp i => by
    have h0 : ∀ᶠ q in 𝓝 p, q ∈ upperHalfSpace := hopen.mem_nhds hp
    have h1 := ((hbl p hp).mul_left γ).smul hp (hbl _ (hmem γ p hp)) (h0.mono fun q hq => he γ hγ q hq)
    have h2 := (hcl p hp).smul hp (hcl _ (hmem γ p hp)) (h0.mono fun q hq => hinv γ hγ q hq)
    obtain ⟨γ', h1'⟩ : ∃ γ', ∀ᶠ q in 𝓝 p, b (γ • p) (γ • q) = γ' * b p q := by
      rcases h1 with h1 | h1
      exacts [⟨γ, h1⟩, ⟨-γ, h1.mono fun q hq => by rw [hq, neg_mul]⟩]
    obtain ⟨δ, h2'⟩ : ∃ δ, ∀ᶠ q in 𝓝 p, c (γ • p) (γ • q) = δ * c p q := by
      rcases h2 with h2 | h2
      exacts [⟨1, h2.mono fun q hq => by rw [hq, one_mul]⟩, ⟨-1, h2.mono fun q hq => by rw [hq, neg_mul, one_mul]⟩]
    obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
    have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
      filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
    have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
      have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp) 2
      rw [this]; exact_mod_cast hdet
    have key := mixedField_of_comp γ' δ hφ (fun i j => ((hbl _ (hmem γ p hp)).contDiffAt i j).differentiableAt (by norm_num))
      (fun i j => ((hbl p hp).contDiffAt i j).differentiableAt (by norm_num)) h1'
      (fun i j => ((hcl _ (hmem γ p hp)).contDiffAt i j).differentiableAt (by norm_num))
      (fun i j => ((hcl p hp).contDiffAt i j).differentiableAt (by norm_num)) h2' i
    rw [hφ.fderiv, ← hdet']
    show (L.det : ℂ) * (p 2 : ℂ) ^ 3 * mixedField (b (γ • p)) (c (γ • p)) (γ • p) i =
      (p 2 : ℂ) ^ 3 * ∑ j, (L (Pi.single j 1) i : ℂ) * mixedField (b p) (c p) p j
    linear_combination (p 2 : ℂ) ^ 3 * key
  have hdiv : ∀ p ∈ upperHalfSpace, div W p = 2 * κ' p - 2 * κ p + 2 * κu p := fun p hp => by
    obtain ⟨β', hβ'⟩ := hs' p hp
    have hβ := hbl p hp
    have hv := hβ.inv_mul hβ'
    have h1 : div W p = div (mixedField (b p) fun q => (β' q)⁻¹ * b p q) p := Finset.sum_congr rfl fun i _ => by
      have h3 : (fun q => W q i) =ᶠ[𝓝 p] fun q => mixedField (b p) (fun q => (β' q)⁻¹ * b p q) q i :=
        (hWe p hp _ _ hβ hv).mono fun q hq => congrFun hq i
      rw [h3.fderiv_eq]
    have h2 := density_mul_inv hβ.contDiffAt hv.contDiffAt
    have h3 : (fun q => b p q * ((β' q)⁻¹ * b p q)⁻¹) = β' := funext fun q => by group
    rw [h3] at h2
    rw [h1, div_mixedField, hκ p hp _ hβ, hκ' p hp _ hβ', hκu p hp _ hv]
    linear_combination -h2
  have hframe : ∀ {σ : (Fin 3 → ℝ) → SL2C} {k : (Fin 3 → ℝ) → ℂ}, (∀ p ∈ upperHalfSpace, ∃ β, IsLift σ p β) →
      (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (σ (γ • p)) (γ * σ p)) → (∀ p ∈ upperHalfSpace, ∀ β, IsLift σ p β → k p = density β p) →
      ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * k (γ • p) = (p 2 : ℂ) ^ 3 * k p := fun {σ k} h1 h2 h3 γ hγ p hp => by
    obtain ⟨β, hβ⟩ := h1 p hp
    obtain ⟨β', hβ'⟩ := h1 _ (hmem γ p hp)
    have h4 : density (fun q => γ * β q) p = density β p := by
      have h5 := density_of_comp (β := β) (β' := fun q => γ * β q) (φ := fun q => q) γ (hasFDerivAt_id p)
        (fun i j => ((hβ.mul_left γ).contDiffAt i j).differentiableAt (by norm_num))
        (fun i j => (hβ.contDiffAt i j).differentiableAt (by norm_num)) (Eventually.of_forall fun q => rfl)
      rw [h5, ContinuousLinearMap.det, ContinuousLinearMap.coe_id, LinearMap.det_id]
      simp
    rw [h3 p hp β hβ, h3 _ (hmem γ p hp) β' hβ', ← h4]
    exact density_smul_of_lift hp (hβ.mul_left γ) hβ' (by filter_upwards [hopen.mem_nhds hp] with q hq using h2 γ hγ q hq)
  have hκuinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * κu (γ • p) = (p 2 : ℂ) ^ 3 * κu p := fun γ hγ p hp => by
    rw [hκu p hp _ (hcl p hp), hκu _ (hmem γ p hp) _ (hcl _ (hmem γ p hp))]
    exact density_smul_of_lift hp (hcl p hp) (hcl _ (hmem γ p hp)) (by filter_upwards [hopen.mem_nhds hp] with q hq using hinv γ hγ q hq)
  have hW0 : ∫ p in D, div W p = 0 := by
    refine integral_exact_eq_zero hD h hWc hWinv (fun γ hγ p hp => ?_) hK hKU fun p hp h0 => ?_
    · rw [hdiv p hp, hdiv _ (hmem γ p hp)]
      linear_combination 2 * hframe hs' he' hκ' γ hγ p hp - 2 * hframe (fun p hp => ⟨_, hbl p hp⟩) he hκ γ hγ p hp +
        2 * hκuinv γ hγ p hp
    · by_contra hc
      push_neg at hc
      obtain ⟨a, -, ha⟩ := hout p hp fun γ => hc γ γ.2
      refine h0 ?_
      rw [hW p hp _ _ (hbl p hp) (IsLift.const ha)]
      funext i
      fin_cases i <;> simp [mixedField, mixed, logDeriv_const, tr]
  have hκui : IntegrableOn κu D := by
    refine integrableOn_of_support hD h (fun p hp => ?_) (fun γ p hp => hκuinv γ γ.2 p hp) hK hKU fun p hp h0 => ?_
    · refine ((continuousAt_density (hcl p hp).contDiffAt).congr ?_).continuousWithinAt
      filter_upwards [hopen.mem_nhds hp, (hcl p hp).eventually] with q h1 h2 using (hκu q h1 _ h2).symm
    · by_contra hc
      push_neg at hc
      obtain ⟨a, -, ha⟩ := hout p hp hc
      refine h0 ?_
      rw [hκu p hp _ (IsLift.const ha), density_eq_tri, logDeriv_const]
      simp [tri]
  have hfin : ∫ p in D, (2 * κ' p - 2 * κ p + 2 * κu p) = 0 := by
    rw [← hW0]
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p hp using (hdiv p hp).symm
  rw [integral_add (f := fun p => 2 * κ' p - 2 * κ p) ((hi'.const_mul 2).sub (hi.const_mul 2)) (hκui.const_mul 2),
    integral_sub (hi'.const_mul 2) (hi.const_mul 2), integral_const_mul, integral_const_mul, integral_const_mul, hn] at hfin
  have hfin' : 2 * (∫ p in D, κ' p) - 2 * (∫ p in D, κ p) + 2 * (n * (2 * Real.pi ^ 2 : ℝ) : ℂ) = 0 := hfin
  refine ⟨n, ?_⟩
  generalize (∫ p in D, κ' p) = a at *
  generalize (∫ p in D, κ p) = b at *
  linear_combination -hfin' / 2

end QOU.HyperbolicVolume.Neumann
