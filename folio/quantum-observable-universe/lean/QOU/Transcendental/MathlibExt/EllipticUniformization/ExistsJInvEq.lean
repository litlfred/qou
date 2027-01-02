import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.ExistsHomothety

/-!
# The modular invariant takes every value

Suppose that `j` misses the value `w`. Then `f = 32 E³ - w D`, a form of weight 12, has no zero, and
`D / f` is an invariant function that tends to `0` at the cusp. An invariant function that is
bounded at the cusp is constant, so `D / f = 0`. But `D` has no zero.

Archimedean step: T2 `exists_jInv_eq`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Filter Topology

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- **Every complex number is a value of the modular invariant.** -/
theorem exists_jInv_eq (w : ℂ) : ∃ τ : ℂ, 0 < τ.im ∧ jInv τ = w := by
  by_contra hw
  push Not at hw
  have hf : IsForm 12 fun τ => thE τ ^ 3 - w / 32 * thD τ :=
    (isForm_thE.pow 3).sub_smul isForm_thD (w / 32)
  have hf0 : ∀ τ : ℂ, 0 < τ.im → thE τ ^ 3 - w / 32 * thD τ ≠ 0 := fun τ h h0 => hw τ h (by
    show 32 * thE τ ^ 3 / thD τ = w
    rw [div_eq_iff (thD_ne h)]; linear_combination 32 * h0)
  have hi : IsInv fun τ => thD τ / (thE τ ^ 3 - w / 32 * thD τ) :=
    { diff := fun τ h => (isForm_thD.diff τ h).div (hf.diff τ h) (hf0 τ h)
      add_one := fun τ _ => by
        have := hf.add_one τ
        rw [this, isForm_thD.add_one]
      inv := fun τ h => by
        have h0 : τ ≠ 0 := fun e => by simp [e] at h
        have := hf.inv τ h
        rw [this, isForm_thD.inv τ h, mul_div_mul_left _ _ (pow_ne_zero 12 h0)] }
  have hD : Tendsto thD (comap Complex.im atTop) (𝓝 0) := by
    have h1 : Tendsto (fun τ => 256 * nome τ ^ 2 * serD (nome τ)) (comap Complex.im atTop)
        (𝓝 (256 * 0 ^ 2 * serD 0)) :=
      ((tendsto_nome.pow 2).const_mul 256).mul
        ((isSer_serD (A := ⊤)).continuousAt.tendsto.comp tendsto_nome)
    rw [zero_pow two_ne_zero, mul_zero, zero_mul] at h1
    refine h1.congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (serD_nome h).symm
  obtain ⟨c, hc, hE⟩ := tendsto_thE_ne
  have h0 : Tendsto (fun τ => thD τ / (thE τ ^ 3 - w / 32 * thD τ)) (comap Complex.im atTop)
      (𝓝 0) := by
    have h2 : Tendsto (fun τ => thD τ / (thE τ ^ 3 - w / 32 * thD τ)) (comap Complex.im atTop)
        (𝓝 (0 / (c ^ 3 - w / 32 * 0))) :=
      hD.div ((hE.pow 3).sub (hD.const_mul (w / 32))) (by simpa using hc)
    rwa [zero_div] at h2
  have hb : ∀ᶠ τ : ℂ in comap Complex.im atTop, ‖thD τ / (thE τ ^ 3 - w / 32 * thD τ)‖ ≤ 1 := by
    have := h0.norm
    rw [norm_zero] at this
    filter_upwards [this.eventually (gt_mem_nhds one_pos)] with τ hτ using hτ.le
  rw [eventually_comap] at hb
  obtain ⟨R, hR⟩ := eventually_atTop.1 hb
  obtain ⟨a, ha⟩ := hi.const ⟨1, R, fun τ _ hτ => hR τ.im hτ τ rfl⟩
  have : (comap Complex.im atTop).NeBot := comap_neBot fun s hs => by
    obtain ⟨t, ht⟩ := mem_atTop_sets.1 hs
    exact ⟨⟨0, t⟩, ht t le_rfl⟩
  have ha0 : a = 0 := tendsto_nhds_unique (tendsto_const_nhds.congr' (by
    filter_upwards [eventually_im_pos] with τ h using (ha τ h).symm)) h0
  have h1 := ha Complex.I (by simp)
  rw [ha0, div_eq_zero_iff] at h1
  exact h1.elim (thD_ne (by simp)) (hf0 _ (by simp))

end

end MathlibExt.ModularInvariantOrbits
