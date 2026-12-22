/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.QPochInfExpMulStep
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulInvAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ShiftRightMulQPochInf

/-!
# Agreement with the products wherever the denominator is not zero

Archimedean step: T3 `extension_eq_div`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

variable {b w : ℂ}

/-- **Agreement with the products** wherever the denominator is not zero. -/
theorem extension_eq_div (hb : 0 < b.re) (hi : 0 < b.im) (hne : qPochInf (expMul b w) (nome b) ≠ 0) :
    extension b w = qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b) / qPochInf (expMul b w) (nome b) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hP : ∀ m : ℕ, qPochInf (expMul b w) (nome b)
      = (∏ j ∈ Finset.range m, (1 - expMul b (w + j * b))) * qPochInf (expMul b (w + m * b)) (nome b) := fun m => by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.prod_range_succ, mul_assoc, show w + (m + 1 : ℕ) * b = w + m * b + b by push_cast; ring,
        ← qPochInf_expMul_step hb hi, ← ih]
  have hT : ∀ m : ℕ, expMul b⁻¹ (w + m * b) = expMul b⁻¹ w := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [show w + (m + 1 : ℕ) * b = w + m * b + b by push_cast; ring, expMul_inv_add hb0, ih]
  obtain ⟨m, h1⟩ := exists_steps_left hb w
  have h2 := hP m
  rw [h2] at hne
  have h3 := left_ne_zero_of_mul hne
  have h4 := right_ne_zero_of_mul hne
  rw [extension_eq hb h1 fun j hj => Finset.prod_ne_zero_iff.1 h3 j (Finset.mem_range.2 hj), h2]
  unfold shiftLeft
  have hV := inStripAfter_ceil hb h1
  have h5 := shiftRight_mul_qPochInf hb hi _ _ hV
  rw [← halfPlaneValue_eq hb h1 hV, hT] at h5
  rw [div_eq_div_iff h3 hne, ← h5]; ring

end Complex.Faddeev
