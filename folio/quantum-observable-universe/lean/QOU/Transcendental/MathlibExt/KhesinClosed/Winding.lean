import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.CircleCovering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The variation of the angle along a curve in the circle

`IsVar f s t w`: along the curve `f` in the circle, from the time `s` to the time `t`, a continuous
choice of the angle changes by `w`. The variation exists and is unique, is additive over adjacent
intervals and under products, and is a multiple of `2π` for a closed curve. Two closed curves that
are never opposite have the same variation (`IsVar.eq_of_ne_neg`), so it is constant along
deformations through closed curves (`IsVar.deform`).

Archimedean step: T2 continuous choice of an angle
-/

set_option autoImplicit false

open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The angle along `f` changes by `w` from `s` to `t`. -/
def IsVar (f : ℝ → Circle) (s t w : ℝ) : Prop :=
  ∃ θ : ℝ → ℝ, ContinuousOn θ (Icc s t) ∧ (∀ u ∈ Icc s t, f u = Circle.exp (θ u)) ∧ θ t - θ s = w

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma exp_surj (z : Circle) : ∃ θ : ℝ, Circle.exp θ = z := ⟨_, Circle.exp_arg z⟩

/-- The variation exists. -/
lemma exists_isVar (hst : s ≤ t) (hf : ContinuousOn f (Icc s t)) : ∃ w, IsVar f s t w := by
  rcases hst.eq_or_lt with rfl | hlt
  · obtain ⟨θ, hθ⟩ := exp_surj (f s)
    refine ⟨0, fun _ => θ, continuousOn_const, fun u hu => ?_, sub_self _⟩
    rw [hθ, le_antisymm hu.2 hu.1]
  have hp : 0 < t - s := sub_pos.2 hlt
  let F : C(unitInterval, Circle) := ⟨fun u => f (s + (t - s) * u),
    hf.comp_continuous (by fun_prop) fun u => ⟨by nlinarith [u.2.1], by nlinarith [u.2.2]⟩⟩
  obtain ⟨e, he⟩ := exp_surj (F 0)
  obtain ⟨Γ, h1, -⟩ := isCoveringMap_circleExp.exists_path_lifts F e he.symm
  have hu : ∀ u ∈ Icc s t, (u - s) / (t - s) ∈ Icc (0 : ℝ) 1 := fun u hu =>
    ⟨div_nonneg (sub_nonneg.2 hu.1) hp.le, (div_le_one hp).2 (by linarith [hu.2])⟩
  refine ⟨_, fun u => Γ (projIcc 0 1 zero_le_one ((u - s) / (t - s))),
    (Γ.continuous.comp (continuous_projIcc.comp (by fun_prop))).continuousOn, fun u h => ?_, rfl⟩
  have h2 := congrFun h1 (projIcc 0 1 zero_le_one ((u - s) / (t - s)))
  rw [Function.comp_apply] at h2
  rw [h2]
  change f u = f _
  rw [projIcc_of_mem zero_le_one (hu u h)]
  congr 1
  field_simp
  ring

lemma IsVar.sub_int (hst : s ≤ t) {θ θ' : ℝ → ℝ} (h1 : ContinuousOn θ (Icc s t))
    (h2 : ContinuousOn θ' (Icc s t))
    (h : ∀ u ∈ Icc s t, Circle.exp (θ u) = Circle.exp (θ' u)) : θ t - θ s = θ' t - θ' s := by
  have hZ : ∀ u ∈ Icc s t, ∃ n : ℤ, (θ u - θ' u) / (2 * π) = n := fun u hu => by
    obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 (h u hu)
    exact ⟨n, by
      have := two_pi_pos.ne'
      rw [hn, add_sub_cancel_left, mul_div_cancel_right₀ _ this]⟩
  have hc : ContinuousOn (fun u => (θ u - θ' u) / (2 * π)) (Icc s t) :=
    (h1.sub h2).div_const _
  haveI : PreconnectedSpace (Icc s t) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant (fun u : Icc s t => (θ u - θ' u) / (2 * π)) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun u => ?_
    have h3 := Metric.tendsto_nhds.1 (hc.restrict.continuousAt (x := u)) 1 one_pos
    filter_upwards [h3] with v hv
    obtain ⟨n, hn⟩ := hZ u u.2
    obtain ⟨m, hm⟩ := hZ v v.2
    simp only [restrict_apply, hn, hm, dist_eq] at hv ⊢
    have : |m - n| < 1 := by exact_mod_cast hv
    rw [sub_eq_zero.1 (Int.abs_lt_one_iff.1 this)]
  have h4 := hG.apply_eq_of_preconnectedSpace ⟨t, hst, le_rfl⟩ ⟨s, le_rfl, hst⟩
  have h5 : θ t - θ' t = θ s - θ' s := by
    have := two_pi_pos.ne'
    exact (div_left_inj' this).1 h4
  linarith

/-- The variation is unique. -/
lemma IsVar.unique (hst : s ≤ t) (h : IsVar f s t w) (h' : IsVar f s t w') : w = w' := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  exact IsVar.sub_int hst h1 h3 fun u hu => (h2 u hu).symm.trans (h4 u hu)

lemma IsVar.congr (h : IsVar f s t w) (hfg : ∀ u ∈ Icc s t, g u = f u) : IsVar g s t w := by
  obtain ⟨θ, h1, h2, h3⟩ := h
  exact ⟨θ, h1, fun u hu => (hfg u hu).trans (h2 u hu), h3⟩

lemma IsVar.mul (h : IsVar f s t w) (h' : IsVar g s t w') :
    IsVar (fun u => f u * g u) s t (w + w') := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  exact ⟨fun u => θ u + θ' u, h1.add h3, fun u hu => by
    beta_reduce; rw [h2 u hu, h4 u hu, Circle.exp_add],
    by ring⟩

lemma IsVar.inv (h : IsVar f s t w) : IsVar (fun u => (f u)⁻¹) s t (-w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => -θ u, h1.neg, fun u hu => by
    beta_reduce; rw [h2 u hu, Circle.exp_neg], by ring⟩

lemma IsVar.const (c : Circle) (s t : ℝ) : IsVar (fun _ => c) s t 0 := by
  obtain ⟨θ, hθ⟩ := exp_surj c
  exact ⟨fun _ => θ, continuousOn_const, fun _ _ => hθ.symm, sub_self _⟩

/-- The variation over adjacent intervals. -/
lemma IsVar.add (hsr : s ≤ r) (hrt : r ≤ t) (h : IsVar f s r w) (h' : IsVar f r t w') :
    IsVar f s t (w + w') := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  have he : Circle.exp (θ r) = Circle.exp (θ' r) :=
    (h2 r ⟨hsr, le_rfl⟩).symm.trans (h4 r ⟨le_rfl, hrt⟩)
  refine ⟨fun u => if u ≤ r then θ u else θ' u + (θ r - θ' r), ?_, fun u hu => ?_, ?_⟩
  · refine ContinuousOn.if ?_ ?_ ?_
    · rintro u ⟨-, hu⟩
      have hu' : u = r := by
        have := frontier_le_subset_eq continuous_id continuous_const hu
        exact this
      rw [hu']; ring
    · refine h1.mono fun u hu => ⟨hu.1.1, ?_⟩
      have := hu.2
      rwa [show {a : ℝ | a ≤ r} = Iic r from rfl, isClosed_Iic.closure_eq] at this
    · refine (h3.add continuousOn_const).mono fun u hu => ⟨?_, hu.1.2⟩
      have := hu.2
      simp only [not_le] at this
      exact closure_lt_subset_le continuous_const continuous_id this
  · beta_reduce
    split_ifs with hur
    · exact h2 u ⟨hu.1, hur⟩
    · rw [Circle.exp_add, Circle.exp_sub, he, div_self', mul_one]
      exact h4 u ⟨(not_le.1 hur).le, hu.2⟩
  · beta_reduce
    rw [if_pos hsr]
    split_ifs with htr
    · rw [le_antisymm htr hrt]; ring
    · ring

/-- The variation along a curve that runs in the line, if the angle is chosen on the line. -/
lemma IsVar.comp {a b : ℝ} (h : IsVar f a b w) {σ : ℝ → ℝ} (hσ : ContinuousOn σ (Icc s t))
    (hm : ∀ u ∈ Icc s t, σ u ∈ Icc a b) (hs : σ s = a) (ht : σ t = b) :
    IsVar (fun u => f (σ u)) s t w := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => θ (σ u), h1.comp hσ hm, fun u hu => h2 _ (hm u hu), by beta_reduce; rw [hs, ht]⟩

/-- The variation along the reversed curve. -/
lemma IsVar.comp_neg {a b : ℝ} (h : IsVar f a b w) {σ : ℝ → ℝ} (hσ : ContinuousOn σ (Icc s t))
    (hm : ∀ u ∈ Icc s t, σ u ∈ Icc a b) (hs : σ s = b) (ht : σ t = a) :
    IsVar (fun u => f (σ u)) s t (-w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => θ (σ u), h1.comp hσ hm, fun u hu => h2 _ (hm u hu), by
    beta_reduce; rw [hs, ht]; ring⟩

/-- The variation along a closed curve is a multiple of `2π`. -/
lemma IsVar.exists_int (hst : s ≤ t) (h : IsVar f s t w) (hc : f t = f s) :
    ∃ n : ℤ, w = n * (2 * π) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  rw [h2 t ⟨hst, le_rfl⟩, h2 s ⟨le_rfl, hst⟩] at hc
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 hc
  exact ⟨n, by rw [hn]; ring⟩

lemma slit_of_ne {z : Circle} (hz : (z : ℂ) ≠ -1) : (z : ℂ) ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff_arg]
  refine ⟨fun h => hz ?_, z.coe_ne_zero⟩
  rw [← Circle.exp_arg z, Circle.coe_exp, h, Complex.exp_pi_mul_I]

/-- A closed curve that misses `-1` has no variation. -/
lemma IsVar.eq_zero (hst : s ≤ t) (h : IsVar f s t w) (hf : ContinuousOn f (Icc s t))
    (hc : f t = f s) (h1 : ∀ u ∈ Icc s t, (f u : ℂ) ≠ -1) : w = 0 := by
  refine h.unique hst ⟨fun u => Complex.arg (f u), fun u hu => ?_,
    fun u _ => (Circle.exp_arg _).symm, by beta_reduce; rw [hc, sub_self]⟩
  exact (Complex.continuousAt_arg (slit_of_ne (h1 u hu))).comp_continuousWithinAt
    (f := fun u => (f u : ℂ)) (continuous_subtype_val.continuousAt.comp_continuousWithinAt
        (hf u hu))

/-- Two closed curves that are never opposite have the same variation. -/
lemma IsVar.eq_of_ne_neg (hst : s ≤ t) (h : IsVar f s t w) (h' : IsVar g s t w')
    (hf : ContinuousOn f (Icc s t)) (hg : ContinuousOn g (Icc s t)) (hcf : f t = f s)
    (hcg : g t = g s) (hn : ∀ u ∈ Icc s t, (f u : ℂ) ≠ -(g u : ℂ)) : w = w' := by
  have h1 := (h.mul h'.inv).eq_zero hst (hf.mul hg.inv) (by rw [hcf, hcg])
    fun u hu h2 => hn u hu (by
      rw [Circle.coe_mul, Circle.coe_inv, ← div_eq_mul_inv, div_eq_iff (g u).coe_ne_zero] at h2
      rw [h2]; ring)
  linarith

/-- **The variation is constant along a deformation through closed curves.** -/
theorem IsVar.deform (hst : s ≤ t) {H : ℝ → ℝ → Circle}
    (hH : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc s t))
    (hc : ∀ τ ∈ Icc (0 : ℝ) 1, H τ t = H τ s) (h0 : IsVar (H 0) s t w) (h1 : IsVar (H 1) s t w') :
    w = w' := by
  have hcs : ∀ τ ∈ Icc (0 : ℝ) 1, ContinuousOn (H τ) (Icc s t) := fun τ hτ =>
    hH.comp (f := fun u => (τ, u)) (by fun_prop) fun u hu => ⟨hτ, hu⟩
  have hex : ∀ τ : Icc (0 : ℝ) 1, ∃ w, IsVar (H τ) s t w := fun τ =>
    exists_isVar hst (hcs τ τ.2)
  choose W hW using hex
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant W := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun τ => ?_
    have hu := (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hH
    obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 hu 1 one_pos
    filter_upwards [Metric.ball_mem_nhds τ hδ] with σ hσ
    refine (hW σ).eq_of_ne_neg hst (hW τ) (hcs σ σ.2) (hcs τ τ.2) (hc σ σ.2) (hc τ τ.2)
      fun u hu h3 => ?_
    have h4 := h2 (σ, u) ⟨σ.2, hu⟩ (τ, u) ⟨τ.2, hu⟩ (by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]; exact hσ)
    have h5 : dist (H σ u) (H τ u) = ‖(H σ u : ℂ) - H τ u‖ := by
      rw [← dist_eq_norm]; rfl
    beta_reduce at h4
    rw [h5, h3, ← neg_add', norm_neg, ← two_mul, norm_mul, Circle.norm_coe] at h4
    norm_num at h4
  have h2 := hG.apply_eq_of_preconnectedSpace ⟨0, le_rfl, zero_le_one⟩ ⟨1, zero_le_one, le_rfl⟩
  exact ((h0.unique hst (hW ⟨0, _⟩)).trans h2).trans ((hW ⟨1, _⟩).unique hst h1)

end MathlibExt.KhesinClosed
