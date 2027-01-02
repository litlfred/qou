import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.EisSixSq

/-!
# `G₄` and `G₆` in theta nullvalues: `eis_four`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `eis_four`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {k : ℕ} {f g : ℂ → ℂ}

/-- `G₄ = a E` for a constant `a`. -/
theorem eis_four : ∃ a : ℂ, ∀ τ : ℂ, 0 < τ.im → eis (per τ) 4 = a * thE τ := by
  have h4 := isForm_eis (k := 4) (by norm_num)
  obtain ⟨c, hc, h1⟩ := tendsto_thE_ne
  obtain ⟨d, h2⟩ := h4.tendsto
  have h3 := h4.sub_smul isForm_thE (d / c)
  have h0 : Tendsto (fun τ => eis (per τ) 4 - d / c * thE τ) (comap Complex.im atTop) (𝓝 0) := by
    have := h2.sub (h1.const_mul (d / c))
    rwa [div_mul_cancel₀ _ hc, sub_self] at this
  obtain ⟨b, hb⟩ := (h3.pow 3).eq_mul_thD (by simpa using h0.pow 3)
  have hO := (Function.Periodic.exp_decay_of_zero_at_inf one_pos
    (by simpa using h3.add_one) (eventually_im_pos.mono h3.diff) h0).trans decay_isBigO
  have hne : (comap Complex.im atTop).NeBot := comap_neBot fun s hs => by
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    exact ⟨x * I, by simpa using hx⟩
  have hb0 : b = 0 := by
    have hsq : Tendsto (fun τ => (eis (per τ) 4 - d / c * thE τ) ^ 2) (comap Complex.im atTop)
        (𝓝 0) := by
      simpa using h0.pow 2
    have h5 : (fun τ => b * thD τ) =o[comap Complex.im atTop] fun τ => (1 : ℂ) * thD τ := by
      refine (((isLittleO_one_iff ℂ).2 hsq).mul_isBigO hO).congr' ?_ .rfl
      filter_upwards [eventually_im_pos] with τ h
      rw [← hb τ h]; ring
    have h6 : (fun _ : ℂ => b) =o[comap Complex.im atTop] fun _ => (1 : ℂ) := by
      refine isLittleO_iff.2 fun ε hε => ?_
      filter_upwards [isLittleO_iff.1 h5 hε, eventually_im_pos] with τ h7 h
      rw [norm_mul, norm_mul, ← mul_assoc] at h7
      exact le_of_mul_le_mul_right h7 (norm_pos_iff.2 (thD_ne h))
    exact tendsto_nhds_unique tendsto_const_nhds ((isLittleO_one_iff ℂ).1 h6)
  refine ⟨d / c, fun τ h => ?_⟩
  have := hb τ h
  rw [hb0, zero_mul] at this
  exact sub_eq_zero.1 (pow_eq_zero_iff three_ne_zero |>.1 this)

end

end MathlibExt.ModularInvariantOrbits
