import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormEllSubLe

/-!
# `TwistFillingNZ`, step 14 of 17: `norm_phi_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 norm_phi_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## The volume along the ray `t ↦ t·x` -/

/-- `V(x) = 2D(1 + i eˣ) + 2D(i eˣ)`. -/
noncomputable def Vx (x : ℂ) : ℝ := twistVolume (I * exp x)

/-! ## The filling root, by contraction -/

/-- `φ(x) = ℓ(x) − iπ/2 − ix = i(gd x − x)`, the nonlinear part of the filling equation. -/
noncomputable def phi (x : ℂ) : ℂ := ell x - I * (Real.pi / 2 : ℝ) - I * x

theorem norm_phi_le {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) : ‖phi x‖ ≤ 4 * ‖x‖ ^ 3 := norm_ell_sub_le hx

end QOU.Transcendental.TwistFillingNZ
