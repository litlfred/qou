import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: a corner next to a fold line

For `0 ≤ l ≤ 1` let `Q l` be the part `0 ≤ x ≤ 1`, `0 ≤ w ≤ l + (1 - l) x` of the plane, so that `Q 1` is a square
and `Q 0` a triangle.

* `exists_corner`: there are homeomorphisms from `Q 1` to `Q l`, jointly continuous in `l`, that respect the
  place `x` on the top, are the identity on the side `x = 1`, and map the union of the side `x = 0` and the
  bottom onto the union of the side `x = 0` and the bottom.

The square and the triangle are filled by the segments with `τ` constant in
`(x, w) = (τ - u (1 - τ), l + (1 - l) τ - u)`, which begin on the top and end on the left or on the bottom.

Archimedean step: T3 `exists_corner`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **The square and the triangle, in a continuous family.** -/
theorem exists_corner : ∃ F G : ℝ × ℝ × ℝ → ℝ × ℝ,
    ContinuousOn F {y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 1) ∧ 0 ≤ y.2.2 ∧ y.2.2 ≤ 1} ∧
    ContinuousOn G {y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 1) ∧
      0 ≤ y.2.2 ∧ y.2.2 ≤ y.1 + (1 - y.1) * y.2.1} ∧
    ∀ l, 0 ≤ l → l ≤ 1 →
      (∀ x w, 0 ≤ x → x ≤ 1 → 0 ≤ w → w ≤ 1 → (0 ≤ (F (l, x, w)).1 ∧ (F (l, x, w)).1 ≤ 1) ∧
        (0 ≤ (F (l, x, w)).2 ∧ (F (l, x, w)).2 ≤ l + (1 - l) * (F (l, x, w)).1) ∧ G (l, F (l, x, w)) = (x, w) ∧
        (x = 0 ∨ w = 0 → (F (l, x, w)).1 = 0 ∨ (F (l, x, w)).2 = 0)) ∧
      (∀ x w, 0 ≤ x → x ≤ 1 → 0 ≤ w → w ≤ l + (1 - l) * x → (0 ≤ (G (l, x, w)).1 ∧ (G (l, x, w)).1 ≤ 1) ∧
        (0 ≤ (G (l, x, w)).2 ∧ (G (l, x, w)).2 ≤ 1) ∧ F (l, G (l, x, w)) = (x, w) ∧
        (x = 0 ∨ w = 0 → (G (l, x, w)).1 = 0 ∨ (G (l, x, w)).2 = 0)) ∧
      (∀ x, 0 ≤ x → x ≤ 1 → F (l, x, 1) = (x, l + (1 - l) * x)) ∧
      ∀ w, 0 ≤ w → w ≤ 1 → F (l, 1, w) = (1, w) := by
  let h : ℝ → ℝ → ℝ := fun l t => l + (1 - l) * t
  let U : ℝ → ℝ → ℝ := fun l t => min (h l t) (t / max (1 - t) (t / 2))
  have hm : ∀ t : ℝ, 0 < max (1 - t) (t / 2) := fun t => by
    rcases le_or_gt t 0 with ht | ht
    · exact lt_max_of_lt_left (by linarith)
    · exact lt_max_of_lt_right (by linarith)
  have hh : ∀ {l t : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ h l t ∧ h l t ≤ 1 ∧ t ≤ h l t := by
    intro l t a b a' b'
    have h1 := mul_nonneg (sub_nonneg.2 b) a'
    have h2 := mul_nonneg a (sub_nonneg.2 b')
    refine ⟨?_, ?_, ?_⟩ <;> · change _ ≤ _; simp only [h]; nlinarith
  -- The end of a segment is on the left or on the bottom.
  have hU : ∀ {l t : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ U l t ∧ U l t ≤ h l t ∧ U l t * (1 - t) ≤ t ∧
      (U l t = h l t ∨ U l t * (1 - t) = t) ∧ (U l t = 0 → t = 0) := by
    intro l t a b a' b'
    obtain ⟨h1, h2, h3⟩ := hh a b a' b'
    have q0 : 0 ≤ t / max (1 - t) (t / 2) := div_nonneg a' (hm t).le
    have e : max (1 - t) (t / 2) = 1 - t ∨ (1 - t < t / 2 ∧ t / max (1 - t) (t / 2) = 2) := by
      rcases le_or_gt (t / 2) (1 - t) with hc | hc
      · exact .inl (max_eq_left hc)
      · refine .inr ⟨hc, ?_⟩
        rw [max_eq_right hc.le]
        have : t ≠ 0 := by linarith
        field_simp
    refine ⟨le_min h1 q0, min_le_left _ _, ?_, ?_, fun h0 => ?_⟩
    · rcases e with e | ⟨e1, e2⟩
      · have := mul_le_mul_of_nonneg_right (min_le_right (h l t) (t / max (1 - t) (t / 2))) (sub_nonneg.2 b')
        refine this.trans (le_of_eq ?_)
        have hm' := hm t
        rw [e] at hm' ⊢
        exact div_mul_cancel₀ _ hm'.ne'
      · have h4 : U l t ≤ 1 := (min_le_left _ _).trans h2
        have := mul_le_mul_of_nonneg_right h4 (sub_nonneg.2 b')
        linarith
    · rcases min_choice (h l t) (t / max (1 - t) (t / 2)) with e' | e'
      · exact .inl e'
      · rcases e with e | ⟨e1, e2⟩
        · refine .inr ?_
          change min _ _ * _ = _
          have hm' := hm t
          rw [e', e]
          rw [e] at hm'
          exact div_mul_cancel₀ _ hm'.ne'
        · exact absurd (min_le_left (h l t) (t / max (1 - t) (t / 2))) (by rw [e', e2]; linarith)
    · rcases min_choice (h l t) (t / max (1 - t) (t / 2)) with e' | e'
      · have : h l t = 0 := by rw [← e']; exact h0
        linarith
      · have : t / max (1 - t) (t / 2) = 0 := by rw [← e']; exact h0
        exact (div_eq_zero_iff.1 this).resolve_right (hm t).ne'
  let s : ℝ → ℝ → ℝ → ℝ × ℝ := fun l t v => (t - (1 - v) * U l t * (1 - t), h l t - (1 - v) * U l t)
  have sm : ∀ {l t v : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ v → v ≤ 1 →
      (0 ≤ (s l t v).1 ∧ (s l t v).1 ≤ 1) ∧ 0 ≤ (s l t v).2 ∧ (s l t v).2 ≤ h l (s l t v).1 := by
    intro l t v a b a' b' a'' b''
    obtain ⟨u0, u1, u2, _, _⟩ := hU a b a' b'
    have k0 : 0 ≤ (1 - v) * U l t := mul_nonneg (by linarith) u0
    have k1 : (1 - v) * U l t ≤ U l t := mul_le_of_le_one_left u0 (by linarith)
    have k2 := mul_nonneg k0 (sub_nonneg.2 b')
    have k3 := mul_le_mul_of_nonneg_right k1 (sub_nonneg.2 b')
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · change 0 ≤ t - _; linarith
    · change t - _ ≤ 1; linarith
    · change 0 ≤ h l t - _; linarith
    · change l + (1 - l) * t - (1 - v) * U l t ≤ l + (1 - l) * (t - (1 - v) * U l t * (1 - t))
      have k4 : (1 - l) * (1 - t) ≤ 1 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left k4 k0]
  have sj : ∀ {l t v t' v' : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ t' → t' ≤ 1 → v ≤ 1 → v' ≤ 1 →
      s l t v = s l t' v' → t = t' ∧ (v = v' ∨ t = 0) := by
    intro l t v t' v' a b a1 b1 a2 b2 hv hv' e
    have e1 : t - (1 - v) * U l t * (1 - t) = t' - (1 - v') * U l t' * (1 - t') := congrArg Prod.fst e
    have e2 : l + (1 - l) * t - (1 - v) * U l t = l + (1 - l) * t' - (1 - v') * U l t' := congrArg Prod.snd e
    have key : ∀ {t t' u u' : ℝ}, 0 ≤ t → t < t' → t' ≤ 1 → 0 ≤ u → t - u * (1 - t) = t' - u' * (1 - t') →
        l + (1 - l) * t - u = l + (1 - l) * t' - u' → False := by
      intro t t' u u' h1 h2 h3 h4 h5 h6
      have e3 : u' = u + (1 - l) * (t' - t) := by linarith
      have e4 : (t' - t) * (1 + u - (1 - l) * (1 - t')) = 0 := by rw [e3] at h5; linarith
      have e5 : (1 - l) * (1 - t') ≤ 1 - t' := mul_le_of_le_one_left (by linarith) (by linarith)
      exact (mul_pos (sub_pos.2 h2) (by linarith)).ne' e4
    have u0 := (hU a b a1 b1).1
    have u0' := (hU a b a2 b2).1
    have tt : t = t' := by
      rcases lt_trichotomy t t' with h | h | h
      · exact (key a1 h b2 (mul_nonneg (by linarith) u0) e1 e2).elim
      · exact h
      · exact (key a2 h b1 (mul_nonneg (by linarith) u0') e1.symm e2.symm).elim
    subst tt
    refine ⟨rfl, ?_⟩
    have : (v - v') * U l t = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact .inl (by linarith)
    · exact .inr ((hU a b a1 b1).2.2.2.2 h)
  have ss : ∀ {l x w : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ x → x ≤ 1 → 0 ≤ w → w ≤ h l x →
      ∃ t v, (0 ≤ t ∧ t ≤ 1) ∧ (0 ≤ v ∧ v ≤ 1) ∧ s l t v = (x, w) := by
    intro l x w a b a1 b1 a2 b2
    have hc : ContinuousOn (fun t => t - (h l t - w) * (1 - t)) (Icc x 1) := by
      change ContinuousOn (fun t => t - (l + (1 - l) * t - w) * (1 - t)) _
      fun_prop
    obtain ⟨t, ⟨t1, t2⟩, ht⟩ := intermediate_value_Icc b1 hc (show x ∈ _ from
      ⟨by have := mul_nonneg (sub_nonneg.2 b2) (sub_nonneg.2 b1); linarith, by linarith⟩)
    dsimp only at ht
    have t0 : 0 ≤ t := a1.trans t1
    obtain ⟨u0, u1, u2, u3, u4⟩ := hU a b t0 t2
    have h1 : w ≤ h l t := b2.trans (by
      change l + _ ≤ l + _; have := mul_le_mul_of_nonneg_left t1 (sub_nonneg.2 b); linarith)
    have h2 : h l t - w ≤ U l t := by
      rcases u3 with e | e
      · rw [e]; linarith
      · rcases t2.eq_or_lt with e' | e'
        · rw [e', sub_self, mul_zero] at e; exact absurd e (by norm_num)
        · refine le_of_mul_le_mul_right ?_ (sub_pos.2 e')
          rw [e]; linarith
    rcases u0.eq_or_lt with e | e
    · refine ⟨t, 1, ⟨t0, t2⟩, ⟨zero_le_one, le_rfl⟩, ?_⟩
      have e3 : h l t = w := by linarith
      change (t - (1 - 1) * U l t * (1 - t), h l t - (1 - 1) * U l t) = _
      rw [e3, sub_self, zero_mul] at ht
      rw [sub_self, zero_mul, zero_mul, e3, ht, sub_zero]
    · refine ⟨t, 1 - (h l t - w) / U l t, ⟨t0, t2⟩, ⟨?_, ?_⟩, ?_⟩
      · have := (div_le_one e).2 h2; linarith
      · have := div_nonneg (sub_nonneg.2 h1) u0; linarith
      · change (t - (1 - (1 - _)) * U l t * (1 - t), h l t - (1 - (1 - _)) * U l t) = _
        rw [sub_sub_cancel, div_mul_cancel₀ _ e.ne', ht, sub_sub_cancel]
  -- The bottom and the left side are the ends of the segments.
  have sb : ∀ {l t v : ℝ}, 0 ≤ l → l ≤ 1 → 0 ≤ t → t ≤ 1 → 0 ≤ v → v ≤ 1 →
      ((s l t v).1 = 0 ∨ (s l t v).2 = 0 ↔ v = 0 ∨ t = 0) := by
    intro l t v a b a1 b1 a2 b2
    obtain ⟨u0, u1, u2, u3, u4⟩ := hU a b a1 b1
    constructor
    · intro e
      by_contra hc
      obtain ⟨v0, t0⟩ := not_or.1 hc
      have up : 0 < U l t := u0.lt_of_ne fun e => t0 (u4 e.symm)
      have vp : 0 < v := a2.lt_of_ne (Ne.symm v0)
      have tp : 0 < t := a1.lt_of_ne (Ne.symm t0)
      rcases e with e | e
      · change t - (1 - v) * U l t * (1 - t) = 0 at e
        rcases b1.eq_or_lt with e' | e'
        · rw [e', sub_self, mul_zero] at e; linarith
        · have := mul_pos (mul_pos vp up) (sub_pos.2 e'); nlinarith
      · change h l t - (1 - v) * U l t = 0 at e
        have := mul_pos vp up; nlinarith
    · rintro (rfl | rfl)
      · rcases u3 with e | e
        · right; change h l t - (1 - 0) * U l t = 0; rw [e]; ring
        · left; change t - (1 - 0) * U l t * (1 - t) = 0; rw [sub_zero, one_mul, e, sub_self]
      · left
        have : U l 0 = 0 := le_antisymm (by linarith) u0
        change 0 - (1 - v) * U l 0 * (1 - 0) = 0
        rw [this]; ring
  let P : Set (ℝ × ℝ × ℝ) := Icc 0 1 ×ˢ (Icc 0 1 ×ˢ Icc 0 1)
  have hP : IsCompact P := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have cU : Continuous fun y : ℝ × ℝ × ℝ => U y.1 y.2.1 := by
    refine Continuous.min (by change Continuous fun y : ℝ × ℝ × ℝ => y.1 + (1 - y.1) * y.2.1; fun_prop) ?_
    exact (by fun_prop : Continuous fun y : ℝ × ℝ × ℝ => y.2.1).div₀ (by fun_prop) fun y => (hm _).ne'
  have cs : Continuous fun y : ℝ × ℝ × ℝ => s y.1 y.2.1 y.2.2 := by
    refine Continuous.prodMk ?_ ?_
    · change Continuous fun y : ℝ × ℝ × ℝ => y.2.1 - (1 - y.2.2) * U y.1 y.2.1 * (1 - y.2.1)
      exact (continuous_fst.comp continuous_snd).sub (((continuous_const.sub (continuous_snd.comp
        continuous_snd)).mul cU).mul (continuous_const.sub (continuous_fst.comp continuous_snd)))
    · change Continuous fun y : ℝ × ℝ × ℝ => (y.1 + (1 - y.1) * y.2.1) - (1 - y.2.2) * U y.1 y.2.1
      exact (continuous_fst.add ((continuous_const.sub continuous_fst).mul (continuous_fst.comp
        continuous_snd))).sub ((continuous_const.sub (continuous_snd.comp continuous_snd)).mul cU)
  have cs₁ : Continuous fun y : ℝ × ℝ × ℝ => s 1 y.2.1 y.2.2 :=
    cs.comp (by fun_prop : Continuous fun y : ℝ × ℝ × ℝ => ((1 : ℝ), y.2.1, y.2.2))
  -- A map that is given on the image of a compact set.
  have desc : ∀ f g : ℝ × ℝ × ℝ → ℝ × ℝ, Continuous f → Continuous g →
      (∀ y ∈ P, ∀ y' ∈ P, y.1 = y'.1 → f y = f y' → g y = g y') →
      ∃ F : ℝ × ℝ × ℝ → ℝ × ℝ, (∀ y ∈ P, F (y.1, f y) = g y) ∧ ContinuousOn F ((fun y => (y.1, f y)) '' P) := by
    intro f g cf cg H
    have : ∀ x : ℝ × ℝ × ℝ, ∃ z, ∀ y ∈ P, (y.1, f y) = x → g y = z := fun x => by
      by_cases hx : ∃ y ∈ P, (y.1, f y) = x
      · obtain ⟨y, hy, rfl⟩ := hx
        exact ⟨g y, fun y' hy' e => H _ hy' _ hy (congrArg (fun x => x.1) e) (congrArg (fun x => x.2) e)⟩
      · exact ⟨0, fun y hy e => absurd ⟨y, hy, e⟩ hx⟩
    choose F hF using this
    refine ⟨F, fun y hy => (hF _ y hy rfl).symm, continuousOn_iff_isClosed.2 fun D hD => ?_⟩
    refine ⟨(fun y => (y.1, f y)) '' (P ∩ g ⁻¹' D),
      ((hP.inter_right (hD.preimage cg)).image (continuous_fst.prodMk cf)).isClosed, ?_⟩
    ext x
    constructor
    · rintro ⟨h1, y, hy, rfl⟩
      exact ⟨⟨y, ⟨hy, by change g y ∈ D; rw [hF _ y hy rfl]; exact h1⟩, rfl⟩, y, hy, rfl⟩
    · rintro ⟨⟨y, ⟨hy, h1⟩, rfl⟩, h2⟩
      exact ⟨by change F _ ∈ D; rw [← hF _ y hy rfl]; exact h1, h2⟩
  have mP : ∀ {y : ℝ × ℝ × ℝ}, y ∈ P ↔ (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 1) ∧ 0 ≤ y.2.2 ∧ y.2.2 ≤ 1 :=
    Iff.rfl
  have H1 : ∀ t : ℝ, h 1 t = 1 := fun t => by simp only [h]; ring
  have collapse : ∀ {l v v' : ℝ}, 0 ≤ l → l ≤ 1 → s l 0 v = s l 0 v' := by
    intro l v v' a b
    obtain ⟨u0, _, u2, _, _⟩ := hU a b le_rfl zero_le_one
    have : U l 0 = 0 := le_antisymm (by linarith) u0
    change (_ - _ * U l 0 * _, _ - _ * U l 0) = (_ - _ * U l 0 * _, _ - _ * U l 0)
    rw [this]; simp only [mul_zero, zero_mul]
  obtain ⟨F, F1, F2⟩ := desc (fun y => s 1 y.2.1 y.2.2) (fun y => s y.1 y.2.1 y.2.2) cs₁ cs (by
    rintro ⟨l, t, v⟩ ⟨⟨a, b⟩, ⟨a1, b1⟩, a2, b2⟩ ⟨l', t', v'⟩ ⟨_, ⟨a3, b3⟩, a4, b4⟩ e e'
    dsimp only at *
    subst e
    obtain ⟨rfl, rfl | rfl⟩ := sj zero_le_one le_rfl a1 b1 a3 b3 b2 b4 e'
    · rfl
    · exact collapse a b)
  obtain ⟨G, G1, G2⟩ := desc (fun y => s y.1 y.2.1 y.2.2) (fun y => s 1 y.2.1 y.2.2) cs cs₁ (by
    rintro ⟨l, t, v⟩ ⟨⟨a, b⟩, ⟨a1, b1⟩, a2, b2⟩ ⟨l', t', v'⟩ ⟨_, ⟨a3, b3⟩, a4, b4⟩ e e'
    dsimp only at *
    subst e
    obtain ⟨rfl, rfl | rfl⟩ := sj a b a1 b1 a3 b3 b2 b4 e'
    · rfl
    · exact collapse zero_le_one le_rfl)
  refine ⟨F, G, F2.mono ?_, G2.mono ?_, fun l a b => ⟨?_, ?_, ?_, ?_⟩⟩
  · rintro ⟨l, x, w⟩ ⟨hl, ⟨a, b⟩, a', b'⟩
    obtain ⟨t, v, ht, hv, e⟩ := ss zero_le_one le_rfl a b a' (by rw [H1]; exact b')
    exact ⟨(l, t, v), ⟨hl, ht, hv⟩, Prod.ext rfl e⟩
  · rintro ⟨l, x, w⟩ ⟨hl, ⟨a, b⟩, a', b'⟩
    obtain ⟨t, v, ht, hv, e⟩ := ss hl.1 hl.2 a b a' b'
    exact ⟨(l, t, v), ⟨hl, ht, hv⟩, Prod.ext rfl e⟩
  · intro x w a1 b1 a2 b2
    obtain ⟨t, v, ht, hv, e⟩ := ss zero_le_one le_rfl a1 b1 a2 (by rw [H1]; exact b2)
    have e1 : F (l, x, w) = s l t v := by rw [← e]; exact F1 (l, t, v) ⟨⟨a, b⟩, ht, hv⟩
    rw [e1]
    refine ⟨(sm a b ht.1 ht.2 hv.1 hv.2).1, (sm a b ht.1 ht.2 hv.1 hv.2).2, ?_, fun h0 => ?_⟩
    · rw [← e]; exact G1 (l, t, v) ⟨⟨a, b⟩, ht, hv⟩
    · refine (sb a b ht.1 ht.2 hv.1 hv.2).2 ((sb zero_le_one le_rfl ht.1 ht.2 hv.1 hv.2).1 ?_)
      rw [e]; exact h0
  · intro x w a1 b1 a2 b2
    obtain ⟨t, v, ht, hv, e⟩ := ss a b a1 b1 a2 b2
    have e1 : G (l, x, w) = s 1 t v := by rw [← e]; exact G1 (l, t, v) ⟨⟨a, b⟩, ht, hv⟩
    have := sm zero_le_one le_rfl ht.1 ht.2 hv.1 hv.2
    rw [H1] at this
    rw [e1]
    refine ⟨this.1, this.2, ?_, fun h0 => ?_⟩
    · rw [← e]; exact F1 (l, t, v) ⟨⟨a, b⟩, ht, hv⟩
    · refine (sb zero_le_one le_rfl ht.1 ht.2 hv.1 hv.2).2 ((sb a b ht.1 ht.2 hv.1 hv.2).1 ?_)
      rw [e]; exact h0
  · intro x a1 b1
    have e : ∀ l, s l x 1 = (x, h l x) := fun l => by
      change (x - (1 - 1) * _ * _, h l x - (1 - 1) * _) = _
      rw [sub_self, zero_mul, zero_mul, sub_zero, sub_zero]
    have := F1 (l, x, 1) ⟨⟨a, b⟩, ⟨a1, b1⟩, zero_le_one, le_rfl⟩
    dsimp only at this
    rwa [e, e, H1] at this
  · intro w a1 b1
    have e : ∀ l, 0 ≤ l → l ≤ 1 → s l 1 w = (1, w) := fun l a b => by
      have e1 : h l 1 = 1 := by simp only [h]; ring
      obtain ⟨_, _, _, u3, _⟩ := hU a b zero_le_one le_rfl
      have e2 : U l 1 = 1 := by
        rcases u3 with e | e
        · rw [e, e1]
        · rw [sub_self, mul_zero] at e; exact absurd e (by norm_num)
      change (1 - (1 - w) * U l 1 * (1 - 1), h l 1 - (1 - w) * U l 1) = _
      rw [e1, e2, sub_self, mul_zero, sub_zero, mul_one, sub_sub_cancel]
    have := F1 (l, 1, w) ⟨⟨a, b⟩, ⟨zero_le_one, le_rfl⟩, a1, b1⟩
    dsimp only at this
    rwa [e l a b, e 1 zero_le_one le_rfl] at this

end QOU.Core.SimplexGluing
