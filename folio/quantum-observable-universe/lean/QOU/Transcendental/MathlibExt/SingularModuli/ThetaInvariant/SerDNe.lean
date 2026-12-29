import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.SerDNome

/-!
# The modular invariant in theta nullvalues: `serD_ne`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `serD_ne`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem serD_ne {z : ℂ} (hz : ‖z‖ < 1) : serD z ≠ 0 := by
  by_cases h0 : z = 0
  · subst h0; simp [serD, serU_zero, ser3, serX_zero]
  · obtain ⟨τ, hτ, rfl⟩ := par_surj one_pos h0 hz
    rw [par_one]
    have := serD_nome hτ
    intro h
    rw [h, mul_zero] at this
    exact pow_ne_zero 8
      (mul_ne_zero (mul_ne_zero (theta_ne hτ).1 (theta_ne hτ).2.1) (theta_ne hτ).2.2) this

end

end MathlibExt.SingularModuli
