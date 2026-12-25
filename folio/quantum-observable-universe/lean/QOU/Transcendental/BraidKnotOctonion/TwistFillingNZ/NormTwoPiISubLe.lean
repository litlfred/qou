import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.PhiLipschitz

/-!
# `TwistFillingNZ`, step 16 of 17: `norm_two_pi_I_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 norm_two_pi_I_sub_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- The filling map `T(x) = (2πi − φ(x))/(k + i)`; its fixed points solve
`k x + ℓ(x) − iπ/2 = 2πi`, i.e. the `(1, n)` filling with `k = 4n + 1`. -/
noncomputable def fillT (k : ℤ) (x : ℂ) : ℂ :=
  QOU.Core.FillingContraction.fillGen (2 * Real.pi * I) phi k x

theorem norm_two_pi_I_sub_le {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) :
    ‖2 * Real.pi * I - phi x‖ ≤ 7 := by
  have h1 : ‖(2 * Real.pi * I : ℂ)‖ = 2 * Real.pi := by
    rw [norm_mul, Complex.norm_I, mul_one, norm_mul]; simp [abs_of_pos Real.pi_pos]
  have h2 := norm_phi_le hx
  have h3 : ‖x‖ ^ 3 ≤ (1 / 4) ^ 3 := pow_le_pow_left₀ (norm_nonneg _) hx 3
  have := norm_sub_le (2 * Real.pi * I : ℂ) (phi x)
  have hpi := Real.pi_lt_d2
  nlinarith

end QOU.Transcendental.TwistFillingNZ
