import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.ODE.Gronwall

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
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- A map whose derivative is bounded by its value, and that vanishes at the centre of a ball,
vanishes on the ball. -/
theorem eq_zero_of_norm_fderiv_le {f : E → F} {f' : E → E →L[ℝ] F} {o : E} {r K : ℝ}
    (hf : ∀ u ∈ ball o r, HasFDerivAt f (f' u) u) (hK : ∀ u ∈ ball o r, ‖f' u‖ ≤ K * ‖f u‖)
    (h0 : f o = 0) {u : E} (hu : u ∈ ball o r) : f u = 0 := by
  have hr : 0 < r := pos_of_mem_ball hu
  have hmem : ∀ t ∈ Set.Icc (0 : ℝ) 1, o + t • (u - o) ∈ ball o r := fun t ht => by
    rw [mem_ball, dist_eq_norm] at hu ⊢
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans_lt hu
  have hd : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => f (o + t • (u - o)))
      (f' (o + t • (u - o)) (u - o)) t := fun t ht => by
    have h1 : HasDerivAt (fun t : ℝ => o + t • (u - o)) (u - o) t := by
      simpa using ((hasDerivAt_id t).smul_const (u - o)).const_add o
    exact (hf _ (hmem t ht)).comp_hasDerivAt t h1
  have h := norm_le_gronwallBound_of_norm_deriv_right_le (δ := 0) (K := K * ‖u - o‖) (ε := 0)
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hd t ⟨ht.1, ht.2.le⟩).hasDerivWithinAt) (by simp [h0])
    (fun t ht => by
      rw [add_zero]
      calc _ ≤ ‖f' (o + t • (u - o))‖ * ‖u - o‖ := ContinuousLinearMap.le_opNorm _ _
        _ ≤ (K * ‖f (o + t • (u - o))‖) * ‖u - o‖ :=
          mul_le_mul_of_nonneg_right (hK _ (hmem t ⟨ht.1, ht.2.le⟩)) (norm_nonneg _)
        _ = _ := by ring) 1 (Set.right_mem_Icc.mpr zero_le_one)
  rw [gronwallBound_ε0_δ0, one_smul, add_sub_cancel] at h
  exact norm_le_zero_iff.mp h

/-- A positive definite form is bounded below on nearby forms too. -/
theorem exists_lower_bound [FiniteDimensional ℝ E] (hC : 0 < C)
    (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖) {g : E → H} {o : E}
    (hg : ContinuousAt g o) (hpos : ∀ v, v ≠ 0 → 0 < T (g o) v v) :
    ∃ c > 0, ∀ᶠ u in 𝓝 o, ∀ w, c * ‖w‖ ^ 2 ≤ T (g u) w w := by
  obtain ⟨c, hc, h⟩ : ∃ c > 0, ∀ w, c * ‖w‖ ^ 2 ≤ T (g o) w w := by
    rcases (sphere (0 : E) 1).eq_empty_or_nonempty with h | h
    · refine ⟨1, one_pos, fun w => ?_⟩
      have : w = 0 := by
        by_contra hw
        have : ‖w‖⁻¹ • w ∈ sphere (0 : E) 1 := by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
            inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)]
        rw [h] at this
        exact this
      simp [this]
    · obtain ⟨x, hx, hmin⟩ := (isCompact_sphere (0 : E) 1).exists_isMinOn h
        (f := fun w => T (g o) w w) (by fun_prop)
      have hx0 : x ≠ 0 := by
        rintro rfl
        simp at hx
      refine ⟨T (g o) x x, hpos x hx0, fun w => ?_⟩
      by_cases hw : w = 0
      · simp [hw]
      have hn := norm_ne_zero_iff.mpr hw
      have h1 : T (g o) x x ≤ T (g o) (‖w‖⁻¹ • w) (‖w‖⁻¹ • w) := hmin (by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn])
      rw [map_smul, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at h1
      calc _ ≤ (‖w‖⁻¹ * (‖w‖⁻¹ * T (g o) w w)) * ‖w‖ ^ 2 :=
            mul_le_mul_of_nonneg_right h1 (sq_nonneg _)
        _ = (‖w‖⁻¹ * ‖w‖) ^ 2 * T (g o) w w := by ring
        _ = _ := by rw [inv_mul_cancel₀ hn, one_pow, one_mul]
  refine ⟨c / 2, half_pos hc, ?_⟩
  filter_upwards [hg.eventually (ball_mem_nhds (g o) (show 0 < c / 2 / C by positivity))]
    with u hu w
  replace hu := (lt_div_iff₀ hC).mp ((dist_eq_norm (g u) (g o)).symm.trans_lt hu)
  have h1 : |T (g u - g o) w w| ≤ c / 2 * ‖w‖ ^ 2 := by
    calc _ ≤ C * ‖g u - g o‖ * ‖w‖ * ‖w‖ := hT _ _ _
      _ = ‖g u - g o‖ * C * ‖w‖ ^ 2 := by ring
      _ ≤ _ := by gcongr
  rw [map_sub, ContinuousLinearMap.sub_apply, ContinuousLinearMap.sub_apply] at h1
  linarith [h w, (abs_le.mp h1).1]

/-- Koszul's argument: a symmetric bilinear map is bounded by the part of it that is symmetric for
the metric. -/
theorem norm_le_of_symm {g : E →L[ℝ] E →L[ℝ] ℝ} (hsymm : ∀ v w, g v w = g w v) {c N : ℝ}
    (hc : 0 < c)
    (hpos : ∀ w, c * ‖w‖ ^ 2 ≤ g w w) {S : E → E → E} (hS : ∀ z v, S z v = S v z)
    (hN : ∀ z v w, |g (S z v) w + g v (S z w)| ≤ N * ‖z‖ * ‖v‖ * ‖w‖) (z v : E) :
    ‖S z v‖ ≤ 3 * N / (2 * c) * ‖z‖ * ‖v‖ := by
  rcases (norm_nonneg (S z v)).eq_or_lt with h | h
  · have h1 := (abs_nonneg _).trans (hN z v z)
    rw [← h]
    by_cases hz : ‖z‖ = 0
    · rw [hz]; simp
    by_cases hv : ‖v‖ = 0
    · rw [hv]; simp
    have h2 : 0 ≤ N := by
      by_contra hN'
      have : 0 < ‖z‖ * ‖v‖ * ‖z‖ := by positivity
      nlinarith
    positivity
  set w := S z v with hw
  have h1 := (abs_le.mp (hN z v w)).2
  have h2 := (abs_le.mp (hN v z w)).2
  have h3 := (abs_le.mp (hN w z v)).1
  rw [hS v z, ← hw] at h2
  rw [← hw] at h1
  rw [hS w z, hS w v, hsymm _ v] at h3
  have h4 : 2 * (c * ‖w‖ ^ 2) ≤ 3 * N * ‖z‖ * ‖v‖ * ‖w‖ := by
    have := hpos w
    linarith
  have h5 : ‖w‖ * (2 * c) ≤ 3 * N * ‖z‖ * ‖v‖ :=
    le_of_mul_le_mul_right (by linarith [h4]) h
  calc ‖w‖ ≤ 3 * N * ‖z‖ * ‖v‖ / (2 * c) := (le_div_iff₀ (by positivity)).mpr h5
    _ = _ := by ring

/-- The derivative of the metric applied to two vector fields. -/
theorem hasFDerivAt_form (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {h : E → H} {v w : E → E} {h' : E →L[ℝ] H} {v' w' : E →L[ℝ] E} {u : E}
    (hh : HasFDerivAt h h' u) (hv : HasFDerivAt v v' u) (hw : HasFDerivAt w w' u) :
    ∃ f' : E →L[ℝ] ℝ, HasFDerivAt (fun u => T (h u) (v u) (w u)) f' u ∧
      ∀ z, f' z = T (h' z) (v u) (w u) + T (h u) (v' z) (w u) + T (h u) (v u) (w' z) := by
  have hb : IsBoundedBilinearMap ℝ (fun p : H × E => T p.1 p.2) :=
    { add_left := fun x y z => by simp
      smul_left := fun c x y => by simp
      add_right := fun x y z => by simp
      smul_right := fun c x y => by simp
      bound := ⟨C, hC, fun x y => ContinuousLinearMap.opNorm_le_bound _ (by positivity)
        fun w => hT x y w⟩ }
  have h2 := ((hb.hasFDerivAt (h u, v u)).comp u (hh.prodMk hv)).clm_apply hw
  refine ⟨_, h2, fun z => ?_⟩
  simp
  ring

/-- The first derivative of the Killing equation. -/
theorem killing_deriv (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {g : E → H} {Y : E → E} {u : E} (hg : ContDiffAt ℝ 2 g u)
    (hY : ContDiffAt ℝ 2 Y u) (hK : ∀ᶠ u in 𝓝 u, ∀ v w, T (fderiv ℝ g u (Y u)) v w +
      T (g u) (fderiv ℝ Y u v) w + T (g u) v (fderiv ℝ Y u w) = 0) (z v w : E) :
    T (g u) (fderiv ℝ (fderiv ℝ Y) u z v) w + T (g u) v (fderiv ℝ (fderiv ℝ Y) u z w) =
      -(T (fderiv ℝ (fderiv ℝ g) u z (Y u)) v w + T (fderiv ℝ g u (fderiv ℝ Y u z)) v w +
        T (fderiv ℝ g u z) (fderiv ℝ Y u v) w + T (fderiv ℝ g u z) v (fderiv ℝ Y u w)) := by
  have g1 : HasFDerivAt g (fderiv ℝ g u) u := (hg.differentiableAt one_le_two).hasFDerivAt
  have g2 : HasFDerivAt (fderiv ℝ g) (fderiv ℝ (fderiv ℝ g) u) u :=
    ((hg.fderiv_right (m := 1) le_rfl).differentiableAt le_rfl).hasFDerivAt
  have y1 : HasFDerivAt Y (fderiv ℝ Y u) u := (hY.differentiableAt one_le_two).hasFDerivAt
  have y2 : HasFDerivAt (fderiv ℝ Y) (fderiv ℝ (fderiv ℝ Y) u) u :=
    ((hY.fderiv_right (m := 1) le_rfl).differentiableAt le_rfl).hasFDerivAt
  have cst := fun x : E => hasFDerivAt_const (𝕜 := ℝ) x u
  obtain ⟨f1, a1, b1⟩ := hasFDerivAt_form hC hT (g2.clm_apply y1) (cst v) (cst w)
  obtain ⟨f2, a2, b2⟩ := hasFDerivAt_form hC hT g1 (y2.clm_apply (cst v)) (cst w)
  obtain ⟨f3, a3, b3⟩ := hasFDerivAt_form hC hT g1 (cst v) (y2.clm_apply (cst w))
  have h := DFunLike.congr_fun (((a1.add a2).add a3).unique
    ((hasFDerivAt_const (0 : ℝ) u).congr_of_eventuallyEq (hK.mono fun u hu => hu v w))) z
  rw [ContinuousLinearMap.add_apply, ContinuousLinearMap.add_apply, b1, b2, b3] at h
  simp at h
  linarith

omit [NormedSpace ℝ E] [NormedSpace ℝ F] in
theorem eventually_norm_lt {f : E → F} {o : E} {B : ℝ} (hf : ContinuousAt f o) (h : ‖f o‖ < B) :
    ∀ᶠ u in 𝓝 o, ‖f u‖ < B :=
  hf.norm.eventually (gt_mem_nhds h)

/-- The second derivative of a Killing field is bounded by the field and its first derivative. -/
theorem norm_fderiv_fderiv_le (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {g : E → H} {Y : E → E} {u : E} {c B n : ℝ} (hc : 0 < c) (k1 : ContDiffAt ℝ 2 Y u)
    (k2 : ContDiffAt ℝ 2 g u) (k3 : ∀ᶠ u in 𝓝 u, ∀ v w, T (fderiv ℝ g u (Y u)) v w +
      T (g u) (fderiv ℝ Y u v) w + T (g u) v (fderiv ℝ Y u w) = 0)
    (k4 : ∀ w, c * ‖w‖ ^ 2 ≤ T (g u) w w) (k5 : ‖fderiv ℝ g u‖ < B)
    (k6 : ‖fderiv ℝ (fderiv ℝ g) u‖ < B) (k7 : ∀ v w, T (g u) v w = T (g u) w v)
    (n1 : ‖Y u‖ ≤ n) (n2 : ‖fderiv ℝ Y u‖ ≤ n) :
    ‖fderiv ℝ (fderiv ℝ Y) u‖ ≤ 3 * (4 * (C * B)) / (2 * c) * n := by
  have n0 : 0 ≤ n := (norm_nonneg _).trans n1
  have hB : 0 ≤ B := (norm_nonneg _).trans k5.le
  have hS : ∀ z v, fderiv ℝ (fderiv ℝ Y) u z v = fderiv ℝ (fderiv ℝ Y) u v z :=
    (k1.isSymmSndFDerivAt (by simp)).eq
  have hY' : ∀ z, ‖fderiv ℝ Y u z‖ ≤ n * ‖z‖ := fun z =>
    (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
  have b2 := norm_le_of_symm k7 hc k4 (N := 4 * (C * B) * n) hS fun z v w => by
    rw [killing_deriv hC hT k2 k1 k3, abs_neg]
    have h1 : ‖fderiv ℝ (fderiv ℝ g) u z (Y u)‖ ≤ B * ‖z‖ * n :=
      (ContinuousLinearMap.le_opNorm₂ _ _ _).trans (by gcongr)
    have h2 : ∀ z, ‖fderiv ℝ g u z‖ ≤ B * ‖z‖ := fun z =>
      (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
    have h3 : ‖fderiv ℝ g u (fderiv ℝ Y u z)‖ ≤ B * (n * ‖z‖) :=
        (h2 _).trans (by gcongr; exact hY' z)
    have e1 : |T (fderiv ℝ (fderiv ℝ g) u z (Y u)) v w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖ * n) * ‖v‖ * ‖w‖ := by gcongr
          _ = _ := by ring)
    have e2 : |T (fderiv ℝ g u (fderiv ℝ Y u z)) v w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * (n * ‖z‖)) * ‖v‖ * ‖w‖ := by gcongr
          _ = _ := by ring)
    have e3 : |T (fderiv ℝ g u z) (fderiv ℝ Y u v) w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖) * (n * ‖v‖) * ‖w‖ := by gcongr; exacts [h2 z, hY' v]
          _ = _ := by ring)
    have e4 : |T (fderiv ℝ g u z) v (fderiv ℝ Y u w)| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖) * ‖v‖ * (n * ‖w‖) := by gcongr; exacts [h2 z, hY' w]
          _ = _ := by ring)
    rw [abs_le] at *
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2, e3.1, e3.2, e4.1, e4.2]
  exact ContinuousLinearMap.opNorm_le_bound₂ _ (by positivity) fun z v =>
    (b2 z v).trans_eq (by ring)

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
    refine ⟨(k1.differentiableAt one_le_two).hasFDerivAt.prodMk
      ((k1.fderiv_right (m := 1) le_rfl).differentiableAt le_rfl).hasFDerivAt, ?_⟩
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
