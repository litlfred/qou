import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator
import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals

/-!
# Gauss's density for two almost straight curves near a closest pair of points

`NearPair` collects what is used of two short geodesics in a chart: the closest points are at the
times `0`, the curves are of class `C²` with bounds, the velocities at the closest points are almost
of the same length for a scalar product, and the difference of the curves satisfies a second order
estimate. Gauss's density is then bounded by the function `major`
(`NearPair.gauss_same`, `NearPair.gauss_other`).

Archimedean step: T2 NearPair.gauss_other
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- Two curves in `ℝ³` that are closest at the times `0`. -/
structure NearPair (c K δ : ℝ) (S T : Set ℝ) (u u' u'' v v' v'' : ℝ → E3) : Prop where
  convS : Convex ℝ S
  convT : Convex ℝ T
  zeroS : (0 : ℝ) ∈ S
  zeroT : (0 : ℝ) ∈ T
  smallS : ∀ s ∈ S, |s| ≤ δ
  smallT : ∀ t ∈ T, |t| ≤ δ
  du : ∀ s ∈ S, HasDerivWithinAt u (u' s) S s
  dv : ∀ t ∈ T, HasDerivWithinAt v (v' t) T t
  du' : ∀ s ∈ S, HasDerivWithinAt u' (u'' s) S s
  dv' : ∀ t ∈ T, HasDerivWithinAt v' (v'' t) T t
  bu : ∀ s ∈ S, ‖u' s‖ ≤ K
  bv : ∀ t ∈ T, ‖v' t‖ ≤ K
  bu' : ∀ s ∈ S, ‖u'' s‖ ≤ K
  bv' : ∀ t ∈ T, ‖v'' t‖ ≤ K
  second : ∀ r ∈ S, r ∈ T → ‖u'' r - v'' r‖ ≤ K * (‖u r - v r‖ + ‖u' r - v' r‖)
  pos : 0 < ‖u 0 - v 0‖
  closest : ∀ s ∈ S, ∀ t ∈ T, ‖u 0 - v 0‖ ≤ ‖u s - v t‖
  straight : ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Straight Q c K ‖u 0 - v 0‖ (u' 0) (v' 0)

lemma NearPair.swap {c K δ : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}
    (h : NearPair c K δ S T u u' u'' v v' v'') : NearPair c K δ T S v v' v'' u u' u'' where
  convS := h.convT
  convT := h.convS
  zeroS := h.zeroT
  zeroT := h.zeroS
  smallS := h.smallT
  smallT := h.smallS
  du := h.dv
  dv := h.du
  du' := h.dv'
  dv' := h.du'
  bu := h.bv
  bv := h.bu
  bu' := h.bv'
  bv' := h.bu'
  second := fun r hr hr' => by
    rw [norm_sub_rev, norm_sub_rev (v r), norm_sub_rev (v' r)]; exact h.second r hr' hr
  pos := by rw [norm_sub_rev]; exact h.pos
  closest := fun t ht s hs => by
    rw [norm_sub_rev, norm_sub_rev (v t)]; exact h.closest s hs t ht
  straight := by
    obtain ⟨Q, hQ⟩ := h.straight
    exact ⟨Q, by rw [norm_sub_rev]; exact hQ.swap⟩

lemma taylor_le {S : Set ℝ} (hS : Convex ℝ S) {u u' u'' : ℝ → E3} {K : ℝ}
    (h1 : ∀ s ∈ S, HasDerivWithinAt u (u' s) S s) (h2 : ∀ s ∈ S, HasDerivWithinAt u' (u'' s) S s)
    (h3 : ∀ s ∈ S, ‖u'' s‖ ≤ K) {s t : ℝ} (hs : s ∈ S) (ht : t ∈ S) :
    ‖u' s - u' t‖ ≤ K * |s - t| ∧
      ∀ r ∈ uIcc s t, ‖u s - u t - (s - t) • u' r‖ ≤ K * (s - t) ^ 2 := by
  have h4 : ∀ {s t}, s ∈ S → t ∈ S → ‖u' s - u' t‖ ≤ K * |s - t| := fun {s t} hs ht => by
    simpa using hS.norm_image_sub_le_of_norm_hasDerivWithin_le h2 h3 ht hs
  refine ⟨h4 hs ht, fun r hr => ?_⟩
  have hK : 0 ≤ K := (norm_nonneg _).trans (h3 s hs)
  have hsub : uIcc t s ⊆ S := hS.ordConnected.uIcc_subset ht hs
  have hr' : r ∈ uIcc t s := by rwa [uIcc_comm]
  have := (convex_uIcc t s).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := fun x => u x - x • u' r) (f' := fun x => u' x - u' r) (C := K * |s - t|) (fun x hx => by
      simpa using ((h1 x (hsub hx)).mono hsub).sub ((hasDerivWithinAt_id x _).smul_const (u' r)))
    (fun x hx => (h4 (hsub hx) (hsub hr')).trans (mul_le_mul_of_nonneg_left
      (abs_sub_le_of_uIcc_subset_uIcc (uIcc_subset_uIcc hr' hx)) hK))
    left_mem_uIcc right_mem_uIcc
  have e : (fun x => u x - x • u' r) s - (fun x => u x - x • u' r) t =
      u s - u t - (s - t) • u' r := by beta_reduce; rw [sub_smul]; abel
  rw [e, Real.norm_eq_abs] at this
  refine this.trans (le_of_eq ?_)
  rw [mul_assoc, abs_mul_abs_self, pow_two]

/-- A time with the same sign and a smaller size lies between `0` and the other time. -/
lemma mem_uIcc_of_sq {σ τ : ℝ} (h : τ ^ 2 ≤ σ * τ) : τ ∈ uIcc 0 σ := by
  rw [mem_uIcc]
  rcases lt_trichotomy τ 0 with h0 | h0 | h0
  · right; exact ⟨by nlinarith, h0.le⟩
  · rw [h0]; exact (le_total 0 σ).imp (fun h => ⟨le_rfl, h⟩) fun h => ⟨h, le_rfl⟩
  · left; exact ⟨h0.le, by nlinarith⟩

/-- Gauss's density is at most the volume divided by the cube of the distance. -/
lemma abs_gauss_le_det (x y u v : E3) : |gauss x y u v| ≤ |det3 (x - y) u v| / ‖x - y‖ ^ 3 := by
  have e : gauss x y u v = (4 * Real.pi)⁻¹ * (nrm (x - y))⁻¹ ^ 3 * det3 (x - y) u v := by
    rw [gauss, bsK, smul_dotProduct, smul_eq_mul, det3]
  have h0 : ‖x - y‖ ≤ nrm (x - y) :=
    (pi_norm_le_iff_of_nonneg (nrm_nonneg _)).2 fun i => abs_apply_le_nrm _ i
  have h1 : (4 * Real.pi)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [Real.two_le_pi])
  have h2 : 0 ≤ (4 * Real.pi)⁻¹ := by positivity
  have h3 := nrm_nonneg (x - y)
  rw [e, abs_mul, abs_of_nonneg (by positivity)]
  rcases (norm_nonneg (x - y)).eq_or_lt with h | h
  · have : x - y = 0 := norm_eq_zero.1 h.symm
    rw [this]; simp [nrm]
  · rw [div_eq_inv_mul, inv_pow]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    calc _ ≤ 1 * (nrm (x - y) ^ 3)⁻¹ := by gcongr
      _ ≤ (‖x - y‖ ^ 3)⁻¹ := by rw [one_mul]; gcongr

/-- The constant for the lower bound of the distance. -/
noncomputable def slope (c K : ℝ) : ℝ := 3 * K / c

/-- The largest time for which the estimates are used. -/
noncomputable def shortTime (c K : ℝ) : ℝ := c / (18 * K ^ 2)

lemma slope_spec {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) : 1 ≤ slope c K ∧
    8 * K ^ 2 ≤ c ^ 2 * slope c K ^ 2 ∧ 2 * (shortTime c K * (3 * K) * slope c K) ≤ 1 ∧
      0 < shortTime c K ∧ shortTime c K ≤ 1 / 18 ∧ 4 * K * shortTime c K ≤ 1 := by
  have hK0 : 0 < K := by linarith
  have h5 : c / (18 * K ^ 2) ≤ 1 / 18 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  refine ⟨?_, ?_, ?_, ?_, h5, ?_⟩
  · rw [slope, le_div_iff₀ hc]; linarith
  · have : c ^ 2 * slope c K ^ 2 = 9 * K ^ 2 := by rw [slope]; field_simp; norm_num
    rw [this]; nlinarith [sq_nonneg K]
  · have : 2 * (shortTime c K * (3 * K) * slope c K) = 1 := by
      rw [slope, shortTime]; field_simp; norm_num
    exact this.le
  · rw [shortTime]; positivity
  · rw [shortTime, mul_div_assoc', div_le_one (by positivity)]
    nlinarith [mul_pos hK0 hK0]

variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- The difference of the curves at equal times. -/
theorem NearPair.diff (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {τ : ℝ} (hτS : τ ∈ S) (hτ : τ ∈ T) :
    ‖u' τ - v' τ - (u' 0 - v' 0)‖ ≤ 2 * K * |τ| * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) ∧
      ‖u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)‖ ≤
        2 * K * τ ^ 2 * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) :=
  pair_growth (h.convS.inter h.convT) ⟨h.zeroS, h.zeroT⟩ hK (slope_spec hc hc1 hK).2.2.2.2.2
    (fun r hr => h.smallS r hr.1) (y := fun r => u r - v r) (y' := fun r => u' r - v' r)
    (y'' := fun r => u'' r - v'' r)
    (fun r hr => ((h.du r hr.1).mono inter_subset_left).sub ((h.dv r hr.2).mono inter_subset_right))
    (fun r hr => ((h.du' r hr.1).mono inter_subset_left).sub
      ((h.dv' r hr.2).mono inter_subset_right))
    (fun r hr => h.second r hr.1 hr.2) (r := τ) ⟨hτS, hτ⟩

/-- The error of the linear approximation for times with the same sign. -/
lemma err_same {d κ δ K t a : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 0 ≤ K) (ht : 0 ≤ t) (ha : 0 ≤ a)
    (h1 : t ≤ δ) (h2 : t ≤ 1) (h3 : a ≤ δ) :
    2 * K * t ^ 2 * (d + κ) + K * a ^ 2 + a * (K * t) ≤ δ * (3 * K) * (d + (a + t * κ)) := by
  have hδ := ht.trans h1
  have b1 : t ^ 2 * (d + κ) ≤ δ * (d + t * κ) := by
    calc t ^ 2 * (d + κ) = t * (t * d + t * κ) := by ring
      _ ≤ δ * (1 * d + t * κ) := by gcongr
      _ = _ := by ring
  have b2 : a ^ 2 ≤ δ * a := by rw [pow_two]; gcongr
  have b3 : a * t ≤ δ * a := by rw [mul_comm]; gcongr
  have b4 : 0 ≤ δ * (d + t * κ) := by positivity
  calc _ = K * (2 * (t ^ 2 * (d + κ)) + a ^ 2 + a * t) := by ring
    _ ≤ K * (2 * (δ * (d + t * κ)) + δ * a + δ * a) := by gcongr
    _ ≤ K * (3 * (δ * (d + t * κ)) + 3 * (δ * a)) := by
        have : 0 ≤ δ * a := by positivity
        exact mul_le_mul_of_nonneg_left (by linarith) hK
    _ = _ := by ring

/-- The lower bound for the distance at times with the same sign. -/
theorem NearPair.low_same (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτS : τ ∈ S) (hτ : τ ∈ T)
    (hst : τ ^ 2 ≤ σ * τ) :
    ‖u 0 - v 0‖ + (|σ - τ| + |τ| * ‖u' 0 - v' 0‖) ≤ 10 * slope c K * ‖u σ - v τ‖ := by
  obtain ⟨m1, m2, m3, m4, m5, m6⟩ := slope_spec hc hc1 hK
  obtain ⟨Q, hQ⟩ := h.straight
  have hK0 : 0 ≤ K := by linarith
  have tδ := h.smallT τ hτ
  have t1 : |τ| ≤ 1 := tδ.trans (m5.trans (by norm_num))
  have X := same_side hQ hc hc1 hK (zero_le_one.trans m1) m2 h.pos.le t1 hst
  refine closest_lower m1 X rfl (h.closest σ hσ τ hτ) (by positivity) ?_ m3
  have g2 := (h.diff hc hc1 hK hτS hτ).2
  have f2 := (taylor_le h.convS h.du h.du' h.bu' hσ hτS).2 τ right_mem_uIcc
  have g3 := (taylor_le h.convS h.du h.du' h.bu' hτS h.zeroS).1
  rw [sub_zero] at g3
  have hsτ : |σ - τ| ≤ |σ| := by
    simpa using abs_sub_right_of_mem_uIcc (mem_uIcc_of_sq hst)
  have e : u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0)) =
      (u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)) + (u σ - u τ - (σ - τ) • u' τ) +
        (σ - τ) • (u' τ - u' 0) := by module
  have g4 : ‖(σ - τ) • (u' τ - u' 0)‖ ≤ |σ - τ| * (K * |τ|) := by
    rw [norm_smul, Real.norm_eq_abs]; gcongr
  have er := err_same (norm_nonneg (u 0 - v 0)) (norm_nonneg (u' 0 - v' 0)) hK0
    (abs_nonneg τ) (abs_nonneg (σ - τ)) tδ t1 (hsτ.trans (h.smallS σ hσ))
  rw [sq_abs, sq_abs] at er
  rw [e]
  exact (norm_add₃_le.trans (add_le_add (add_le_add g2 f2) g4)).trans er

/-- The numerator, in terms of the values at the closest points. -/
lemma num_same {d κ K t a P Y Y' m : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 1 ≤ K) (ht : 0 ≤ t)
    (ha : 0 ≤ a) (t1 : t ≤ 1) (hm : m = d + κ * t)
    (hP : P ≤ 2 * (d * κ) + 8 * (2 * K) ^ 2 * (t * (d + κ) * (d + κ * t)))
    (hY : Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ)) (hY' : Y' ≤ κ + 2 * K * t * (d + κ)) :
    12 * K ^ 3 * (P + a * Y + a ^ 2 * Y' + a ^ 3) ≤ 384 * K ^ 5 *
      (d * κ + t * (d + κ) * m + a * m + a ^ 2 * (d + κ) + a ^ 3) := by
  have hK0 : 0 ≤ K := by linarith
  have hm0 : 0 ≤ m := by rw [hm]; positivity
  have hdκ : t * (d + κ) ≤ m := by rw [hm]; nlinarith
  have k1 : 1 + 2 * K ≤ 32 * K ^ 2 := by nlinarith
  have k2 : (1 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have k3 : (2 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have y1 : Y ≤ 32 * K ^ 2 * m := by
    calc Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ) := hY
      _ = m + 2 * K * t * (t * (d + κ)) := by rw [hm]; ring
      _ ≤ m + 2 * K * 1 * m := by gcongr
      _ = (1 + 2 * K) * m := by ring
      _ ≤ _ := by gcongr
  have y2 : Y' ≤ 32 * K ^ 2 * (d + κ) := by
    calc Y' ≤ κ + 2 * K * t * (d + κ) := hY'
      _ ≤ (d + κ) + 2 * K * 1 * (d + κ) := by gcongr; linarith
      _ = (1 + 2 * K) * (d + κ) := by ring
      _ ≤ _ := by gcongr
  have y3 : P ≤ 32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m) := by
    refine hP.trans (add_le_add (by gcongr) (le_of_eq (by rw [hm]; ring)))
  calc _ ≤ 12 * K ^ 3 * ((32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m)) +
        a * (32 * K ^ 2 * m) + a ^ 2 * (32 * K ^ 2 * (d + κ)) + 32 * K ^ 2 * a ^ 3) := by
        gcongr
        exact le_mul_of_one_le_left (by positivity) k2
    _ = _ := by ring

/-- Times with the same sign. -/
theorem NearPair.gauss_same (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτ : τ ∈ T) (hst : τ ^ 2 ≤ σ * τ) :
    |gauss (u σ) (v τ) (u' σ) (v' τ)| ≤ 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 *
      major ‖u 0 - v 0‖ ‖u' 0 - v' 0‖ τ (σ - τ) := by
  obtain ⟨m1, -, -, -, m5, -⟩ := slope_spec hc hc1 hK
  have hτS : τ ∈ S := h.convS.ordConnected.uIcc_subset h.zeroS hσ (mem_uIcc_of_sq hst)
  have t1 : |τ| ≤ 1 := (h.smallT τ hτ).trans (m5.trans (by norm_num))
  obtain ⟨g1, g2⟩ := h.diff hc hc1 hK hτS hτ
  obtain ⟨f1, f2⟩ := taylor_le h.convS h.du h.du' h.bu' hσ hτS
  have low := h.low_same hc hc1 hK hσ hτS hτ hst
  have n1 : ‖u σ - v τ - (u τ - v τ) - (σ - τ) • u' σ‖ ≤ K * (σ - τ) ^ 2 := by
    rw [show u σ - v τ - (u τ - v τ) = u σ - u τ by abel]; exact f2 σ left_mem_uIcc
  have n2 : ‖u' σ - v' τ - (u' τ - v' τ)‖ ≤ K * |σ - τ| := by
    rw [show u' σ - v' τ - (u' τ - v' τ) = u' σ - u' τ by abel]; exact f1
  have num := det_same hK n1 n2 (h.bv τ hτ)
  have cg := cross_growth (C := 2 * K) (by linarith) t1 g2 g1
  have y1 : ‖u τ - v τ‖ ≤ ‖u 0 - v 0‖ + |τ| * ‖u' 0 - v' 0‖ +
      2 * K * |τ| ^ 2 * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) := by
    have e : u τ - v τ = (u 0 - v 0) + τ • (u' 0 - v' 0) +
      (u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)) := by abel
    rw [sq_abs]
    refine (congrArg norm e).trans_le (norm_add₃_le.trans (add_le_add (add_le_add le_rfl
      (le_of_eq ?_)) g2))
    rw [norm_smul, Real.norm_eq_abs]
  have y2 : ‖u' τ - v' τ‖ ≤ ‖u' 0 - v' 0‖ + 2 * K * |τ| * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) := by
    have e : u' τ - v' τ = (u' 0 - v' 0) + (u' τ - v' τ - (u' 0 - v' 0)) := by abel
    exact (congrArg norm e).trans_le ((norm_add_le _ _).trans (add_le_add le_rfl g1))
  rw [← sq_abs (σ - τ)] at num
  exact (abs_gauss_le_det _ _ _ _).trans (div_le_major h.pos (norm_nonneg _) rfl rfl t1
    (by positivity) (by positivity) (num.trans (num_same (norm_nonneg _) (norm_nonneg _) hK
      (abs_nonneg τ) (abs_nonneg _) t1 rfl cg y1 y2))
    (by linarith [mul_comm |τ| ‖u' 0 - v' 0‖]))

/-- Times with opposite signs. -/
theorem NearPair.gauss_other (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτ : τ ∈ T) (hst : σ * τ ≤ 0) :
    |gauss (u σ) (v τ) (u' σ) (v' τ)| ≤ 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 *
      major ‖u 0 - v 0‖ 1 σ τ := by
  obtain ⟨m1, m2, m3, m4, m5, m6⟩ := slope_spec hc hc1 hK
  obtain ⟨Q, hQ⟩ := h.straight
  set M := slope c K
  set δ := shortTime c K
  set d := ‖u 0 - v 0‖ with hd
  have hd0 : 0 < d := h.pos
  have hK0 : 0 < K := by linarith
  have s0 := abs_nonneg σ
  have t0 := abs_nonneg τ
  have sδ := h.smallS σ hσ
  have tδ := h.smallT τ hτ
  have s1 : |σ| ≤ 1 := sδ.trans (m5.trans (by norm_num))
  obtain ⟨f1, f2⟩ := taylor_le h.convS h.du h.du' h.bu' hσ h.zeroS
  obtain ⟨g1, g2⟩ := taylor_le h.convT h.dv h.dv' h.bv' hτ h.zeroT
  replace f2 := f2 0 right_mem_uIcc
  replace g2 := g2 0 right_mem_uIcc
  rw [sub_zero] at f1 g1 f2 g2
  have er : ‖u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0))‖ ≤ K * (σ ^ 2 + τ ^ 2) := by
    rw [show u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0)) =
      (u σ - u 0 - σ • u' 0) - (v τ - v 0 - τ • v' 0) by abel]
    calc _ ≤ K * σ ^ 2 + K * τ ^ 2 := (norm_sub_le _ _).trans (add_le_add f2 g2)
      _ = _ := by ring
  have X := other_side hQ hc hc1 hK (zero_le_one.trans m1) m2 hd0.le hst
  have low : d + (|σ| + |τ|) ≤ 10 * M * ‖u σ - v τ‖ := by
    refine closest_lower m1 X rfl (h.closest σ hσ τ hτ) (by positivity) (er.trans ?_) m3
    rw [← sq_abs σ, ← sq_abs τ]
    calc K * (|σ| ^ 2 + |τ| ^ 2) ≤ K * (δ * |σ| + δ * |τ|) := by rw [pow_two, pow_two]; gcongr
      _ = δ * K * (|σ| + |τ|) := by ring
      _ ≤ δ * (3 * K) * (d + (|σ| + |τ|)) :=
          mul_le_mul (by gcongr; linarith) (by linarith) (by positivity) (by positivity)
  have num := det_other (ρ := |σ| + |τ|) hK (by linarith) (by linarith) (er.trans (by
      gcongr; rw [← sq_abs σ, ← sq_abs τ]; nlinarith)) (f1.trans (by gcongr; linarith))
    (g1.trans (by gcongr; linarith)) (h.bu 0 h.zeroS) (h.bv 0 h.zeroT) (h.bu σ hσ) (h.bv τ hτ)
  refine (abs_gauss_le_det _ _ _ _).trans (div_le_major hd0 zero_le_one rfl rfl s1 (by positivity)
    (by positivity) (num.trans ?_) (by linarith))
  have k3 : K ^ 3 ≤ K ^ 5 := pow_le_pow_right₀ hK (by norm_num)
  calc _ ≤ 36 * K ^ 3 * (2 * (d * 1 + |σ| * (d + 1) * (d + 1 * |σ|) + |τ| * (d + 1 * |σ|) +
        |τ| ^ 2 * (d + 1) + |τ| ^ 3)) := by
        gcongr
        have p1 : 0 ≤ |σ| * d := by positivity
        have p2 : 0 ≤ |σ| * d * d := by positivity
        have p3 : 0 ≤ |σ| * d * |σ| := by positivity
        have p4 : 0 ≤ |τ| * d := by positivity
        have p5 : 0 ≤ |τ| ^ 2 * d := by positivity
        have p6 : 0 ≤ |τ| ^ 3 := by positivity
        have p7 := sq_nonneg |σ|
        have p8 := sq_nonneg |τ|
        nlinarith
    _ = 72 * K ^ 3 * (d * 1 + |σ| * (d + 1) * (d + 1 * |σ|) + |τ| * (d + 1 * |σ|) +
        |τ| ^ 2 * (d + 1) + |τ| ^ 3) := by ring
    _ ≤ _ := by gcongr; norm_num

end MathlibExt.KhesinClosed
