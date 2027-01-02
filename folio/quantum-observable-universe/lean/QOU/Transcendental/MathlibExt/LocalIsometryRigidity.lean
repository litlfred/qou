import QOU.Transcendental.MathlibExt.KillingRigidity.EqZeroOfNormFderivLe
import QOU.Transcendental.MathlibExt.KillingRigidity.EventuallyNormLt
import QOU.Transcendental.MathlibExt.KillingRigidity.ExistsLowerBound
import QOU.Transcendental.MathlibExt.KillingRigidity.HasFDerivAtForm
import QOU.Transcendental.MathlibExt.LocalIsometryRigidity.NormSecondDerivLe

/-!
# A local isometry with the first jet of the identity is the identity

Let `g` be a metric of class `C²` near a point `o` of a finite-dimensional real vector space, and
let `h` be a map of class `C²` near `o` that preserves `g`. If `h o = o` and the derivative of `h`
at `o` is the identity, then `h` is the identity near `o` (`isometry_eq_id`).

The metric is written `T (g u)`, with `g` in a normed space `H` and `T` a linear map from `H` to the
bilinear forms with `|T h v w| ≤ C ‖h‖ ‖v‖ ‖w‖`, as in `KillingRigidity`.

Differentiate `g (h u) (h' v, h' w) = g u (v, w)`. The second derivative of `h` is symmetric, so the
argument of Koszul's formula bounds it by `h - 1` and its first derivative. Grönwall's inequality
on the segments from `o` gives the result.

Archimedean step: T3 `MathlibExt.LocalAction.isometry_eq_id`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [NormedAddCommGroup H]
  [NormedSpace ℝ H] {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- **A local isometry with the first jet of the identity is the identity.** -/
theorem isometry_eq_id [FiniteDimensional ℝ E] (hC : 0 < C)
    (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖) {g : E → H} {h : E → E} {o : E}
    (hg : ContDiffAt ℝ 2 g o) (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, T (g u) v w = T (g u) w v)
    (hpos : ∀ v, v ≠ 0 → 0 < T (g o) v v) (hh : ContDiffAt ℝ 2 h o)
    (iso : ∀ᶠ u in 𝓝 o, ∀ v w, T (g (h u)) (fderiv ℝ h u v) (fderiv ℝ h u w) = T (g u) v w)
    (h0 : h o = o) (h1 : fderiv ℝ h o = ContinuousLinearMap.id ℝ E) : ∀ᶠ u in 𝓝 o, h u = u := by
  have hg1 : ContDiffAt ℝ 1 (fderiv ℝ g) o := hg.fderiv_right le_rfl
  have hh1 : ContDiffAt ℝ 1 (fderiv ℝ h) o := hh.fderiv_right le_rfl
  have hA : ContinuousAt (fderiv ℝ (fderiv ℝ h)) o :=
    (hh1.fderiv_right (m := 0) le_rfl).continuousAt
  have ht : Tendsto h (𝓝 o) (𝓝 o) := by simpa only [h0] using hh.continuousAt.tendsto
  obtain ⟨K, s, hs, hK⟩ := hg1.exists_lipschitzOnWith
  obtain ⟨c, hc, hlow⟩ := exists_lower_bound hC hT hg.continuousAt hpos
  obtain ⟨B, hB1, hB2, hB3⟩ : ∃ B, ‖g o‖ < B ∧ ‖fderiv ℝ g o‖ < B ∧
      ‖fderiv ℝ (fderiv ℝ h) o‖ < B :=
    ⟨max ‖g o‖ (max ‖fderiv ℝ g o‖ ‖fderiv ℝ (fderiv ℝ h) o‖) + 1,
      (le_max_left _ _).trans_lt (lt_add_one _),
      ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (lt_add_one _),
      ((le_max_right _ _).trans (le_max_right _ _)).trans_lt (lt_add_one _)⟩
  have hB : 0 < B := (norm_nonneg _).trans_lt hB1
  have hD : ‖fderiv ℝ h o‖ < 2 := by
    rw [h1]; exact ContinuousLinearMap.norm_id_le.trans_lt one_lt_two
  have key : ∀ᶠ (u : E) in 𝓝 o,
      HasFDerivAt (fun u => (h u - u, fderiv ℝ h u - ContinuousLinearMap.id ℝ E))
      ((fderiv ℝ h u - ContinuousLinearMap.id ℝ E).prod (fderiv ℝ (fderiv ℝ h) u)) u ∧
      ‖(fderiv ℝ h u - ContinuousLinearMap.id ℝ E).prod (fderiv ℝ (fderiv ℝ h) u)‖ ≤
        max 1 (3 * (C * (K + 7 * B + 2 * (B * B))) / (2 * c)) *
          ‖(h u - u, fderiv ℝ h u - ContinuousLinearMap.id ℝ E)‖ := by
    filter_upwards [hh.eventually (by simp), ht.eventually (hg.eventually (by simp)),
      hg.eventually (by simp), iso.eventually_nhds, ht.eventually hlow, ht.eventually hsymm,
      hs, ht.eventually hs, ht.eventually (eventually_norm_lt hg.continuousAt hB1),
      ht.eventually (eventually_norm_lt hg1.continuousAt hB2),
      eventually_norm_lt (F := E →L[ℝ] E →L[ℝ] E) hA hB3,
      eventually_norm_lt hh1.continuousAt hD] with u k1 k2 k3 k4 k5 k6 k7 k8 k9 k10 k11 k12
    have y1 : HasFDerivAt h (fderiv ℝ h u) u := (k1.differentiableAt two_ne_zero).hasFDerivAt
    have y2 : HasFDerivAt (fderiv ℝ h) (fderiv ℝ (fderiv ℝ h) u) u :=
      ((k1.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero).hasFDerivAt
    have g1 : HasFDerivAt g (fderiv ℝ g u) u := (k3.differentiableAt two_ne_zero).hasFDerivAt
    have g2 : HasFDerivAt g (fderiv ℝ g (h u)) (h u) :=
      (k2.differentiableAt two_ne_zero).hasFDerivAt
    refine ⟨(y1.sub (hasFDerivAt_id u)).prodMk (y2.sub_const _), ?_⟩
    have n1 := norm_fst_le (h u - u, fderiv ℝ h u - ContinuousLinearMap.id ℝ E)
    have n2 := norm_snd_le (h u - u, fderiv ℝ h u - ContinuousLinearMap.id ℝ E)
    generalize ‖(h u - u, fderiv ℝ h u - ContinuousLinearMap.id ℝ E)‖ = n at n1 n2 ⊢
    have n0 : 0 ≤ n := (norm_nonneg _).trans n1
    -- the derivative of the equation of the isometry
    have eq (z v w : E) : T (fderiv ℝ g (h u) (fderiv ℝ h u z)) (fderiv ℝ h u v) (fderiv ℝ h u w) +
        T (g (h u)) (fderiv ℝ (fderiv ℝ h) u z v) (fderiv ℝ h u w) +
        T (g (h u)) (fderiv ℝ h u v) (fderiv ℝ (fderiv ℝ h) u z w) = T (fderiv ℝ g u z) v w := by
      have cst := fun x : E => hasFDerivAt_const (𝕜 := ℝ) x u
      obtain ⟨f1, a1, b1⟩ := hasFDerivAt_form hC hT (g2.comp u y1)
        (y2.clm_apply (cst v)) (y2.clm_apply (cst w))
      obtain ⟨f2, a2, b2⟩ := hasFDerivAt_form hC hT g1 (cst v) (cst w)
      have e := DFunLike.congr_fun (a1.unique
        (a2.congr_of_eventuallyEq (k4.mono fun u hu => hu v w))) z
      rw [b1, b2] at e
      simpa using e
    have hLip : ‖fderiv ℝ g u - fderiv ℝ g (h u)‖ ≤ K * n := by
      rw [← dist_eq_norm, dist_comm]
      refine (hK.dist_le_mul _ k8 _ k7).trans ?_
      rw [dist_eq_norm]
      gcongr
    have b := norm_second_deriv_le hC hT hc hB n0 k6 k5
      (fun z v => (k1.isSymmSndFDerivAt (by simp)).eq z v) eq k9.le k10.le k11.le k12.le n2 hLip
    have hDz (z : E) : ‖(fderiv ℝ h u - ContinuousLinearMap.id ℝ E) z‖ ≤ n * ‖z‖ :=
      (ContinuousLinearMap.le_opNorm _ z).trans (by gcongr)
    refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun z => ?_
    rw [ContinuousLinearMap.prod_apply, Prod.norm_mk]
    refine max_le ((hDz z).trans ?_) ?_
    · gcongr
      exact le_mul_of_one_le_left n0 (le_max_left _ _)
    · refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v => (b z v).trans ?_
      gcongr
      calc 3 * ((C * (K + 7 * B + 2 * (B * B))) * n) / (2 * c)
          = 3 * (C * (K + 7 * B + 2 * (B * B))) / (2 * c) * n := by ring
        _ ≤ _ := by gcongr; exact le_max_right _ _
  obtain ⟨r, hr, k⟩ := Metric.eventually_nhds_iff_ball.mp key
  refine Metric.eventually_nhds_iff_ball.mpr ⟨r, hr, fun u hu => ?_⟩
  have := eq_zero_of_norm_fderiv_le (fun u hu => (k u hu).1) (fun u hu => (k u hu).2)
    (by rw [h0, h1, sub_self, sub_self]; rfl) hu
  exact sub_eq_zero.mp (congrArg Prod.fst this)

end MathlibExt.LocalAction
