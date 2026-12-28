import QOU.Transcendental.MathlibExt.SingularModuli.Series.HasSumIte

/-!
# Power series with coefficients in a ring: `coeff_zero`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `coeff_zero`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem coeff_zero {a : ℕ → ℂ} (h : HasSum (fun n => a n * (0 : ℂ) ^ n) (f 0)) : f 0 = a 0 :=
by
  have h' := hasSum_single (f := fun n => a n * (0 : ℂ) ^ n) 0 fun n hn => by
    simp only [zero_pow hn, mul_zero]
  rw [pow_zero, mul_one] at h'
  exact h.unique h'

end

end MathlibExt.SingularModuli
