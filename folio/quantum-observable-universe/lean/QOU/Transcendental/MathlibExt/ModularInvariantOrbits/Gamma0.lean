import QOU.Transcendental.MathlibExt.ModularInvariantOrbits

/-!
# The values of `j` at `τ` and at `N τ` determine `τ` up to `Γ₀(N)`

If `j(τ) = j(τ')` and `j(N τ) = j(N τ')`, there are two transformations of determinant `1`, one for
each equation. Both give a transformation from `τ'` to `τ`. If `τ'` satisfies no quadratic equation
over `ℤ`, the two are proportional, and this forces `N` to divide the lower left entry of the first.

Archimedean step: T3 `exists_gamma0_of_jInv_eq`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The values of `j` at `τ` and at `N τ` determine `τ` up to `Γ₀(N)`**, for every `τ` that
satisfies no quadratic equation over the integers. -/
theorem exists_gamma0_of_jInv_eq {N : ℕ} (hN : 0 < N) {τ τ' : ℂ} (h : 0 < τ.im)
    (h' : 0 < τ'.im) (hj : jInv τ = jInv τ') (hjN : jInv (N * τ) = jInv (N * τ'))
    (hq : ∀ x y z : ℤ, (x : ℂ) * τ' ^ 2 + y * τ' + z = 0 → x = 0 ∧ y = 0 ∧ z = 0) :
    ∃ a b c d : ℤ, a * d - b * c = 1 ∧ (N : ℤ) ∣ c ∧ τ * (c * τ' + d) = a * τ' + b := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  obtain ⟨a, b, c, d, hdet, he⟩ := exists_smul_of_jInv_eq h h' hj
  obtain ⟨a', b', c', d', hdet', he'⟩ := exists_smul_of_jInv_eq (τ := N * τ) (τ' := N * τ')
    (by simpa using mul_pos hN' h) (by simpa using mul_pos hN' h') hjN
  refine ⟨a, b, c, d, hdet, ?_, he⟩
  obtain ⟨k1, k2, k3⟩ := hq (N * a * (N * c') - N * a' * c)
    (N * a * d' + N * b * (N * c') - (N * a' * d + b' * c)) (N * b * d' - b' * d) (by
      push_cast
      linear_combination (c * τ' + d : ℂ) * he' - (N * (c' * (N * τ') + d') : ℂ) * he)
  have hN0 : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
  set s : ℤ := N * a * d' - b' * c with hs
  have hc : c = s * c' := by
    refine mul_left_cancel₀ hN0 ?_
    linear_combination (-(N * c) : ℤ) * hdet' - d' * k1
  have hs2 : s ^ 2 = (N : ℤ) ^ 2 := by
    linear_combination s * k2 - (N * b * d' - b' * d) * k1 +
      (N : ℤ) ^ 2 * (a' * d' - b' * c') * hdet + (N : ℤ) ^ 2 * hdet'
  have : (N : ℤ) ∣ s := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 hs2 with e | e <;> simp [e]
  exact hc ▸ this.mul_right c'

end

end MathlibExt.ModularInvariantOrbits
