import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsFormNrm

/-!
# Forms for `Γ₀(5)`: `eq_mul_pow`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `eq_mul_pow`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.BringSchottkyZeros MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {G : ℂ → ℂ}

/-- A form of weight `12 m` that vanishes to order `m` at the cusp is a multiple of `D ^ m`. -/
theorem eq_mul_pow {m : ℕ} {f : ℂ → ℂ} (hf : IsForm (12 * m) f)
    (h : f =O[comap Complex.im atTop] fun τ => thD τ ^ m) :
    ∃ c, ∀ τ : ℂ, 0 < τ.im → f τ = c * thD τ ^ m := by
  have hi : IsInv fun τ => f τ / thD τ ^ m :=
    { diff := fun τ h => (hf.diff τ h).div ((isForm_thD.diff τ h).pow m) (pow_ne_zero m (thD_ne h))
      add_one := fun τ _ => by rw [hf.add_one, isForm_thD.add_one]
      inv := fun τ h => by
        have h0 : τ ≠ 0 := fun e => by simp [e] at h
        rw [hf.inv τ h, isForm_thD.inv τ h, mul_pow, ← pow_mul,
          mul_div_mul_left _ _ (pow_ne_zero _ h0)] }
  obtain ⟨C, hC⟩ := h.bound
  rw [eventually_comap] at hC
  obtain ⟨R, hR⟩ := eventually_atTop.1 hC
  obtain ⟨c, hc⟩ := hi.const ⟨C, R, fun τ h hτ => by
    rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (pow_ne_zero m (thD_ne h)))]
    exact hR τ.im hτ τ rfl⟩
  exact ⟨c, fun τ h => by rw [← hc τ h, div_mul_cancel₀ _ (pow_ne_zero m (thD_ne h))]⟩

end

end MathlibExt.BringSchottkyZeros
