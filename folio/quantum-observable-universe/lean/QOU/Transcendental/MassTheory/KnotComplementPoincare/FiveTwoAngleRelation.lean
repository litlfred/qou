import QOU.Core.RileyPoincareWords
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.KnotComplementVolume

/-!
# `KnotComplementPoincare`: the angle relation `2α + 3β = 2π` at the `5₂` shape

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T2 fiveTwo_two_alpha_three_beta
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementPoincare

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

open QOU.Knot.FiveTwoVolume in
/-- **The angle relation `2α + 3β = 2π`** at the `5₂` shape (from `y² (1 − y)⁻³ = 1`, the
edge-2 gluing equation, and the acute-angle bounds). -/
theorem fiveTwo_two_alpha_three_beta :
    2 * tetAngle₁ fiveTwoShape + 3 * tetAngle₂ fiveTwoShape = 2 * Real.pi := by
  set y := fiveTwoShape
  have hy0 : y ≠ 0 := fiveTwoShape_ne_zero
  have hb0 : 1 / (1 - y) ≠ 0 := one_div_ne_zero one_sub_fiveTwoShape_ne_zero
  have h := edge_two
  have hang : ((2 * tetAngle₁ y + 3 * tetAngle₂ y : ℝ) : Real.Angle) = 0 := by
    have := congrArg (fun w => (Complex.arg w : Real.Angle)) h
    simp only at this
    rw [Complex.arg_mul_coe_angle (pow_ne_zero 2 hy0) (pow_ne_zero 3 hb0),
      Complex.arg_pow_coe_angle, Complex.arg_pow_coe_angle, Complex.arg_one,
      Real.Angle.coe_zero] at this
    unfold tetAngle₁ tetAngle₂
    rw [show (2 : ℝ) * Complex.arg y = (2 : ℕ) • Complex.arg y by simp,
      show (3 : ℝ) * Complex.arg (1 / (1 - y)) = (3 : ℕ) • Complex.arg (1 / (1 - y)) by simp,
      Real.Angle.coe_add, Real.Angle.coe_nsmul, Real.Angle.coe_nsmul]
    exact this
  obtain ⟨k, hk⟩ := Real.Angle.coe_eq_zero_iff.mp hang
  rw [zsmul_eq_mul] at hk
  have hα := (arg_mem_Ioo_of_im_pos y fiveTwoShape_im_pos).1
  have hβ := (arg_mem_Ioo_of_im_pos _ (tet_im_pos y fiveTwoShape_im_pos).1).1
  obtain ⟨hα2, hβ2, -⟩ := fiveTwoShape_acute
  unfold tetAngle₁ at hα2; unfold tetAngle₂ at hβ2
  have h2pi : (0 : ℝ) < 2 * Real.pi := by linarith [Real.pi_pos]
  have hpos : (0 : ℝ) < (k : ℝ) * (2 * Real.pi) := by
    rw [hk]; unfold tetAngle₁ tetAngle₂; linarith
  have hk0 : (0 : ℝ) < k := (mul_pos_iff_of_pos_right h2pi).mp hpos
  have hlt : (k : ℝ) * (2 * Real.pi) < 2 * (2 * Real.pi) := by
    rw [hk]; unfold tetAngle₁ tetAngle₂; linarith
  have hk2 : (k : ℝ) < 2 := lt_of_mul_lt_mul_right hlt h2pi.le
  have hk1 : k = 1 := by
    have a : (0 : ℤ) < k := by exact_mod_cast hk0
    have b : k < 2 := by exact_mod_cast hk2
    omega
  subst hk1
  simp at hk
  linarith

end QOU.Archimedean.KnotComplementPoincare
