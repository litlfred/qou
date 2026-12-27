import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# The winding number on a disc with finitely many punctures

Let `g` be a continuous map from the closed unit disc of `ℂ`, without finitely many inner points
`z`, to the circle, that winds `n z` times around `z`. Then `g` winds `∑ n z` times along the unit
circle (`isVar_punctured`). If all `n z` are zero, `g` can be changed near each puncture to a map
that is continuous there. In general, one divides by powers of the direction `(w - z)/|w - z|`.

Archimedean step: T2 winding numbers on a punctured disc
-/

set_option autoImplicit false

open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma IsVar.zpow {f : ℝ → Circle} {s t w : ℝ} (h : IsVar f s t w) (n : ℤ) :
    IsVar (fun u => f u ^ n) s t (n * w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  refine ⟨fun u => n * θ u, continuousOn_const.mul h1, fun u hu => ?_, by ring⟩
  beta_reduce
  refine Circle.ext ?_
  rw [h2 u hu, show ((Circle.exp (θ u) ^ n : Circle) : ℂ) = (Circle.exp (θ u) : ℂ) ^ n from
    map_zpow Circle.coeHom _ n, Circle.coe_exp, Circle.coe_exp, ← Complex.exp_int_mul]
  congr 1; push_cast; ring

/-- A continuous map of the circle to itself of degree zero has a continuous angle. -/
lemma exists_angle {h : Circle → Circle} (hc : Continuous h)
    (h0 : IsVar (fun s => h (Circle.exp (2 * π * s))) 0 1 0) :
    ∃ φ : Circle → ℝ, Continuous φ ∧ ∀ u, h u = Circle.exp (φ u) := by
  let F : C(ℝ, Circle) := ⟨fun s => h (Circle.exp (2 * π * s)), by fun_prop⟩
  obtain ⟨e, he⟩ := exp_surj (F 0)
  obtain ⟨θ, ⟨-, hθ⟩, -⟩ := isCoveringMap_circleExp.existsUnique_continuousMap_lifts F 0 e he
  have hθ' : ∀ s, Circle.exp (θ s) = h (Circle.exp (2 * π * s)) := fun s => congrFun hθ s
  have hp1 : ∀ s : ℝ, Circle.exp (2 * π * (s + 1)) = Circle.exp (2 * π * s) := fun s => by
    rw [mul_add, mul_one, Circle.exp_add, Circle.exp_two_pi, mul_one]
  have hper : ∀ s, θ (s + 1) = θ s := by
    have h1 : θ 1 - θ 0 = 0 := IsVar.unique (f := fun s => h (Circle.exp (2 * π * s))) zero_le_one
      ⟨θ, θ.continuous.continuousOn, fun u _ => (hθ' u).symm, rfl⟩ h0
    intro s
    have h2 : ∀ {p q : ℝ}, p ≤ q → θ (q + 1) - θ (p + 1) = θ q - θ p := fun {p q} hpq =>
      IsVar.sub_int (θ := fun u => θ (u + 1)) hpq (by fun_prop) θ.continuous.continuousOn
        fun u _ => by rw [hθ', hθ', hp1]
    rcases le_total 0 s with hs | hs
    · have := h2 hs; rw [zero_add] at this; linarith
    · have := h2 hs; rw [zero_add] at this; linarith
  have hper' : Function.Periodic θ 1 := hper
  let φ : Circle → ℝ := fun u => θ (Complex.arg u / (2 * π))
  have hφ : ∀ s : ℝ, φ (Circle.exp (2 * π * s)) = θ s := fun s => by
    have h1 : Circle.exp (Complex.arg (Circle.exp (2 * π * s))) = Circle.exp (2 * π * s) :=
      Circle.exp_arg _
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h1
    have h2 : Complex.arg (Circle.exp (2 * π * s)) / (2 * π) = s + m * 1 := by
      have := two_pi_pos.ne'
      rw [hm]; field_simp
    change θ _ = _
    rw [h2]
    exact hper'.int_mul m s
  have hq : IsQuotientMap Circle.exp := isCoveringMap_circleExp.isQuotientMap exp_surj
  have hφ2 : ∀ s : ℝ, φ (Circle.exp s) = θ (s / (2 * π)) := fun s => by
    rw [← hφ]; congr 2; field_simp
  refine ⟨φ, hq.continuous_iff.2 ?_, fun u => ?_⟩
  · have : φ ∘ Circle.exp = fun s => θ (s / (2 * π)) := funext hφ2
    rw [this]; fun_prop
  · obtain ⟨s, rfl⟩ := exp_surj u
    rw [hφ2, hθ']
    congr 2; field_simp

/-! ### The direction of a point seen from another one -/

/-- The direction of `w` seen from `z`. -/
noncomputable def dir (z w : ℂ) : Circle := Circle.exp (Complex.arg (w - z))

lemma coe_dir {z w : ℂ} (h : w ≠ z) : (dir z w : ℂ) = (w - z) / ‖w - z‖ := by
  have h1 : (‖w - z‖ : ℂ) ≠ 0 := by
    rw [Complex.ofReal_ne_zero]; exact norm_ne_zero_iff.2 (sub_ne_zero.2 h)
  rw [dir, Circle.coe_exp, eq_div_iff h1, mul_comm]
  exact Complex.norm_mul_exp_arg_mul_I _

lemma add_dir (z w : ℂ) : z + ‖w - z‖ * (dir z w : ℂ) = w := by
  rcases eq_or_ne w z with rfl | h
  · simp
  · rw [dir, Circle.coe_exp, Complex.norm_mul_exp_arg_mul_I, add_sub_cancel]

lemma continuousOn_dir : ContinuousOn (fun p : ℂ × ℂ => dir p.1 p.2) {p | p.2 ≠ p.1} := by
  suffices h : ContinuousOn (fun p : ℂ × ℂ => (dir p.1 p.2 : ℂ)) {p | p.2 ≠ p.1} from
    continuousOn_iff_continuous_restrict.2 (IsInducing.subtypeVal.continuous_iff.2
      (continuousOn_iff_continuous_restrict.1 h))
  refine ContinuousOn.congr (f := fun p : ℂ × ℂ => (p.2 - p.1) / (‖p.2 - p.1‖ : ℂ)) ?_
    fun p hp => coe_dir hp
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp => ?_
  rw [Complex.ofReal_ne_zero]
  exact norm_ne_zero_iff.2 (sub_ne_zero.2 hp)

lemma dir_add {z : ℂ} {r : ℝ} (hr : 0 < r) (u : Circle) : dir z (z + r * u) = u := by
  have h1 : z + r * (u : ℂ) ≠ z := by
    simp [hr.ne', u.coe_ne_zero]
  refine Circle.ext ?_
  rw [coe_dir h1, add_sub_cancel_left, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real,
    Real.norm_of_nonneg hr.le]
  have : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
  field_simp

/-- The circle of radius `r` around `z`. -/
noncomputable def ring (z : ℂ) (r s : ℝ) : ℂ := z + r * Circle.exp (2 * π * s)

lemma continuous_ring (z : ℂ) : Continuous fun p : ℝ × ℝ => ring z p.1 p.2 := by
  have h1 : Continuous fun p : ℝ × ℝ => (Circle.exp (2 * π * p.2) : ℂ) :=
    continuous_subtype_val.comp (Circle.exp.continuous.comp (by fun_prop))
  unfold ring
  fun_prop

lemma ring_one (z : ℂ) (r : ℝ) : ring z r 1 = ring z r 0 := by
  simp [ring, Circle.exp_two_pi]

lemma norm_ring_sub {z : ℂ} {r : ℝ} (hr : 0 ≤ r) (s : ℝ) : ‖ring z r s - z‖ = r := by
  rw [ring, add_sub_cancel_left, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real,
    Real.norm_of_nonneg hr]

lemma isVar_exp : IsVar (fun s => Circle.exp (2 * π * s)) 0 1 (2 * π) :=
  ⟨fun s => 2 * π * s, by fun_prop, fun _ _ => rfl, by ring_nf⟩

/-- The direction from an inner point winds once along the unit circle. -/
lemma isVar_dir {z : ℂ} (hz : ‖z‖ < 1) : IsVar (fun s => dir z (ring 0 1 s)) 0 1 (2 * π) := by
  have hne : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s, ring 0 1 s ≠ (τ : ℂ) * z := fun τ hτ s h => by
    have h1 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero, h, norm_mul, Complex.norm_real, Real.norm_of_nonneg hτ.1] at h1
    nlinarith [norm_nonneg z, hτ.2]
  have hc : ContinuousOn (fun p : ℝ × ℝ => dir ((p.1 : ℂ) * z) (ring 0 1 p.2))
      (Icc 0 1 ×ˢ Icc 0 1) := by
    refine continuousOn_dir.comp (f := fun p : ℝ × ℝ => ((p.1 : ℂ) * z, ring 0 1 p.2)) ?_
      fun p hp => hne p.1 hp.1 p.2
    exact (((Complex.continuous_ofReal.comp continuous_fst).mul continuous_const).prodMk
      ((continuous_ring 0).comp (f := fun p : ℝ × ℝ => ((1 : ℝ), p.2)) (by fun_prop))).continuousOn
  obtain ⟨w, hw⟩ := exists_isVar zero_le_one (hc.comp (f := fun s : ℝ => ((1 : ℝ), s))
    (by fun_prop) fun s hs => ⟨⟨zero_le_one, le_rfl⟩, hs⟩)
  have h0 : IsVar (fun s => dir (((0 : ℝ) : ℂ) * z) (ring 0 1 s)) 0 1 (2 * π) :=
    isVar_exp.congr fun s _ => by
      have := dir_add (z := 0) one_pos (Circle.exp (2 * π * s))
      rw [Complex.ofReal_zero, zero_mul]
      exact this
  have h1 := h0.deform zero_le_one
    (H := fun τ s => dir ((τ : ℂ) * z) (ring 0 1 s)) hc (fun τ _ => by
      beta_reduce; rw [ring_one]) hw
  have h2 := hw.congr (g := fun s => dir z (ring 0 1 s)) fun s _ => by simp
  rwa [← h1] at h2

/-- A map that is continuous on a disc does not wind along its boundary. -/
lemma isVar_disc {g : ℂ → Circle} {z : ℂ} {r : ℝ} (hr : 0 ≤ r)
    (hg : ContinuousOn g (Metric.closedBall z r)) : IsVar (fun s => g (ring z r s)) 0 1 0 := by
  have hm : ∀ p ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, ring z (r * p.1) p.2 ∈ Metric.closedBall z r :=
    fun p hp => by
      rw [Metric.mem_closedBall, dist_eq_norm, norm_ring_sub (mul_nonneg hr hp.1.1)]
      exact mul_le_of_le_one_right hr hp.1.2
  have hc : ContinuousOn (fun p : ℝ × ℝ => g (ring z (r * p.1) p.2)) (Icc 0 1 ×ˢ Icc 0 1) :=
    hg.comp ((continuous_ring z).comp (f := fun p : ℝ × ℝ => (r * p.1, p.2))
      (by fun_prop)).continuousOn hm
  obtain ⟨w, hw⟩ := exists_isVar zero_le_one (hc.comp (f := fun s : ℝ => ((1 : ℝ), s))
    (by fun_prop) fun s hs => ⟨⟨zero_le_one, le_rfl⟩, hs⟩)
  have h0 : IsVar (fun s => g (ring z (r * 0) s)) 0 1 0 :=
    (IsVar.const (g z) 0 1).congr fun s _ => by simp [ring]
  have h1 := h0.deform zero_le_one (H := fun τ s => g (ring z (r * τ) s)) hc
    (fun τ _ => by beta_reduce; rw [ring_one]) hw
  have h2 := hw.congr (g := fun s => g (ring z r s)) fun s _ => by simp
  rwa [← h1] at h2

/-! ### Removing a puncture -/

lemma continuousOn_dir_right (z : ℂ) : ContinuousOn (dir z) {w | w ≠ z} :=
  continuousOn_dir.comp (f := fun w : ℂ => (z, w)) (by fun_prop) fun _ hw => hw

/-- A puncture with winding number zero can be filled in, with a change of the map only near it. -/
lemma exists_fill {g : ℂ → Circle} {Z : Set ℂ} {z : ℂ} {r : ℝ} (hr : 0 < r)
    (hg : ContinuousOn g (Metric.closedBall 0 1 \ Z))
    (hb : Metric.closedBall z r ⊆ Metric.ball 0 1) (hZ : ∀ w ∈ Metric.closedBall z r, w ∈ Z → w = z)
    (h0 : IsVar (fun s => g (ring z r s)) 0 1 0) :
    ∃ g' : ℂ → Circle, ContinuousOn g' (Metric.closedBall 0 1 \ (Z \ {z})) ∧
      ∀ w, r ≤ ‖w - z‖ → g' w = g w := by
  have hsph : ∀ u : Circle, z + r * (u : ℂ) ∈ Metric.closedBall (0 : ℂ) 1 \ Z := fun u => by
    have h1 : z + r * (u : ℂ) ∈ Metric.closedBall z r := by
      rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_mul, Circle.norm_coe,
        mul_one, Complex.norm_real, Real.norm_of_nonneg hr.le]
    refine ⟨Metric.ball_subset_closedBall (hb h1), fun h2 => ?_⟩
    have h3 := hZ _ h1 h2
    simp [hr.ne', u.coe_ne_zero] at h3
  have hc : Continuous fun u : Circle => g (z + r * (u : ℂ)) :=
    hg.comp_continuous (continuous_const.add (continuous_const.mul continuous_subtype_val)) hsph
  obtain ⟨φ, hφc, hφ⟩ := exists_angle hc h0
  obtain ⟨A, hA⟩ := isCompact_univ.exists_bound_of_continuousOn hφc.continuousOn
  let push : ℂ → ℂ := fun w => z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ)
  let g' : ℂ → Circle := fun w =>
    g (push w) * Circle.exp (-((1 - min (‖w - z‖ / r) 1) * φ (dir z w)))
  have hpush1 : ∀ w, r ≤ ‖w - z‖ → push w = w := fun w hw => by
    change z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ) = w
    rw [max_eq_left hw]; exact add_dir z w
  have hpush2 : ∀ w, ‖w - z‖ ≤ r → push w = z + r * (dir z w : ℂ) := fun w hw => by
    change z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ) = _
    rw [max_eq_right hw]
  have hin : ∀ w, ‖w - z‖ ≤ r → g' w = Circle.exp (‖w - z‖ / r * φ (dir z w)) := fun w hw => by
    change g (push w) * Circle.exp _ = _
    rw [hpush2 w hw, hφ, ← Circle.exp_add, min_eq_left ((div_le_one hr).2 hw)]
    congr 1; ring
  refine ⟨g', fun w hw => ?_, fun w hw => ?_⟩
  · rcases eq_or_ne w z with rfl | hne
    · have h1 : Tendsto (fun v : ℂ => ‖v - w‖ / r * φ (dir w v)) (𝓝 w) (𝓝 0) := by
        have h2 : Tendsto (fun v : ℂ => ‖v - w‖ / r * A) (𝓝 w) (𝓝 0) := by
          have h3 : Continuous fun v : ℂ => ‖v - w‖ / r * A := by fun_prop
          have := h3.tendsto w
          simpa using this
        refine squeeze_zero_norm (fun v => ?_) h2
        rw [norm_mul, Real.norm_of_nonneg (by positivity)]
        exact mul_le_mul_of_nonneg_left (hA _ (mem_univ _)) (by positivity)
      have h4 : ContinuousAt g' w := by
        have h5 : g' w = Circle.exp 0 := by rw [hin w (by simpa using hr.le)]; simp
        change Tendsto g' (𝓝 w) (𝓝 (g' w))
        rw [h5]
        refine ((Circle.exp.continuous.tendsto 0).comp h1).congr' ?_
        filter_upwards [Metric.closedBall_mem_nhds w hr] with v hv
        rw [Metric.mem_closedBall, dist_eq_norm] at hv
        exact (hin v hv).symm
      exact h4.continuousWithinAt
    · have hO : {v : ℂ | v ≠ z} ∈ 𝓝 w := isOpen_ne.mem_nhds hne
      rw [← continuousWithinAt_inter hO]
      have hd : ContinuousOn (dir z) ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z}) :=
        (continuousOn_dir_right z).mono inter_subset_right
      have hp : ContinuousOn push ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z}) := by
        refine continuousOn_const.add
            (ContinuousOn.mul ?_ (continuous_subtype_val.comp_continuousOn hd))
        exact (Complex.continuous_ofReal.comp (by fun_prop)).continuousOn
      have hm : MapsTo push ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z})
          (Metric.closedBall 0 1 \ Z) := fun v hv => by
        rcases le_total r ‖v - z‖ with h1 | h1
        · rw [hpush1 v h1]
          exact ⟨hv.1.1, fun h2 => hv.1.2 ⟨h2, hv.2⟩⟩
        · rw [hpush2 v h1]; exact hsph _
      refine ((hg.comp hp hm).mul (Circle.exp.continuous.comp_continuousOn ?_)) w ⟨hw, hne⟩
      exact (ContinuousOn.mul (by fun_prop) (hφc.comp_continuousOn hd)).neg
  · change g (push w) * Circle.exp _ = _
    rw [hpush1 w hw, min_eq_right ((one_le_div hr).2 hw)]
    simp

lemma exists_small {Z : Finset ℂ} {z : ℂ} (hz : z ∈ Metric.ball (0 : ℂ) 1) (hzZ : z ∉ Z) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < r ∧ Metric.closedBall z r ⊆ Metric.ball 0 1 ∧
      ∀ w ∈ Metric.closedBall z r, w ∉ Z := by
  have h1 : (Metric.ball (0 : ℂ) 1 ∩ (Z : Set ℂ)ᶜ) ∈ 𝓝 z :=
    (Metric.isOpen_ball.inter Z.finite_toSet.isClosed.isOpen_compl).mem_nhds ⟨hz, hzZ⟩
  obtain ⟨ε, hε, h2⟩ := Metric.mem_nhds_iff.1 h1
  filter_upwards [Ioo_mem_nhdsGT hε] with r hr
  have h3 := (Metric.closedBall_subset_ball hr.2).trans h2
  exact ⟨hr.1, h3.trans inter_subset_left, fun w hw => (h3 hw).2⟩

/-- If a map does not wind around its punctures, it does not wind along the unit circle. -/
lemma isVar_zero (Z : Finset ℂ) : ∀ g : ℂ → Circle,
    ContinuousOn g (Metric.closedBall 0 1 \ (Z : Set ℂ)) → (∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1) →
    (∀ z ∈ Z, ∀ᶠ r : ℝ in 𝓝[>] 0, IsVar (fun s => g (ring z r s)) 0 1 0) →
    IsVar (fun s => g (ring 0 1 s)) 0 1 0 := by
  induction Z using Finset.induction_on with
  | empty =>
    intro g hg _ _
    exact isVar_disc zero_le_one (by simpa using hg)
  | insert z Z hzZ ih =>
    intro g hg hZ h0
    obtain ⟨r, ⟨hr, hb, hrZ⟩, hr0⟩ := ((exists_small (hZ z (Finset.mem_insert_self z Z)) hzZ).and
      (h0 z (Finset.mem_insert_self z Z))).exists
    obtain ⟨g', h1, h2⟩ := exists_fill hr hg hb (fun w hw hwZ => by
      rcases Finset.mem_insert.1 (Finset.mem_coe.1 hwZ) with h | h
      · exact h
      · exact absurd h (hrZ w hw)) hr0
    have h3 : ((insert z Z : Finset ℂ) : Set ℂ) \ {z} = Z := by
      rw [Finset.coe_insert, insert_diff_of_mem _ (mem_singleton z)]
      exact diff_singleton_eq_self hzZ
    rw [h3] at h1
    refine (ih g' h1 (fun w hw => hZ w (Finset.mem_insert_of_mem hw)) fun w hw => ?_).congr
      fun s _ => (h2 _ ?_).symm
    · have h4 : r < ‖w - z‖ := by
        by_contra h
        exact hrZ w (by rw [Metric.mem_closedBall, dist_eq_norm]; exact not_lt.1 h) hw
      filter_upwards [h0 w (Finset.mem_insert_of_mem hw), Ioo_mem_nhdsGT (sub_pos.2 h4)] with ρ h5
          h6
      refine h5.congr fun s _ => h2 _ ?_
      have h7 := norm_ring_sub (z := w) h6.1.le s
      have h8 := norm_sub_norm_le (w - z) (w - ring w ρ s)
      rw [sub_sub_sub_cancel_left, norm_sub_rev w (ring w ρ s), h7] at h8
      linarith [h6.2]
    · by_contra h
      have h9 := hb (show ring 0 1 s ∈ Metric.closedBall z r by
        rw [Metric.mem_closedBall, dist_eq_norm]; exact (not_le.1 h).le)
      have h10 := norm_ring_sub (z := 0) zero_le_one s
      rw [mem_ball_zero_iff] at h9
      rw [sub_zero] at h10
      linarith

lemma IsVar.prod {ι : Type*} (Z : Finset ι) {f : ι → ℝ → Circle} {w : ι → ℝ} {s t : ℝ}
    (h : ∀ i ∈ Z, IsVar (f i) s t (w i)) :
    IsVar (fun u => ∏ i ∈ Z, f i u) s t (∑ i ∈ Z, w i) := by
  induction Z using Finset.cons_induction with
  | empty => simpa using IsVar.const 1 s t
  | cons i Z hi ih =>
    simp only [Finset.prod_cons, Finset.sum_cons]
    exact (h i (Finset.mem_cons_self i Z)).mul
      (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

/-- The product of the powers of the directions winds around a puncture as its own factor. -/
lemma isVar_dirs {Z : Finset ℂ} (m : ℂ → ℤ) (hZ : ∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1) {z : ℂ}
    (hz : z ∈ Z) : ∀ᶠ r : ℝ in 𝓝[>] 0,
      IsVar (fun s => ∏ z' ∈ Z, dir z' (ring z r s) ^ m z') 0 1 (m z * (2 * π)) := by
  have hs := exists_small (Z := Z.erase z) (hZ z hz) (Finset.notMem_erase z Z)
  filter_upwards [hs] with r hr'
  have h2 : ∀ z' ∈ Z, IsVar (fun s => dir z' (ring z r s) ^ m z') 0 1
      (if z' = z then m z * (2 * π) else 0) := fun z' hz' => by
    split_ifs with h
    · subst h
      exact (isVar_exp.congr fun s _ =>
        dir_add (z := z') hr'.1 (Circle.exp (2 * π * s))).zpow (m z')
    · refine (isVar_disc hr'.1.le (g := fun w => dir z' w ^ m z') ?_)
      refine ContinuousOn.zpow ((continuousOn_dir_right z').mono fun w hw h4 => ?_) _
      exact hr'.2.2 w hw (Finset.mem_erase.2 ⟨h4 ▸ h, h4 ▸ hz'⟩)
  have h5 := IsVar.prod Z h2
  rwa [Finset.sum_ite_eq' Z z, if_pos hz] at h5

/-- **The winding number along the unit circle is the sum of the winding numbers around the
punctures.** -/
theorem isVar_punctured {Z : Finset ℂ} {g : ℂ → Circle} {n : ℂ → ℤ}
    (hg : ContinuousOn g (Metric.closedBall 0 1 \ (Z : Set ℂ)))
    (hZ : ∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1)
    (hn : ∀ z ∈ Z, ∀ᶠ r : ℝ in 𝓝[>] 0, IsVar (fun s => g (ring z r s)) 0 1 (n z * (2 * π))) :
    IsVar (fun s => g (ring 0 1 s)) 0 1 ((∑ z ∈ Z, n z : ℤ) * (2 * π)) := by
  have hP : ContinuousOn (fun w => ∏ z ∈ Z, dir z w ^ (-n z))
      (Metric.closedBall 0 1 \ (Z : Set ℂ)) := by
    refine continuousOn_finset_prod _ fun z hz => ContinuousOn.zpow ?_ _
    exact (continuousOn_dir_right z).mono fun w hw h => hw.2 (h ▸ hz)
  have h1 := isVar_zero Z (fun w => g w * ∏ z ∈ Z, dir z w ^ (-n z)) (hg.mul hP) hZ
    fun z hz => by
      filter_upwards [hn z hz, isVar_dirs (fun z => -n z) hZ hz] with r hr hr'
      have h5 := hr.mul hr'
      have h6 : (n z : ℝ) * (2 * π) + (-n z : ℤ) * (2 * π) = 0 := by push_cast; ring
      rwa [h6] at h5
  have h2 : IsVar (fun s => ∏ z ∈ Z, dir z (ring 0 1 s) ^ (-n z)) 0 1
      (∑ z ∈ Z, (-n z : ℤ) * (2 * π)) :=
    IsVar.prod Z fun z hz => (isVar_dir (mem_ball_zero_iff.1 (hZ z hz))).zpow (-n z)
  have h3 := (h1.mul h2.inv).congr (g := fun s => g (ring 0 1 s)) fun s _ => by
    beta_reduce; rw [mul_inv_cancel_right]
  convert h3 using 1
  rw [← Finset.sum_mul]
  push_cast
  rw [Finset.sum_neg_distrib]
  ring

end MathlibExt.KhesinClosed
