import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.EventuallyPowLt
import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.ExistsCrossingMeasure
import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.NotIntegrableExp
import MathlibExt.CrossingMomentHankel
import MathlibExt.CrossingMomentAlgebra
import Mathlib.Analysis.InnerProductSpace.LinearMap

/-!
# The Bożejko–Speicher `q`-Gaussian for `q > 1`

The combinatorics (crossings of matchings, `q`-Hermite polynomials, Hankel
determinants) is over any commutative ring in `MathlibExt/CrossingMoments.lean`
and `MathlibExt/CrossingMomentHankel.lean`, and the rest of the algebra is in
`MathlibExt/CrossingMomentAlgebra.lean`.  Here it is put together for a real
number `q > 1`.

Archimedean step: T2 q_gaussian_obstruction
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments MeasureTheory Filter
open scoped InnerProductSpace

/-- **The `q`-Gaussian obstruction.**  Let `q > 1`.

1. Two modes with the `q`-commutation relations on an inner product space, with
   creators adjoint to annihilators, have no nonzero vacuum.
2. The even crossing moments outgrow every geometric sequence.
3. Their Hankel determinants are `∏ [k]^(n-k)`, which is positive.
4. A probability measure with these moments exists.
5. No measure with these moments has a finite exponential moment. -/
theorem q_gaussian_obstruction {q : ℝ} (hq : 1 < q) :
    (∀ (𝕜 V : Type) [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
      (a c : Fin 2 → V →ₗ[𝕜] V) (_ : ∀ i x y, ⟪c i x, y⟫_𝕜 = ⟪x, a i y⟫_𝕜)
      (_ : ∀ i j x, a i (c j x) - (q : 𝕜) • c j (a i x) = if i = j then x else 0)
      (Ω : V) (_ : ∀ i, a i Ω = 0), Ω = 0) ∧
    (∀ r : ℝ, ∀ᶠ n : ℕ in atTop, r ^ n < crossingMoment q (n + n)) ∧
    (∀ n : ℕ, LinearMap.det (hankel q n) =
        ∏ k ∈ Finset.range (n - 1), qInt q (k + 1) ^ (n - (k + 1)) ∧
      0 < LinearMap.det (hankel q n)) ∧
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      ∀ N : ℕ, Integrable (fun x => x ^ N) μ ∧ ∫ x, x ^ N ∂μ = crossingMoment q N) ∧
    ∀ μ : Measure ℝ, (∀ N : ℕ, ∫ x, x ^ N ∂μ = crossingMoment q N) →
      ∀ t : ℝ, 0 < t → ¬ Integrable (fun x => Real.exp (t * |x|)) μ := by
  have hdet : ∀ n : ℕ, LinearMap.det (hankel q n) =
      ∏ k ∈ Finset.range (n - 1), qInt q (k + 1) ^ (n - (k + 1)) := fun n => by
    rw [det_hankel, prod_qFact]
  refine ⟨fun 𝕜 V _ _ _ a c h1 h2 Ω h3 => ?_,
    eventually_pow_lt_crossingMoment hq, fun n => ⟨hdet n, ?_⟩,
    exists_probability_crossingMoment hq, fun μ hμ t ht => not_integrable_exp hq hμ ht⟩
  · let B : V →+ V →ₗ[𝕜] 𝕜 :=
      { toFun := fun x => innerₛₗ 𝕜 x, map_zero' := map_zero _, map_add' := map_add _ }
    have hB : ∀ x, RCLike.reLm (B x x) = ‖x‖ ^ 2 := fun x => inner_self_eq_norm_sq (𝕜 := 𝕜) x
    exact no_fock_vacuum RCLike.reLm B (fun x => hB x ▸ sq_nonneg _)
      (fun x h => norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (hB x ▸ h))) hq a c h1 h2 Ω h3
  rw [hdet n]
  refine Finset.prod_pos fun k _ => pow_pos ?_ _
  exact Finset.sum_pos (fun i _ => pow_pos (by linarith) i) ⟨0, by simp⟩

end BraidKnotOctonion.QGaussian
