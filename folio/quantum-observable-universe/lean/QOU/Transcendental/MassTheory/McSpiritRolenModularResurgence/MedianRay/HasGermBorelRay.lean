import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.CoeffBorelOne

/-!
# `hasGerm_borelRay`

A step of `MedianRay`.

Archimedean step: T2 hasGerm_borelRay
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

section

variable {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} {ℓ : ℕ}

/-- The germ of the Borel transform is that of `borelRay`. -/
theorem hasGerm_borelRay (hD : DualExp G p lam b)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) (K : ℂ) :
    HasGerm (borel 1 (raySeries G p K)) fun u => K * borelRay G p lam b ℓ u := by
  have hl0 : I * (lam : ℂ) ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast hD.lam_pos.ne')
  obtain ⟨C, -, hC⟩ := rem_small p ℓ
  have h := hasGerm_poly_add_kerSum (K := K) (ψ := borel 1 (raySeries G p K)) hD.zero hl0 hC
    (fun x hx => analyticAt_rem p ℓ (one_sub_mem hx)) (fun x hx => hasSum_rem p ℓ hx) hb
    fun n hn => by
      rw [coeff_borel_one, moment_eq hD (summable_pow_mono hn hb)]
      have : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
      field_simp
  convert h using 2 with u
  rw [borelRay, mul_add, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun n _ => by rw [coeff_borel_one]; ring

end

end QOU.MassTheory.McSpiritRolenModularResurgence
