import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.GqImPos

/-!
# `TwistFillingNZ`, step 10 of 17: `hasDerivAt_ell`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 hasDerivAt_ell
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem hasDerivAt_ell {y : ℂ} (hy : |y.im| < Real.pi / 2) :
    HasDerivAt ell (I * sch y) y := by
  have h1 := one_sub_I_exp_ne hy
  have h2 := one_add_I_exp_ne hy
  have hg : HasDerivAt gq (2 * I * exp y / (1 - I * exp y) ^ 2) y := by
    have hn : HasDerivAt (fun y => 1 + I * exp y) (I * exp y) y := by
      simpa using ((Complex.hasDerivAt_exp y).const_mul I).const_add 1
    have hd : HasDerivAt (fun y => 1 - I * exp y) (-(I * exp y)) y := by
      simpa using ((Complex.hasDerivAt_exp y).const_mul I).const_sub 1
    have := hn.div hd h1
    convert this using 1
    all_goals try (funext w; rfl)
    field_simp
    ring_nf
  have hslit : gq y ∈ slitPlane := mem_slitPlane_of_im_pos (gq_im_pos hy)
  have := hg.clog hslit
  convert this using 1
  all_goals try (funext w; rfl)
  unfold gq sch
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  rw [e2]
  have h3 : 1 + exp y * exp y ≠ 0 := by
    have : (1 : ℂ) + exp y * exp y = (1 + I * exp y) * (1 - I * exp y) := by
      ring_nf; simp [Complex.I_sq]
    rw [this]; exact mul_ne_zero h2 h1
  have e3 : (1 + exp y * exp y) = (1 + I * exp y) * (1 - I * exp y) := by
    ring_nf; simp [Complex.I_sq]
  rw [e3]
  field_simp

end QOU.Transcendental.TwistFillingNZ
