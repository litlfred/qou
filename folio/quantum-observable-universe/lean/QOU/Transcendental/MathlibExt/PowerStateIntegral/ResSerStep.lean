import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerMajorant

/-!
# The `q`-difference equation of the series of residues

One step of `PowerStateIntegral.lean`.

The `m`-th term times `(1 − qᵐ z)³` is `(−z)ᵃ qᵐᵃ` times the term before it. Only the term `m = 0` has no predecessor; it gives `(1 − z)³`.

Archimedean step: T3 resSer_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The inhomogeneous equation**, with the right side `(1 − z)³`. -/
theorem resSer_step {a : ℕ} (ha : a ≠ 0) {q : ℂ} (hq : ‖q‖ < 1) : ∃ r > 0, ∀ X, ∀ z ∈ Metric.ball (1 : ℂ) r,
    resSer a q X z - 3 * z * resSer a q (q * X) z + 3 * z ^ 2 * resSer a q (q ^ 2 * X) z -
      z ^ 3 * resSer a q (q ^ 3 * X) z = (1 - z) ^ 3 + (-z) ^ a * q ^ a * X * resSer a q (q ^ a * X) z := by
  obtain ⟨r, r0, nz, maj⟩ := resSer_majorant ha hq
  refine ⟨r, r0, fun X z hz => ?_⟩
  have sm : ∀ Y, Summable fun m => Y ^ m * resCoef a q z m := fun Y => by
    obtain ⟨u, hu, hb⟩ := maj ‖Y‖
    exact hu.of_norm_bounded (hb q Y z le_rfl le_rfl hz)
  have h0 := (sm X).hasSum
  have h1 := (sm (q * X)).hasSum
  have h2 := (sm (q ^ 2 * X)).hasSum
  have h3 := (sm (q ^ 3 * X)).hasSum
  have ht : HasSum _ (resSer a q (q ^ a * X) z) := (sm (q ^ a * X)).hasSum
  have L := ((h0.sub (h1.mul_left (3 * z))).add (h2.mul_left (3 * z ^ 2))).sub (h3.mul_left (z ^ 3))
  have R : HasSum (fun m => X ^ m * resCoef a q z m * (1 - q ^ m * z) ^ 3)
      ((-z) ^ a * q ^ a * X * resSer a q (q ^ a * X) z + (1 - z) ^ 3) := by
    refine (hasSum_nat_add_iff' 1).1 ?_
    simp only [Finset.range_one, Finset.sum_singleton, pow_zero, one_mul, resCoef, Finset.prod_range_zero]
    rw [add_sub_cancel_right]
    convert ht.mul_left ((-z) ^ a * q ^ a * X) using 1
    ext m
    rw [Finset.prod_range_succ, resCoef]
    have := pow_ne_zero 3 (nz q le_rfl z hz m)
    generalize ∏ j ∈ Finset.range m, ((-z) ^ a * q ^ ((j + 1) * a) / (1 - q ^ (j + 1) * z) ^ 3) = P
    rw [mul_assoc, mul_assoc P, div_mul_cancel₀ _ this]
    ring
  have := L.unique (by convert R using 1; ext m; ring)
  simp only [resSer] at this ⊢
  linear_combination this

end Complex.Faddeev
