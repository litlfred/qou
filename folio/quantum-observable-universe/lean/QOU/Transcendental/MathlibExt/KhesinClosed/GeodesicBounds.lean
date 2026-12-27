import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange
import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves

/-!
# Uniform bounds for the solutions of the geodesic equation

In a ball of `ℝ³`, the solutions of the geodesic equation with unit speed have bounded velocities
and accelerations, and the difference of the accelerations of two solutions is bounded by the
differences of the positions and of the velocities, also after a reversal of one of them
(`exists_geo_bounds`). With `lintegral_two_curves` this bounds the absolute Gauss integral of two
short geodesics (`lintegral_two_geodesics`).

Archimedean step: T3 lintegral_two_geodesics
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

lemma exists_lipschitz_ball {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {F : E → V}
    (hF : ContDiff ℝ 1 F) (R : ℝ) : ∃ L : ℝ, 0 ≤ L ∧ (∀ x, ‖x‖ ≤ R → ‖F x‖ ≤ L) ∧
      ∀ x y, ‖x‖ ≤ R → ‖y‖ ≤ R → ‖F x - F y‖ ≤ L * ‖x - y‖ := by
  have hK : IsCompact (Metric.closedBall (0 : E) R) := isCompact_closedBall _ _
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (hF.continuous_fderiv le_rfl).continuousOn
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn hF.continuous.continuousOn
  refine ⟨max (max C D) 0, le_max_right _ _, fun x hx => ?_, fun x y hx hy => ?_⟩
  · exact (hD x (mem_closedBall_zero_iff.2 hx)).trans ((le_max_right _ _).trans (le_max_left _ _))
  · refine (convex_closedBall (0 : E) R).norm_image_sub_le_of_norm_fderiv_le
      (fun z _ => hF.differentiable le_rfl z) (fun z hz => ?_) (mem_closedBall_zero_iff.2 hy)
        (mem_closedBall_zero_iff.2 hx)
    exact (hC z hz).trans ((le_max_left _ _).trans (le_max_left _ _))

lemma exists_lower {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : Continuous g)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ c : ℝ, 0 < c ∧ ∀ x v, ‖x‖ ≤ R → c * ‖v‖ ^ 2 ≤ g x v v := by
  have hK : IsCompact (Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1) :=
    (isCompact_closedBall _ _).prod (isCompact_sphere _ _)
  have hF : Continuous fun p : E × E => g p.1 p.2 p.2 :=
    ((hg.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  obtain ⟨c, hc, h⟩ : ∃ c : ℝ, 0 < c ∧ ∀ p ∈ Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1,
      c ≤ g p.1 p.2 p.2 := by
    rcases (Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1).eq_empty_or_nonempty with
      h0 | h0
    · exact ⟨1, one_pos, by rw [h0]; simp⟩
    · obtain ⟨p, hpm, hmin⟩ := hK.exists_isMinOn h0 hF.continuousOn
      refine ⟨_, hp p.1 p.2 fun e => ?_, fun q hq => hmin hq⟩
      have := hpm.2; rw [e] at this; simp at this
  refine ⟨c, hc, fun x v hx => ?_⟩
  by_cases hv : v = 0
  · rw [hv]; simp
  have hn : 0 < ‖v‖ := norm_pos_iff.2 hv
  have h1 := h (x, ‖v‖⁻¹ • v) ⟨mem_closedBall_zero_iff.2 hx, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']⟩
  simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h1
  have h2 : ‖v‖ ^ 2 * (‖v‖⁻¹ * (‖v‖⁻¹ * g x v v)) = g x v v := by field_simp
  rw [← h2, mul_comm]
  gcongr

omit [FiniteDimensional ℝ E] in
lemma two_le (T : E →L[ℝ] E →L[ℝ] ℝ) (v w : E) : |T v w| ≤ ‖T‖ * ‖v‖ * ‖w‖ := T.le_opNorm₂ v w

section three

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

omit [FiniteDimensional ℝ E] in
lemma three_le (T : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) (u v w : E) :
    |T u v w| ≤ ‖T‖ * ‖u‖ * ‖v‖ * ‖w‖ :=
  ((T u).le_opNorm₂ v w).trans (by gcongr; exact T.le_opNorm u)

omit [FiniteDimensional ℝ E] in
/-- The difference of a trilinear form at two points. -/
lemma three_sub_le {T T' : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {G d e P : ℝ} (hG : 0 ≤ G)
    (h1 : ‖T - T'‖ ≤ G * d) (h2 : ‖T'‖ ≤ G) {p q : E} (hp : ‖p‖ ≤ P) (hq : ‖q‖ ≤ P)
    (he : ‖p - q‖ ≤ e) (z : E) :
    |T z p p - T' z q q| ≤ (G * P ^ 2 * d + 2 * G * P * e) * ‖z‖ ∧
      |T p p z - T' q q z| ≤ (G * P ^ 2 * d + 2 * G * P * e) * ‖z‖ := by
  have hP : 0 ≤ P := (norm_nonneg _).trans hp
  have he0 : 0 ≤ e := (norm_nonneg _).trans he
  have hd : 0 ≤ G * d := (norm_nonneg _).trans h1
  have b : ∀ (U : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) (A : ℝ) (x y w : E) (X Y W : ℝ), 0 ≤ A → 0 ≤ X →
      0 ≤ Y → ‖U‖ ≤ A → ‖x‖ ≤ X → ‖y‖ ≤ Y → ‖w‖ ≤ W → |U x y w| ≤ A * X * Y * W :=
    fun U A x y w X Y W hA hX hY h1 h2 h3 h4 => (three_le U x y w).trans (by gcongr)
  constructor
  · have e1 : T z p p - T' z q q = (T - T') z p p + T' z (p - q) p + T' z q (p - q) := by
      simp only [ContinuousLinearMap.sub_apply, map_sub]; ring
    rw [e1]
    refine (abs_add_three _ _ _).trans ?_
    have a1 := b (T - T') (G * d) z p p ‖z‖ P P hd (norm_nonneg _) hP h1 le_rfl hp hp
    have a2 := b T' G z (p - q) p ‖z‖ e P hG (norm_nonneg _) he0 h2 le_rfl he hp
    have a3 := b T' G z q (p - q) ‖z‖ P e hG (norm_nonneg _) hP h2 le_rfl hq he
    linarith
  · have e1 : T p p z - T' q q z = (T - T') p p z + T' (p - q) p z + T' q (p - q) z := by
      simp only [ContinuousLinearMap.sub_apply, map_sub]; ring
    rw [e1]
    refine (abs_add_three _ _ _).trans ?_
    have a1 := b (T - T') (G * d) p p z P P ‖z‖ hd hP hP h1 hp hp le_rfl
    have a2 := b T' G (p - q) p z e P ‖z‖ hG he0 hP h2 he hp le_rfl
    have a3 := b T' G q (p - q) z P e ‖z‖ hG hP he0 h2 hq he le_rfl
    linarith

/-- The geodesic equation, on any space. -/
def GeoE (g : E → E →L[ℝ] E →L[ℝ] ℝ) (x p a : E) : Prop :=
  ∀ z, g x a z = (1 / 2) * fderiv ℝ g x z p p - fderiv ℝ g x p p z

omit [FiniteDimensional ℝ E] in
lemma GeoE.neg {g : E → E →L[ℝ] E →L[ℝ] ℝ} {x p a : E} (h : GeoE g x p a) {ε : ℝ}
    (hε : ε = 1 ∨ ε = -1) : GeoE g x (ε • p) a := fun z => by
  rw [h z]; rcases hε with rfl | rfl <;> simp

lemma le_of_sq_le_mul {c A z : ℝ} (hc : 0 < c) (hA : 0 ≤ A) (hz : 0 ≤ z)
    (h : c * z ^ 2 ≤ A * z) : z ≤ A / c := by
  rcases hz.eq_or_lt with h0 | h0
  · rw [← h0]; positivity
  · rw [le_div_iff₀ hc]
    refine le_of_mul_le_mul_right ?_ h0
    linarith [pow_two z]

/-- Bounds for the velocity and the acceleration, and for the difference of two accelerations. -/
theorem exists_geo_estimates {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : ContDiff ℝ 2 g)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ c G P : ℝ, 0 < c ∧ 1 ≤ G ∧ 0 ≤ P ∧ (∀ x v, ‖x‖ ≤ R → c * ‖v‖ ^ 2 ≤ g x v v) ∧
      (∀ x v, ‖x‖ ≤ R → g x v v ≤ G * ‖v‖ ^ 2) ∧
      (∀ x p, ‖x‖ ≤ R → g x p p = 1 → ‖p‖ ≤ P) ∧
      (∀ x y v, ‖x‖ ≤ R → ‖y‖ ≤ R → |g x v v - g y v v| ≤ G * ‖x - y‖ * ‖v‖ ^ 2) ∧
      (∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoE g x p a → ‖a‖ ≤ P) ∧
      ∀ x y p q a b, ‖x‖ ≤ R → ‖y‖ ≤ R → g x p p = 1 → g y q q = 1 → GeoE g x p a → GeoE g y q b →
        ‖a - b‖ ≤ P * (‖x - y‖ + ‖p - q‖) := by
  obtain ⟨c, hc, hlow⟩ := exists_lower hg.continuous hp R
  obtain ⟨L, hL, hL1, hL2⟩ := exists_lipschitz_ball (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))
      R
  obtain ⟨D, hD, hD1, hD2⟩ := exists_lipschitz_ball
    (hg.fderiv_right (m := 1) (by norm_num)) R
  let P : ℝ := 1 + 1 / c
  have hP : 1 ≤ P := by have : 0 ≤ 1 / c := by positivity
                        linarith
  have hv : ∀ x p, ‖x‖ ≤ R → g x p p = 1 → ‖p‖ ≤ P := fun x p hx h1 => by
    refine le_of_sq_le_sq ?_ (by linarith)
    have h2 := hlow x p hx
    rw [h1] at h2
    have h3 : ‖p‖ ^ 2 ≤ 1 / c := by rw [le_div_iff₀ hc]; linarith
    nlinarith
  let A : ℝ := 3 / 2 * (D * P ^ 2) / c
  have hA : 0 ≤ A := by positivity
  have ha : ∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoE g x p a → ‖a‖ ≤ A := fun x p a hx h1 h2 => by
    refine le_of_sq_le_mul hc (by positivity) (norm_nonneg _) ((hlow x a hx).trans ?_)
    have hpP := hv x p hx h1
    have t : ∀ u v w : E, |fderiv ℝ g x u v w| ≤ D * ‖u‖ * ‖v‖ * ‖w‖ := fun u v w =>
      (three_le _ u v w).trans (by gcongr; exact hD1 x hx)
    have t1 : |fderiv ℝ g x a p p| ≤ D * P ^ 2 * ‖a‖ := (t a p p).trans (by
      calc _ ≤ D * ‖a‖ * P * P := by gcongr
        _ = _ := by ring)
    have t2 : |fderiv ℝ g x p p a| ≤ D * P ^ 2 * ‖a‖ := (t p p a).trans (by
      calc _ ≤ D * P * P * ‖a‖ := by gcongr
        _ = _ := by ring)
    rw [h2 a]
    linarith [le_abs_self (fderiv ℝ g x a p p), neg_abs_le (fderiv ℝ g x p p a)]
  let N : ℝ := (3 / 2 * (D * P ^ 2 + 2 * D * P) + L * A) / c
  have hN : 0 ≤ N := by positivity
  refine ⟨c, 1 + L, P + A + N, hc, by linarith, by positivity, hlow, fun x v hx => ?_,
    fun x p hx h1 => (hv x p hx h1).trans (by linarith), fun x y v hx hy => ?_,
    fun x p a hx h1 h2 => (ha x p a hx h1 h2).trans (by linarith),
    fun x y p q a b hx hy h1 h2 h3 h4 => ?_⟩
  · refine (le_abs_self _).trans ((two_le (g x) v v).trans ?_)
    calc _ = ‖g x‖ * ‖v‖ ^ 2 := by ring
      _ ≤ _ := by gcongr; linarith [hL1 x hx]
  · have e : g x v v - g y v v = (g x - g y) v v := by simp
    rw [e]
    refine (two_le _ v v).trans ?_
    calc _ = ‖g x - g y‖ * ‖v‖ ^ 2 := by ring
      _ ≤ _ := by
        gcongr
        exact (hL2 x y hx hy).trans (by gcongr; linarith)
  · set z := a - b with hz
    set d := ‖x - y‖
    set e := ‖p - q‖
    have hd : 0 ≤ d := norm_nonneg _
    have he : 0 ≤ e := norm_nonneg _
    have hs := three_sub_le hD (hD2 x y hx hy) (hD1 y hy) (hv x p hx h1) (hv y q hy h2) le_rfl z
    have hb := ha y q b hy h2 h4
    have k1 : g x z z = (1 / 2) * (fderiv ℝ g x z p p - fderiv ℝ g y z q q) -
        (fderiv ℝ g x p p z - fderiv ℝ g y q q z) - (g x - g y) b z := by
      have := h3 z; have := h4 z
      have k : g x z z = g x a z - g x b z := by
        rw [← ContinuousLinearMap.sub_apply, ← map_sub]
      rw [k]; simp only [ContinuousLinearMap.sub_apply]; linarith
    have k2 : |(g x - g y) b z| ≤ L * d * A * ‖z‖ := (two_le _ b z).trans (by
      gcongr; exact hL2 x y hx hy)
    have k3 : ‖z‖ ≤ (3 / 2 * (D * P ^ 2 * d + 2 * D * P * e) + L * d * A) / c := by
      refine le_of_sq_le_mul hc (by positivity) (norm_nonneg _) ((hlow x z hx).trans ?_)
      rw [k1]
      have := abs_le.1 hs.1
      have := abs_le.1 hs.2
      have := abs_le.1 k2
      linarith
    refine k3.trans ?_
    calc _ ≤ (3 / 2 * (D * P ^ 2 + 2 * D * P) + L * A) * (d + e) / c := by
          gcongr
          have : 0 ≤ D * P ^ 2 * e := by positivity
          have : 0 ≤ D * P * d := by positivity
          have : 0 ≤ L * A * e := by positivity
          linarith
      _ = N * (d + e) := by simp only [N]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) (by positivity)

end three

end general

/-- **Uniform bounds for unit speed solutions of the geodesic equation in a ball.** -/
theorem exists_geo_bounds {g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ}
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v)
    (R : ℝ) : ∃ c K : ℝ, 0 < c ∧ c ≤ 1 ∧ 1 ≤ K ∧
      (∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoEq g x p a → ‖p‖ ≤ K ∧ ‖a‖ ≤ K) ∧
      ∀ x y p q a b, ‖x‖ ≤ R → ‖y‖ ≤ R → g x p p = 1 → g y q q = 1 → GeoEq g x p a →
        GeoEq g y q b → Compar c K ‖x - y‖ p q ∧ ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
          ‖a - b‖ ≤ K * (‖x - y‖ + ‖p - ε • q‖) := by
  obtain ⟨c, G, P, hc, hG, hP, h1, h2, h3, h4, h5, h6⟩ := exists_geo_estimates hg hp R
  have hG0 : 0 < G := by linarith
  have k1 : min 1 (c / G) ≤ c := (min_le_right _ _).trans (div_le_self hc.le hG)
  have hK1 : 1 ≤ G * (1 + P ^ 2) + P := by nlinarith [sq_nonneg P]
  have hK2 : G ≤ G * (1 + P ^ 2) + P := by nlinarith [mul_nonneg hG0.le (sq_nonneg P)]
  have hK3 : P ≤ G * (1 + P ^ 2) + P := by nlinarith [mul_nonneg hG0.le (sq_nonneg P)]
  have hK4 : G * P ^ 2 ≤ G * (1 + P ^ 2) + P := by nlinarith
  refine ⟨min 1 (c / G), G * (1 + P ^ 2) + P, by positivity, min_le_left _ _, hK1,
    fun x p a hx hu he => ⟨(h3 x p hx hu).trans hK3, (h5 x p a hx hu he).trans hK3⟩,
    fun x y p q a b hx hy hu hu' he he' => ⟨?_, fun ε hε => ?_⟩⟩
  · refine ⟨(ContinuousLinearMap.coeLM ℝ).comp (g x : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ),
      hs x p q, fun v => ?_, fun v => ?_, ?_, ?_, ?_⟩
    · exact (by gcongr : _ ≤ c * ‖v‖ ^ 2).trans (h1 x v hx)
    · exact (h2 x v hx).trans (by gcongr)
    · exact (min_le_left _ _).trans hu.ge
    · refine (min_le_right _ _).trans ?_
      have a1 := h2 y q hy
      rw [hu'] at a1
      refine le_trans ?_ (h1 x q hx)
      rw [div_le_iff₀ hG0]
      nlinarith
    · have a1 := h4 x y q hx hy
      have a2 := h3 y q hy hu'
      change |g x p p - g x q q| ≤ _
      rw [hu.trans hu'.symm, abs_sub_comm]
      refine a1.trans ?_
      calc _ ≤ G * ‖x - y‖ * P ^ 2 := by gcongr
        _ = G * P ^ 2 * ‖x - y‖ := by ring
        _ ≤ _ := by gcongr
  · have e1 : g y (ε • q) (ε • q) = 1 := by rcases hε with rfl | rfl <;> simp [hu']
    exact (h6 x y p (ε • q) a b hx hy hu e1 he (GeoE.neg he' hε)).trans (by gcongr)

/-- A solution of the geodesic equation with unit speed, in a ball. -/
structure UnitGeo (g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ) (R L : ℝ)
    (u u' u'' : ℝ → Fin 3 → ℝ) : Prop where
  du : ∀ s ∈ Icc 0 L, HasDerivWithinAt u (u' s) (Icc 0 L) s
  du' : ∀ s ∈ Icc 0 L, HasDerivWithinAt u' (u'' s) (Icc 0 L) s
  ball : ∀ s ∈ Icc 0 L, ‖u s‖ ≤ R
  unit : ∀ s ∈ Icc 0 L, g (u s) (u' s) (u' s) = 1
  geo : ∀ s ∈ Icc 0 L, GeoEq g (u s) (u' s) (u'' s)

/-- **The absolute Gauss integral of two short geodesics that do not meet is bounded.** -/
theorem lintegral_two_geodesics {g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ}
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v)
    (R : ℝ) : ∃ δ K : ℝ, ∃ C : ℝ≥0∞, 0 < δ ∧ 1 ≤ K ∧ C ≠ ⊤ ∧
      (∀ (L : ℝ) (u u' u'' : ℝ → Fin 3 → ℝ), UnitGeo g R L u u' u'' → Tame K L u u' u'') ∧
      ∀ (L₁ L₂ : ℝ) (u u' u'' v v' v'' : ℝ → Fin 3 → ℝ), 0 ≤ L₁ → 0 ≤ L₂ → L₁ ≤ δ → L₂ ≤ δ →
        UnitGeo g R L₁ u u' u'' → UnitGeo g R L₂ v v' v'' →
        (∀ s ∈ Icc 0 L₁, ∀ t ∈ Icc 0 L₂, u s ≠ v t) →
        ∫⁻ s in Icc 0 L₁, ∫⁻ t in Icc 0 L₂, ‖gauss (u s) (v t) (u' s) (v' t)‖ₑ ≤ C := by
  obtain ⟨c, K, hc, hc1, hK, h1, h2⟩ := exists_geo_bounds hg hs hp R
  obtain ⟨C, hC, h⟩ := lintegral_two_curves hc hc1 hK
  have ht : ∀ (L : ℝ) (u u' u'' : ℝ → Fin 3 → ℝ), UnitGeo g R L u u' u'' → Tame K L u u' u'' :=
    fun L u u' u'' hu => ⟨hu.du, hu.du', fun s hs => (h1 _ _ _ (hu.ball s hs) (hu.unit s hs)
      (hu.geo s hs)).1, fun s hs => (h1 _ _ _ (hu.ball s hs) (hu.unit s hs) (hu.geo s hs)).2⟩
  refine ⟨shortTime c K, K, C, (slope_spec hc hc1 hK).2.2.2.1, hK, hC, ht,
    fun L₁ L₂ u u' u'' v v' v'' h0 h0' hL hL' hu hv ha => h L₁ L₂ u u' u'' v v' v'' h0 h0' hL hL'
      (ht _ _ _ _ hu) (ht _ _ _ _ hv) fun s hs t ht => ?_⟩
  obtain ⟨a1, a2⟩ := h2 _ _ _ _ _ _ (hu.ball s hs) (hv.ball t ht) (hu.unit s hs) (hv.unit t ht)
    (hu.geo s hs) (hv.geo t ht)
  exact ⟨ha s hs t ht, a1, a2⟩

end MathlibExt.KhesinClosed
