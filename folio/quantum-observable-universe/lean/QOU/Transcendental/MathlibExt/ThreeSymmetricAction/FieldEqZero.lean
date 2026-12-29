import QOU.Transcendental.MathlibExt.ThreeSymmetricAction.ExistsPairOfAction

/-!
# Nearly Kähler pairs from group actions, step 2 of 3: `field_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.ThreeSymmetricAction`.

Archimedean step: T3 `MathlibExt.LocalAction.field_eq_zero`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module MathlibExt.ThreeSymmetric

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E]

variable {A : V × E → E} {m : V × V → V} {o : E} {L : Type*} [LieRing L] [LieAlgebra ℝ L]
  {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E}

/-- An element of the group's tangent space whose vector field vanishes at `o` to first order has a
vector field that vanishes near `o`, if the action preserves a metric. -/
theorem field_eq_zero [FiniteDimensional ℝ E] (hA : ContDiffAt ℝ 3 A (0, o))
    (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u) (hg : ContDiffAt ℝ 2 g o)
    (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, g u v w = g u w v) (hpos : ∀ v, v ≠ 0 → 0 < g o v v)
    (hinvg : ∀ᶠ p in 𝓝 ((0, o) : V × E), ∀ v w, g (A p) (fderiv ℝ A p (0, v))
      (fderiv ℝ A p (0, w)) = g p.2 v w) {a : V} (h1 : field A a o = 0)
    (h2 : ∀ v, fieldDeriv A o a v = 0) : ∀ᶠ u in 𝓝 o, field A a u = 0 := by
  have hA2 : ContDiffAt ℝ 2 A (0, o) := hA.of_le (by norm_num)
  have ti : ContDiffAt ℝ 2 (fun u : E => ((0, u) : V × E)) o :=
    contDiffAt_const.prodMk contDiffAt_id
  have hY : ContDiffAt ℝ 2 (field A a) o :=
    (ContDiffAt.comp o (hA.fderiv_right (m := 2) (by norm_num)) ti).clm_apply contDiffAt_const
  have hnear : ∀ᶠ u in 𝓝 o, ContDiffAt ℝ 2 A (0, u) :=
    ti.continuousAt.eventually (hA2.eventually (by simp))
  have hinv : ∀ᶠ u in 𝓝 o, ∀ᶠ h in 𝓝 (0 : V), ∀ v w, g (A (h, u)) (fderiv ℝ A (h, u) (0, v))
      (fderiv ℝ A (h, u) (0, w)) = g u v w :=
    Eventually.curry_nhds ((continuous_swap.tendsto ((o, 0) : E × V)).eventually hinvg)
  refine killing_eq_zero (H := E →L[ℝ] E →L[ℝ] ℝ) (T := ContinuousLinearMap.id ℝ _) one_pos
    (fun h v w => ?_) hg hsymm hpos hY ?_ h1 ?_
  · rw [one_mul, ← Real.norm_eq_abs]
    exact ContinuousLinearMap.le_opNorm₂ h v w
  · filter_upwards [hnear, hinv, hg.eventually (by simp), h0.eventually_nhds] with u k1 k2 k3 k4 v w
    have h := metric_invariant k1 k4 (k3.differentiableAt two_ne_zero) k2 a v w
    rw [← fderiv_field k1, ← fderiv_field k1] at h
    exact h
  · ext v
    rw [fderiv_field hA2, h2]; rfl

end MathlibExt.LocalAction
