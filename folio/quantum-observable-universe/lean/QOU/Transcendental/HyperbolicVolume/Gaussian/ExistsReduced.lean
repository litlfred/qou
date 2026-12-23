import QOU.Transcendental.HyperbolicVolume.Gaussian.ExistsMinSize
import QOU.Transcendental.HyperbolicVolume.Gaussian.THeight
import QOU.Transcendental.HyperbolicVolume.Generators.SmulHTm
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulHMul

/-!
# Reduction of points of `H³` by `SL₂(ℤ[i])`

Each point of the upper half space can be moved by `SL₂(ℤ[i])` to a point `(z, t)` with `|z|² ≤ 1/2` and
`t² ≥ 1/2`. If the point is outside the horoballs of half the size, then also `t ≤ 2`, so the new point
is in a fixed compact set.

**Why.** Only finitely many vectors over `ℤ[i]` have bounded size at a point, so one of the cusps has
the least size; move it to `∞`. Then the point is at least as high as after any other move, so
`|z - q|² + t² ≥ 1` for each `q ∈ ℤ[i]`. Translate by the nearest `q`.

Archimedean step: T3 `exists_reduced`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex QOU.FluidDynamics

/-- **Each point can be moved into a fixed set by `SL₂(ℤ[i])`**, compact for the points outside the
horoballs. -/
theorem exists_reduced (y : H3) : ∃ g : SLtwo GaussianInt,
    normSq (smulH (mapSL GaussianInt.toComplex g)⁻¹ y).z ≤ 1 / 2 ∧
    1 / 2 ≤ (smulH (mapSL GaussianInt.toComplex g)⁻¹ y).t ^ 2 ∧
    ((∀ h : SLtwo GaussianInt, y.t ≤ 2 * sizeAt (GaussianInt.toComplex (e00 (ent h)))
      (GaussianInt.toComplex (e10 (ent h))) y.z y.t) →
        (smulH (mapSL GaussianInt.toComplex g)⁻¹ y).t ≤ 2) := by
  have ht := y.pos
  let s : SLtwo GaussianInt → ℝ := fun g => sizeAt (GaussianInt.toComplex (e00 (ent g)))
    (GaussianInt.toComplex (e10 (ent g))) y.z y.t
  obtain ⟨g, hg⟩ : ∃ g, ∀ h, s g ≤ s h := exists_min_size y.z ht
  have hheight : ∀ h, (smulH (mapSL GaussianInt.toComplex h)⁻¹ y).t * s h = y.t := fun h =>
    t_smulH_inv_mul (mapSL GaussianInt.toComplex h) y
  have hs : ∀ h, 0 < s h := fun h => by
    have := hheight h
    exact pos_of_mul_pos_right (by rw [this]; exact ht) (H3.pos _).le
  set y₁ := smulH (mapSL GaussianInt.toComplex g)⁻¹ y with hy₁
  have hq : ∀ q : GaussianInt, 1 ≤ normSq (GaussianInt.toComplex q - y₁.z) + y₁.t ^ 2 := by
    intro q
    let h : SLtwo GaussianInt := mkSL q (-1) 1 0 (by ring)
    have e1 := t_smulH_inv_mul (mapSL GaussianInt.toComplex h) y₁
    rw [hy₁, ← smulH_mul, ← mul_inv_rev, ← map_mul] at e1
    have e2 := hheight (g * h)
    have e3 := hheight g
    have e4 : sizeAt (e00 (ent (mapSL GaussianInt.toComplex h))) (e10 (ent (mapSL GaussianInt.toComplex h)))
        y₁.z y₁.t = normSq (GaussianInt.toComplex q - y₁.z) + y₁.t ^ 2 := by
      simp [sizeAt, h, mapSL, ent_mkSL]
    rw [← hy₁, e4] at e1
    set t₂ := (smulH (mapSL GaussianInt.toComplex (g * h))⁻¹ y).t with ht₂
    have h2 : 0 < t₂ := H3.pos _
    have h3 : t₂ ≤ y₁.t := by
      have h4 := hg (g * h)
      refine le_of_mul_le_mul_right ?_ (hs g)
      rw [e3, ← e2]
      exact mul_le_mul_of_nonneg_left h4 h2.le
    refine le_of_mul_le_mul_left ?_ h2
    rw [e1, mul_one]; exact h3
  let q : GaussianInt := ⟨round y₁.z.re, round y₁.z.im⟩
  have hr : normSq (GaussianInt.toComplex q - y₁.z) ≤ 1 / 2 := by
    have h1 := abs_le.1 (abs_sub_round y₁.z.re)
    have h2 := abs_le.1 (abs_sub_round y₁.z.im)
    rw [normSq_apply, sub_re, sub_im, GaussianInt.re_toComplex, GaussianInt.im_toComplex]
    show ((round y₁.z.re : ℝ) - _) * ((round y₁.z.re : ℝ) - _)
      + ((round y₁.z.im : ℝ) - _) * ((round y₁.z.im : ℝ) - _) ≤ _
    nlinarith [h1.1, h1.2, h2.1, h2.2]
  have e : smulH (mapSL GaussianInt.toComplex (g * Tm q))⁻¹ y
      = transH (-GaussianInt.toComplex q) y₁ := by
    rw [map_mul, mul_inv_rev, smulH_mul, ← hy₁, ← smulH_Tm]
    congr 1
    refine SL_ext ?_ ?_ ?_ ?_ <;> simp [ent_inv, mapSL, ent_mkSL, Tm, adj]
  refine ⟨g * Tm q, ?_, ?_, fun hh => ?_⟩
  · rw [e]
    show normSq (y₁.z + -GaussianInt.toComplex q) ≤ _
    rwa [← sub_eq_add_neg, ← normSq_neg, neg_sub]
  · rw [e]
    show _ ≤ y₁.t ^ 2
    linarith [hq q]
  · rw [e]
    show y₁.t ≤ 2
    have h1 : y.t ≤ 2 * s g := hh g
    exact le_of_mul_le_mul_right ((hheight g).le.trans h1) (hs g)

end QOU.HyperbolicVolume
