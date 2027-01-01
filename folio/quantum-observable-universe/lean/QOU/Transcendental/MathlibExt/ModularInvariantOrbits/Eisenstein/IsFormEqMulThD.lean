import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormTendsto

/-!
# `G₄` and `G₆` in theta nullvalues: `IsForm.eq_mul_thD`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsForm.eq_mul_thD`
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

/-- A form of weight `12` which vanishes at the cusp is a multiple of `(θ₂ θ₃ θ₄)⁸`. -/
theorem IsForm.eq_mul_thD (hf : IsForm 12 f) (h0 : Tendsto f (comap Complex.im atTop) (𝓝 0)) :
    ∃ c, ∀ τ : ℂ, 0 < τ.im → f τ = c * thD τ := by
  have h1 : f =O[comap Complex.im atTop] thD :=
    (Function.Periodic.exp_decay_of_zero_at_inf one_pos (by simpa using hf.add_one)
      (eventually_im_pos.mono hf.diff) h0).trans decay_isBigO
  have hi : IsInv fun τ => f τ / thD τ :=
    { diff := fun τ h => (hf.diff τ h).div (isForm_thD.diff τ h) (thD_ne h)
      add_one := fun τ _ => by rw [hf.add_one, isForm_thD.add_one]
      inv := fun τ h => by
        have h0 : τ ≠ 0 := fun e => by simp [e] at h
        rw [hf.inv τ h, isForm_thD.inv τ h, mul_div_mul_left _ _ (pow_ne_zero 12 h0)] }
  obtain ⟨C, hC⟩ := h1.bound
  rw [eventually_comap] at hC
  obtain ⟨R, hR⟩ := eventually_atTop.1 hC
  obtain ⟨c, hc⟩ := hi.const ⟨C, R, fun τ h hτ => by
    rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (thD_ne h))]
    exact hR τ.im hτ τ rfl⟩
  exact ⟨c, fun τ h => by rw [← hc τ h, div_mul_cancel₀ _ (thD_ne h)]⟩

end

end MathlibExt.ModularInvariantOrbits
