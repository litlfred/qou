import QOU.BraidsAndKnots.NeumannFrames.FrameFieldTranslate
import QOU.BraidsAndKnots.NeumannFrames.IsUnitaryInvMul
import QOU.BraidsAndKnots.NeumannFrames.Lin
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries

/-!
# The linear frame under an upper triangular matrix

An element that fixes `∞` carries the linear frame to the linear frame, up to a constant rotation.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The linear frame under an upper triangular matrix.** -/
theorem exists_lin_upper {M : SL2C} (hM : M 1 0 = 0) : ∃ u : Circle, ∀ p ∈ upperHalfSpace, lin (M • p) = M * lin p * rotation u := by
  have hd := sl_det M
  rw [hM, mul_zero, sub_zero] at hd
  have hz : ‖M 1 1 * (‖M 0 0‖ : ℂ)‖ = 1 := by
    rw [norm_mul, Complex.norm_real, norm_norm, ← norm_mul, mul_comm, hd, norm_one]
  refine ⟨⟨M 1 1 * (‖M 0 0‖ : ℂ), mem_sphere_zero_iff_norm.2 hz⟩, fun p hp => ?_⟩
  have hp' : 0 < p 2 := hp
  have hq : 0 < (M • p) 2 := smul_mem_upper.2 hp
  obtain ⟨r, hr, hr2, a0, a1, a2, a3⟩ := exists_linearFrame_entries (p 0) (p 1) hp'
  obtain ⟨r', hr', hr2', b0, b1, b2, b3⟩ := exists_linearFrame_entries ((M • p) 0) ((M • p) 1) hq
  rw [← lin_eq hp'] at a0 a1 a2 a3
  rw [← lin_eq hq] at b0 b1 b2 b3
  have e : r' = ‖M 0 0‖ * r := by
    have h1 : (r' - ‖M 0 0‖ * r) * (r' + ‖M 0 0‖ * r) = 0 := by
      have h2 := (smul_of_upper hM hp).2
      rw [Complex.normSq_eq_norm_sq] at h2
      linear_combination hr2' + h2 - ‖M 0 0‖ ^ 2 * hr2
    exact sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_right (by positivity))
  have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  let Z : SL2C := (M * lin p)⁻¹ * lin (M • p)
  have hZu : IsUnitary Z := isUnitary_inv_mul (by rw [mul_smul, lin_origin hp]) (lin_origin (smul_mem_upper.2 hp))
  obtain ⟨i0, i1, i2, i3⟩ := inv_entries (M * lin p)
  have h10 : Z 1 0 = 0 := by
    show ((M * lin p)⁻¹ * lin (M • p)) 1 0 = 0
    rw [mul_entry, i2, i3, mul_entry, b2, hM, a2]; ring
  have h00 : Z 0 0 = M 1 1 * (‖M 0 0‖ : ℂ) := by
    show ((M * lin p)⁻¹ * lin (M • p)) 0 0 = _
    rw [mul_entry, i0, i1, mul_entry, b0, b2, hM, a3, e]
    push_cast; linear_combination (M 1 1 * (‖M 0 0‖ : ℂ)) * one_div_mul_cancel hr0
  have hZ : Z = rotation ⟨M 1 1 * (‖M 0 0‖ : ℂ), mem_sphere_zero_iff_norm.2 hz⟩ := sl_ext fun i j => by
    obtain ⟨c0, c1, c2, c3⟩ := rotation_entries ⟨M 1 1 * (‖M 0 0‖ : ℂ), mem_sphere_zero_iff_norm.2 hz⟩
    fin_cases i <;> fin_cases j
    · exact h00.trans c0.symm
    · refine Eq.trans ?_ c1.symm
      have := hZu.1
      rw [h10, eq_comm, neg_eq_zero, star_eq_zero] at this
      exact this
    · exact h10.trans c2.symm
    · exact (hZu.2.trans (by rw [h00])).trans c3.symm
  rw [← hZ]
  exact (mul_inv_cancel_left _ _).symm

end QOU.HyperbolicVolume.Neumann
