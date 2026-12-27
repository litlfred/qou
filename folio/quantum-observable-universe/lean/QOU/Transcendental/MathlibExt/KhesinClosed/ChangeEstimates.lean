import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment

/-!
# Estimates under a change of charts

A map of class `C²` near a compact set satisfies the second order Taylor estimate for all pairs of
points of the set (`exists_pair_estimates`). So a change of charts changes Gauss's density at most
by a constant factor and by a term of order `1/r` (`gauss_change`), and the same is true for the
cross product of a difference and a velocity (`cross_change`).

Archimedean step: T2 exists_pair_estimates
-/

set_option autoImplicit false

open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section compact

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W]

/-- The Taylor estimates for a pair of points. -/
def PairEst (f : V → W) (C : ℝ) (x y : V) : Prop :=
  ‖f x - f y‖ ≤ C * ‖x - y‖ ∧ ‖fderiv ℝ f x‖ ≤ C ∧
    ‖fderiv ℝ f x - fderiv ℝ f y‖ ≤ C * ‖x - y‖ ∧
      ‖f x - f y - fderiv ℝ f x (x - y)‖ ≤ C * ‖x - y‖ ^ 2

lemma PairEst.mono {f : V → W} {C D : ℝ} {x y : V} (h : PairEst f C x y) (hCD : C ≤ D) :
    PairEst f D x y :=
  ⟨h.1.trans (by gcongr), h.2.1.trans hCD, h.2.2.1.trans (by gcongr), h.2.2.2.trans (by gcongr)⟩

lemma pairEst_near {f : V → W} {x : V} (h : ContDiffAt ℝ 2 f x) :
    ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, x), PairEst f C p.1 p.2 := by
  have h1 : ContDiffAt ℝ 1 (fderiv ℝ f) x := h.fderiv_right (m := 1) le_rfl
  obtain ⟨D, s, hs, hD⟩ := h1.exists_lipschitzOnWith
  obtain ⟨B, hB0, hB⟩ : ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ z in 𝓝 x, ‖fderiv ℝ f z‖ ≤ B :=
    ⟨‖fderiv ℝ f x‖ + 1, by positivity,
      (h1.continuousAt.norm.eventually_lt_const (lt_add_one _)).mono fun _ h => h.le⟩
  have hd : ∀ᶠ z in 𝓝 x, DifferentiableAt ℝ f z :=
    ((h.eventually (by simp)).mono fun z hz => hz.differentiableAt (by norm_num))
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 ((hB.and hd).and hs)
  refine ⟨B + D, ?_⟩
  have hball : Metric.ball x ε ×ˢ Metric.ball x ε ∈ 𝓝 (x, x) :=
    prod_mem_nhds (Metric.ball_mem_nhds x hε) (Metric.ball_mem_nhds x hε)
  filter_upwards [hball] with ⟨y, z⟩ ⟨hy, hz⟩
  have hD0 : (0 : ℝ) ≤ D := D.2
  have hc := convex_ball x ε
  have h2 : ∀ u ∈ Metric.ball x ε, ∀ v ∈ Metric.ball x ε,
      ‖fderiv ℝ f u - fderiv ℝ f v‖ ≤ D * ‖u - v‖ := fun u hu v hv => by
    have := hD.dist_le_mul u (hb u hu).2 v (hb v hv).2
    rwa [dist_eq_norm, dist_eq_norm] at this
  refine ⟨?_, (hb y hy).1.1.trans (by linarith), (h2 y hy z hz).trans (by gcongr; linarith), ?_⟩
  · refine (hc.norm_image_sub_le_of_norm_fderiv_le (fun u hu => (hb u hu).1.2)
      (fun u hu => (hb u hu).1.1) hz hy).trans (by gcongr; linarith)
  · have hsub : segment ℝ z y ⊆ Metric.ball x ε := hc.segment_subset hz hy
    have h3 := (convex_segment z y).norm_image_sub_le_of_norm_hasFDerivWithin_le'
      (f := f) (f' := fderiv ℝ f) (φ := fderiv ℝ f y) (C := D * ‖y - z‖)
      (fun u hu => (hb u (hsub hu)).1.2.hasFDerivAt.hasFDerivWithinAt)
      (fun u hu => (h2 u (hsub hu) y hy).trans (mul_le_mul_of_nonneg_left (by
        rw [norm_sub_rev y z]
        exact norm_sub_le_of_mem_segment (segment_symm ℝ z y ▸ hu)) hD0)) (left_mem_segment ℝ z y)
            (right_mem_segment ℝ z y)
    refine h3.trans ?_
    rw [mul_assoc, ← pow_two]
    gcongr; linarith

lemma pairEst_far {f : V → W} {x y : V} (hx : ContDiffAt ℝ 2 f x) (hy : ContDiffAt ℝ 2 f y)
    (hxy : x ≠ y) : ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, y), PairEst f C p.1 p.2 := by
  have hfx : ContinuousAt (fun p : V × V => f p.1) (x, y) :=
    ContinuousAt.comp (f := Prod.fst) hx.continuousAt continuousAt_fst
  have hfy : ContinuousAt (fun p : V × V => f p.2) (x, y) :=
    ContinuousAt.comp (f := Prod.snd) hy.continuousAt continuousAt_snd
  have dx : ContinuousAt (fun p : V × V => fderiv ℝ f p.1) (x, y) :=
    ContinuousAt.comp (f := Prod.fst) (hx.fderiv_right (m := 1) le_rfl).continuousAt
      continuousAt_fst
  have dy : ContinuousAt (fun p : V × V => fderiv ℝ f p.2) (x, y) :=
    ContinuousAt.comp (f := Prod.snd) (hy.fderiv_right (m := 1) le_rfl).continuousAt
      continuousAt_snd
  have hd : ContinuousAt (fun p : V × V => p.1 - p.2) (x, y) := by fun_prop
  have hn : ‖x - y‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hxy)
  have q : ∀ {g : V × V → ℝ}, ContinuousAt g (x, y) → ∃ C, 0 ≤ C ∧ ∀ᶠ p in 𝓝 (x, y), g p ≤ C :=
    fun {g} hg => ⟨|g (x, y)| + 1, by positivity,
      (hg.eventually_lt_const ((le_abs_self _).trans_lt (lt_add_one _))).mono fun _ h => h.le⟩
  obtain ⟨A, a0, q1⟩ := q ((hfx.sub hfy).norm.div hd.norm hn)
  obtain ⟨B, b0, q2⟩ := q dx.norm
  obtain ⟨C, c0, q3⟩ := q ((dx.sub dy).norm.div hd.norm hn)
  obtain ⟨D, d0, q4⟩ :=
    q (((hfx.sub hfy).sub (dx.clm_apply hd)).norm.div (hd.norm.pow 2) (pow_ne_zero 2 hn))
  refine ⟨A + B + C + D, ?_⟩
  filter_upwards [q1, q2, q3, q4, hd.norm.eventually_ne hn] with p h1 h2 h3 h4 h5
  have h6 : 0 < ‖p.1 - p.2‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm h5)
  simp only [Pi.div_apply] at h1 h3 h4
  rw [div_le_iff₀ h6] at h1 h3
  rw [div_le_iff₀ (by positivity)] at h4
  exact ⟨h1.trans (mul_le_mul_of_nonneg_right (by linarith) h6.le), h2.trans (by linarith),
    h3.trans (mul_le_mul_of_nonneg_right (by linarith) h6.le),
    h4.trans (mul_le_mul_of_nonneg_right (by linarith) (by positivity))⟩

/-- **Taylor's estimate for the pairs of points of a compact set.** -/
theorem exists_pair_estimates {f : V → W} {K : Set V} (hK : IsCompact K)
    (h : ∀ x ∈ K, ContDiffAt ℝ 2 f x) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ K, ∀ y ∈ K, PairEst f C x y := by
  have h1 : ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ K ×ˢ K, PairEst f C p.1 p.2 := by
    refine (hK.prod hK).induction_on (p := fun S => ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ S, PairEst f C p.1 p.2)
      ⟨0, le_rfl, fun _ h => h.elim⟩ (fun S T hST ⟨C, h0, hC⟩ => ⟨C, h0, fun p hp => hC p (hST hp)⟩)
      (fun S T ⟨C, h0, hC⟩ ⟨D, h0', hD⟩ => ⟨C + D, by positivity, fun p hp => ?_⟩)
      fun ⟨x, y⟩ hp => ?_
    · rcases hp with hp | hp
      · exact (hC p hp).mono (by linarith)
      · exact (hD p hp).mono (by linarith)
    · have h2 : ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, y), PairEst f C p.1 p.2 := by
        rcases eq_or_ne x y with rfl | hxy
        · exact pairEst_near (h x hp.1)
        · exact pairEst_far (h x hp.1) (h y hp.2) hxy
      obtain ⟨C, hC⟩ := h2
      exact ⟨_, mem_nhdsWithin_of_mem_nhds hC, |C|, abs_nonneg C, fun p hp =>
        PairEst.mono hp (le_abs_self C)⟩
  obtain ⟨C, h0, hC⟩ := h1
  exact ⟨C, h0, fun x hx y hy => hC (x, y) ⟨hx, hy⟩⟩

end compact

lemma norm_single_le (i : Fin 3) : ‖(Pi.single i 1 : E3)‖ ≤ 1 :=
  (pi_norm_le_iff_of_nonneg zero_le_one).2 fun j => by
    rcases eq_or_ne j i with rfl | h
    · simp
    · simp [h]

/-- The cross product under a linear map. -/
lemma norm_cross_map_le {C : ℝ} (hC : 0 ≤ C) (L : E3 →L[ℝ] E3) (hL : ‖L‖ ≤ C) (a b : E3) :
    ‖L a ⨯₃ L b‖ ≤ 6 * C ^ 2 * ‖a ⨯₃ b‖ := by
  let e : Fin 3 → E3 := fun i => Pi.single i 1
  have hx : ∀ a : E3, L a = a 0 • L (e 0) + a 1 • L (e 1) + a 2 • L (e 2) := fun a => by
    rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
    congr 1
    funext i; fin_cases i <;> simp [e]
  have h1 : L a ⨯₃ L b = (a ⨯₃ b) 2 • (L (e 0) ⨯₃ L (e 1)) + (a ⨯₃ b) 1 • (L (e 2) ⨯₃ L (e 0)) +
      (a ⨯₃ b) 0 • (L (e 1) ⨯₃ L (e 2)) := by
    rw [hx a, hx b]
    funext i
    simp only [cross_apply]
    fin_cases i <;> simp <;> ring
  have he : ∀ i j, ‖L (e i) ⨯₃ L (e j)‖ ≤ 2 * C ^ 2 := fun i j => by
    have h2 : ∀ i, ‖L (e i)‖ ≤ C := fun i => by
      exact (L.le_of_opNorm_le hL (e i)).trans (mul_le_of_le_one_right hC (norm_single_le i))
    refine (norm_cross_le _ _).trans ?_
    rw [pow_two]
    exact mul_le_mul_of_nonneg_left (mul_le_mul (h2 i) (h2 j) (norm_nonneg _) hC) (by norm_num)
  have h4 : ∀ (l i j : Fin 3), ‖(a ⨯₃ b) l • (L (e i) ⨯₃ L (e j))‖ ≤
      ‖a ⨯₃ b‖ * (2 * C ^ 2) := fun l i j => by
    rw [norm_smul]
    exact mul_le_mul (norm_le_pi_norm (a ⨯₃ b) l) (he i j) (norm_nonneg _) (norm_nonneg _)
  rw [h1]
  refine norm_add₃_le.trans ?_
  linarith [h4 2 0 1, h4 1 2 0, h4 0 1 2]

/-- The volume under a linear map. -/
lemma abs_det3_map_le {C : ℝ} (hC : 0 ≤ C) (L : E3 →L[ℝ] E3) (hL : ‖L‖ ≤ C) (a b c : E3) :
    |det3 (L a) (L b) (L c)| ≤ 6 * C ^ 3 * |det3 a b c| := by
  let e : Fin 3 → E3 := fun i => Pi.single i 1
  have hx : ∀ a : E3, L a = a 0 • L (e 0) + a 1 • L (e 1) + a 2 • L (e 2) := fun a => by
    rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
    congr 1
    funext i; fin_cases i <;> simp [e]
  have h1 : det3 (L a) (L b) (L c) = det3 a b c * det3 (L (e 0)) (L (e 1)) (L (e 2)) := by
    rw [hx a, hx b, hx c]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have h2 : ∀ i, ‖L (e i)‖ ≤ C := fun i => by
    exact (L.le_of_opNorm_le hL (e i)).trans (mul_le_of_le_one_right hC (norm_single_le i))
  rw [h1, abs_mul, mul_comm]
  refine mul_le_mul_of_nonneg_right ((abs_det3_le' _ _ _).trans ?_) (abs_nonneg _)
  have h3 : ‖L (e 0)‖ * ‖L (e 1)‖ * ‖L (e 2)‖ ≤ C * C * C :=
    mul_le_mul (mul_le_mul (h2 0) (h2 1) (norm_nonneg _) hC) (h2 2) (norm_nonneg _) (by positivity)
  linarith [show C ^ 3 = C * C * C by ring]

/-- What is used of a change of charts `f` at the points `x`, `y`: `X = f x`, `Y = f y`, and the
derivatives `A`, `B`. -/
structure Change (C : ℝ) (x y X Y : E3) (A B : E3 →L[ℝ] E3) : Prop where
  nonneg : 0 ≤ C
  low : ‖x - y‖ ≤ C * ‖X - Y‖
  dA : ‖A‖ ≤ C
  dB : ‖B‖ ≤ C
  dAB : ‖A - B‖ ≤ C * ‖x - y‖
  taylor : ‖X - Y - A (x - y)‖ ≤ C * ‖x - y‖ ^ 2

lemma det3_add₃ (a a' b c c' : E3) :
    det3 (a + a') b (c - c') = det3 a b c - det3 a b c' + det3 a' b (c - c') := by
  simp only [det3_expand, Pi.add_apply, Pi.sub_apply]; ring

/-- **Gauss's density under a change of charts.** -/
theorem gauss_change {C : ℝ} {x y X Y : E3} {A B : E3 →L[ℝ] E3} (h : Change C x y X Y A B)
    (hxy : x ≠ y) (v w : E3) : |gauss X Y (A v) (B w)| ≤
      C ^ 3 * (6 * C ^ 3 + 12 * C ^ 3) * (|det3 (x - y) v w| / ‖x - y‖ ^ 3 +
        ‖v‖ * ‖w‖ / ‖x - y‖) := by
  have hC := h.nonneg
  have h0 : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  have h1 : 0 < ‖X - Y‖ := by
    by_contra h2
    have := h.low
    rw [le_antisymm (not_lt.1 h2) (norm_nonneg _), mul_zero] at this
    linarith
  have h2 : |det3 (X - Y) (A v) (B w)| ≤
      18 * C ^ 3 * (|det3 (x - y) v w| + ‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) := by
    have e : det3 (X - Y) (A v) (B w) = det3 (A (x - y)) (A v) (A w) -
        det3 (A (x - y)) (A v) ((A - B) w) + det3 (X - Y - A (x - y)) (A v) (B w) := by
      have := det3_add₃ (A (x - y)) (X - Y - A (x - y)) (A v) (A w) ((A - B) w)
      rwa [add_sub_cancel, ContinuousLinearMap.sub_apply, sub_sub_cancel] at this
    have b1 := abs_det3_map_le hC A h.dA (x - y) v w
    have hv := A.le_of_opNorm_le h.dA v
    have b2 : ‖A (x - y)‖ * ‖A v‖ * ‖(A - B) w‖ ≤ (C * ‖x - y‖) * (C * ‖v‖) *
        (C * ‖x - y‖ * ‖w‖) := mul_le_mul (mul_le_mul (A.le_of_opNorm_le h.dA _) hv (norm_nonneg _)
      (by positivity)) ((A - B).le_of_opNorm_le h.dAB w) (norm_nonneg _) (by positivity)
    have b3 : ‖X - Y - A (x - y)‖ * ‖A v‖ * ‖B w‖ ≤ (C * ‖x - y‖ ^ 2) * (C * ‖v‖) * (C * ‖w‖) :=
      mul_le_mul (mul_le_mul h.taylor hv (norm_nonneg _) (by positivity))
        (B.le_of_opNorm_le h.dB w) (norm_nonneg _) (by positivity)
    have c2 := abs_det3_le' (A (x - y)) (A v) ((A - B) w)
    have c3 := abs_det3_le' (X - Y - A (x - y)) (A v) (B w)
    have c4 : 0 ≤ C ^ 3 * |det3 (x - y) v w| := by positivity
    have c5 : 0 ≤ C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) := by positivity
    rw [e]
    refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) le_rfl).trans ?_)
    linarith [show (C * ‖x - y‖) * (C * ‖v‖) * (C * ‖x - y‖ * ‖w‖) =
        C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) by ring,
      show (C * ‖x - y‖ ^ 2) * (C * ‖v‖) * (C * ‖w‖) =
        C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) by ring]
  have h3 : ‖x - y‖ ^ 3 ≤ C ^ 3 * ‖X - Y‖ ^ 3 := by
    rw [← mul_pow]; exact pow_le_pow_left₀ h0.le h.low 3
  refine (abs_gauss_le_det X Y (A v) (B w)).trans ?_
  set D := |det3 (x - y) v w| + ‖x - y‖ ^ 2 * (‖v‖ * ‖w‖) with hD
  calc |det3 (X - Y) (A v) (B w)| / ‖X - Y‖ ^ 3 ≤ 18 * C ^ 3 * D / ‖X - Y‖ ^ 3 := by gcongr
    _ ≤ C ^ 3 * (18 * C ^ 3 * D) / ‖x - y‖ ^ 3 := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 18 * C ^ 3 * D)
        linarith
    _ = _ := by rw [hD]; field_simp; ring

/-- **The cross product under a change of charts.** -/
theorem cross_change {C : ℝ} {x y X Y : E3} {A B : E3 →L[ℝ] E3} (h : Change C x y X Y A B)
    (hxy : x ≠ y) (v : E3) : ‖(X - Y) ⨯₃ A v‖ / ‖X - Y‖ ^ 2 ≤
      C ^ 2 * (6 * C ^ 2) * (‖(x - y) ⨯₃ v‖ / ‖x - y‖ ^ 2 + ‖v‖) := by
  have hC := h.nonneg
  have h0 : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  have h1 : 0 < ‖X - Y‖ := by
    by_contra h2
    have := h.low
    rw [le_antisymm (not_lt.1 h2) (norm_nonneg _), mul_zero] at this
    linarith
  have h2 : ‖(X - Y) ⨯₃ A v‖ ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖) := by
    have e : (X - Y) ⨯₃ A v = A (x - y) ⨯₃ A v + (X - Y - A (x - y)) ⨯₃ A v := by
      simp only [map_sub, LinearMap.sub_apply]; abel
    rw [e]
    refine (norm_add_le _ _).trans ?_
    have a1 := norm_cross_map_le hC A h.dA (x - y) v
    have a2 := norm_cross_le (X - Y - A (x - y)) (A v)
    have a3 : ‖X - Y - A (x - y)‖ * ‖A v‖ ≤ (C * ‖x - y‖ ^ 2) * (C * ‖v‖) :=
      mul_le_mul h.taylor (A.le_of_opNorm_le h.dA v) (norm_nonneg _) (by positivity)
    have a4 : 0 ≤ C ^ 2 * (‖x - y‖ ^ 2 * ‖v‖) := by positivity
    linarith [show (C * ‖x - y‖ ^ 2) * (C * ‖v‖) = C ^ 2 * (‖x - y‖ ^ 2 * ‖v‖) by ring]
  have h3 : ‖x - y‖ ^ 2 ≤ C ^ 2 * ‖X - Y‖ ^ 2 := by
    rw [← mul_pow]; exact pow_le_pow_left₀ h0.le h.low 2
  calc ‖(X - Y) ⨯₃ A v‖ / ‖X - Y‖ ^ 2
      ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖) / ‖X - Y‖ ^ 2 := by gcongr
    _ ≤ C ^ 2 * (6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖)) / ‖x - y‖ ^ 2 := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have := mul_le_mul_of_nonneg_left h3
          (by positivity : 0 ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖))
        linarith
    _ = _ := by field_simp

end MathlibExt.KhesinClosed
