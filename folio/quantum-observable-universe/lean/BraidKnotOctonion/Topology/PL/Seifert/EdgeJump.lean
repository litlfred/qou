/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.TrianglePotential

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The obstruction to a potential at the interior edges

The paths of a colouring in two triangles with a common edge `e` collect different values up to that edge. The difference `kappa e` does
not depend on the point of the edge (`EdgeData.kappa_spec`), because a strand that crosses above the edge has the same colour at the same
level on both sides. So the values of the triangles can be shifted to a potential on the surface if and only if `kappa` is a difference of
constants (`EdgeData.potential`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram Sheets Strands

/-- **The interior edges** of the surface over the plane: the edge `e` runs from `u e` to `w e` between the triangles `l e` and `r e`. -/
structure EdgeData {τ V : Type*} (S : Sheets τ (V × Bool)) (E : Type*) where
  /-- The triangle on one side. -/
  l : E → τ
  /-- The triangle on the other side. -/
  r : E → τ
  /-- One end. -/
  u : E → ℝ × ℝ
  /-- The other end. -/
  w : E → ℝ × ℝ
  edge : ∀ x T₀ T₁, S.edge x T₀ T₁ → ∃ e, x ∈ openSegment ℝ (u e) (w e) ∧ T₀ = l e ∧ T₁ = r e
  interior : ∀ e, ∀ x ∈ openSegment ℝ (u e) (w e), x ∉ S.Z → S.Interior x (l e) (r e)
  ne : ∀ e, u e ≠ w e
  mem_closure : ∀ e, ∀ x ∈ openSegment ℝ (u e) (w e), x ∈ closure (S.R (l e)) ∧ x ∈ closure (S.R (r e))
  node : ∀ e, ∀ x ∈ openSegment ℝ (u e) (w e), ∀ f, x ∈ segment ℝ (S.t f) (S.h f) →
    x ∈ openSegment ℝ (S.t f) (S.h f) ∧ side (S.t f) (S.h f) (u e) ≠ 0
  abv_eq : ∀ e, ∀ x ∈ openSegment ℝ (u e) (w e), ∀ f, x ∈ segment ℝ (S.t f) (S.h f) → S.abv f (l e) = S.abv f (r e)
  pass : ∀ e, ∀ x ∈ openSegment ℝ (u e) (w e), ∀ f, x ∈ segment ℝ (S.t f) (S.h f) → S.abv f (l e) = true → ∀ O ∈ nhds x,
    (∃ z ∈ O, z ∈ openSegment ℝ (S.t f) (S.h f) ∧ z ∈ S.R (l e)) ∧ ∃ z ∈ O, z ∈ openSegment ℝ (S.t f) (S.h f) ∧ z ∈ S.R (r e)

namespace EdgeData

variable {τ V X F E : Type*} {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool} (D : EdgeData S E)

/-- Near each point of the edge there are points of it off the exceptional points, on each side of a strand. -/
lemma exists_near (e : E) {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (D.u e) (D.w e)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds x) :
    ∃ y ∈ O, ∃ y' ∈ O, y ∈ openSegment ℝ (D.u e) (D.w e) ∧ y' ∈ openSegment ℝ (D.u e) (D.w e) ∧ y ∉ S.Z ∧ y' ∉ S.Z ∧
      ∀ a b : ℝ × ℝ, side a b x = 0 → side a b (D.u e) ≠ 0 → 0 < side a b (D.u e) * side a b y ∧ side a b (D.u e) * side a b y' < 0 := by
  obtain ⟨s, t, hs, ht, hst, hxe⟩ := hx
  obtain rfl : s = 1 - t := by linarith
  set α := D.u e - D.w e with hα
  have hα0 : α ≠ 0 := sub_ne_zero.2 (D.ne e)
  have hx' : x = D.w e + (1 - t) • α := by rw [← hxe, hα]; module
  have hZ : (S.Z \ {x})ᶜ ∈ nhds x := (S.hZ.subset diff_subset).isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hO hZ)
  have hα' : 0 < ‖α‖ := norm_pos_iff.2 hα0
  set b := min (min (t / 2) ((1 - t) / 2)) (r / (2 * ‖α‖)) with hbd
  have hb0 : 0 < b := lt_min (lt_min (by linarith) (by linarith)) (by positivity)
  have hbt : b < t := ((min_le_left _ _).trans (min_le_left _ _)).trans_lt (by linarith)
  have hbs : b < 1 - t := ((min_le_left _ _).trans (min_le_right _ _)).trans_lt (by linarith)
  have hbr : b * ‖α‖ < r := by
    calc b * ‖α‖ ≤ r / (2 * ‖α‖) * ‖α‖ := mul_le_mul_of_nonneg_right (min_le_right _ _) hα'.le
      _ = r / 2 := by rw [div_mul_eq_mul_div, mul_div_mul_right _ _ hα'.ne']
      _ < r := by linarith
  have key : ∀ v : ℝ, |v| = b → x + v • α ∈ O ∧ x + v • α ∈ openSegment ℝ (D.u e) (D.w e) ∧ x + v • α ∉ S.Z := by
    intro v hv
    have hv0 : v ≠ 0 := fun h => by rw [h, abs_zero] at hv; exact hb0.ne hv
    have hm : x + v • α ∈ Metric.ball x r := by
      rwa [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, hv]
    refine ⟨(hb hm).1, ⟨1 - t + v, t - v, ?_, ?_, by ring, by rw [hx', hα]; module⟩, fun h => (hb hm).2 ⟨h, fun h' => ?_⟩⟩
    · have := neg_abs_le v; linarith
    · have := le_abs_self v; linarith
    · exact (smul_ne_zero hv0 hα0) (add_eq_left.1 h')
  obtain ⟨k1, k2, k3⟩ := key b (abs_of_pos hb0)
  obtain ⟨l1, l2, l3⟩ := key (-b) (by rw [abs_neg, abs_of_pos hb0])
  refine ⟨_, k1, _, l1, k2, l2, k3, l3, fun p q h0 h1 => ?_⟩
  have hd : side p q (D.u e) = t * (side p q (x + α) - side p q x) := by
    have : D.u e = x + t • α := by rw [hx', hα]; module
    rw [this, side_smul_add, h0, zero_add]
  have h2 : 0 < side p q (D.u e) ^ 2 := by positivity
  rw [side_smul_add, side_smul_add, h0, zero_add, zero_add]
  rw [hd, h0, sub_zero] at h2 ⊢
  generalize side p q (x + α) = d at h2 ⊢
  have h3 : 0 < t * d ^ 2 := by nlinarith
  constructor <;> nlinarith

variable (H : Strands S σ a c ε) [Fintype V] [Fintype τ] [DecidableEq τ] [AddCommGroup F] {y : V → ℤ → F}

include D in
/-- **A strand above an interior edge has the same level on both sides.** -/
lemma lvlAt_eq (e : E) {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (D.u e) (D.w e)) {f : V × Bool} (hf : x ∈ segment ℝ (S.t f) (S.h f))
    (ha : S.abv f (D.l e) = true) : H.lvlAt (D.l e) f = H.lvlAt (D.r e) f := by
  obtain ⟨hf', hne⟩ := D.node e x hx f hf
  obtain ⟨ρ, hρ, -, ht, hh, hg⟩ := H.exists_ball hf' Filter.univ_mem
  have hball := Metric.ball_mem_nhds x hρ
  -- a point of the edge on the left of the strand
  obtain ⟨p, hp, hpe, hpZ, hps⟩ : ∃ p ∈ Metric.ball x ρ, p ∈ openSegment ℝ (D.u e) (D.w e) ∧ p ∉ S.Z ∧ 0 < side (S.t f) (S.h f) p := by
    obtain ⟨p, h1, p', h2, h3, h4, h5, h6, h7⟩ := D.exists_near e hx hball
    obtain ⟨h7, h8⟩ := h7 (S.t f) (S.h f) (side_of_mem hf) hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨p', h2, h4, h6, by nlinarith⟩
    · exact ⟨p, h1, h3, h5, by nlinarith⟩
  have hopen : IsOpen {p | 0 < side (S.t f) (S.h f) p} := by unfold side; exact isOpen_lt (by fun_prop) (by fun_prop)
  have hI := D.interior e p hpe hpZ
  obtain ⟨m, m0, m1⟩ := lvl_pair (H.pic p hpZ).1 hI
  obtain ⟨c0, c1⟩ := D.mem_closure e p hpe
  have near : ∀ T, p ∈ closure (S.R T) → (S.Ev p fun y => y ∈ S.R T → S.lvl T y = m) →
      (∃ z ∈ Metric.ball x ρ, z ∈ openSegment ℝ (S.t f) (S.h f) ∧ z ∈ S.R T) → S.abv f T = true → H.lvlAt T f = m := by
    intro T hc hm hz hT
    obtain ⟨O, hO1, hO2, hO3⟩ := eventually_nhds_iff.1 hm
    obtain ⟨q, hq, hqR⟩ := mem_closure_iff_nhds.1 hc _ (((Metric.isOpen_ball.inter hopen).inter hO2).mem_nhds ⟨⟨hp, hps⟩, hO3⟩)
    obtain ⟨q', hq', hqW⟩ := S.hW.exists_near ((((Metric.isOpen_ball.inter hopen).inter hO2).inter (S.isOpen T)).mem_nhds ⟨hq, hqR⟩)
    obtain ⟨z, hz1, hz2, hz3⟩ := hz
    obtain ⟨b, hb, -, -, -, -, h1, -⟩ := H.exists_beside' hz2 ((Metric.isOpen_ball.inter (S.isOpen T)).mem_nhds ⟨hz1, hz3⟩)
    have h2 : Beside S.t S.h (Above S T) (S.R T) 1 f b := h1.mono inter_subset_right (subset_univ _)
    rw [← H.lvlAt_eq h2, ← hO1 _ hq'.1.2 hqW hq'.2, ← H.lev_eq hq'.2 hqW]
    exact H.lev_free hb.2 hq'.2 (H.free_ball hg hb.1 hq'.1.1.1 h1.2.1 (by rw [one_mul]; exact hq'.1.1.2) _)
  obtain ⟨z0, z1⟩ := D.pass e x hx f hf ha _ hball
  rw [near _ c0 m0 z0 ha, near _ c1 m1 z1 ((D.abv_eq e x hx f hf).symm.trans ha)]

/-- The difference of the values collected in the two triangles, from the points `b (l e)` and `b (r e)` to `p` and `p'`. -/
noncomputable def diff (b : τ → ℝ × ℝ) (y : V → ℤ → F) (e : E) (p p' : ℝ × ℝ) : F :=
  H.omega (D.l e) y (b (D.l e)) p - H.omega (D.r e) y (b (D.r e)) p'

/-- The difference has the value `d` near the point `x`. -/
def Val (b : τ → ℝ × ℝ) (y : V → ℤ → F) (e : E) (x : ℝ × ℝ) (d : F) : Prop :=
  ∃ O ∈ nhds x, ∀ p ∈ O, ∀ p' ∈ O, p ∈ S.R (D.l e) → p' ∈ S.R (D.r e) → D.diff H b y e p p' = d

variable {b : τ → ℝ × ℝ}

lemma Val.unique {e : E} {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (D.u e) (D.w e)) {d d' : F} (h : D.Val H b y e x d) (h' : D.Val H b y e x d') :
    d = d' := by
  obtain ⟨O, hO, h⟩ := h
  obtain ⟨O', hO', h'⟩ := h'
  obtain ⟨c0, c1⟩ := D.mem_closure e x hx
  obtain ⟨p, hp, hpR⟩ := mem_closure_iff_nhds.1 c0 _ (Filter.inter_mem hO hO')
  obtain ⟨q, hq, hqR⟩ := mem_closure_iff_nhds.1 c1 _ (Filter.inter_mem hO hO')
  exact (h p hp.1 q hq.1 hpR hqR).symm.trans (h' p hp.2 q hq.2 hpR hqR)

/-- **The difference is constant along the edge near each of its points.** -/
lemma val_near (hy : IsCol σ a c ε y) (hb : ∀ T, b T ∈ S.R T) (e : E) {z : ℝ × ℝ} (hz : z ∈ openSegment ℝ (D.u e) (D.w e)) :
    ∃ O ∈ nhds z, IsOpen O ∧ ∃ d, ∀ x ∈ O, x ∈ openSegment ℝ (D.u e) (D.w e) → x ∉ S.Z → D.Val H b y e x d := by
  obtain ⟨c0, c1⟩ := D.mem_closure e z hz
  by_cases hs : ∃ f, z ∈ segment ℝ (S.t f) (S.h f) ∧ S.abv f (D.l e) = true
  · obtain ⟨f, hf, ha⟩ := hs
    obtain ⟨hf', hne⟩ := D.node e z hz f hf
    obtain ⟨ρ, hρ, -, ht, hh, hg⟩ := H.exists_ball hf' Filter.univ_mem
    have hball := Metric.ball_mem_nhds z hρ
    have hl := D.lvlAt_eq H e hz hf ha
    have ha' : S.abv f (D.r e) = true := (D.abv_eq e z hz f hf).symm.trans ha
    have hval : H.val (D.l e) y f = H.val (D.r e) y f := by unfold val; rw [if_pos ha, if_pos ha', hl]
    have o1 : ∀ s : ℝ, IsOpen {p | 0 < s * side (S.t f) (S.h f) p} := fun s => by
      unfold side; exact isOpen_lt (by fun_prop) (by fun_prop)
    -- a point of the edge on the left of the strand, and points of the triangles near it
    obtain ⟨p, hp, hpe, hps⟩ : ∃ p ∈ Metric.ball z ρ, p ∈ openSegment ℝ (D.u e) (D.w e) ∧ 0 < 1 * side (S.t f) (S.h f) p := by
      obtain ⟨p, h1, p', h2, h3, h4, h5, h6, h7⟩ := D.exists_near e hz hball
      obtain ⟨h7, h8⟩ := h7 (S.t f) (S.h f) (side_of_mem hf) hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact ⟨p', h2, h4, by nlinarith⟩
      · exact ⟨p, h1, h3, by nlinarith⟩
    obtain ⟨k0, k1⟩ := D.mem_closure e p hpe
    obtain ⟨p₀, hp₀, hp₀R⟩ := mem_closure_iff_nhds.1 k0 _ ((Metric.isOpen_ball.inter (o1 1)).mem_nhds ⟨hp, hps⟩)
    obtain ⟨p₁, hp₁, hp₁R⟩ := mem_closure_iff_nhds.1 k1 _ ((Metric.isOpen_ball.inter (o1 1)).mem_nhds ⟨hp, hps⟩)
    refine ⟨_, hball, Metric.isOpen_ball, D.diff H b y e p₀ p₁, fun x hx hxe hxZ => ?_⟩
    have hxs : side (S.t f) (S.h f) x ≠ 0 := fun h => by
      -- the edge meets the line of the strand only once
      obtain ⟨s, t, hs, ht, hst, hz'⟩ := hz
      obtain ⟨s', t', hs', ht', hst', hx'⟩ := hxe
      have e1 : s * side (S.t f) (S.h f) (D.u e) + t * side (S.t f) (S.h f) (D.w e) = 0 := by
        rw [← side_add_smul _ _ _ _ hst, hz']; exact side_of_mem hf
      have e2 : s' * side (S.t f) (S.h f) (D.u e) + t' * side (S.t f) (S.h f) (D.w e) = 0 := by
        rw [← side_add_smul _ _ _ _ hst', hx', h]
      have e3 : (s * t' - s' * t) * side (S.t f) (S.h f) (D.u e) = 0 := by linear_combination t' * e1 - t * e2
      have e4 := (mul_eq_zero.1 e3).resolve_right hne
      have e5 : s = s' := by
        have h1 : t = 1 - s := by linarith
        have h2 : t' = 1 - s' := by linarith
        rw [h1, h2] at e4; linarith
      have e6 : t = t' := by linarith
      rw [← e5, ← e6, hz'] at hx'
      rw [← hx'] at hxZ
      exact (D.interior e z ⟨s, t, hs, ht, hst, hz'⟩ hxZ).off f hf
    rcases lt_or_gt_of_ne hxs with h | h
    · refine ⟨_, (Metric.isOpen_ball.inter (o1 (-1))).mem_nhds ⟨hx, by simp only [mem_setOf_eq]; linarith⟩, fun q hq q' hq' hqR hqR' => ?_⟩
      have h1 : side (S.t f) (S.h f) q < 0 := by have := hq.2; simp only [mem_setOf_eq] at this; linarith
      have h2 : side (S.t f) (S.h f) q' < 0 := by have := hq'.2; simp only [mem_setOf_eq] at this; linarith
      have h3 : 0 < side (S.t f) (S.h f) p₀ := by have := hp₀.2; simp only [mem_setOf_eq] at this; linarith
      have h4 : 0 < side (S.t f) (S.h f) p₁ := by have := hp₁.2; simp only [mem_setOf_eq] at this; linarith
      unfold diff
      rw [H.omega_add hy (hb _) hp₀R hqR, H.omega_add hy (hb _) hp₁R hqR', H.omega_ball hf' ht hh hg _ hp₀.1 hq.1 h3 h1,
        H.omega_ball hf' ht hh hg _ hp₁.1 hq'.1 h4 h2, hval]
      abel
    · refine ⟨_, (Metric.isOpen_ball.inter (o1 1)).mem_nhds ⟨hx, by simp only [mem_setOf_eq]; linarith⟩, fun q hq q' hq' hqR hqR' => ?_⟩
      unfold diff
      rw [H.omega_add hy (hb _) hp₀R hqR, H.omega_add hy (hb _) hp₁R hqR', H.omega_free (H.free_ball hg hp₀.1 hq.1 hp₀.2 hq.2 _),
        H.omega_free (H.free_ball hg hp₁.1 hq'.1 hp₁.2 hq'.2 _), add_zero, add_zero]
  · have h0 : ∀ f ∈ Above S (D.l e), z ∉ segment ℝ (S.t f) (S.h f) := fun f hf h => hs ⟨f, h, hf⟩
    have h1 : ∀ f ∈ Above S (D.r e), z ∉ segment ℝ (S.t f) (S.h f) := fun f hf h => hs ⟨f, h, (D.abv_eq e z hz f h).trans hf⟩
    obtain ⟨ρ, hρ, -, f0⟩ := H.exists_free h0 Filter.univ_mem
    obtain ⟨ρ', hρ', hsub, f1⟩ := H.exists_free h1 (Metric.ball_mem_nhds z hρ)
    have hball := Metric.ball_mem_nhds z hρ'
    obtain ⟨p₀, hp₀, hp₀R⟩ := mem_closure_iff_nhds.1 c0 _ hball
    obtain ⟨p₁, hp₁, hp₁R⟩ := mem_closure_iff_nhds.1 c1 _ hball
    refine ⟨_, hball, Metric.isOpen_ball, D.diff H b y e p₀ p₁, fun x hx _ _ => ⟨_, Metric.isOpen_ball.mem_nhds hx, fun q hq q' hq' hqR hqR' => ?_⟩⟩
    unfold diff
    rw [H.omega_add hy (hb _) hp₀R hqR, H.omega_add hy (hb _) hp₁R hqR', H.omega_free (f0 _ (hsub hp₀) _ (hsub hq)),
      H.omega_free (f1 _ hp₁ _ hq'), add_zero, add_zero]

/-- **The difference has one value along the edge.** -/
lemma val_const (hy : IsCol σ a c ε y) (hb : ∀ T, b T ∈ S.R T) (e : E) {x x' : ℝ × ℝ} (hx : x ∈ openSegment ℝ (D.u e) (D.w e))
    (hx' : x' ∈ openSegment ℝ (D.u e) (D.w e)) (hxZ : x ∉ S.Z) (hxZ' : x' ∉ S.Z) {d : F} (h : D.Val H b y e x d) : D.Val H b y e x' d := by
  let P : F → ℝ × ℝ → Prop := fun d z => ∃ O ∈ nhds z, IsOpen O ∧ ∀ x ∈ O, x ∈ openSegment ℝ (D.u e) (D.w e) → x ∉ S.Z → D.Val H b y e x d
  have op : ∀ d, IsOpen {z | P d z} := fun d => isOpen_iff_mem_nhds.2 fun z ⟨O, h1, h2, h3⟩ =>
    Filter.mem_of_superset h1 fun z' hz' => ⟨O, h2.mem_nhds hz', h2, h3⟩
  have o2 : IsOpen {z | ∃ d', d' ≠ d ∧ P d' z} := by
    have : {z | ∃ d', d' ≠ d ∧ P d' z} = ⋃ d', ⋃ _ : d' ≠ d, {z | P d' z} := by ext z; simp
    rw [this]; exact isOpen_iUnion fun d => isOpen_iUnion fun _ => op d
  have ex : ∀ z ∈ openSegment ℝ (D.u e) (D.w e), ∃ d, P d z := fun z hz => by
    obtain ⟨O, h1, h2, d, h3⟩ := D.val_near H hy hb e hz
    exact ⟨d, O, h1, h2, h3⟩
  have loc : ∀ {z d}, z ∉ S.Z → z ∈ openSegment ℝ (D.u e) (D.w e) → P d z → D.Val H b y e z d := fun hZ hz ⟨O, h1, _, h3⟩ =>
    h3 _ (mem_of_mem_nhds h1) hz hZ
  obtain ⟨d₀, hd₀⟩ := ex x hx
  obtain rfl : d = d₀ := h.unique D H hx (loc hxZ hx hd₀)
  obtain ⟨d', hd'⟩ := ex x' hx'
  by_cases hdd : d' = d
  · rw [← hdd]; exact loc hxZ' hx' hd'
  obtain ⟨z, hz, ⟨O, h1, h2, h3⟩, d'', hne, O', h1', h2', h3'⟩ := (convex_openSegment (𝕜 := ℝ) (D.u e) (D.w e)).isPreconnected _ _ (op d) o2
    (fun z hz => by
      obtain ⟨d₁, h₁⟩ := ex z hz
      by_cases h : d₁ = d
      · exact Or.inl (h ▸ h₁)
      · exact Or.inr ⟨d₁, h, h₁⟩) ⟨x, hx, hd₀⟩ ⟨x', hx', d', hdd, hd'⟩
  obtain ⟨p, hp, -, -, hpe, -, hpZ, -⟩ := D.exists_near e hz (Filter.inter_mem h1 h1')
  exact absurd ((h3 p hp.1 hpe hpZ).unique D H hpe (h3' p hp.2 hpe hpZ)).symm hne

/-- The difference near one point of the edge, read off at two points that do not depend on the colouring. -/
lemma exists_kappa (hb : ∀ T, b T ∈ S.R T) (e : E) : ∃ x ∈ openSegment ℝ (D.u e) (D.w e), x ∉ S.Z ∧ ∃ p p' : ℝ × ℝ,
    ∀ y : V → ℤ → F, IsCol σ a c ε y → D.Val H b y e x (D.diff H b y e p p') := by
  obtain ⟨z, hz⟩ : (openSegment ℝ (D.u e) (D.w e)).Nonempty := ⟨(1 / 2 : ℝ) • D.u e + (1 / 2 : ℝ) • D.w e, 1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩
  obtain ⟨x, -, -, -, hx, -, hxZ, -⟩ := D.exists_near e hz Filter.univ_mem
  have hoff := (D.interior e x hx hxZ).off
  obtain ⟨c0, c1⟩ := D.mem_closure e x hx
  obtain ⟨ρ, hρ, -, f0⟩ := H.exists_free (T := D.l e) (fun f _ => hoff f) (Filter.univ_mem (f := nhds x))
  obtain ⟨ρ', hρ', hsub, f1⟩ := H.exists_free (T := D.r e) (fun f _ => hoff f) (Metric.ball_mem_nhds x hρ)
  have hball := Metric.ball_mem_nhds x hρ'
  obtain ⟨p₀, hp₀, hp₀R⟩ := mem_closure_iff_nhds.1 c0 _ hball
  obtain ⟨p₁, hp₁, hp₁R⟩ := mem_closure_iff_nhds.1 c1 _ hball
  refine ⟨x, hx, hxZ, p₀, p₁, fun y hy => ⟨_, hball, fun q hq q' hq' hqR hqR' => ?_⟩⟩
  unfold diff
  rw [H.omega_add hy (hb _) hp₀R hqR, H.omega_add hy (hb _) hp₁R hqR', H.omega_free (f0 _ (hsub hp₀) _ (hsub hq)),
    H.omega_free (f1 _ hp₁ _ hq'), add_zero, add_zero]

omit D in
/-- The value on a triangle: what the path from the base point collects, and a constant. -/
noncomputable def pot (b : τ → ℝ × ℝ) (y : V → ℤ → F) (h : τ → F) (T : τ) (p : ℝ × ℝ) : F := H.omega T y (b T) p + h T

omit D in
lemma pot_const (hy : IsCol σ a c ε y) (hb : ∀ T, b T ∈ S.R T) (h : τ → F) (T : τ) {x : ℝ × ℝ}
    (hx : ∀ f ∈ Above S T, x ∉ segment ℝ (S.t f) (S.h f)) : ∃ c, S.Ev x fun p => p ∈ S.R T → pot H b y h T p = c := by
  obtain ⟨ρ, hρ, -, hf⟩ := H.exists_free hx Filter.univ_mem
  by_cases hp : ∃ p ∈ Metric.ball x ρ, p ∈ S.R T
  · obtain ⟨p, hp, hpR⟩ := hp
    refine ⟨pot H b y h T p, ?_⟩
    filter_upwards [Metric.ball_mem_nhds x hρ] with q hq _ hqR
    unfold pot
    rw [H.omega_add hy (hb T) hpR hqR, H.omega_free (hf p hp q hq), add_zero]
  · refine ⟨0, ?_⟩
    filter_upwards [Metric.ball_mem_nhds x hρ] with q hq _ hqR
    exact absurd ⟨q, hq, hqR⟩ hp

/-- **The values on the triangles form a potential** if the constants cancel the differences at the interior edges. -/
theorem potential (hy : IsCol σ a c ε y) (hb : ∀ T, b T ∈ S.R T) (h : τ → F)
    (hk : ∀ e, ∃ x ∈ openSegment ℝ (D.u e) (D.w e), x ∉ S.Z ∧ D.Val H b y e x (h (D.r e) - h (D.l e))) :
    S.Potential (half σ y) (pot H b y h) S.Zᶜ where
  regular x _ hR T := pot_const H hy hb h T fun f _ => hR.2 f
  interior x _ T₀ T₁ hI T := pot_const H hy hb h T fun f _ => hI.off f
  pair x hxZ T₀ T₁ hI := by
    obtain ⟨e, hx, rfl, rfl⟩ := D.edge x T₀ T₁ hI.edge
    obtain ⟨x', hx', hxZ', hv⟩ := hk e
    obtain ⟨O, hO, hv⟩ := D.val_const H hy hb e hx' hx hxZ' hxZ hv
    obtain ⟨c0, c1⟩ := D.mem_closure e x hx
    obtain ⟨p₀, hp₀, hp₀R⟩ := mem_closure_iff_nhds.1 c0 _ hO
    obtain ⟨p₁, hp₁, hp₁R⟩ := mem_closure_iff_nhds.1 c1 _ hO
    have key : ∀ p ∈ O, ∀ p' ∈ O, p ∈ S.R (D.l e) → p' ∈ S.R (D.r e) → pot H b y h (D.l e) p = pot H b y h (D.r e) p' :=
      fun p hp p' hp' hR hR' => by
        have := hv p hp p' hp' hR hR'
        unfold diff at this
        unfold pot
        rw [sub_eq_sub_iff_add_eq_add] at this
        rw [this, add_comm]
    refine ⟨pot H b y h (D.l e) p₀, ?_, ?_⟩
    · filter_upwards [hO] with q hq _ hqR
      rw [key q hq p₁ hp₁ hqR hp₁R, key p₀ hp₀ p₁ hp₁ hp₀R hp₁R]
    · filter_upwards [hO] with q hq _ hqR
      exact (key p₀ hp₀ q hq hp₀R hqR).symm
  boundary x _ T₀ f hB T hT := by
    refine pot_const H hy hb h T fun g hg hx => ?_
    have hf : S.abv f T = false := by
      rcases hT with rfl | hT
      exacts [hB.own, hT]
    by_cases e : g = f
    · subst e
      have hg : S.abv g T = true := hg
      rw [hf] at hg
      exact absurd hg (by decide)
    · exact Set.disjoint_left.1 (H.disj f g (Ne.symm e)) hB.mem hx
  jump x hxZ T₀ f hB T hT ha := by
    rcases hB.stable T hT with hx | hx
    · obtain ⟨m, hm⟩ := lvl_boundary (H.pic x hxZ).1 hB hT ha
      obtain ⟨ρ, hρ, hsub, ht, hh, hg⟩ := H.exists_ball hB.mem (Filter.inter_mem hm ((S.isOpen T).mem_nhds hx))
      obtain ⟨p, hp, -, -, hpW, -, h1, -⟩ := H.exists_beside' hB.mem (Metric.ball_mem_nhds x hρ)
      have h2 : Beside S.t S.h (Above S T) (S.R T) 1 f p := h1.mono (fun q hq => (hsub hq).2) (subset_univ _)
      have hps : 0 < side (S.t f) (S.h f) p := by simpa using h1.2.1
      have hl : H.lvlAt T f = m + 1 := by
        rw [← H.lvlAt_eq h2, H.lev_eq (hsub hp).2 hpW, (hsub hp).1 hpW (hsub hp).2, if_pos hps]
      refine ⟨pot H b y h T p, m, ?_⟩
      filter_upwards [Metric.ball_mem_nhds x hρ] with q hq hqW hqR
      refine ⟨(hsub hq).1 hqW hqR, ?_⟩
      unfold pot
      rw [H.omega_add hy (hb T) (hsub hp).2 hqR]
      split_ifs with hqs
      · rw [H.omega_free (H.free_ball hg hp hq h1.2.1 (by rwa [one_mul]) _), add_zero]
      · rw [H.omega_ball hB.mem ht hh hg T hp hq hps (lt_of_le_of_ne (not_lt.1 hqs) (S.side_ne q hqW f)), val, if_pos ha, hl]
        abel
    · exact ⟨0, 0, hx.mono fun q hq hqR => absurd hqR hq⟩

end EdgeData

end QOU.MathlibExt.PL
