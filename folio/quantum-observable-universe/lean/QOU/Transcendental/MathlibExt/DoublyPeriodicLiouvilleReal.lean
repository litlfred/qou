import Mathlib.Analysis.Complex.Liouville
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.Order.Floor.Defs
import MathlibExt.DoublyPeriodicLiouville

set_option autoImplicit false

/-!
# Holomorphic Liouville Theorem for Doubly-Periodic Entire Functions (`qou-dk7p`)

Transcendental/analytic companion to `MathlibExt/DoublyPeriodicLiouville.lean`.

Archimedean step: T3 `const_of_doublyPeriodic`. The remaining 3 statement(s) of this file are one per module in the `DoublyPeriodicLiouvilleReal/` chain; import `QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.EqConstMulOfEntireRatio` for all of them.

-/

namespace DoublyPeriodicLiouville

open Complex Bornology Submodule Module

variable {f : ℂ → ℂ}

/-- **Liouville for doubly-periodic entire functions.** A differentiable
`f : ℂ → ℂ` periodic under both vectors of an `ℝ`-basis `b` of `ℂ` is constant.
Reducing the two `ℝ`-coordinates of `z` modulo `1` lands `z`, up to a lattice
translation `f` ignores, in the closed ball of radius `‖b 0‖ + ‖b 1‖`; that ball is
compact (`ℂ` proper), so `range f` is bounded and Liouville forces a constant. -/
theorem const_of_doublyPeriodic {b : Basis (Fin 2) ℝ ℂ}
    (hf : Differentiable ℂ f)
    (h : ∀ i, ∀ z, f (z + b i) = f z) :
    ∃ c, ∀ z, f z = c := by
  set M : ℝ := ‖b 0‖ + ‖b 1‖ with hM
  have hsub : Set.range f ⊆ f '' (Metric.closedBall 0 M) := by
    rintro _ ⟨z, rfl⟩
    set r0 := b.repr z 0 with hr0
    set r1 := b.repr z 1 with hr1
    set z0 : ℂ := Int.fract r0 • b 0 + Int.fract r1 • b 1 with hz0
    have hfract0 : |Int.fract r0| ≤ 1 :=
      abs_le.mpr ⟨by linarith [Int.fract_nonneg r0], le_of_lt (Int.fract_lt_one r0)⟩
    have hfract1 : |Int.fract r1| ≤ 1 :=
      abs_le.mpr ⟨by linarith [Int.fract_nonneg r1], le_of_lt (Int.fract_lt_one r1)⟩
    refine ⟨z0, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, hz0]
      calc ‖Int.fract r0 • b 0 + Int.fract r1 • b 1‖
          ≤ ‖Int.fract r0 • b 0‖ + ‖Int.fract r1 • b 1‖ := norm_add_le _ _
        _ = |Int.fract r0| * ‖b 0‖ + |Int.fract r1| * ‖b 1‖ := by
            rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs]
        _ ≤ 1 * ‖b 0‖ + 1 * ‖b 1‖ :=
            add_le_add (mul_le_mul_of_nonneg_right hfract0 (norm_nonneg _))
              (mul_le_mul_of_nonneg_right hfract1 (norm_nonneg _))
        _ = M := by rw [one_mul, one_mul, hM]
    · have hzsum : z0 + ((⌊r0⌋ : ℤ) • b 0 + (⌊r1⌋ : ℤ) • b 1) = z := by
        rw [hz0]
        have hrepr : r0 • b 0 + r1 • b 1 = z := by
          rw [hr0, hr1, ← Fin.sum_univ_two (fun i => b.repr z i • b i), b.sum_repr z]
        rw [← hrepr, ← fract_smul_add_floor_zsmul r0 (b 0),
          ← fract_smul_add_floor_zsmul r1 (b 1)]
        abel
      rw [← hzsum, ← add_assoc,
        periodic_zsmul (h 1) ⌊r1⌋ (z0 + (⌊r0⌋ : ℤ) • b 0),
        periodic_zsmul (h 0) ⌊r0⌋ z0]
  have hbdd : IsBounded (f '' Metric.closedBall 0 M) :=
    ((isCompact_closedBall (0 : ℂ) M).image hf.continuous).isBounded
  exact hf.exists_const_forall_eq_of_bounded (hbdd.subset hsub)


end DoublyPeriodicLiouville
