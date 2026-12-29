import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.IsLatticeSmul

/-!
# Points with the same `j` have homothetic lattices: `exists_homothety`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `exists_homothety`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- Points with the same `j` have lattices whose `G₄` and `G₆` differ by a homothety. -/
theorem exists_homothety {τ τ' : ℂ} (h : 0 < τ.im) (h' : 0 < τ'.im) (hj : jInv τ = jInv τ') :
    ∃ l : ℂ, l ≠ 0 ∧ eis (per τ) 4 = l ^ 4 * eis (per τ') 4 ∧
      eis (per τ) 6 = l ^ 6 * eis (per τ') 6 := by
  have hD := thD_ne h
  have hD' := thD_ne h'
  obtain ⟨m, hm⟩ := IsAlgClosed.exists_pow_nat_eq (thD τ / thD τ') (n := 12) (by norm_num)
  have hm0 : m ≠ 0 := fun e => div_ne_zero hD hD' (by rw [← hm, e]; norm_num)
  have hmD : thD τ = m ^ 12 * thD τ' := by rw [hm, div_mul_cancel₀ _ hD']
  have hE3 : thE τ ^ 3 = (m ^ 4 * thE τ') ^ 3 := by
    have h1 : 32 * thE τ ^ 3 / thD τ = 32 * thE τ' ^ 3 / thD τ' := hj
    rw [hmD] at h1
    have hm12 : m ^ 12 ≠ 0 := pow_ne_zero 12 hm0
    field_simp at h1
    linear_combination h1
  obtain ⟨u, hu, hE⟩ : ∃ u : ℂ, u ^ 3 = 1 ∧ thE τ = u * (m ^ 4 * thE τ') := by
    by_cases h0 : m ^ 4 * thE τ' = 0
    · exact ⟨1, one_pow 3, by
        rw [h0, mul_zero]; rw [h0] at hE3
        exact pow_eq_zero_iff three_ne_zero |>.1 (by simpa using hE3)⟩
    · exact ⟨thE τ / (m ^ 4 * thE τ'), by rw [div_pow, hE3, div_self (pow_ne_zero 3 h0)],
        (div_mul_cancel₀ _ h0).symm⟩
  have hu0 : u ≠ 0 := fun e => by simp [e] at hu
  have hE' : thE τ = (m * u) ^ 4 * thE τ' := by
    rw [hE]; linear_combination -(u * m ^ 4 * thE τ') * hu
  have hD2 : thD τ = (m * u) ^ 12 * thD τ' := by
    rw [hmD]; linear_combination -(m ^ 12 * thD τ') * (u ^ 9 + u ^ 6 + u ^ 3 + 1) * hu
  obtain ⟨a, ha⟩ := eis_four
  obtain ⟨b, c, hbc⟩ := eis_six_sq
  have h4 : eis (per τ) 4 = (m * u) ^ 4 * eis (per τ') 4 := by
    rw [ha τ h, ha τ' h', hE']; ring
  have h6 : eis (per τ) 6 ^ 2 = ((m * u) ^ 6 * eis (per τ') 6) ^ 2 := by
    rw [mul_pow, hbc τ h, hbc τ' h', hE', hD2]; ring
  have hl := mul_ne_zero hm0 hu0
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h6 with h6 | h6
  · exact ⟨m * u, hl, h4, h6⟩
  · refine ⟨m * u * I, mul_ne_zero hl I_ne_zero, ?_, ?_⟩
    · rw [mul_pow, I_pow_four, mul_one, h4]
    · rw [mul_pow (m * u) I, show I ^ 6 = -1 by
        rw [show 6 = 4 + 2 by rfl, pow_add, I_pow_four, I_sq, one_mul], h6]
      ring

end

end MathlibExt.ModularInvariantOrbits
