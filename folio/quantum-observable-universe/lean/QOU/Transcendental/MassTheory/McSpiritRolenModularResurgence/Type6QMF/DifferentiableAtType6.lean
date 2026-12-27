import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.ConjType6

/-!
# The Type-6 function is a holomorphic quantum modular form: `differentiableAt_type6`

A step of `Type6QMF`.

Archimedean step: T2 differentiableAt_type6
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

theorem differentiableAt_type6 {z : ℂ} (hz : 0 < z.im) : DifferentiableAt ℂ type6 z := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have ht0 : ∀ z : ℂ, 0 < z.im → -2 * π * I * z ≠ 0 := fun z hz h => by
    have := (re_t hz).1; rw [h] at this; simp at this
  have hev : type6 =ᶠ[𝓝 z] fun z => 1 - 4 * ((dbl (I / z) + dbl (-(I / z)) +
      Real.eulerMascheroniConstant - log (-2 * π * I * z) + -2 * π * I * z / 4) /
        (-2 * π * I * z)) := by
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hz] with w hw
    have hw0 : w ≠ 0 := fun h => by have h2 : 0 < w.im := hw; simp [h] at h2
    have ht : -2 * π * I * w = 2 * π / (I / w) := by field_simp; rw [I_sq]; ring
    have h1 := dbl_add_dbl_neg (re_t hw).2 ht (re_t hw).1
    rw [type6_eq_lam, h1]
    have := ht0 w hw
    field_simp
    ring
  refine DifferentiableAt.congr_of_eventuallyEq ?_ hev
  have hd : DifferentiableAt ℂ (fun z => I / z) z :=
    (differentiableAt_const _).div differentiableAt_id hz0
  have h1 : DifferentiableAt ℂ (fun z => dbl (I / z)) z :=
    (differentiableAt_dbl (.inl (re_t hz).2.ne')).comp z hd
  have h2 : DifferentiableAt ℂ (fun z => dbl (-(I / z))) z :=
    (differentiableAt_dbl (.inl (by simpa using (re_t hz).2.ne'))).comp z hd.neg
  have h3 : DifferentiableAt ℂ (fun z => log (-2 * π * I * z)) z :=
    (by fun_prop : DifferentiableAt ℂ (fun z : ℂ => -2 * π * I * z) z).clog
      (mem_slitPlane_iff.2 (.inl (re_t hz).1))
  exact ((((((h1.add h2).add_const _).sub h3).add (by fun_prop)).div (by fun_prop)
    (ht0 z hz)).const_mul _).const_sub _

end QOU.MassTheory.McSpiritRolenModularResurgence
