import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 1 of 9: `zeta5_pow_five`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeta5_pow_five
-/

set_option autoImplicit false

namespace QOU.HyperellipticQuintic

/-- The `ℤ₅` primitive root of unity `exp(2πi/5)` in `ℂ`. -/
noncomputable def zeta5 : ℂ := Complex.exp (2 * Real.pi * Complex.I / 5)

/-- Abstract context for the `zeta5_residue_monodromy_phase` claim. -/
class Zeta5MonodromyContext where
  /-- The hyperelliptic quintic curve `X₅`. -/
  X_5 : Type
  /-- The Markov trace of the length-3 chiral p-lone braid word on the `(2,1)` block. -/
  tr_M_beta : ℂ
  /-- The q-Chern-Simons normalisation factor. -/
  Phi : ℂ
  /-- The evaluated contour integral residue. -/
  residue_eval : ℂ
  /-- The H₂S residual phase angle (`+2.1°`). -/
  DeltaTheta : ℝ
  /-- Proportional residue and argument condition. -/
  claim_monodromy_phase :
    residue_eval = Phi * tr_M_beta ∧
    Complex.arg residue_eval = DeltaTheta

/-- The quadratic Gauss sum over `ℤ₅` evaluated at `zeta5 : ℂ`. -/
noncomputable def gauss_sum_5 : ℂ := gauss_sum_5_alg zeta5

lemma zeta5_pow_five : zeta5 ^ 5 = 1 := by
  dsimp [zeta5]
  rw [← Complex.exp_nat_mul]
  have h_exp : (5 : ℕ) * (2 * ↑Real.pi * Complex.I / 5) = 2 * ↑Real.pi * Complex.I := by
    push_cast; ring
  rw [h_exp, Complex.exp_two_pi_mul_I]
end QOU.HyperellipticQuintic
