import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.Type6Period

/-!
# The Type-6 function is a holomorphic quantum modular form: `differentiableAt_psi`

A step of `Type6QMF`.

Archimedean step: T2 differentiableAt_psi
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- The slit plane `ℂ ∖ (-∞, 0]`, as in `cutPlane`. -/
theorem differentiableAt_psi {z : ℂ} (hz : ¬ ∃ r : ℝ, r ≤ 0 ∧ z = r) :
    DifferentiableAt ℂ psi z := by
  have hz : z ∈ slitPlane := by
    by_contra h2
    rw [mem_slitPlane_iff, not_or, not_lt, not_not] at h2
    exact hz ⟨z.re, h2.1, Complex.ext (by simp) (by simp [h2.2])⟩
  have hz0 := slitPlane_ne_zero hz
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hn : 0 < normSq z := normSq_pos.2 hz0
  have h1 : I / z ∈ cutImag := by
    have e1 : (I / z).re = z.im / normSq z := by simp [div_re]
    have e2 : (I / z).im = z.re / normSq z := by simp [div_im]
    rcases mem_slitPlane_iff.1 hz with h | h
    · right; rw [e2]; exact div_pos h hn
    · left; rw [e1]; exact div_ne_zero h hn.ne'
  have h2 : DifferentiableAt ℂ (fun z => dbl (I / z)) z :=
    (differentiableAt_dbl h1).comp z ((differentiableAt_const _).div differentiableAt_id hz0)
  have h3 : -2 * π * I * z ≠ 0 := by simp [hpi, hz0]
  have h4 : DifferentiableAt ℂ (fun z : ℂ => log z) z := differentiableAt_id.clog hz
  unfold psi
  refine ((DifferentiableAt.div (h2.const_mul _) (by fun_prop) h3).sub
    (DifferentiableAt.div ?_ (by fun_prop) h3)).sub ((differentiableAt_const _).div
      differentiableAt_id hz0)
  exact ((((h4.const_add _).sub_const _).const_sub _).const_mul _)

end QOU.MassTheory.McSpiritRolenModularResurgence
