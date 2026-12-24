import QOU.Transcendental.MathlibExt.CauchyTransformUnique.Resolvent
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Topology.Algebra.Module.Star
import Mathlib.Topology.ContinuousMap.Bounded.Star
import Mathlib.Tactic.FieldSimp

/-!
# The closed span of the functions `1 / (z - x)` is closed under products and conjugation

By `r_z r_w = (r_z - r_w) / (w - z)` the product of two of the functions `r_z(x) = 1 / (z - x)` is a combination of them, and `r_z²` is a uniform
limit of such products. The conjugate of `r_z` is `r_w` with `w` the conjugate of `z`.

Archimedean step: T1 resSpan_mul_star
-/

set_option autoImplicit false

namespace MeasureTheory.CauchyTransform

open BoundedContinuousFunction Filter Topology

/-- The closed span of the functions `1 / (z - x)`. -/
noncomputable def resSpan : Submodule ℂ (ℝ →ᵇ ℂ) :=
  (Submodule.span ℂ {g | ∃ z hz, g = res z hz}).topologicalClosure

/-- The closed span of the functions `1 / (z - x)` is closed under products and under complex conjugation. -/
theorem resSpan_mul_star : (∀ g ∈ resSpan, ∀ h ∈ resSpan, g * h ∈ resSpan) ∧ ∀ g ∈ resSpan, star g ∈ resSpan := by
  have hcl : IsClosed (resSpan : Set (ℝ →ᵇ ℂ)) := Submodule.isClosed_topologicalClosure _
  have res_mem : ∀ (z : ℂ) (hz : z.im ≠ 0), res z hz ∈ resSpan := fun z hz =>
    Submodule.le_topologicalClosure _ (Submodule.subset_span ⟨z, hz, rfl⟩)
  -- the product of two of the functions is a combination of them
  have res_mul_res : ∀ {z w : ℂ} (hz : z.im ≠ 0) (hw : w.im ≠ 0), w ≠ z →
      res z hz * res w hw = (w - z)⁻¹ • (res z hz - res w hw) := by
    intro z w hz hw h
    ext x
    have h1 := Complex.sub_ofReal_ne_zero hz x
    have h2 := Complex.sub_ofReal_ne_zero hw x
    have h3 := sub_ne_zero.2 h
    simp only [BoundedContinuousFunction.mul_apply, BoundedContinuousFunction.smul_apply, BoundedContinuousFunction.sub_apply,
      show ∀ z hz, res z hz x = (z - x)⁻¹ from fun _ _ => rfl, smul_eq_mul]
    field_simp
    ring
  -- so it lies in the closed span; the square is a uniform limit of such products
  have res_mul_res_mem : ∀ {z w : ℂ} (hz : z.im ≠ 0) (hw : w.im ≠ 0), res z hz * res w hw ∈ resSpan := by
    intro z w hz hw
    rcases ne_or_eq w z with h | rfl
    · rw [res_mul_res hz hw h]
      exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (res_mem z hz) (res_mem w hw))
    -- the square is a limit
    set v : ℕ → ℂ := fun n => w + ((w.im / (n + 1) : ℝ) : ℂ) * Complex.I with hv
    have him : ∀ n, (v n).im = w.im * (1 + 1 / (n + 1)) := fun n => by
      simp only [hv, Complex.add_im, Complex.mul_I_im, Complex.ofReal_re]
      ring
    have hpos : ∀ n : ℕ, (1 : ℝ) ≤ 1 + 1 / (n + 1) := fun n => by
      have : (0 : ℝ) ≤ 1 / (n + 1) := by positivity
      linarith
    have hne : ∀ n, (v n).im ≠ 0 := fun n => by
      rw [him]; exact mul_ne_zero hw (by linarith [hpos n])
    have hvw : ∀ n, v n ≠ w := fun n h => by
      have h1 := congrArg Complex.im h
      rw [him] at h1
      have h2 : (0 : ℝ) < 1 / (n + 1) := by positivity
      have h3 : w.im * (1 / (n + 1)) = 0 := by linarith
      exact (mul_ne_zero hw h2.ne') h3
    have hlim : Tendsto (fun n => res (v n) (hne n)) atTop (𝓝 (res w hw)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      refine squeeze_zero (fun _ => norm_nonneg _) (fun n => (norm_res_sub_le hw (hne n)).trans ?_)
        (g := fun n : ℕ => |w.im|⁻¹ * (1 / ((n : ℝ) + 1))) ?_
      · have h1 : ‖v n - w‖ = |w.im| * (1 / ((n : ℝ) + 1)) := by
          rw [hv]
          simp only [add_sub_cancel_left, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div]
          rw [abs_of_pos (by positivity : (0 : ℝ) < n + 1)]; ring
        have h2 : |(v n).im|⁻¹ ≤ |w.im|⁻¹ := by
          refine inv_anti₀ (abs_pos.2 hw) ?_
          rw [him, abs_mul, abs_of_pos (a := 1 + 1 / ((n : ℝ) + 1)) (by linarith [hpos n])]
          exact le_mul_of_one_le_right (abs_nonneg _) (hpos n)
        have h3 := abs_pos.2 hw
        calc _ ≤ |w.im| * (1 / ((n : ℝ) + 1)) * (|w.im|⁻¹ * |w.im|⁻¹) := by rw [h1]; gcongr
          _ = _ := by field_simp
      · simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (|w.im|⁻¹)
    refine hcl.mem_of_tendsto ((tendsto_const_nhds (x := res w hw)).mul hlim) (Eventually.of_forall fun n => ?_)
    rw [res_mul_res hw (hne n) (hvw n)]
    exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (res_mem _ _) (res_mem _ _))
  have hle : ∀ (L : (ℝ →ᵇ ℂ) →L[ℂ] (ℝ →ᵇ ℂ)), (∀ z hz, L (res z hz) ∈ resSpan) → ∀ g ∈ resSpan, L g ∈ resSpan := by
    intro L h g hg
    have h1 : resSpan ≤ resSpan.comap (L : (ℝ →ᵇ ℂ) →ₗ[ℂ] (ℝ →ᵇ ℂ)) := by
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.2 ?_) (hcl.preimage L.continuous)
      rintro _ ⟨z, hz, rfl⟩
      exact h z hz
    exact h1 hg
  refine ⟨fun g hg h hh => ?_, fun g hg => ?_⟩
  · refine hle (ContinuousLinearMap.mul ℂ (ℝ →ᵇ ℂ) g) (fun w hw => ?_) h hh
    exact hle ((ContinuousLinearMap.mul ℂ (ℝ →ᵇ ℂ)).flip (res w hw)) (fun z hz => res_mul_res_mem hz hw) g hg
  · have h : resSpan ≤ (resSpan.comap
        ((starL ℂ : (ℝ →ᵇ ℂ) ≃L⋆[ℂ] (ℝ →ᵇ ℂ)) : (ℝ →ᵇ ℂ) →ₗ⋆[ℂ] (ℝ →ᵇ ℂ))) := by
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.2 ?_) (hcl.preimage continuous_star)
      rintro _ ⟨z, hz, rfl⟩
      have e : star (res z hz) = res (starRingEnd ℂ z) (by simpa using hz) := by
        ext x
        show star (z - x)⁻¹ = (starRingEnd ℂ z - x)⁻¹
        simp
      show star (res z hz) ∈ resSpan
      rw [e]
      exact Submodule.le_topologicalClosure _ (Submodule.subset_span ⟨_, _, rfl⟩)
    exact h hg

end MeasureTheory.CauchyTransform
