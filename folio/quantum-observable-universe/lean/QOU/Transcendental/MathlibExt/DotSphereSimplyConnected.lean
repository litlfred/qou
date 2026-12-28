import QOU.Transcendental.MathlibExt.GaugeSphereSimplyConnected
import QOU.Transcendental.MathlibExt.HomeomorphSimplyConnected
import Mathlib.Data.Real.Sqrt
import Mathlib.Topology.Instances.Matrix

/-!
# The sphere `x · x = 1` in `ℝᵏ` is simply connected for `k ≥ 3`

This is `Gauge.simplyConnectedSpace` for the Euclidean length.

Archimedean step: T3 `simplyConnectedSpace_dotSphere`
-/

/-- **A space homeomorphic to the sphere `x · x = 1` in `ℝᵏ` is simply connected** for `k ≥ 3`. -/
theorem simplyConnectedSpace_dotSphere {ι : Type} [Fintype ι] {X : Type*} [TopologicalSpace X]
    (φ : {x : ι → ℝ // dotProduct x x = 1} ≃ₜ X) (h : 2 < Fintype.card ι) :
    SimplyConnectedSpace X := by
  have hc : Continuous fun x : ι → ℝ => √(dotProduct x x) :=
    Real.continuous_sqrt.comp (continuous_id.dotProduct continuous_id)
  have nn (x : ι → ℝ) : 0 ≤ dotProduct x x := Finset.sum_nonneg fun i _ => mul_self_nonneg (x i)
  have hg : Gauge fun x : ι → ℝ => √(dotProduct x x) :=
    { pos := fun x hx => Real.sqrt_pos.mpr ((nn x).lt_of_ne fun e =>
        hx (funext fun i => mul_self_eq_zero.mp ((Finset.sum_eq_zero_iff_of_nonneg fun j _ =>
          mul_self_nonneg (x j)).mp e.symm i (Finset.mem_univ i))))
      hom := fun t x ht => by
        rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc,
          Real.sqrt_mul (mul_self_nonneg t), Real.sqrt_mul_self ht.le] }
  have hs := hg.simplyConnectedSpace hc (by rw [rank_fun']; exact_mod_cast h)
  have e (x : ι → ℝ) : √(dotProduct x x) = 1 ↔ dotProduct x x = 1 := Real.sqrt_eq_one
  exact simplyConnectedSpace_of_homeomorph ((Homeomorph.setCongr (Set.ext e)).trans φ) hs
