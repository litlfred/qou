/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSplitLeft
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSplitRight
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumSplit
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigId
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigMul

/-!
# The product of `f(x)` and `g(1/x)`

Archimedean step: T3 `exists_split`

Multiply the two series and collect the powers of `x`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- If `f` is rigid on the open unit disc and `g` on a disc of radius `R > 1`, then `f(x) g(1/x) =
A(x) + B(1/x)` with `A` and `B` rigid on the same discs, `B(0) = 0`. -/
theorem exists_split {R : ℝ} (hR : 1 < R) {f g : K → K} (hf : Rig 1 f) (hg : Rig R g) :
    ∃ α β : K → K, Rig 1 α ∧ Rig R β ∧
      ∀ x, x ≠ 0 → ‖x‖ < 1 → ‖x⁻¹‖ < R → f x * g x⁻¹ = α x + β x⁻¹ := by
  obtain ⟨a, ha, hf⟩ := hf
  obtain ⟨b, hb, hg⟩ := hg
  set e : ℕ → K := fun k => ∑' j, a (j + k) * b j with he
  set h : ℕ → K := fun k => ∑' i, a i * b (i + k + 1) with hh
  have heC : Conv 1 e := conv_split_left hR ha hb
  have hhC : Conv R h := conv_split_right hR ha hb
  refine ⟨fun x => ∑' k, e k * x ^ k, fun y => y * ∑' k, h k * y ^ k,
    ⟨e, heC, fun x hx => (heC.summable hx).hasSum⟩,
    (rig_id R).mul ⟨h, hhC, fun x hx => (hhC.summable hx).hasSum⟩, fun x h0 hx hxR => ?_⟩
  set A : ℕ → K := fun j => a j * x ^ j with hA
  set B : ℕ → K := fun j => b j * x⁻¹ ^ j with hB
  set F : ℕ × ℕ → K := fun q => A q.1 * B q.2 with hF
  have hS : HasSum F (f x * g x⁻¹) := HasSum.mul_of_nonarchimedean (hf x hx) (hg _ hxR)
  obtain ⟨v₁, v₂, hv, h1, h2⟩ := hasSum_split hS
  rw [hv]
  congr 1
  · have h4 : HasSum (fun k => e k * x ^ k) v₁ := by
      refine h1.prod_fiberwise fun k => ?_
      have h5 : Summable fun j => F (j + k, j) := h1.summable.prod_factor k
      have h6 (j : ℕ) : F (j + k, j) = a (j + k) * b j * x ^ k := by
        simp only [hF, hA, hB, inv_pow, pow_add]; field_simp
      simp only [h6] at h5 ⊢
      exact ((summable_mul_right_iff (pow_ne_zero k h0)).1 h5).hasSum.mul_right _
    exact h4.tsum_eq.symm
  · have h4 : HasSum (fun k => x⁻¹ * (h k * x⁻¹ ^ k)) v₂ := by
      refine h2.prod_fiberwise fun k => ?_
      have h5 : Summable fun j => F (j, j + k + 1) := h2.summable.prod_factor k
      have h6 (j : ℕ) : F (j, j + k + 1) = a j * b (j + k + 1) * x⁻¹ ^ (k + 1) := by
        simp only [hF, hA, hB, inv_pow, pow_add]; field_simp
      simp only [h6] at h5 ⊢
      have := ((summable_mul_right_iff (pow_ne_zero (k + 1) (inv_ne_zero h0))).1
          h5).hasSum.mul_right
        (x⁻¹ ^ (k + 1))
      convert this using 1
      rw [pow_succ]; ring
    rw [← h4.tsum_eq, tsum_mul_left]

end MathlibExt.ColemanPolylog
