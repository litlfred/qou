import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Small round balls cut out convex sets on an immersed piece

Let `F : s → H` be a map from an open convex set to an inner product space whose derivative is close to
one injective linear map `A` and is Lipschitz. If `F` stays close to a point `c`, then
`u ↦ ‖F u - c‖²` is convex on `s` (`convexOn_normSq_sub`). So the part of `s` that `F` maps into a ball
with centre `c` is convex.

**Why.** Along a segment the derivative of `‖F u - c‖²` grows: the change of `F u` contributes at least
`(7/16) ‖A w‖²`, and the change of the derivative at most `L ‖F v - c‖ ‖w‖²`, for the direction `w`.

Archimedean step: T3 convexOn_normSq_sub
-/

set_option autoImplicit false

namespace MathlibExt

open Set
open scoped RealInnerProductSpace

/-- **The squared distance to a near point is convex on a small immersed piece.** -/
theorem convexOn_normSq_sub {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] {F : E → H} {F' : E → E →L[ℝ] H} {A : E →L[ℝ] H}
    {s : Set E} (hs : Convex ℝ s) (hF : ∀ u ∈ s, HasFDerivAt F (F' u) u) {a δ L ε : ℝ}
    (hA : ∀ w, a * ‖w‖ ≤ ‖A w‖) (ha : 0 ≤ a) (hδa : 4 * δ ≤ a)
    (hF' : ∀ u ∈ s, ‖F' u - A‖ ≤ δ) (hL : ∀ u ∈ s, ∀ v ∈ s, ‖F' u - F' v‖ ≤ L * ‖u - v‖) {c : H}
    (hc : ∀ u ∈ s, ‖F u - c‖ ≤ ε) (hε : ε * L ≤ 7 / 16 * a ^ 2) :
    ConvexOn ℝ s fun u => ‖F u - c‖ ^ 2 := by
  -- the gradient is monotone along segments
  have key : ∀ u ∈ s, ∀ v ∈ s, ⟪F v - c, F' v (u - v)⟫ ≤ ⟪F u - c, F' u (u - v)⟫ := by
    intro u hu v hv
    set w := u - v
    have h1 : ‖F u - F v - A w‖ ≤ δ * ‖w‖ :=
      hs.norm_image_sub_le_of_norm_hasFDerivWithin_le' (fun x hx => (hF x hx).hasFDerivWithinAt) hF'
        hv hu
    have h2 : ‖F' u w - A w‖ ≤ δ * ‖w‖ := by
      rw [← ContinuousLinearMap.sub_apply]
      exact (ContinuousLinearMap.le_opNorm _ _).trans
        (mul_le_mul_of_nonneg_right (hF' u hu) (norm_nonneg _))
    have h3 : ‖F' u w - F' v w‖ ≤ L * ‖w‖ * ‖w‖ := by
      rw [← ContinuousLinearMap.sub_apply]
      exact (ContinuousLinearMap.le_opNorm _ _).trans
        (mul_le_mul_of_nonneg_right (hL u hu v hv) (norm_nonneg _))
    have h4 : -(ε * (L * ‖w‖ * ‖w‖)) ≤ ⟪F v - c, F' u w - F' v w⟫ := by
      have := abs_real_inner_le_norm (F v - c) (F' u w - F' v w)
      have h5 : ‖F v - c‖ * ‖F' u w - F' v w‖ ≤ ε * (L * ‖w‖ * ‖w‖) :=
        mul_le_mul (hc v hv) h3 (norm_nonneg _) ((norm_nonneg _).trans (hc v hv))
      linarith [neg_abs_le ⟪F v - c, F' u w - F' v w⟫]
    set p := F u - F v - A w
    set r := F' u w - A w
    have h6 : 7 / 16 * ‖A w‖ ^ 2 ≤ ⟪F u - F v, F' u w⟫ := by
      have e1 : F u - F v = A w + p := by simp [p]
      have e2 : F' u w = A w + r := by simp [r]
      rw [e1, e2, inner_add_left, inner_add_right, inner_add_right, real_inner_self_eq_norm_sq]
      have b : δ * ‖w‖ ≤ ‖A w‖ / 4 := by
        have := hA w
        nlinarith [norm_nonneg w]
      have i1 := (neg_abs_le _).trans' (neg_le_neg (abs_real_inner_le_norm (A w) r))
      have i2 := (neg_abs_le _).trans' (neg_le_neg (abs_real_inner_le_norm p (A w)))
      have i3 := (neg_abs_le _).trans' (neg_le_neg (abs_real_inner_le_norm p r))
      have hp := h1.trans b
      have hr := h2.trans b
      have n := norm_nonneg (A w)
      have j1 : ‖A w‖ * ‖r‖ ≤ ‖A w‖ * (‖A w‖ / 4) := mul_le_mul_of_nonneg_left hr n
      have j2 : ‖p‖ * ‖A w‖ ≤ ‖A w‖ / 4 * ‖A w‖ := mul_le_mul_of_nonneg_right hp n
      have j3 : ‖p‖ * ‖r‖ ≤ ‖A w‖ / 4 * (‖A w‖ / 4) :=
        mul_le_mul hp hr (norm_nonneg _) (by positivity)
      nlinarith
    have h7 : (a * ‖w‖) ^ 2 ≤ ‖A w‖ ^ 2 := pow_le_pow_left₀ (by positivity) (hA w) 2
    have h8 : ε * L * ‖w‖ ^ 2 ≤ 7 / 16 * a ^ 2 * ‖w‖ ^ 2 :=
      mul_le_mul_of_nonneg_right hε (by positivity)
    have e : ⟪F u - c, F' u w⟫ - ⟪F v - c, F' v w⟫ =
        ⟪F u - F v, F' u w⟫ + ⟪F v - c, F' u w - F' v w⟫ := by
      rw [inner_sub_right, show F u - c = (F u - F v) + (F v - c) by abel, inner_add_left]
      ring
    nlinarith
  -- restrict to a segment
  refine ⟨hs, fun v hv u hu α β hα hβ hαβ => ?_⟩
  let g : ℝ → ℝ := fun t => ‖F (v + t • (u - v)) - c‖ ^ 2
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, v + t • (u - v) ∈ s := fun t ht => hs.add_smul_sub_mem hv hu ht
  have hg : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt g
      (2 * ⟪F (v + t • (u - v)) - c, F' (v + t • (u - v)) (u - v)⟫) t := fun t ht => by
    have h1 : HasDerivAt (fun t : ℝ => v + t • (u - v)) (u - v) t := by
      simpa using ((hasDerivAt_id t).smul_const (u - v)).const_add v
    exact (((hF _ (hmem t ht)).comp_hasDerivAt t h1).sub_const c).norm_sq
  have hconv : ConvexOn ℝ (Icc (0 : ℝ) 1) g := by
    refine MonotoneOn.convexOn_of_deriv (convex_Icc 0 1)
      (fun t ht => (hg t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hg t (interior_subset ht)).differentiableAt.differentiableWithinAt) ?_
    intro x hx y hy hxy
    have hx := interior_subset hx
    have hy := interior_subset hy
    rw [(hg x hx).deriv, (hg y hy).deriv]
    rcases hxy.eq_or_lt with rfl | hlt
    · exact le_rfl
    have h := key _ (hmem y hy) _ (hmem x hx)
    have e : v + y • (u - v) - (v + x • (u - v)) = (y - x) • (u - v) := by
      rw [sub_smul]; abel
    rw [e, map_smul, map_smul, inner_smul_right, inner_smul_right] at h
    have := le_of_mul_le_mul_left h (sub_pos.2 hlt)
    linarith
  have h := hconv.2 (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one) hα hβ hαβ
  have e : v + (α • (0 : ℝ) + β • (1 : ℝ)) • (u - v) = α • v + β • u := by
    have : α = 1 - β := by linarith
    subst this
    simp only [smul_eq_mul, mul_zero, zero_add, mul_one]
    module
  simp only [g] at h
  rw [e] at h
  simpa using h

end MathlibExt
