import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvFormula
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.IsLatticeSmul
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.EisSmul

/-!
# Every elliptic curve comes from a lattice

For `g₂`, `g₃` with `g₂³ ≠ 27 g₃²` there are `τ` in the upper half-plane and `l ≠ 0` such that the
lattice `l (ℤ τ + ℤ)` has these invariants. For `τ` take a point where `j` has the value
`1728 g₂³ / (g₂³ - 27 g₃²)`. Then the invariants of `ℤ τ + ℤ` are proportional to `g₂`, `g₃` with
weights 4 and 6.

Archimedean step: T2 `exists_lattice`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- **The uniformization theorem for elliptic curves**: every pair `g₂`, `g₃` with nonzero
discriminant is the pair of invariants of a lattice. -/
theorem exists_lattice {g₂ g₃ : ℂ} (hg : g₂ ^ 3 - 27 * g₃ ^ 2 ≠ 0) :
    ∃ τ : ℂ, 0 < τ.im ∧ jInv τ * (g₂ ^ 3 - 27 * g₃ ^ 2) = 1728 * g₂ ^ 3 ∧ ∃ l : ℂ, l ≠ 0 ∧
      IsLattice ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
      60 * eis ((AddMonoidHom.mulLeft l).comp (per τ)) 4 = g₂ ∧
      140 * eis ((AddMonoidHom.mulLeft l).comp (per τ)) 6 = g₃ := by
  obtain ⟨τ, h, hj⟩ := exists_jInv_eq (1728 * g₂ ^ 3 / (g₂ ^ 3 - 27 * g₃ ^ 2))
  have hj' := (eq_div_iff hg).1 hj
  have hd := (isLattice_per h).disc_ne_zero
  have hf := jInv_mul_disc h
  set u := 60 * eis (per τ) 4 with hu
  set v := 140 * eis (per τ) 6 with hv
  -- a common homothety for the discriminants
  obtain ⟨m, hm⟩ := IsAlgClosed.exists_pow_nat_eq ((g₂ ^ 3 - 27 * g₃ ^ 2) / (u ^ 3 - 27 * v ^ 2))
    (n := 12) (by norm_num)
  have hm0 : m ≠ 0 := fun e => div_ne_zero hg hd (by rw [← hm, e]; norm_num)
  have hD : g₂ ^ 3 - 27 * g₃ ^ 2 = m ^ 12 * (u ^ 3 - 27 * v ^ 2) := by rw [hm, div_mul_cancel₀ _ hd]
  have h3 : g₂ ^ 3 = (m ^ 4 * u) ^ 3 := by
    linear_combination (hj' - m ^ 12 * hf - jInv τ * hD) / (-1728)
  obtain ⟨r, hr, h2⟩ : ∃ r : ℂ, r ^ 3 = 1 ∧ g₂ = r * (m ^ 4 * u) := by
    by_cases h0 : m ^ 4 * u = 0
    · exact ⟨1, one_pow 3, by
        rw [h0, mul_zero]; rw [h0] at h3
        exact pow_eq_zero_iff three_ne_zero |>.1 (by simpa using h3)⟩
    · exact ⟨g₂ / (m ^ 4 * u), by rw [div_pow, h3, div_self (pow_ne_zero 3 h0)],
        (div_mul_cancel₀ _ h0).symm⟩
  have hr0 : r ≠ 0 := fun e => by simp [e] at hr
  have h4 : g₂ = (m * r) ^ 4 * u := by rw [h2]; linear_combination -(r * m ^ 4 * u) * hr
  have h6 : g₃ ^ 2 = ((m * r) ^ 6 * v) ^ 2 := by
    linear_combination (h3 - hD) / 27 - (m ^ 12 * v ^ 2) * (r ^ 9 + r ^ 6 + r ^ 3 + 1) * hr
  obtain ⟨k, hk, h4, h6⟩ : ∃ k : ℂ, k ≠ 0 ∧ g₂ = k ^ 4 * u ∧ g₃ = k ^ 6 * v := by
    have hl := mul_ne_zero hm0 hr0
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h6 with h6 | h6
    · exact ⟨m * r, hl, h4, h6⟩
    · refine ⟨m * r * Complex.I, mul_ne_zero hl Complex.I_ne_zero, ?_, ?_⟩
      · rw [mul_pow, Complex.I_pow_four, mul_one, h4]
      · rw [mul_pow (m * r) Complex.I, show Complex.I ^ 6 = -1 by
          rw [show 6 = 4 + 2 by rfl, pow_add, Complex.I_pow_four, Complex.I_sq, one_mul], h6]
        ring
  refine ⟨τ, h, hj', k⁻¹, inv_ne_zero hk, isLattice_smul (isLattice_per h) (inv_ne_zero hk), ?_, ?_⟩
  · rw [eis_smul, inv_pow, inv_inv, h4, hu]; ring
  · rw [eis_smul, inv_pow, inv_inv, h6, hv]; ring

end

end MathlibExt.ModularInvariantOrbits
