import QOU.Transcendental.MathlibExt.KhesinClosed.Link
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths

/-!
# Crossing numbers and winding numbers add up over edges

`jn e e'`: first `e`, then `e'`, in unit time. The signed number of crossings with a disc, and the
winding number, are additive for `jn`, change sign for the reversed curve, vanish for constant
curves, and add up over the pieces of a subdivision. `bdry e₁ e₂ e₃ e₄` is the boundary of a cell.

Archimedean step: T1 additivity of the angle along a path
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- First `e`, then `e'`, in unit time. -/
noncomputable def jn {Y : Type*} (e e' : ℝ → Y) (s : ℝ) : Y :=
  if s ≤ 1 / 2 then e (2 * s) else e' (2 * s - 1)

lemma jn_left {Y : Type*} (e e' : ℝ → Y) {s : ℝ} (h : s ≤ 1 / 2) : jn e e' s = e (2 * s) := if_pos h

lemma jn_right {Y : Type*} {e e' : ℝ → Y} (he : e 1 = e' 0) {s : ℝ} (h : 1 / 2 ≤ s) :
    jn e e' s = e' (2 * s - 1) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [jn_left _ _ le_rfl]; norm_num [he]

lemma jn_zero {Y : Type*} (e e' : ℝ → Y) : jn e e' 0 = e 0 := by
  rw [jn_left _ _ (by norm_num), mul_zero]

lemma jn_one {Y : Type*} (e e' : ℝ → Y) : jn e e' 1 = e' 1 := by
  rw [jn, if_neg (by norm_num)]; norm_num

lemma jn_mem {Y : Type*} {e e' : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A)
    (h' : ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ A) : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ A := fun s hs => by
  rcases le_or_gt s (1 / 2) with h1 | h1
  · rw [jn_left _ _ h1]; exact h _ ⟨by linarith [hs.1], by linarith⟩
  · rw [jn, if_neg (not_le.2 h1)]; exact h' _ ⟨by linarith, by linarith [hs.2]⟩

lemma rev_mem {Y : Type*} {e : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A) :
    ∀ s ∈ Icc (0 : ℝ) 1, rev 1 e s ∈ A := fun s hs =>
  h _ ⟨by linarith [hs.2], by linarith [hs.1]⟩

/-! ### Piecewise `C¹` curves -/

/-- Another speed, or the other direction. -/
lemma piecewiseC1_affine {b : ℝ → M} (hb : PiecewiseC1 I b 1) {α β : ℝ} (hα : α ≠ 0)
    (hm : ∀ s ∈ Icc (0 : ℝ) 1, α * s + β ∈ Icc (0 : ℝ) 1) :
    PiecewiseC1 I (fun s => b (α * s + β)) 1 := by
  obtain ⟨S, hS⟩ := hb
  refine ⟨S.image fun r => (r - β) / α, fun s t hs hst ht hd => ?_⟩
  have hcd : ContDiff ℝ 1 fun s : ℝ => α * s + β := by fun_prop
  have h0 := hm s ⟨hs, hst.le.trans ht⟩
  have h1 := hm t ⟨hs.trans hst.le, ht⟩
  have hinv : ∀ r, (α * r + β - β) / α = r := fun r => by field_simp; ring
  have hmem : ∀ r, α * r + β ∈ S → r ∉ Ioo s t := fun r hr hrI =>
    disjoint_left.1 hd hrI (Finset.mem_coe.2 (Finset.mem_image.2 ⟨_, hr, hinv r⟩))
  have hback : ∀ x, α * ((x - β) / α) + β = x := fun x => by field_simp; ring
  rcases hα.lt_or_gt with hneg | hpos
  · have h2 : α * t + β < α * s + β := by nlinarith
    refine (hS _ _ h1.1 h2 h0.2 (disjoint_left.2 fun x hx hxS => ?_)).comp
      hcd.contMDiff.contMDiffOn fun r hr => ⟨by nlinarith [hr.2], by nlinarith [hr.1]⟩
    refine hmem ((x - β) / α) (by rw [hback]; exact hxS) ⟨?_, ?_⟩
    · rw [lt_div_iff_of_neg hneg]; linarith [hx.2]
    · rw [div_lt_iff_of_neg hneg]; linarith [hx.1]
  · have h2 : α * s + β < α * t + β := by nlinarith
    refine (hS _ _ h0.1 h2 h1.2 (disjoint_left.2 fun x hx hxS => ?_)).comp
      hcd.contMDiff.contMDiffOn fun r hr => ⟨by nlinarith [hr.1], by nlinarith [hr.2]⟩
    refine hmem ((x - β) / α) (by rw [hback]; exact hxS) ⟨?_, ?_⟩
    · rw [lt_div_iff₀ hpos]; linarith [hx.1]
    · rw [div_lt_iff₀ hpos]; linarith [hx.2]

lemma piecewiseC1_rev {b : ℝ → M} (hb : PiecewiseC1 I b 1) : PiecewiseC1 I (rev 1 b) 1 := by
  have h := piecewiseC1_affine hb (α := -1) (β := 1) (by norm_num)
    fun s hs => ⟨by linarith [hs.2], by linarith [hs.1]⟩
  have e : (fun s => b (-1 * s + 1)) = rev 1 b := funext fun s => congrArg b (by ring)
  rwa [e] at h

lemma piecewiseC1_piece {b : ℝ → M} (hb : PiecewiseC1 I b 1) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v)
    (hv : v ≤ 1) : PiecewiseC1 I (piece b u v) 1 := by
  have h := piecewiseC1_affine hb (α := v - u) (β := u) (sub_pos.2 huv).ne' fun s hs => by
    have h1 := piece_mem huv.le hs
    rw [mul_comm, add_comm]
    exact ⟨hu.trans h1.1, h1.2.trans hv⟩
  have e : (fun s => b ((v - u) * s + u)) = piece b u v := funext fun s => congrArg b (by ring)
  rwa [e] at h

lemma piecewiseC1_jn {e e' : ℝ → M} (h : PiecewiseC1 I e 1) (h' : PiecewiseC1 I e' 1)
    (he : e 1 = e' 0) : PiecewiseC1 I (jn e e') 1 :=
  piecewiseC1_join (τ := fun s _ => e s) (ρ := fun s _ => e' s) (x := e 0) h h' he.symm

lemma piecewiseC1_const (P : M) : PiecewiseC1 I (fun _ : ℝ => P) 1 :=
  ⟨∅, fun _ _ _ _ _ _ => contMDiffOn_const⟩

/-! ### Crossings with a disc -/

section cross

variable {μ : ThreeForm I M} {G : ℂ → M} {e e' : ℝ → M} {X X' Y : Finset (ℂ × ℝ)}

lemma edgeSign_congr {t : ℝ} (h : e' =ᶠ[𝓝 t] e) (w : ℂ) :
    edgeSign μ G e' w t = edgeSign μ G e w t := by
  have h1 : (vel (I := I) e' t : KhesinCorrected.E3) = vel (I := I) e t := by
    unfold vel
    rw [h.mfderiv_eq]
    rfl
  exact congrArg (fun v => SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
    (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) v)) h1

/-- Crossings depend only on the curve on `[0, 1]`. -/
lemma MCross.congr (h : MCross μ G e 1 X) (he : ∀ t ∈ Icc (0 : ℝ) 1, e' t = e t) :
    MCross μ G e' 1 X ∧ mSum μ G e' X = mSum μ G e X := by
  have hev : ∀ p ∈ X, e' =ᶠ[𝓝 p.2] e := fun p hp => by
    filter_upwards [Icc_mem_nhds (h.inner p hp).2.1 (h.inner p hp).2.2] with t ht using he t ht
  refine ⟨⟨fun w hw t ht => by rw [he t ht]; exact h.mem w hw t ht, h.inner,
    fun p hp => (h.diff p hp).congr_of_eventuallyEq (hev p hp),
    fun p hp => by rw [edgeSign_congr (hev p hp)]; exact h.sign p hp⟩, ?_⟩
  exact Finset.sum_congr rfl fun p hp => by rw [edgeSign_congr (hev p hp)]

lemma MCross.ends (h : MCross μ G e 1 X) {t : ℝ} (ht : t = 0 ∨ t = 1) :
    e t ∉ G '' Metric.closedBall 0 1 := by
  rintro ⟨w, hw, h1⟩
  have h2 : t ∈ Icc (0 : ℝ) 1 := by rcases ht with rfl | rfl <;> norm_num
  have h3 := (h.inner _ ((h.mem w hw t h2).1 h1)).2
  rcases ht with rfl | rfl
  · exact lt_irrefl _ h3.1
  · exact lt_irrefl _ h3.2

/-- Crossings of joined curves. -/
theorem mSum_jn (he : e 1 = e' 0) (h : MCross μ G e 1 X) (h' : MCross μ G e' 1 X')
    (hY : MCross μ G (jn e e') 1 Y) :
    mSum μ G (jn e e') Y = mSum μ G e X + mSum μ G e' X' := by
  have hhalf : ∀ p ∈ Y, p.2 ≠ 1 / 2 := fun p hp h1 => by
    have h2 := (hY.mem p.1 (Metric.ball_subset_closedBall (hY.inner p hp).1) p.2
      (Ioo_subset_Icc_self (hY.inner p hp).2)).2 hp
    rw [h1, jn_left _ _ le_rfl, show (2 : ℝ) * (1 / 2) = 1 by norm_num] at h2
    exact h.ends (Or.inr rfl) ⟨p.1, Metric.ball_subset_closedBall (hY.inner p hp).1, h2⟩
  have h0 : ∀ p ∈ Y, p.2 ≠ 0 := fun p hp => (hY.inner p hp).2.1.ne'
  have h1 : ∀ p ∈ Y, p.2 ≠ 1 := fun p hp => (hY.inner p hp).2.2.ne
  obtain ⟨Z, hZ, sZ⟩ := hY.piece le_rfl (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num) h0 hhalf
  obtain ⟨Z', hZ', sZ'⟩ := hY.piece (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    (show (1 / 2 : ℝ) < 1 by norm_num) le_rfl hhalf h1
  obtain ⟨c1, c2⟩ := h.congr (e' := piece (jn e e') 0 (1 / 2)) fun t ht => by
    rw [piece, jn_left _ _ (by linarith [ht.2])]; exact congrArg e (by ring)
  obtain ⟨c1', c2'⟩ := h'.congr (e' := piece (jn e e') (1 / 2) 1) fun t ht => by
    rw [piece, jn_right he (by linarith [ht.1])]; exact congrArg e' (by ring)
  rw [hZ.unique c1, c2] at sZ
  rw [hZ'.unique c1', c2'] at sZ'
  rw [sZ, sZ', ← Finset.sum_union (Finset.disjoint_filter.2 fun p _ h2 h3 =>
    lt_asymm h2.2 h3.1), mSum]
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext p
  simp only [Finset.mem_union, Finset.mem_filter]
  refine ⟨fun hp => ?_, fun hp => hp.elim (fun h => h.1) fun h => h.1⟩
  rcases lt_or_gt_of_ne (hhalf p hp) with h2 | h2
  · exact Or.inl ⟨hp, (hY.inner p hp).2.1, h2⟩
  · exact Or.inr ⟨hp, h2, (hY.inner p hp).2.2⟩

/-- Crossings of the reversed curve. -/
theorem mSum_rev (h : MCross μ G e 1 X) (hY : MCross μ G (rev 1 e) 1 Y) :
    mSum μ G (rev 1 e) Y = -mSum μ G e X := by
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, 1 - p.2)
  have hff : ∀ p, f (f p) = p := fun p => Prod.ext rfl (sub_sub_cancel 1 p.2)
  have hvel : ∀ t, MDifferentiableAt 𝓘(ℝ, ℝ) I e (1 - t) → ∀ w,
      edgeSign μ G (rev 1 e) w t = -edgeSign μ G e w (1 - t) := fun t ht w => by
    have h1 : HasDerivAt (fun s : ℝ => 1 - s) (-1 : ℝ) t := by
      simpa using (hasDerivAt_id t).const_sub 1
    have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t :=
      mdifferentiableAt_iff_differentiableAt.2 h1.differentiableAt
    have h3 := congrArg (fun T => T (1 : ℝ)) (mfderiv_comp t ht h2)
    have h5 : mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t (1 : ℝ) = (-1 : ℝ) := by
      rw [mfderiv_eq_fderiv]; exact h1.deriv
    have h6 : (vel (I := I) (rev 1 e) t : KhesinCorrected.E3) =
        (-1 : ℝ) • (vel (I := I) e (1 - t) : KhesinCorrected.E3) := by
      refine h3.trans ?_
      change mfderiv 𝓘(ℝ, ℝ) I e (1 - t)
        (mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t (1 : ℝ)) = _
      rw [h5]
      have h7 := map_smul (mfderiv 𝓘(ℝ, ℝ) I e (1 - t)) (-1 : ℝ) (1 : ℝ)
      have h8 : (-1 : ℝ) • (1 : ℝ) = -1 := by simp
      rw [h8] at h7
      exact h7
    have h9 : ∀ (x : M) (p q r : KhesinCorrected.E3) (c : ℝ),
        triple μ x p q (c • r) = c * triple μ x p q r := fun x p q r c => by
      have h2 := (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ).map_update_smul ![p, q, r] 2 c r
      have h3 : ∀ z : KhesinCorrected.E3, Function.update ![p, q, r] 2 z = ![p, q, z] :=
        fun z => by funext i; fin_cases i <;> rfl
      rw [h3, h3] at h2
      exact h2
    refine (congrArg (fun v => SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
      (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) v)) h6).trans ?_
    beta_reduce
    rw [h9, sign_mul, sign_neg (by norm_num : (-1 : ℝ) < 0), edgeSign]
    exact neg_one_mul _
  have hmem : ∀ p, p ∈ Y ↔ f p ∈ X := fun p => by
    have key : ∀ (e₁ e₂ : ℝ → M) (X₁ X₂ : Finset (ℂ × ℝ)), MCross μ G e₁ 1 X₁ →
        MCross μ G e₂ 1 X₂ → (∀ t, e₁ (1 - t) = e₂ t) → ∀ p ∈ X₂, f p ∈ X₁ :=
      fun e₁ e₂ X₁ X₂ h₁ h₂ he p hp => by
        have a1 := h₂.inner p hp
        have a2 := Metric.ball_subset_closedBall a1.1
        refine (h₁.mem _ a2 (1 - p.2) ⟨by linarith [a1.2.2], by linarith [a1.2.1]⟩).1 ?_
        rw [he]
        exact (h₂.mem _ a2 _ (Ioo_subset_Icc_self a1.2)).2 hp
    refine ⟨key e (rev 1 e) X Y h hY (fun t => rfl) p, fun hp => ?_⟩
    have := key (rev 1 e) e Y X hY h (fun t => congrArg e (sub_sub_cancel 1 t)) _ hp
    rwa [hff] at this
  have hYX : Y = X.image f := by
    ext p
    rw [hmem, Finset.mem_image]
    exact ⟨fun hp => ⟨_, hp, hff p⟩, by rintro ⟨q, hq, rfl⟩; rwa [hff]⟩
  rw [mSum, hYX, Finset.sum_image fun p _ q _ hpq => by rw [← hff p, hpq, hff], mSum,
    ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  have h1 : 1 - (1 - p.2) = p.2 := sub_sub_cancel 1 p.2
  change (edgeSign μ G (rev 1 e) p.1 (1 - p.2) : ℤ) = _
  rw [hvel (1 - p.2) (by rw [h1]; exact h.diff p hp), h1]
  generalize edgeSign μ G e p.1 p.2 = τ
  cases τ <;> rfl

end cross

/-! ### The winding number -/

section wind

variable [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ} {η : ℝ → R3}
  (hη : GaussLinking.ClosedCurve a η) {e e' : ℝ → M}

include hk hη

/-- The angle along a curve off `η`. -/
lemma isVar_windingNo (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    IsVar (fun s => circleMap k a η (e s)) 0 1 (2 * Real.pi * windingNo k a η e 1) := by
  have h := isVar_turn zero_le_one (continuousOn_circleMap_comp hk hη he hd)
  have h1 : 2 * Real.pi * windingNo k a η e 1 = turn (fun s => circleMap k a η (e s)) 0 1 := by
    rw [windingNo, mul_div_cancel₀ _ Real.two_pi_pos.ne']
  rwa [h1]

omit [T2Space M] hk hη in
lemma windingNo_of_isVar {w : ℝ} (h : IsVar (fun s => circleMap k a η (e s)) 0 1
    (2 * Real.pi * w)) : windingNo k a η e 1 = w := by
  rw [windingNo, h.turn_eq zero_le_one, mul_div_cancel_left₀ _ Real.two_pi_pos.ne']

omit [T2Space M] hk hη in
lemma windingNo_const_curve (P : M) : windingNo k a η (fun _ => P) 1 = 0 :=
  windingNo_of_isVar (by rw [mul_zero]; exact IsVar.const _ _ _)

lemma windingNo_congr (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t))
    (hee : ∀ t ∈ Icc (0 : ℝ) 1, e' t = e t) : windingNo k a η e' 1 = windingNo k a η e 1 :=
  windingNo_of_isVar ((isVar_windingNo hk hη he hd).congr fun s hs => by rw [hee s hs])

/-- The winding number is additive. -/
theorem windingNo_jn (hee : e 1 = e' 0) (he : ContinuousOn e (Icc 0 1))
    (he' : ContinuousOn e' (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t))
    (hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e' s ≠ k.symm (η t)) :
    windingNo k a η (jn e e') 1 = windingNo k a η e 1 + windingNo k a η e' 1 := by
  refine windingNo_of_isVar ?_
  rw [mul_add]
  refine IsVar.add (r := 1 / 2) (by norm_num) (by norm_num) ?_ ?_
  · refine ((isVar_windingNo hk hη he hd).comp (σ := fun s => 2 * s) (by fun_prop)
      (fun u hu => ⟨by linarith [hu.1], by linarith [hu.2]⟩) (by norm_num) (by norm_num)).congr
      fun u hu => by rw [jn_left _ _ hu.2]
  · refine ((isVar_windingNo hk hη he' hd').comp (σ := fun s => 2 * s - 1) (by fun_prop)
      (fun u hu => ⟨by linarith [hu.1], by linarith [hu.2]⟩) (by norm_num) (by norm_num)).congr
      fun u hu => by rw [jn_right hee hu.1]

/-- The winding number of the reversed curve. -/
theorem windingNo_rev (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    windingNo k a η (rev 1 e) 1 = -windingNo k a η e 1 := by
  refine windingNo_of_isVar ?_
  rw [mul_neg]
  exact (isVar_windingNo hk hη he hd).comp_neg (σ := fun s => 1 - s) (by fun_prop)
    (fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩) (by norm_num) (by norm_num)

/-- The winding number adds up over pieces. -/
theorem windingNo_pieces (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) {K : ℕ} {t : ℕ → ℝ}
    (t0 : t 0 = 0) (tK : t K = 1) (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1) (hlt : ∀ j < K, t j < t (j + 1)) :
    windingNo k a η e 1 = ∑ j ∈ Finset.range K, windingNo k a η (piece e (t j) (t (j + 1))) 1 := by
  have key : ∀ n ≤ K, IsVar (fun s => circleMap k a η (e s)) 0 (t n)
      (∑ j ∈ Finset.range n, 2 * Real.pi * windingNo k a η (piece e (t j) (t (j + 1))) 1) :=
    fun n => by
      induction n with
      | zero =>
        intro _
        rw [t0, Finset.range_zero, Finset.sum_empty]
        obtain ⟨θ, hθ⟩ := exp_surj (circleMap k a η (e 0))
        exact ⟨fun _ => θ, continuousOn_const, fun u hu => by
          rw [hθ, le_antisymm hu.2 hu.1], sub_self _⟩
      | succ n ih =>
        intro hn
        have h1 := hlt n (by omega)
        have hvu := sub_pos.2 h1
        rw [Finset.sum_range_succ]
        refine IsVar.add (ht n).1 h1.le (ih (by omega)) ?_
        have hpm : ∀ s ∈ Icc (0 : ℝ) 1, t n + s * (t (n + 1) - t n) ∈ Icc (0 : ℝ) 1 :=
            fun s hs => by
          have h2 := piece_mem h1.le hs
          exact ⟨(ht n).1.trans h2.1, h2.2.trans (ht (n + 1)).2⟩
        have h3 := isVar_windingNo hk hη (e := piece e (t n) (t (n + 1)))
          (he.comp (by fun_prop) hpm) fun s hs => hd _ (hpm s hs)
        refine (h3.comp (σ := fun r => (r - t n) / (t (n + 1) - t n)) (by fun_prop)
          (fun u hu => ⟨div_nonneg (by linarith [hu.1]) hvu.le,
            (div_le_one hvu).2 (by linarith [hu.2])⟩) (by simp) (div_self hvu.ne')).congr
          fun u _ => ?_
        have h4 : t n + (u - t n) / (t (n + 1) - t n) * (t (n + 1) - t n) = u := by
          rw [div_mul_cancel₀ _ hvu.ne']; ring
        rw [piece, h4]
  have h := key K le_rfl
  rw [tK, ← Finset.mul_sum] at h
  exact windingNo_of_isVar h

end wind

/-! ### Cells -/

/-- The boundary of a cell: `e₁`, `e₂`, then `e₃` and `e₄` backwards, in unit time. -/
noncomputable def bdry {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : ℝ → Y :=
  jn (jn e₁ e₂) (jn (rev 1 e₃) (rev 1 e₄))

section cells

variable {e₁ e₂ e₃ e₄ : ℝ → M}

lemma bdry_joints {Y : Type*} {e₁ e₂ e₃ e₄ : ℝ → Y} (hc : CellEnds e₁ e₂ e₃ e₄) :
    rev 1 e₃ 1 = rev 1 e₄ 0 ∧ jn e₁ e₂ 1 = jn (rev 1 e₃) (rev 1 e₄) 0 := by
  refine ⟨?_, ?_⟩
  · simp only [rev, sub_self, sub_zero]; exact hc.h₃
  · rw [jn_one, jn_zero, rev, sub_zero]; exact hc.h₂

lemma isLoop_bdry (hc : CellEnds e₁ e₂ e₃ e₄) (h₁ : PiecewiseC1 I e₁ 1) (h₂ : PiecewiseC1 I e₂ 1)
    (h₃ : PiecewiseC1 I e₃ 1) (h₄ : PiecewiseC1 I e₄ 1) : IsLoop I (bdry e₁ e₂ e₃ e₄) := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  refine ⟨piecewiseC1_jn (piecewiseC1_jn h₁ h₂ hc.h₁)
    (piecewiseC1_jn (piecewiseC1_rev h₃) (piecewiseC1_rev h₄) j1) j2, ?_⟩
  rw [bdry, jn_one, jn_one, jn_zero, jn_zero, rev, sub_self]
  exact hc.h₄

lemma bdry_mem {Y : Type*} {e₁ e₂ e₃ e₄ : ℝ → Y} {A : Set Y} (h₁ : ∀ s ∈ Icc (0 : ℝ) 1, e₁ s ∈ A)
    (h₂ : ∀ s ∈ Icc (0 : ℝ) 1, e₂ s ∈ A) (h₃ : ∀ s ∈ Icc (0 : ℝ) 1, e₃ s ∈ A)
    (h₄ : ∀ s ∈ Icc (0 : ℝ) 1, e₄ s ∈ A) : ∀ s ∈ Icc (0 : ℝ) 1, bdry e₁ e₂ e₃ e₄ s ∈ A :=
  jn_mem (jn_mem h₁ h₂) (jn_mem (rev_mem h₃) (rev_mem h₄))

/-- The crossings of the boundary of a cell. -/
theorem mSum_bdry {μ : ThreeForm I M} {G : ℂ → M} (hc : CellEnds e₁ e₂ e₃ e₄)
    {X₁ X₂ X₃ X₄ Y Y₁ Y₂ Y₃ Y₄ : Finset (ℂ × ℝ)} (h₁ : MCross μ G e₁ 1 X₁)
    (h₂ : MCross μ G e₂ 1 X₂) (h₃ : MCross μ G e₃ 1 X₃) (h₄ : MCross μ G e₄ 1 X₄)
    (g₁ : MCross μ G (jn e₁ e₂) 1 Y₁) (g₂ : MCross μ G (rev 1 e₃) 1 Y₂)
    (g₃ : MCross μ G (rev 1 e₄) 1 Y₃) (g₄ : MCross μ G (jn (rev 1 e₃) (rev 1 e₄)) 1 Y₄)
    (hY : MCross μ G (bdry e₁ e₂ e₃ e₄) 1 Y) :
    mSum μ G (bdry e₁ e₂ e₃ e₄) Y =
      mSum μ G e₁ X₁ + mSum μ G e₂ X₂ - mSum μ G e₃ X₃ - mSum μ G e₄ X₄ := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  rw [bdry, mSum_jn j2 g₁ g₄ hY, mSum_jn hc.h₁ h₁ h₂ g₁, mSum_jn j1 g₂ g₃ g₄, mSum_rev h₃ g₂,
    mSum_rev h₄ g₃]
  ring

/-- The winding number along the boundary of a cell. -/
theorem windingNo_bdry [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ}
    {η : ℝ → R3} (hη : GaussLinking.ClosedCurve a η) (hc : CellEnds e₁ e₂ e₃ e₄)
    (h : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), ContinuousOn e (Icc 0 1) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    windingNo k a η (bdry e₁ e₂ e₃ e₄) 1 = windingNo k a η e₁ 1 + windingNo k a η e₂ 1 -
      windingNo k a η e₃ 1 - windingNo k a η e₄ 1 := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  obtain ⟨c₁, d₁⟩ := h e₁ (by simp)
  obtain ⟨c₂, d₂⟩ := h e₂ (by simp)
  obtain ⟨c₃, d₃⟩ := h e₃ (by simp)
  obtain ⟨c₄, d₄⟩ := h e₄ (by simp)
  have cj : ∀ {e e' : ℝ → M}, ContinuousOn e (Icc 0 1) → ContinuousOn e' (Icc 0 1) → e 1 = e' 0 →
      ContinuousOn (jn e e') (Icc 0 1) := fun {e e'} he he' hee => by
    have h1 : Icc (0 : ℝ) 1 = Icc 0 (1 / 2) ∪ Icc (1 / 2) 1 :=
      (Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)).symm
    rw [h1]
    refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
    · exact (he.comp (f := fun s => 2 * s) (by fun_prop) fun s hs =>
        ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_left _ _ hs.2
    · exact (he'.comp (f := fun s => 2 * s - 1) (by fun_prop) fun s hs =>
        ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_right hee hs.1
  let A : Set M := {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)}
  rw [bdry, windingNo_jn hk hη j2 (cj c₁ c₂ hc.h₁)
      (cj (continuousOn_rev c₃) (continuousOn_rev c₄) j1) (jn_mem (A := A) d₁ d₂)
      (jn_mem (A := A) (rev_mem (A := A) d₃) (rev_mem (A := A) d₄)),
    windingNo_jn hk hη hc.h₁ c₁ c₂ d₁ d₂,
    windingNo_jn hk hη j1 (continuousOn_rev c₃) (continuousOn_rev c₄) (rev_mem (A := A) d₃)
      (rev_mem (A := A) d₄), windingNo_rev hk hη c₃ d₃, windingNo_rev hk hη c₄ d₄]
  ring

end cells

end MathlibExt.KhesinClosed
