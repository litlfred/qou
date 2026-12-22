import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-! Archimedean step: T3 `zeta5_pow_five`. The remaining 7 statement(s) of this file are one per module in the `ScratchZeta5/` chain; import `QOU.Transcendental.BringsSurface.ScratchZeta5.Zeta5ResidueMonodromyPhase` for all of them. -/

-- Scratch module: its declarations are nested one namespace deeper than the
-- canonical module (QOU.HyperellipticQuintic.zeta5_residue_monodromy) so the two can be
-- imported together. Before this, both declared the same fully-qualified
-- names and Lean rejected the second import with "environment already
-- contains" (bean `qou-kfcl`). Nothing imports this module; the nesting
-- costs no consumer.
namespace QOU.HyperellipticQuintic.ScratchZeta5

noncomputable def zeta5 : ℂ := Complex.exp (2 * Real.pi * Complex.I / 5)

def HyperellipticQuintic (p : ℂ × ℂ) : Prop :=
  p.2 ^ 2 = p.1 ^ 5 - 1

class Zeta5MonodromyContext where
  X_5 : Type
  tr_M_beta : ℂ
  Phi : ℂ
  residue_eval : ℂ
  DeltaTheta : ℝ
  
  claim_monodromy_phase :
    residue_eval = Phi * tr_M_beta ∧
    Complex.arg residue_eval = DeltaTheta

noncomputable def gauss_sum_5 : ℂ :=
  zeta5^0 + zeta5^1 + zeta5^4 + zeta5^9 + zeta5^16

lemma zeta5_pow_five : zeta5 ^ 5 = 1 := by
  dsimp [zeta5]
  rw [← Complex.exp_nat_mul]
  have h_exp : (5 : ℕ) * (2 * ↑Real.pi * Complex.I / 5) = 2 * ↑Real.pi * Complex.I := by push_cast; ring
  rw [h_exp, Complex.exp_two_pi_mul_I]


end QOU.HyperellipticQuintic.ScratchZeta5
