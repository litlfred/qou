import MathlibExt.ExistsMinOfFinite
import QOU.Core.HyperbolicVolume.GaussianHoroballs
import Mathlib.Analysis.Complex.Basic

/-!
# A cusp of least size

Only finitely many vectors over `ℤ[i]` have bounded size at a point of the upper half space, so one of
the cusps of `SL₂(ℤ[i])` has the least size there.

Archimedean step: T3 `exists_min_size`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex

/-- **One of the cusps of `SL₂(ℤ[i])` has the least size at a given point.** -/
theorem exists_min_size (z : ℂ) {t : ℝ} (ht : 0 < t) : ∃ g : SLtwo GaussianInt, ∀ h : SLtwo GaussianInt,
    sizeAt (GaussianInt.toComplex (e00 (ent g))) (GaussianInt.toComplex (e10 (ent g))) z t ≤
      sizeAt (GaussianInt.toComplex (e00 (ent h))) (GaussianInt.toComplex (e10 (ent h))) z t := by
  have hfin : ∀ r : ℝ, {x : GaussianInt | ‖GaussianInt.toComplex x‖ ≤ r}.Finite := fun r =>
    (finite_normSq_le (r ^ 2)).subset fun x hx => by
      rw [Set.mem_setOf_eq, normSq_eq_norm_sq]
      exact pow_le_pow_left₀ (norm_nonneg _) hx 2
  have hfin2 : {p : GaussianInt × GaussianInt | sizeAt (GaussianInt.toComplex p.1)
      (GaussianInt.toComplex p.2) z t ≤ 1}.Finite := by
    refine Set.Finite.subset ((hfin (1 + 1 / t * ‖z‖)).prod (hfin (1 / t))) fun p hp => ?_
    have hp : normSq (GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z)
      + normSq (GaussianInt.toComplex p.2) * t ^ 2 ≤ 1 := hp
    rw [normSq_eq_norm_sq, normSq_eq_norm_sq] at hp
    have h1 : ‖GaussianInt.toComplex p.2‖ ≤ 1 / t := by
      rw [le_div_iff₀ ht]
      refine (sq_le_one_iff₀ (by positivity)).1 ?_
      rw [mul_pow]; nlinarith [sq_nonneg ‖GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z‖]
    have h2 : ‖GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z‖ ≤ 1 := by
      refine (sq_le_one_iff₀ (norm_nonneg _)).1 ?_
      nlinarith [mul_nonneg (sq_nonneg ‖GaussianInt.toComplex p.2‖) (sq_nonneg t)]
    refine ⟨?_, h1⟩
    have h3 := norm_le_norm_sub_add (GaussianInt.toComplex p.1) (GaussianInt.toComplex p.2 * z)
    rw [norm_mul] at h3
    exact h3.trans (add_le_add h2 (mul_le_mul_of_nonneg_right h1 (norm_nonneg _)))
  -- a cusp of least size
  refine MathlibExt.exists_min_of_finite (fun g : SLtwo GaussianInt => (e00 (ent g), e10 (ent g)))
    (fun p : GaussianInt × GaussianInt => sizeAt (GaussianInt.toComplex p.1)
      (GaussianInt.toComplex p.2) z t) hfin2 (g₀ := 1) ?_
  simp only [ent_one, e00_one, e10_one, map_one, map_zero, sizeAt, zero_mul, sub_zero, add_zero]
  exact le_refl 1

end QOU.HyperbolicVolume
