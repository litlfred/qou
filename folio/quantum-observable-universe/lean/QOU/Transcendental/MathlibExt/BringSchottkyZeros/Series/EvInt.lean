import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvAdd

/-!
# Convergence of the theta constants: `ev_int`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_int`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem ev_int (k : ℤ) : Ev (C k) fun _ => (k : ℂ) := fun z _ => by
  have h := hasSum_single (f := fun n => ((coeff n (C k : PowerSeries ℤ) : ℤ) : ℂ) * z ^ n) 0
    fun n hn => by
      show ((coeff n (C k : PowerSeries ℤ) : ℤ) : ℂ) * z ^ n = 0
      rw [coeff_C, if_neg hn, Int.cast_zero, zero_mul]
  rwa [coeff_C, if_pos rfl, pow_zero, mul_one] at h

end

end MathlibExt.BringSchottkyZeros
