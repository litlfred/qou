import MathlibExt.ExistsMinOfFinite
import QOU.Core.HyperbolicVolume.GaussianHoroballs

/-!
# A cusp of least size

Only finitely many vectors over `ℤ[i]` have bounded size at a point of the upper half space, so one of
the cusps of `SL₂(ℤ[i])` has the least size there.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex

/-- **One of the cusps of `SL₂(ℤ[i])` has the least size at a given point.** -/
theorem exists_min_size (z : ℂ) {t : ℝ} (ht : 0 < t) : ∃ g : SLtwo GaussianInt, ∀ h : SLtwo GaussianInt,
    sizeAt (GaussianInt.toComplex (e00 (ent g))) (GaussianInt.toComplex (e10 (ent g))) z t ≤
      sizeAt (GaussianInt.toComplex (e00 (ent h))) (GaussianInt.toComplex (e10 (ent h))) z t := by
  have ht2 : 0 < t ^ 2 := pow_pos ht 2
  have hfin2 : {p : GaussianInt × GaussianInt | sizeAt (GaussianInt.toComplex p.1)
      (GaussianInt.toComplex p.2) z t ≤ 1}.Finite := by
    refine ((finite_normSq_le (2 + 2 * (1 / t ^ 2 * normSq z))).prod
      (finite_normSq_le (1 / t ^ 2))).subset fun p hp => ?_
    have hp : normSq (GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z)
      + normSq (GaussianInt.toComplex p.2) * t ^ 2 ≤ 1 := hp
    have h0 := normSq_nonneg (GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z)
    have h1 : normSq (GaussianInt.toComplex p.2) ≤ 1 / t ^ 2 := by
      rw [le_div_iff₀ ht2]; linarith
    have h2 : normSq (GaussianInt.toComplex p.1 - GaussianInt.toComplex p.2 * z) ≤ 1 := by
      linarith [mul_nonneg (normSq_nonneg (GaussianInt.toComplex p.2)) ht2.le]
    refine ⟨?_, h1⟩
    have h3 : ∀ u v : ℂ, normSq u ≤ 2 * normSq (u - v) + 2 * normSq v := fun u v => by
      simp only [normSq_apply, sub_re, sub_im]
      nlinarith [mul_self_nonneg (u.re - 2 * v.re), mul_self_nonneg (u.im - 2 * v.im)]
    have h4 := h3 (GaussianInt.toComplex p.1) (GaussianInt.toComplex p.2 * z)
    rw [normSq_mul] at h4
    have h5 := mul_le_mul_of_nonneg_right h1 (normSq_nonneg z)
    show normSq (GaussianInt.toComplex p.1) ≤ _
    linarith
  refine MathlibExt.exists_min_of_finite (fun g : SLtwo GaussianInt => (e00 (ent g), e10 (ent g)))
    (fun p : GaussianInt × GaussianInt => sizeAt (GaussianInt.toComplex p.1)
      (GaussianInt.toComplex p.2) z t) hfin2 (g₀ := 1) ?_
  simp only [ent_one, e00_one, e10_one, map_one, map_zero, sizeAt, zero_mul, sub_zero, add_zero]
  exact le_refl 1

end QOU.HyperbolicVolume
