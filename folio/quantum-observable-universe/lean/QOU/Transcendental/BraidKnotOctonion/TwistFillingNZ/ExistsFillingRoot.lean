import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ExistsFillGenFixed

/-!
# `TwistFillingNZ`: existence of the filling root `fillT k x = x` in `‖x‖ ≤ 1/4`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 exists_filling_root
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **Existence of the filling root** in the ball `|x| ≤ 1/4`, for `k² + 1 ≥ 800`: the
contraction lemma `exists_fillGen_fixed` applied to `c = 2πi`, `φ = phi`. -/
theorem exists_filling_root {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ fillT k x = x :=
  exists_fillGen_fixed (fun _ hx => norm_two_pi_I_sub_le hx)
    (fun _ _ hx hy => phi_lipschitz hx hy) hk

end QOU.Transcendental.TwistFillingNZ
