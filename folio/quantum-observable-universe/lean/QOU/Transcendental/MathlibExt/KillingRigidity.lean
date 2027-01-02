import QOU.Transcendental.MathlibExt.KillingRigidity.NormFderivFderivLe

/-!
# A Killing field is determined by its value and its first derivative at one point

Let `g` be a metric near a point `o` of a finite-dimensional real vector space, and let `Y` be a
vector field that preserves `g`. If `Y` and its derivative vanish at `o`, then `Y` vanishes near `o`
(`killing_eq_zero`).

The Killing equation bounds the symmetric part of the derivative of `Y`. Differentiate it once. The
second derivative of `Y` is symmetric, so the argument of Koszul's formula expresses it through `Y`
and its first derivative. The pair of `Y` and its derivative then satisfies a linear differential
inequality on each segment from `o`, and Grönwall's inequality gives the result.

The metric is written `T (g u)`, with `g` in a normed space `H` and `T` a linear map from `H` to the
bilinear forms with `|T h v w| ≤ C ‖h‖ ‖v‖ ‖w‖`. For `H` the space of bilinear forms, `T` is the
identity and `C = 1`.

Archimedean step: T3 `MathlibExt.LocalAction.killing_eq_zero`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- **A Killing field is determined by its value and its first derivative at one point.** -/
theorem killing_eq_zero [FiniteDimensional ℝ E] (hC : 0 < C)
    (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖) {g : E → H} {Y : E → E} {o : E}
    (hg : ContDiffAt ℝ 2 g o) (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, T (g u) v w = T (g u) w v)
    (hpos : ∀ v, v ≠ 0 → 0 < T (g o) v v) (hY : ContDiffAt ℝ 2 Y o)
    (hK : ∀ᶠ u in 𝓝 o, ∀ v w, T (fderiv ℝ g u (Y u)) v w +
      T (g u) (fderiv ℝ Y u v) w + T (g u) v (fderiv ℝ Y u w) = 0)
    (h0 : Y o = 0) (h1 : fderiv ℝ Y o = 0) : ∀ᶠ u in 𝓝 o, Y u = 0 := by
  obtain ⟨c, hc, hlow⟩ := exists_lower_bound hC hT hg.continuousAt hpos
  have hg1 : ContDiffAt ℝ 1 (fderiv ℝ g) o := hg.fderiv_right le_rfl
  have hg2 : ContinuousAt (fderiv ℝ (fderiv ℝ g)) o :=
    (hg1.fderiv_right (m := 0) le_rfl).continuousAt
  obtain ⟨B, hB1, hB2⟩ : ∃ B, (∀ᶠ u in 𝓝 o, ‖fderiv ℝ g u‖ < B) ∧
      ∀ᶠ u in 𝓝 o, ‖fderiv ℝ (fderiv ℝ g) u‖ < B := by
    refine ⟨max ‖fderiv ℝ g o‖ ‖fderiv ℝ (fderiv ℝ g) o‖ + 1, ?_, ?_⟩
    · exact eventually_norm_lt hg1.continuousAt ((le_max_left _ _).trans_lt (lt_add_one _))
    · exact eventually_norm_lt (F := E →L[ℝ] E →L[ℝ] H) hg2
        ((le_max_right _ _).trans_lt (lt_add_one _))
  have key : ∀ᶠ (u : E) in 𝓝 o, HasFDerivAt (fun u => (Y u, fderiv ℝ Y u))
      ((fderiv ℝ Y u).prod (fderiv ℝ (fderiv ℝ Y) u)) u ∧
      ‖(fderiv ℝ Y u).prod (fderiv ℝ (fderiv ℝ Y) u)‖ ≤
        max 1 (3 * (4 * (C * B)) / (2 * c)) * ‖(Y u, fderiv ℝ Y u)‖ := by
    filter_upwards [hY.eventually (by simp), hg.eventually (by simp), hK.eventually_nhds, hlow,
      hB1, hB2, hsymm] with u k1 k2 k3 k4 k5 k6 k7
    refine ⟨(k1.differentiableAt two_ne_zero).hasFDerivAt.prodMk
      ((k1.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero).hasFDerivAt, ?_⟩
    have n1 := norm_fst_le (Y u, fderiv ℝ Y u)
    have n2 := norm_snd_le (Y u, fderiv ℝ Y u)
    have b3 := norm_fderiv_fderiv_le hC hT hc k1 k2 k3 k4 k5 k6 k7 n1 n2
    generalize ‖(Y u, fderiv ℝ Y u)‖ = n at n1 n2 b3 ⊢
    have n0 : 0 ≤ n := (norm_nonneg _).trans n1
    have hY' : ∀ z, ‖fderiv ℝ Y u z‖ ≤ n * ‖z‖ := fun z =>
      (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
    refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun z => ?_
    rw [ContinuousLinearMap.prod_apply, Prod.norm_mk]
    refine max_le ((hY' z).trans ?_) (((fderiv ℝ (fderiv ℝ Y) u).le_opNorm z).trans ?_)
    · gcongr
      exact le_mul_of_one_le_left n0 (le_max_left _ _)
    · gcongr
      exact b3.trans (by gcongr; exact le_max_right _ _)
  obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff_ball.mp key
  refine Metric.eventually_nhds_iff_ball.mpr ⟨r, hr, fun u hu => ?_⟩
  have := eq_zero_of_norm_fderiv_le (fun u hu => (h u hu).1) (fun u hu => (h u hu).2)
    (by rw [h0, h1]; rfl) hu
  exact congrArg Prod.fst this

end MathlibExt.LocalAction
