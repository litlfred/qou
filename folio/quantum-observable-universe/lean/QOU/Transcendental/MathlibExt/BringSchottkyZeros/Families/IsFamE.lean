import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamV

/-!
# Families of forms: `isFam_E`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isFam_E`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem isFam_E : IsFam 4 1 1 1 fun _ τ => thE τ := by
  have hf := isForm_thE
  refine ⟨fun i τ h => hf.diff τ h, fun i τ _ => by rw [hf.add_one, one_mul], fun i τ h => ?_,
    fun i τ h => ?_, fun _ => hf.bdd, fun _ => ?_⟩
  · obtain ⟨l1, l2, l3, l4, l5, l6⟩ := low_eq h
    have h1 := im_neg_inv h
    have hs : ∀ z, thE (z - 5) = thE z := fun z => by
      conv_rhs => rw [show z = z - 5 + 1 + 1 + 1 + 1 + 1 by ring]
      simp only [hf.add_one]
    rw [← l1, hf.inv _ (by simpa using h1), hs, hf.inv τ h, ← mul_assoc, ← mul_pow, l5]; ring
  · obtain ⟨w, hw, a1, a2, a3⟩ := th_ell h
    have h8 : w ^ 8 = (5 * τ + 2) ^ 4 := by
      rw [show w ^ 8 = (w ^ 2) ^ 4 by ring, hw]; simp only [mul_pow, neg_pow I, I_pow_four]; ring
    have e8 : I ^ 8 = 1 := by linear_combination (I ^ 4 + 1) * I_pow_four
    rw [thE, a1, a2, a3, thE]
    linear_combination (th3 τ ^ 8 + th2 τ ^ 8 + th4 τ ^ 8) * h8 +
      w ^ 8 * (th2 τ ^ 8 + th4 τ ^ 8) * e8
  · refine hf.bdd.congr' ?_ .rfl
    filter_upwards [eventually_im_pos] with τ h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [hf.inv τ h, mul_div_cancel_left₀ _ (pow_ne_zero _ h0)]

end

end MathlibExt.BringSchottkyZeros
