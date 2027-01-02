import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IsFamEqZero

/-!
# Identities between forms: `isFam_E5`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isFam_E5`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

theorem isFam_E5 : IsFam 4 1 1 1 fun _ τ => thE (5 * τ) := by
  have hf := isForm_thE
  have m : ∀ τ : ℂ, 0 < τ.im → 0 < (5 * τ).im := fun τ h => by simpa using h
  refine ⟨fun i τ h => (hf.diff _ (m τ h)).comp τ (f := fun τ : ℂ => 5 * τ) (by fun_prop),
    fun i τ _ => ?_, fun i τ h => ?_, fun i τ h => ?_, fun _ => ?_, fun _ => ?_⟩
  · rw [show 5 * (τ + 1) = 5 * τ + 1 + 1 + 1 + 1 + 1 by ring]
    simp only [hf.add_one, one_mul]
  · obtain ⟨l1, l2, l3, l4, l5, l6⟩ := low_eq h
    have h1 := im_neg_inv (m τ h)
    have hs : ∀ z, thE (z - 1) = thE z := fun z => by
      conv_rhs => rw [show z = z - 1 + 1 by ring, hf.add_one]
    rw [← l2, hf.inv _ (by simpa using h1), hs, hf.inv _ (m τ h), ← mul_assoc, ← mul_pow, l6]; ring
  · obtain ⟨w, hw, a1, a2, a3⟩ := th_ell' (m τ h)
    have h8 : w ^ 8 = (5 * τ + 2) ^ 4 := by
      rw [show w ^ 8 = (w ^ 2) ^ 4 by ring, hw]; simp only [mul_pow, neg_pow I, I_pow_four]; ring
    have e8 : I ^ 8 = 1 := by linear_combination (I ^ 4 + 1) * I_pow_four
    rw [show 5 * ((-2 * τ - 1) / (5 * τ + 2)) = (-2 * (5 * τ) - 5) / (5 * τ + 2) by ring,
      thE, a1, a2, a3, thE]
    generalize th3 (5 * τ) = x
    generalize th4 (5 * τ) = y
    generalize th2 (5 * τ) = z
    linear_combination (x ^ 8 + y ^ 8 + z ^ 8) * h8 + w ^ 8 * (y ^ 8 + z ^ 8) * e8
  · have := hf.bdd.comp_tendsto (tendsto_scale (a := 5) (by norm_num))
    simpa [Function.comp_def] using this
  · have := (hf.bdd.comp_tendsto (tendsto_scale (a := 1 / 5) (by norm_num))).const_mul_left
      ((1 / 5 : ℂ) ^ 4)
    refine this.congr' ?_ .rfl
    filter_upwards [eventually_im_pos] with τ h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [Function.comp_apply, show 5 * (-1 / τ) = -1 / (((1 / 5 : ℝ) : ℂ) * τ) by
      push_cast; field_simp, hf.inv _ (by rw [im_ofReal_mul]; positivity)]
    push_cast
    field_simp

end

end MathlibExt.BringSchottkyZeros
