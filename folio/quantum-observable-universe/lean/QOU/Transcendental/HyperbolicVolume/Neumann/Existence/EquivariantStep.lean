import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.AvoidZero

/-!
# An equivariant section can be moved off zero in one chart

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_equivariant_step
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric Topology Module Filter

/-- **An equivariant section, moved in one chart.** A group `G` acts on `E` and preserves the open set `U`. Let `c` be a cocycle with values in
the endomorphisms of `F`, where `dim E < dim F`, and let `r` be a section, that is, `r (γ • p) = c γ p (r p)`. Let `f` be a function with
support in `A ⊆ N`, where `N` is open and disjoint from its translates, and the translates of `A` are locally finite. Then there is a section `r'`
that has no zero on the translates of `{f ≠ 0}`, and that is equal to `r` elsewhere. -/
theorem exists_equivariant_step {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F] (hdim : finrank ℝ E < finrank ℝ F) [Group G] [MulAction G E] {U : Set E} (hU : IsOpen U)
    (hs : ∀ γ : G, ContDiffOn ℝ (⊤ : ℕ∞) (fun p : E => γ • p) U)
    {c : G → E → F →L[ℝ] F} (hc : ∀ γ, ContDiffOn ℝ (⊤ : ℕ∞) (c γ) U) (h1 : ∀ p ∈ U, ∀ v, c 1 p v = v)
    (hmul : ∀ γ δ, ∀ p ∈ U, ∀ v, c (γ * δ) p v = c γ (δ • p) (c δ p v)) {r : E → F} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r U)
    (heq : ∀ γ, ∀ p ∈ U, r (γ • p) = c γ p (r p)) {A N : Set E} (hAN : A ⊆ N) (hN : IsOpen N) (hNU : N ⊆ U)
    (hdis : ∀ γ : G, ∀ p ∈ N, γ • p ∈ N → γ = 1) (hA : ∀ p ∈ U, (∀ γ : G, γ • p ∉ A) → ∀ᶠ q in 𝓝 p, ∀ γ : G, γ • q ∉ A)
    {f : E → ℝ} (hf : ContDiff ℝ (⊤ : ℕ∞) f) (hfA : ∀ p, f p ≠ 0 → p ∈ A) :
    ∃ r' : E → F, ContDiffOn ℝ (⊤ : ℕ∞) r' U ∧ (∀ γ, ∀ p ∈ U, r' (γ • p) = c γ p (r' p)) ∧
      (∀ p ∈ U, ∀ γ : G, f (γ • p) ≠ 0 → r' p ≠ 0) ∧ ∀ p, (∀ γ : G, f (γ • p) = 0) → r' p = r p := by
  obtain ⟨v, -, hv⟩ := exists_avoid_zero hdim hN ((hr.mono hNU).of_le (by exact_mod_cast le_top)) (hf.contDiffOn.of_le (by exact_mod_cast le_top))
    one_pos
  have huniq : ∀ (γ δ : G) (p : E), γ • p ∈ N → δ • p ∈ N → γ = δ := fun γ δ p h1 h2 => by
    have h3 := hdis (δ * γ⁻¹) (γ • p) h1 (by rwa [mul_smul, inv_smul_smul])
    exact (mul_inv_eq_one.1 h3).symm
  have hex : ∀ p, ∃ y : F, (∀ γ : G, γ • p ∈ N → y = r p + f (γ • p) • c γ⁻¹ (γ • p) v) ∧ ((∀ γ : G, γ • p ∉ N) → y = r p) := fun p => by
    by_cases h : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := h
      exact ⟨_, fun δ hδ => by rw [huniq _ _ p hδ hγ], fun h => (h γ hγ).elim⟩
    · exact ⟨r p, fun γ hγ => (h ⟨γ, hγ⟩).elim, fun _ => rfl⟩
  choose r' e1' e0 using hex
  have e1 : ∀ (γ : G) p, γ • p ∈ N → r' p = r p + f (γ • p) • c γ⁻¹ (γ • p) v := fun γ p => e1' p γ
  have e2 : ∀ p, (∀ γ : G, γ • p ∉ A) → r' p = r p := fun p h => by
    by_cases hex : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := hex
      rw [e1 γ p hγ, not_not.1 fun h0 => h γ (hfA _ h0), zero_smul, add_zero]
    · exact e0 p fun γ h => hex ⟨γ, h⟩
  refine ⟨r', fun p hp => ContDiffAt.contDiffWithinAt ?_, fun γ p hp => ?_, fun p hp γ hγ h0 => ?_, fun p hex => ?_⟩
  · by_cases hex : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := hex
      have hgp : ContDiffAt ℝ (⊤ : ℕ∞) (fun q : E => γ • q) p := (hs γ).contDiffAt (hU.mem_nhds hp)
      have h2 : ∀ᶠ q in 𝓝 p, γ • q ∈ N := hgp.continuousAt.preimage_mem_nhds (hN.mem_nhds hγ)
      refine ContDiffAt.congr_of_eventuallyEq ?_ (h2.mono fun q hq => e1 γ q hq)
      have h3 : ContDiffAt ℝ (⊤ : ℕ∞) (fun q => c γ⁻¹ (γ • q)) p := ((hc γ⁻¹).contDiffAt (hU.mem_nhds (hNU hγ))).comp p hgp
      exact (hr.contDiffAt (hU.mem_nhds hp)).add ((hf.contDiffAt.comp p hgp).smul (h3.clm_apply contDiffAt_const))
    · exact (hr.contDiffAt (hU.mem_nhds hp)).congr_of_eventuallyEq
        ((hA p hp fun γ h => hex ⟨γ, hAN h⟩).mono fun q hq => e2 q hq)
  · by_cases hex : ∃ δ : G, δ • p ∈ N
    · obtain ⟨δ, hδ⟩ := hex
      have h2 : (δ * γ⁻¹) • γ • p = δ • p := by rw [mul_smul, inv_smul_smul]
      have h3 := hmul γ δ⁻¹ (δ • p) (hNU hδ) v
      rw [inv_smul_smul] at h3
      rw [e1 δ p hδ, e1 (δ * γ⁻¹) (γ • p) (by rwa [h2]), h2, heq γ p hp, map_add, map_smul, ← h3, mul_inv_rev, inv_inv]
    · have h2 : ∀ δ : G, δ • p ∉ A := fun δ h => hex ⟨δ, hAN h⟩
      rw [e2 p h2, e2 (γ • p) fun δ h => h2 (δ * γ) (by rwa [mul_smul]), heq γ p hp]
  · have hN' := hAN (hfA _ hγ)
    refine hv (γ • p) hN' hγ ?_
    have h3 := hmul γ γ⁻¹ (γ • p) (hNU hN') v
    rw [mul_inv_cancel, h1 _ (hNU hN'), inv_smul_smul] at h3
    rw [heq γ p hp, h3, ← map_smul, ← map_add, ← e1 γ p hN', h0, map_zero]
  · by_cases hN' : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := hN'
      rw [e1 γ p hγ, hex, zero_smul, add_zero]
    · exact e0 p fun γ h => hN' ⟨γ, h⟩

end QOU.HyperbolicVolume.Neumann
