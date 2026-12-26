import QOU.Transcendental.SpecialFunctions.QMehlerHeine.Defs
import QOU.Transcendental.SpecialFunctions.QMehlerHeine.SummableCoeff
import QOU.Transcendental.SpecialFunctions.QMehlerHeine.RatioNormLe
import QOU.Transcendental.SpecialFunctions.QMehlerHeine.RatioTendsto
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Topology.UniformSpace.UniformConvergence

/-!
# The limit from little `q`-Jacobi polynomials to `q`-Bessel functions

The difference of the two series is `∑ₖ cₖ xᵏ (1 - rₙₖ)`, where `rₙₖ` is the bounded ratio of the terms
and `rₙₖ → 1`. For `‖x‖ ≤ M` it is at most `∑ₖ ‖cₖ‖ Mᵏ ‖1 - rₙₖ‖`, which does not depend on `x` and
tends to `0` by dominated convergence.

Archimedean step: T3 tendstoUniformlyOn_phi21
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [NormedCommRing R] [NormOneClass R] [CompleteSpace R]

/-- **The limit from little `q`-Jacobi polynomials to `q`-Bessel functions**, in any commutative
Banach ring: for a unit `q` with `‖q‖ < 1` and every `a`, `b`,
`₂φ₁(q⁻ⁿ, qⁿ⁺¹ab; qa; q, qⁿx) → ₁φ₁(0; qa; q, x)`, uniformly for `x` in every bounded set. Both
series converge for every `x`. The bounds on `a` and `b` in the cited statement are not needed. If some
`1 - qʲa` with `j ≥ 1` is not a unit, the terms with `k ≥ j` are `0` on both sides, by the convention
for `Ring.inverse`. -/
theorem tendstoUniformlyOn_phi21 {q : R} (hq : IsUnit q) (hq1 : ‖q‖ < 1) (a b : R) :
    ∃ (F : ℕ → R → R) (φ : R → R),
      (∀ n x, HasSum (phi21Term (Ring.inverse q ^ n) (q ^ (n + 1) * (a * b)) (q * a) q (q ^ n * x))
        (F n x)) ∧
      (∀ x, HasSum (phi11Term 0 (q * a) q x) (φ x)) ∧
      ∀ S : Set R, Bornology.IsBounded S → TendstoUniformlyOn F φ atTop S := by
  have e1 : ∀ x, phi11Term 0 (q * a) q x = fun k => coeff q a k * x ^ k := fun x => by
    funext k; rw [phi11Term, qPoch_zero_left, coeff]; ring
  have e2 : ∀ n x, phi21Term (Ring.inverse q ^ n) (q ^ (n + 1) * (a * b)) (q * a) q (q ^ n * x)
      = fun k => coeff q a k * ratio q (a * b) n k * x ^ k := fun n x =>
    funext fun k => term_eq hq n k
  have s1 : ∀ x, Summable fun k => coeff q a k * x ^ k := fun x =>
    Summable.of_norm_bounded (summable_coeff hq1 a (norm_nonneg x)) fun k =>
      (norm_mul_le _ _).trans (by gcongr; exact norm_pow_le _ _)
  have s2 : ∀ n x, Summable fun k => coeff q a k * ratio q (a * b) n k * x ^ k := fun n x =>
    summable_of_ne_finset_zero (s := range (n + 1)) fun k hk => by
      rw [ratio, if_neg (by simpa using hk)]; ring
  refine ⟨fun n x => ∑' k, coeff q a k * ratio q (a * b) n k * x ^ k,
    fun x => ∑' k, coeff q a k * x ^ k, fun n x => by rw [e2]; exact (s2 n x).hasSum,
    fun x => by rw [e1]; exact (s1 x).hasSum, fun S hS => ?_⟩
  obtain ⟨M, hM0, hM⟩ : ∃ M : ℝ, 0 ≤ M ∧ ∀ x ∈ S, ‖x‖ ≤ M := by
    obtain ⟨M, hM⟩ := hS.exists_norm_le
    exact ⟨max M 0, le_max_right _ _, fun x hx => (hM x hx).trans (le_max_left _ _)⟩
  set C := Real.exp ((1 - ‖q‖)⁻¹ * ‖(1 : R)‖) * Real.exp ((1 - ‖q‖)⁻¹ * ‖a * b‖)
  have hs := summable_coeff hq1 a hM0
  have hb : ∀ n k, ‖1 - ratio q (a * b) n k‖ ≤ 1 + C := fun n k =>
    (norm_sub_le _ _).trans (by rw [norm_one]; gcongr; exact ratio_norm_le hq1 _ n k)
  have hsd : Summable fun k => ‖coeff q a k‖ * M ^ k * (1 + C) := hs.mul_right _
  have hlim : Tendsto (fun n => ∑' k, ‖coeff q a k‖ * M ^ k * ‖1 - ratio q (a * b) n k‖) atTop
      (𝓝 0) := by
    have := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
      (f := fun n k => ‖coeff q a k‖ * M ^ k * ‖1 - ratio q (a * b) n k‖) (g := fun _ => (0 : ℝ))
      hsd (fun k => by
        have h := (((tendsto_const_nhds (x := (1 : R))).sub
          (ratio_tendsto hq1 (a * b) k)).norm).const_mul (‖coeff q a k‖ * M ^ k)
        simpa using h)
      (Eventually.of_forall fun n k => by
        rw [Real.norm_of_nonneg (by positivity)]
        exact mul_le_mul_of_nonneg_left (hb n k) (by positivity))
    simpa using this
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  filter_upwards [hlim.eventually (gt_mem_nhds hε)] with n hn x hx
  refine lt_of_le_of_lt ?_ hn
  have hsn : Summable fun k => ‖coeff q a k‖ * M ^ k * ‖1 - ratio q (a * b) n k‖ :=
    hsd.of_nonneg_of_le (fun _ => by positivity)
      (fun k => mul_le_mul_of_nonneg_left (hb n k) (by positivity))
  have hx' : ∀ k, ‖x ^ k‖ ≤ M ^ k := fun k =>
    (norm_pow_le _ _).trans (pow_le_pow_left₀ (norm_nonneg _) (hM x hx) k)
  rw [dist_eq_norm, ← (s1 x).tsum_sub (s2 n x)]
  refine tsum_of_norm_bounded hsn.hasSum fun k => ?_
  calc _ = ‖coeff q a k * x ^ k * (1 - ratio q (a * b) n k)‖ := by congr 1; ring
    _ ≤ ‖coeff q a k‖ * ‖x ^ k‖ * ‖1 - ratio q (a * b) n k‖ :=
        (norm_mul_le _ _).trans (by gcongr; exact norm_mul_le _ _)
    _ ≤ _ := by gcongr; exact hx' k

end QOU.SpecialFunctions.QMehlerHeine
