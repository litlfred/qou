import QOU.Transcendental.MathlibExt.KhesinClosed.ClassLe
import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs

/-!
# The absolute Gauss integral over the parts of two curves in a chart

`dG k R a b` is the integral of `|gauss|` over the parts of the curves `a` and `b` in the ball of
radius `R` of the chart `k`. It is symmetric (`dG_symm`), it adds up over joined curves, and it
bounds the integrals with the pieces of a curve (`absGauss_piece_le`). It is bounded by the kernel
`1/r²` (`dG_le_dbl`), for a segment by the swing around its start (`dG_cseg`), and for two shortest
geodesics by a constant (`dG_geodesics`).

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- `|gauss|` for two points in the ball of the chart. -/
def gD (k : OpenPartialHomeomorph M R3) (R : ℝ) (x : M) (v : R3) (y : M) (w : R3) : ℝ≥0∞ :=
  (chartBall k R).indicator (fun x =>
    (chartBall k R).indicator (fun y => ‖gauss (k x) (k y) v w‖ₑ) y) x

/-- The integral of `|gauss|` over the parts of two curves in the ball of the chart. -/
def dG (k : OpenPartialHomeomorph M R3) (R : ℝ) (a b : ℝ → M) : ℝ≥0∞ :=
  lineL k (fun x v => lineL k (gD k R x v) b) a

lemma gD_of_mem {x y : M} (hx : x ∈ chartBall k R) (hy : y ∈ chartBall k R) (v w : R3) :
    gD k R x v y w = ‖gauss (k x) (k y) v w‖ₑ := by
  rw [gD, indicator_of_mem hx, indicator_of_mem hy]

lemma gD_left {x : M} (hx : x ∉ chartBall k R) (v : R3) (y : M) (w : R3) : gD k R x v y w = 0 :=
  indicator_of_notMem hx _

lemma gD_right {y : M} (hy : y ∉ chartBall k R) (x : M) (v w : R3) : gD k R x v y w = 0 := by
  by_cases hx : x ∈ chartBall k R
  · rw [gD, indicator_of_mem hx, indicator_of_notMem hy]
  · exact gD_left hx _ _ _

lemma gD_symm (x : M) (v : R3) (y : M) (w : R3) : gD k R x v y w = gD k R y w x v := by
  by_cases hx : x ∈ chartBall k R
  · by_cases hy : y ∈ chartBall k R
    · rw [gD_of_mem hx hy, gD_of_mem hy hx, gauss_symm]
    · rw [gD_right hy, gD_left hy]
  · rw [gD_left hx, gD_right hx]

lemma homog_gD_right (x : M) (v : R3) : Homog (gD k R x v) := fun y r w => by
  by_cases hx : x ∈ chartBall k R
  · by_cases hy : y ∈ chartBall k R
    · rw [gD_of_mem hx hy, gD_of_mem hx hy, gauss_smul_right, enorm_mul, Real.enorm_eq_ofReal_abs r]
    · rw [gD_right hy, gD_right hy, mul_zero]
  · rw [gD_left hx, gD_left hx, mul_zero]

lemma homog_dG (b : ℝ → M) : Homog fun x v => lineL k (gD k R x v) b := fun x r v => by
  beta_reduce
  rw [lineL, lineL, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_congr fun t => ?_
  rw [gD_symm, homog_gD_right, gD_symm]

lemma dG_jn_left (a a' b : ℝ → M) : dG k R (jn a a') b = dG k R a b + dG k R a' b :=
  lineL_jn (homog_dG b) a a'

lemma dG_rev_left (a b : ℝ → M) : dG k R (rev 1 a) b = dG k R a b := lineL_rev (homog_dG b) a

lemma dG_congr_left {a a' : ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, a t = a' t) (b : ℝ → M) :
    dG k R a b = dG k R a' b := lineL_congr h

lemma dG_eq (a b : ℝ → M) : dG k R a b = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1,
    gD k R (a s) (deriv (fun t => k (a t)) s) (b t) (deriv (fun t => k (b t)) t) := rfl

end defs

section

variable {M : Type*} [MetricSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- The integrand as a measurable function. -/
lemma exists_measurable_gD {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (hb : ContinuousOn b (Icc 0 1)) : ∃ F : ℝ × ℝ → ℝ≥0∞, Measurable F ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, F (s, t) =
        gD k R (a s) (deriv (fun t => k (a t)) s) (b t) (deriv (fun t => k (b t)) t) := by
  obtain ⟨E, hE, hEa⟩ := exists_measurable_near (k := k) R ha
  obtain ⟨E', hE', hEb⟩ := exists_measurable_near (k := k) R hb
  have hS := measurableSet_inBall k R ha
  have hS' := measurableSet_inBall k R hb
  have hG : Measurable fun p : ℝ × ℝ => ‖gauss (E p.1) (E' p.2) (deriv (fun t => k (a t)) p.1)
      (deriv (fun t => k (b t)) p.2)‖ₑ :=
    (measurable_gauss.comp (((hE.comp measurable_fst).prodMk (hE'.comp measurable_snd)).prodMk
      (((measurable_deriv _).comp measurable_fst).prodMk
        ((measurable_deriv _).comp measurable_snd)))).enorm
  refine ⟨(inBall k R a ×ˢ inBall k R b).indicator fun p => ‖gauss (E p.1) (E' p.2)
    (deriv (fun t => k (a t)) p.1) (deriv (fun t => k (b t)) p.2)‖ₑ,
      hG.indicator (hS.prod hS'), fun s hs t ht => ?_⟩
  by_cases h1 : a s ∈ chartBall k R
  · by_cases h2 : b t ∈ chartBall k R
    · have h3 : (s, t) ∈ inBall k R a ×ˢ inBall k R b := ⟨⟨hs, h1⟩, ⟨ht, h2⟩⟩
      rw [indicator_of_mem h3, gD_of_mem h1 h2]
      dsimp only
      rw [hEa s ⟨hs, h1.1, le_of_lt (show nrm (k (a s)) < R from h1.2)⟩,
        hEb t ⟨ht, h2.1, le_of_lt (show nrm (k (b t)) < R from h2.2)⟩]
    · rw [gD_right h2, indicator_of_notMem fun h => h2 h.2.2]
  · rw [gD_left h1, indicator_of_notMem fun h => h1 h.1.2]

/-- **The integral is symmetric.** -/
theorem dG_symm {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (hb : ContinuousOn b (Icc 0 1)) :
    dG k R a b = dG k R b a := by
  obtain ⟨F, hF, h⟩ := exists_measurable_gD (k := k) (R := R) ha hb
  calc dG k R a b = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, F (s, t) :=
        setLIntegral_congr_fun measurableSet_Icc fun s hs =>
          setLIntegral_congr_fun measurableSet_Icc fun t ht => (h s hs t ht).symm
    _ = ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ s in Icc (0 : ℝ) 1, F (s, t) :=
        lintegral_lintegral_swap (f := fun s t => F (s, t)) hF.aemeasurable
    _ = _ := setLIntegral_congr_fun measurableSet_Icc fun t ht =>
          setLIntegral_congr_fun measurableSet_Icc fun s hs => by
            rw [h s hs t ht, gD_symm]

/-- The integrals with a piece of a curve in the ball. -/
lemma absGauss_piece_le (a b : ℝ → M) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1)
    (hin : ∀ t ∈ Icc (0 : ℝ) 1, piece b u v t ∈ chartBall k R) :
    absGauss k R a (piece b u v) ≤ dG k R a b := by
  have hw : 0 < v - u := sub_pos.2 huv
  refine lineL_mono (fun x w => ?_) a
  by_cases hx : x ∈ chartBall k R
  · rw [indicator_of_mem hx, gaussL_piece huv]
    refine le_trans ?_ (lintegral_mono' (Measure.restrict_mono (Icc_subset_Icc hu hv) le_rfl)
      le_rfl)
    refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
    have h1 := hin ((t - u) / (v - u)) ⟨div_nonneg (sub_nonneg.2 ht.1) hw.le,
      (div_le_one hw).2 (by linarith [ht.2])⟩
    rw [piece, div_mul_cancel₀ _ hw.ne', add_sub_cancel] at h1
    rw [gD_of_mem hx h1]
  · rw [indicator_of_notMem hx]; exact zero_le _

/-- **The bound by the kernel.** -/
theorem dG_le_dbl {a e : ℝ → M} {A E : ℝ}
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A)
    (hE : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → e s ∈ k.source → nrm (k (e s)) ≤ R →
      nrm (deriv (fun t => k (e t)) s) ≤ E) :
    dG k R a e ≤ ENNReal.ofReal (6 * (A * E)) * dbl k R a e := by
  rw [dbl, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA] with s h1 hs
  rw [lineL, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hE] with t h2 ht
  by_cases hx : a s ∈ chartBall k R
  · by_cases hy : e t ∈ chartBall k R
    · have hx' : a s ∈ k.source ∧ nrm (k (a s)) ≤ R :=
        ⟨hx.1, le_of_lt (show nrm (k (a s)) < R from hx.2)⟩
      have hy' : e t ∈ k.source ∧ nrm (k (e t)) ≤ R :=
        ⟨hy.1, le_of_lt (show nrm (k (e t)) < R from hy.2)⟩
      have h3 := h1 hs hx'.1 hx'.2
      have h4 := h2 ht hy'.1 hy'.2
      have hA0 : 0 ≤ A := (nrm_nonneg _).trans h3
      have hE0 : 0 ≤ E := (nrm_nonneg _).trans h4
      rw [gD_of_mem hx hy, kap_of_mem hx' hy', Real.enorm_eq_ofReal_abs,
        ← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
      have h5 := mul_le_mul ((norm_le_nrm _).trans h3) ((norm_le_nrm _).trans h4)
        (norm_nonneg _) hA0
      have h6 := mul_le_mul_of_nonneg_left h5 (mul_nonneg (by norm_num : (0 : ℝ) ≤ 6)
        (ker_nonneg (k (a s) - k (e t))))
      linarith
    · rw [gD_right hy]; exact zero_le _
  · rw [gD_left hx]; exact zero_le _

end

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **The bound for a segment.** -/
theorem dG_cseg {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ l.source → nrm (l (a s)) ≤ R →
        nrm (deriv (fun t => l (a t)) s) ≤ A) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          dG l R a (cseg k q m) ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA q m hq hm => ?_⟩
  rw [← rungB_int k r A a q m C hC]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
  refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
  by_cases hx : a s ∈ chartBall l R
  · by_cases hy : cseg k q m t ∈ chartBall l R
    · have hx' : a s ∈ chartCBall l R := ⟨hx.1, le_of_lt (show nrm (l (a s)) < R from hx.2)⟩
      have hy' : cseg k q m t ∈ chartCBall l R :=
        ⟨hy.1, le_of_lt (show nrm (l (cseg k q m t)) < R from hy.2)⟩
      rw [gD_of_mem hx hy]
      exact h a q m hq hm A s (h2 hs) hx' ((norm_le_nrm _).trans (h1 hs hx'.1 hx'.2)) t ht hy'
    · rw [gD_right hy]; exact zero_le _
  · rw [gD_left hx]; exact zero_le _

/-- **Two shortest geodesics.** -/
theorem dG_geodesics {G : Metric2 I M} (hG : IsMetric G) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ (c c' : ℝ → M) (x y x' y' : M), Shortest G c x y → Shortest G c' x' y' →
        (curveLength G c).toReal ≤ D → (curveLength G c').toReal ≤ D → Apart c c' →
          dG k R c c' ≤ C := by
  obtain ⟨C, N₁, hC, hN₁, hpair⟩ := exists_pair_bound hG hk hx (R + 1) D
  obtain ⟨η, hη, hstay⟩ := exists_stay hG hk hx R D
  obtain ⟨N₂, hN₂, hN₂η, -⟩ := exists_number (δ := 1) one_pos hη 0
  let N := N₁ * N₂
  have hN : 0 < N := Nat.mul_pos hN₁ hN₂
  have hNr : (0 : ℝ) < N := Nat.cast_pos.2 hN
  have n1 : (1 : ℝ) / N ≤ 1 / N₁ := one_div_le_one_div_of_le (Nat.cast_pos.2 hN₁)
    (Nat.cast_le.2 (Nat.le_mul_of_pos_right _ hN₂))
  have n2 : (1 : ℝ) / N ≤ 1 / N₂ := one_div_le_one_div_of_le (Nat.cast_pos.2 hN₂)
    (Nat.cast_le.2 (Nat.le_mul_of_pos_left _ hN₁))
  refine ⟨N * (N * C), by finiteness, fun c c' x y x' y' h h' hD hD' hap => ?_⟩
  have hcc := continuousOn_of_piecewise h.path.2.2
  have hcc' := continuousOn_of_piecewise h'.path.2.2
  obtain ⟨F, hF, hFe⟩ := exists_measurable_gD (k := k) (R := R) hcc hcc'
  let J : Fin N → Set ℝ := fun i => Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N)
  have hJ : ∀ i, J i ⊆ Icc 0 1 := fun i => by
    obtain ⟨p0, -, p2, -⟩ := piece_bounds hN i
    exact Icc_subset_Icc p0 p2
  have e1 : dG k R c c' = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, F (s, t) :=
    setLIntegral_congr_fun measurableSet_Icc fun s hs =>
      setLIntegral_congr_fun measurableSet_Icc fun t ht => (hFe s hs t ht).symm
  have e2 : dG k R c c' ≤ ∑ i, ∑ j, ∫⁻ s in J i, ∫⁻ t in J j, F (s, t) := by
    rw [e1]
    refine (lintegral_pieces_le hN _).trans (Finset.sum_le_sum fun i _ => ?_)
    refine (lintegral_mono fun s => lintegral_pieces_le hN fun t => F (s, t)).trans (le_of_eq ?_)
    exact lintegral_finset_sum _ fun j _ => hF.lintegral_prod_right'
  refine e2.trans ((Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
    (?_ : _ ≤ C)).trans (by simp))
  obtain ⟨p0, p1, p2, p3⟩ := piece_bounds hN i
  obtain ⟨q0, q1, q2, q3⟩ := piece_bounds hN j
  by_cases hmeet : ∃ t ∈ J j, c' t ∈ chartBall k R
  swap
  · push Not at hmeet
    have h0 : ∀ s ∈ J i, ∫⁻ t in J j, F (s, t) = 0 := fun s hs => by
      rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun t ht => by
        beta_reduce; rw [hFe s (hJ i hs) t (hJ j ht), gD_right (hmeet t ht)]]
      simp
    rw [setLIntegral_congr_fun measurableSet_Icc h0]; simp
  obtain ⟨t₀, ht₀, hct₀⟩ := hmeet
  have hin : ∀ t ∈ J j, c' t ∈ chartCBall k (R + 1) := fun t ht =>
    hstay c' x' y' h' hD' t₀ (hJ j ht₀) t (hJ j ht) (by
      refine le_trans ?_ (n2.trans hN₂η)
      rw [abs_le]; constructor <;> linarith [ht₀.1, ht₀.2, ht.1, ht.2])
        ⟨hct₀.1, le_of_lt (show nrm (k (c' t₀)) < R from hct₀.2)⟩
  refine le_trans ?_ (hpair c c' x y x' y' h h' hD hD' hap _ _ _ _ p0 p1 p2 (p3.le.trans n1) q0 q1
    q2 (q3.le.trans n1) hin)
  refine setLIntegral_mono' measurableSet_Icc fun s hs => ?_
  by_cases hx : c s ∈ chartBall k R
  · have hx' : c s ∈ chartBall k (R + 1) :=
      ⟨hx.1, (show nrm (k (c s)) < R from hx.2).trans (lt_add_one R)⟩
    rw [indicator_of_mem hx']
    refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
    rw [hFe s (hJ i hs) t (hJ j ht)]
    by_cases hy : c' t ∈ chartBall k R
    · rw [gD_of_mem hx hy]
    · rw [gD_right hy]; exact zero_le _
  · rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun t ht => by
      beta_reduce; rw [hFe s (hJ i hs) t (hJ j ht), gD_left hx]]
    simp

end

end

end MathlibExt.KhesinClosed
