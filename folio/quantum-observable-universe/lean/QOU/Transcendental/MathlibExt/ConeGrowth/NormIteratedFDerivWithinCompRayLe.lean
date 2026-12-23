import QOU.Transcendental.MathlibExt.ConeGrowth.NormCurryLeftApplyLe

/-!
# The growth of the cone operator, step 5 of 8: `norm_iteratedFDerivWithin_comp_ray_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDerivWithin_comp_ray_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- Composition with `y ↦ p + t (y - p)`, `0 ≤ t ≤ 1`, costs at most a factor `j!`. -/
theorem norm_iteratedFDerivWithin_comp_ray_le {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {U : Set E} (hU : IsOpen U) {p : E} {f : E → V} (hf : ContDiffOn ℝ ∞ f U) {x : E} {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) (hxt : ray p (x, t) ∈ U) {M : ℝ} {j : ℕ}
    (hM : ∀ i ≤ j, ‖iteratedFDeriv ℝ i f (ray p (x, t))‖ ≤ M) {i : ℕ} (hi : i ≤ j) :
    ‖iteratedFDerivWithin ℝ i (fun y => f (ray p (y, t))) ((fun y => ray p (y, t)) ⁻¹' U) x‖ ≤
      j.factorial * M := by
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 j.zero_le)
  have hr : ContDiff ℝ ∞ (fun y : E => ray p (y, t)) :=
    contDiff_const.add (contDiff_const.smul (contDiff_id.sub contDiff_const))
  have hSo : IsOpen ((fun y : E => ray p (y, t)) ⁻¹' U) := hU.preimage hr.continuous
  have := _root_.norm_iteratedFDerivWithin_comp_le (N := ∞) hf hr.contDiffOn (n := i)
    (by exact_mod_cast le_top) hU.uniqueDiffOn hSo.uniqueDiffOn (fun _ h => h) (x := x) hxt
    (C := M) (D := 1)
    (fun k hk => by
      rw [iteratedFDerivWithin_of_isOpen k hU hxt]
      exact hM k (hk.trans hi))
    (fun k hk _ => by
      rw [iteratedFDerivWithin_of_isOpen k hSo hxt]
      exact norm_iteratedFDeriv_ray_le p x ht hk)
  refine this.trans ?_
  rw [one_pow, mul_one]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.factorial_le hi) hM0

end MathlibExt.Poincare
