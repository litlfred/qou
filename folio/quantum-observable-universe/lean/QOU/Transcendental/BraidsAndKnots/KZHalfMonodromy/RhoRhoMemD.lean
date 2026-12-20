import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.NormNegDivLtOne

/-!
# `KZHalfMonodromy`, step 9 of 11: `rho_rho_mem_D₁`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `rho_rho_mem_D₁`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem rho_rho_mem_D₁ {z : ℂ} (hz : z ∈ T) : rho (rho z) ∈ D₁ := by
  obtain ⟨⟨him, -⟩, hre⟩ := hz
  have hz0 := ne_zero_of_im_pos him
  have hz1 := ne_one_of_im_pos him
  have hos : 1 - rho (rho z) = -z / (1 - z) := by
    rw [one_sub_rho_rho hz0.isUnit (sub_ne_zero.mpr (Ne.symm hz1)).isUnit,
      Ring.inverse_eq_inv', ← div_eq_mul_inv]
  refine ⟨?_, ?_⟩
  · show ‖1 - rho (rho z)‖ < 1
    rw [hos]; exact norm_neg_div_lt_one hre
  · show 1 - rho (rho z) ∈ Complex.slitPlane
    rw [hos, Complex.mem_slitPlane_iff]
    right; rw [im_neg_div]
    have : 0 < Complex.normSq (1 - z) := Complex.normSq_pos.mpr (sub_ne_zero.mpr (Ne.symm hz1))
    have him' : 0 < z.im := him
    exact (div_neg_of_neg_of_pos (by linarith) this).ne

end QOU.KZ.KZHalfMonodromy
