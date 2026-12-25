import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `DSSSingularSet`: `IsBackwardDSS.mem_singularSet`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 IsBackwardDSS.mem_singularSet
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A nonzero backward discretely self-similar field with factor `L > 1` is singular at
`(T, x₀)`: zooming in multiplies a nonzero value by `L ^ n`. -/
theorem _root_.QOU.FluidDynamics.IsBackwardDSS.mem_singularSet {u : ℝ → E → F} {L T : ℝ} {x₀ : E}
    (h : IsBackwardDSS u L T x₀) (hL : 1 < L) {t : ℝ} (ht : t < T) {x : E}
    (hx : u t x ≠ 0) : (T, x₀) ∈ singularSet u T := by
  refine ⟨le_rfl, ?_⟩
  rintro ⟨C, hC⟩
  have hL0 : 0 < L := one_pos.trans hL
  set y := x - x₀
  have hxy : x₀ + y = x := by simp [y]
  have l0 : Tendsto (fun n : ℕ => L⁻¹ ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (inv_pos.2 hL0).le (inv_lt_one_of_one_lt₀ hL)
  have lim : Tendsto (fun n : ℕ => ((T - (L⁻¹ ^ n) ^ 2 * (T - t), x₀ + (L⁻¹ ^ n) • y) : ℝ × E))
      atTop (𝓝[{z : ℝ × E | z.1 < T}] (T, x₀)) := by
    apply tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have a1 : Tendsto (fun n : ℕ => T - (L⁻¹ ^ n) ^ 2 * (T - t)) atTop (𝓝 T) := by
        simpa using ((l0.pow 2).mul_const (T - t)).const_sub T
      have a2 : Tendsto (fun n : ℕ => x₀ + (L⁻¹ ^ n) • y) atTop (𝓝 x₀) := by
        simpa using (l0.smul_const y).const_add x₀
      exact a1.prodMk_nhds a2
    · refine Eventually.of_forall fun n => ?_
      have := mul_pos (pow_pos (pow_pos (inv_pos.2 hL0) n) 2) (sub_pos.2 ht)
      simp only [mem_setOf_eq]; linarith
  have hb := lim.eventually hC
  have hinf : Tendsto (fun n : ℕ => L ^ n * ‖u t x‖) atTop atTop :=
    (tendsto_pow_atTop_atTop_of_one_lt hL).atTop_mul_const (norm_pos_iff.2 hx)
  obtain ⟨n, h1, h2⟩ := (hb.and (hinf.eventually_gt_atTop C)).exists
  have h3 := (h.of_mul_eq_one (inv_pos.2 hL0) (mul_inv_cancel₀ hL0.ne')).pow (inv_pos.2 hL0) n t ht y
  rw [hxy] at h3
  have h4 : ‖u t x‖ = L⁻¹ ^ n * ‖u (T - (L⁻¹ ^ n) ^ 2 * (T - t)) (x₀ + (L⁻¹ ^ n) • y)‖ := by
    rw [← h3, norm_smul, Real.norm_of_nonneg (pow_pos (inv_pos.2 hL0) n).le]
  rw [h4, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hL0.ne', one_pow, one_mul] at h2
  exact absurd h1 (not_le.2 h2)

end QOU.FluidDynamics.DSSSingularSet
