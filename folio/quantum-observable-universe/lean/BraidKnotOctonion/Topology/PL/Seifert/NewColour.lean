/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import BraidKnotOctonion.Topology.PL.Seifert.Sheets

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A one-sided colouring from a potential on the surface

A colouring of a link diagram assigns to each strand a function on `ℤ`; at a crossing the difference between the strand below and the strand
above is shifted by one (`IsCol`). Let the link bound a surface, seen as sheets over the plane, and let the colouring have a potential on
the sheets. Then there is another colouring that vanishes far to the left and agrees with the given one far to the right
(`Strands.exists_oneSided`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

/-- The strand above at a crossing. -/
def ovr {V X : Type*} (a c : X → V) (ε : X → Bool) (x : X) : V := if ε x then a x else c x

/-- The strand below at a crossing. -/
def und {V X : Type*} (a c : X → V) (ε : X → Bool) (x : X) : V := if ε x then c x else a x

/-- **A colouring** with functions on `ℤ`. -/
structure IsCol {V X F : Type*} [AddCommGroup F] (σ : Equiv.Perm V) (a c : X → V) (ε : X → Bool) (y : V → ℤ → F) : Prop where
  off : ∀ v, (∀ x, v ≠ a x ∧ v ≠ c x) → y (σ v) = y v
  top : ∀ x, y (σ (ovr a c ε x)) = y (ovr a c ε x)
  pos : ∀ x, ε x = true → ∀ k, y (σ (c x)) k - y (a x) k = y (c x) (k + 1) - y (a x) (k + 1)
  neg : ∀ x, ε x = false → ∀ k, y (a x) k - y (c x) k = y (σ (a x)) (k + 1) - y (c x) (k + 1)

/-- **The strands of a link diagram** as the boundary strands of sheets: the edge from `r v` to `r (σ v)` is cut at `m v`, which is the crossing
if there is one on this edge. -/
structure Strands {τ V X : Type*} (S : Sheets τ (V × Bool)) (σ : Equiv.Perm V) (a c : X → V) (ε : X → Bool) where
  /-- The vertices. -/
  r : V → ℝ × ℝ
  /-- The middle points. -/
  m : V → ℝ × ℝ
  t0 : ∀ v, S.t (v, false) = r v
  h0 : ∀ v, S.h (v, false) = m v
  t1 : ∀ v, S.t (v, true) = m v
  h1 : ∀ v, S.h (v, true) = r (σ v)
  ne : ∀ v, r v ≠ m v
  straight : ∀ v, ∃ ρ > (0 : ℝ), r (σ v) = m v + ρ • -(r v - m v)
  disj : ∀ f g, f ≠ g → Disjoint (openSegment ℝ (S.t f) (S.h f)) (segment ℝ (S.t g) (S.h g))
  at_r : ∀ v f, r (σ v) ∈ segment ℝ (S.t f) (S.h f) → f = (σ v, false) ∨ f = (v, true)
  at_m : ∀ v f, m v ∈ segment ℝ (S.t f) (S.h f) → f.1 = v ∨ ∃ x, (v = a x ∧ f.1 = c x) ∨ (v = c x ∧ f.1 = a x)
  inj : ∀ x y, (a x = a y → x = y) ∧ (c x = c y → x = y) ∧ a x ≠ c y
  cross : ∀ x, m (a x) = m (c x)
  dir : ∀ x, 0 < det2 (r (a x) - m (a x)) (r (c x) - m (c x))
  pic : ∀ p, p ∉ S.Z → S.Ordered p ∧ (S.Regular p ∨ (∃ T₀ T₁, S.Interior p T₀ T₁) ∨ ∃ T₀ f, S.Boundary p T₀ f)
  abv_r : ∀ v T, r (σ v) ∈ S.R T → S.abv (v, true) T = S.abv (σ v, false) T
  abv_m : ∀ v T, m v ∈ S.R T → S.abv (v, false) T = S.abv (v, true) T
  abv_x : ∀ x T, m (ovr a c ε x) ∈ S.R T → S.abv (und a c ε x, false) T = true → S.abv (ovr a c ε x, false) T = true
  cut : ∀ x, ∃ (C : Finset τ), ∃ O ∈ nhds (m (ovr a c ε x)), ∀ p ∈ O, p ≠ m (ovr a c ε x) →
    (∀ i, p ∈ openSegment ℝ (S.t (ovr a c ε x, i)) (S.h (ovr a c ε x, i)) → ∃ T₀ ∈ C, S.Boundary p T₀ (ovr a c ε x, i) ∧
      ∀ T, T ∉ C → S.Ev p (fun y => y ∉ S.R T) ∨ (S.abv (ovr a c ε x, i) T = true ∧ ∀ T' ∈ C, S.Lt p T T')) ∧
    ((∀ i, p ∉ segment ℝ (S.t (ovr a c ε x, i)) (S.h (ovr a c ε x, i))) → S.Quiet C p)

namespace Strands

variable {τ V X : Type*} {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool}
variable (H : Strands S σ a c ε)

/-- The colours of the halves of the edges. -/
def half {F : Type*} (σ : Equiv.Perm V) (y : V → ℤ → F) (f : V × Bool) : ℤ → F := if f.2 then y (σ f.1) else y f.1

include H

lemma ray0 (v : V) : Ray S.t S.h (v, false) (H.m v) (H.r v - H.m v) (-1) :=
  ⟨1, one_pos, Or.inr ⟨rfl, H.h0 v, by rw [H.t0]; module⟩⟩

lemma ray1 (v : V) : Ray S.t S.h (v, true) (H.m v) (-(H.r v - H.m v)) 1 := by
  obtain ⟨ρ, h, e⟩ := H.straight v
  exact ⟨ρ, h, Or.inl ⟨rfl, H.t1 v, by rw [H.h1, e]⟩⟩

lemma nondeg (f : V × Bool) : S.t f ≠ S.h f := by
  obtain ⟨v, i⟩ := f
  cases i
  · rw [H.t0, H.h0]; exact H.ne v
  · rw [H.t1, H.h1]
    obtain ⟨ρ, h, e⟩ := H.straight v
    intro h'
    rw [e] at h'
    have := (smul_eq_zero.1 (left_eq_add.1 h')).resolve_left h.ne'
    exact H.ne v (sub_eq_zero.1 (neg_eq_zero.1 this))

/-- The direction from the start of a strand. -/
lemma rayt (f : V × Bool) : Ray S.t S.h f (S.t f) (S.h f - S.t f) 1 := ⟨1, one_pos, Or.inl ⟨rfl, rfl, by module⟩⟩

omit H in
/-- On a ray there are points near `p`, inside of the strand and off the exceptional points. -/
lemma exists_inner_of {f : V × Bool} {p α : ℝ × ℝ}
    (hR : ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → p + e • α ∈ openSegment ℝ (S.t f) (S.h f)) (hα : α ≠ 0) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds p) :
    ∃ x ∈ O, x ∈ openSegment ℝ (S.t f) (S.h f) ∧ x ∉ S.Z ∧ x ≠ p := by
  obtain ⟨e₀, he, h⟩ := hR
  have hZ : (S.Z \ {p})ᶜ ∈ nhds p := (S.hZ.subset diff_subset).isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hO hZ)
  have hα' : 0 < ‖α‖ := norm_pos_iff.2 hα
  set e := min (e₀ / 2) (r / (2 * ‖α‖)) with hee
  have he0 : 0 < e := lt_min (by linarith) (by positivity)
  have hne : p + e • α ≠ p := fun h => hα ((smul_eq_zero.1 (add_eq_left.1 h)).resolve_left he0.ne')
  have hm : p + e • α ∈ Metric.ball p r := by
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos he0]
    calc e * ‖α‖ ≤ r / (2 * ‖α‖) * ‖α‖ := mul_le_mul_of_nonneg_right (min_le_right _ _) hα'.le
      _ = r / 2 := by rw [div_mul_eq_mul_div, mul_div_mul_right _ _ hα'.ne']
      _ < r := by linarith
  exact ⟨_, (hb hm).1, h e he0 ((min_le_left _ _).trans_lt (by linarith)), fun hZ => (hb hm).2 ⟨hZ, hne⟩, hne⟩

omit H in
lemma exists_inner {f : V × Bool} {p α : ℝ × ℝ} {s : ℝ} (hR : Ray S.t S.h f p α s) (hα : α ≠ 0) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds p) :
    ∃ x ∈ O, x ∈ openSegment ℝ (S.t f) (S.h f) ∧ x ∉ S.Z ∧ x ≠ p := exists_inner_of hR.openSegment hα hO

/-- Near an inner point of a strand there are inner points off the exceptional points. -/
lemma exists_inner_near {f : V × Bool} {z : ℝ × ℝ} (hz : z ∈ openSegment ℝ (S.t f) (S.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds z) :
    ∃ x ∈ O, x ∈ openSegment ℝ (S.t f) (S.h f) ∧ x ∉ S.Z := by
  have hne : S.h f ≠ z := fun e => by rw [← e] at hz; exact H.nondeg f (right_mem_openSegment_iff.1 hz)
  have key : ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → z + e • (S.h f - z) ∈ openSegment ℝ (S.t f) (S.h f) := by
    refine ⟨1, one_pos, fun e he he1 => ?_⟩
    obtain ⟨s, t, hs, ht, hst, rfl⟩ := hz
    refine ⟨(1 - e) * s, (1 - e) * t + e, mul_pos (by linarith) hs, by nlinarith, by linear_combination (1 - e) * hst, ?_⟩
    module
  obtain ⟨x, h1, h2, h3, -⟩ := exists_inner_of key (sub_ne_zero.2 hne) hO
  exact ⟨x, h1, h2, h3⟩

lemma exists_inner' (f : V × Bool) : ∃ x, x ∈ openSegment ℝ (S.t f) (S.h f) ∧ x ∉ S.Z := by
  obtain ⟨x, -, h1, h2, -⟩ := exists_inner (H.rayt f) (sub_ne_zero.2 (H.nondeg f).symm) Filter.univ_mem
  exact ⟨x, h1, h2⟩

lemma boundary {p : ℝ × ℝ} (hp : p ∉ S.Z) {f : V × Bool} (hf : p ∈ openSegment ℝ (S.t f) (S.h f)) : ∃ T₀, S.Boundary p T₀ f := by
  rcases (H.pic p hp).2 with h | ⟨T₀, T₁, h⟩ | ⟨T₀, g, h⟩
  · exact absurd (openSegment_subset_segment ℝ _ _ hf) (h.2 f)
  · exact absurd (openSegment_subset_segment ℝ _ _ hf) (h.off f)
  · by_cases e : g = f
    · exact ⟨T₀, e ▸ h⟩
    · exact absurd (openSegment_subset_segment ℝ _ _ hf) (Set.disjoint_left.1 (H.disj g f e) h.mem)

variable [Finite V]

/-- Points of `W` on both sides near an inner point of a strand. -/
lemma exists_beside' {f : V × Bool} {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (S.t f) (S.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds x) :
    ∃ p ∈ O, ∃ q ∈ O, p ∈ S.W ∧ q ∈ S.W ∧ Beside S.t S.h univ O 1 f p ∧ Beside S.t S.h univ O (-1) f q := by
  obtain ⟨δ, hδ, hm⟩ := exists_margin (t := S.t) (h := S.h) {g | g ≠ f} (isCompact_singleton (x := x))
    fun g hg => Set.disjoint_singleton_left.2 (Set.disjoint_left.1 (H.disj f g (Ne.symm hg)) hx)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hO (Metric.ball_mem_nhds x hδ))
  have key : ∀ σ' : ℝ, σ' = 1 ∨ σ' = -1 → ∃ p ∈ O, p ∈ S.W ∧ Beside S.t S.h univ O σ' f p := by
    intro σ' hσ
    obtain ⟨v, hv⟩ := exists_side_ne (H.nondeg f) x
    set d := side (S.t f) (S.h f) (x + v) - side (S.t f) (S.h f) x with hd
    -- a point on the right side
    have hv1 : 0 < ‖v‖ + 1 := by positivity
    have hd0 : 0 < |d| := abs_pos.2 hv
    obtain ⟨l, hl, hl'⟩ : ∃ l : ℝ, 0 < σ' * (l * d) ∧ |l| * ‖v‖ < r := by
      set e := r / (‖v‖ + 1)
      have he : 0 < e := div_pos hr hv1
      have he' : e * ‖v‖ < r := by
        have : e * (‖v‖ + 1) = r := div_mul_cancel₀ _ hv1.ne'
        nlinarith
      refine ⟨σ' * e * (if 0 < d then 1 else -1), ?_, ?_⟩
      · have h2 : σ' * σ' = 1 := by rcases hσ with rfl | rfl <;> norm_num
        split_ifs with h
        · rw [show σ' * (σ' * e * 1 * d) = (σ' * σ') * (e * d) by ring, h2, one_mul]; exact mul_pos he h
        · rw [show σ' * (σ' * e * -1 * d) = (σ' * σ') * (e * -d) by ring, h2, one_mul]
          exact mul_pos he (by rcases lt_or_gt_of_ne hv with h' | h' <;> linarith)
      · have : |σ' * e * (if 0 < d then 1 else -1)| = e := by
          rw [abs_mul, abs_mul, abs_of_pos he]
          rcases hσ with rfl | rfl <;> split_ifs <;> norm_num
        rwa [this]
    have hy : x + l • v ∈ Metric.ball x r := by
      rwa [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
    have hs : 0 < σ' * side (S.t f) (S.h f) (x + l • v) := by
      rw [side_smul_add, ← hd, side_openSegment hx, zero_add]; exact hl
    have ho : IsOpen {p | 0 < σ' * side (S.t f) (S.h f) p} := by
      unfold side; exact isOpen_lt (by fun_prop) (by fun_prop)
    obtain ⟨p, ⟨h1, h2⟩, h3⟩ := S.hW.exists_near (Filter.inter_mem (Metric.isOpen_ball.mem_nhds hy) (ho.mem_nhds hs))
    refine ⟨p, (hb h1).1, h3, (hb h1).1, h2, x, hx, mem_of_mem_nhds hO, fun g _ hg => Set.disjoint_left.2 fun z hz hz' => ?_⟩
    have := (convex_ball x r).segment_subset (Metric.mem_ball_self hr) h1 hz
    exact hm x rfl z (hb this).2 g hg hz'
  obtain ⟨p, h1, h2, h3⟩ := key 1 (Or.inl rfl)
  obtain ⟨q, k1, k2, k3⟩ := key (-1) (Or.inr rfl)
  exact ⟨p, h1, q, k1, h2, k2, h3, k3⟩

lemma exists_beside {f : V × Bool} {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (S.t f) (S.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds x) :
    ∃ p ∈ O, ∃ q ∈ O, p ∈ S.W ∧ q ∈ S.W ∧ Beside S.t S.h univ univ 1 f p ∧ Beside S.t S.h univ univ (-1) f q := by
  obtain ⟨p, h1, q, h2, h3, h4, h5, h6⟩ := H.exists_beside' hx hO
  exact ⟨p, h1, q, h2, h3, h4, h5.mono (subset_univ _) subset_rfl, h6.mono (subset_univ _) subset_rfl⟩

/-- **Two points beside both strands at a vertex.** -/
lemma corner_r (v : V) {U : Set (ℝ × ℝ)} (hU : U ∈ nhds (H.r (σ v))) : ∃ p q, Beside S.t S.h univ U 1 (v, true) p ∧
    Beside S.t S.h univ U 1 (σ v, false) p ∧ Beside S.t S.h univ U (-1) (v, true) q ∧ Beside S.t S.h univ U (-1) (σ v, false) q := by
  have R1 : Ray S.t S.h (v, true) (H.r (σ v)) (H.m v - H.r (σ v)) (-1) := ⟨1, one_pos, Or.inr ⟨rfl, H.h1 v, by rw [H.t1]; module⟩⟩
  have R2 : Ray S.t S.h (σ v, false) (H.r (σ v)) (H.m (σ v) - H.r (σ v)) 1 :=
    ⟨1, one_pos, Or.inl ⟨rfl, H.t0 _, by rw [H.h0]; module⟩⟩
  have hne : H.m v - H.r (σ v) ≠ 0 := sub_ne_zero.2 fun e => by
    have := H.nondeg (v, true); rw [H.t1, H.h1] at this; exact this e
  refine exists_beside_corner R1 R2 hU hne (fun l hl e => ?_) fun k _ h1 h2 hk => ?_
  · rcases hl.eq_or_lt with rfl | hl
    · rw [zero_smul, sub_eq_zero] at e; exact H.ne _ e.symm
    · obtain ⟨e₁, k1, k2⟩ := R1.openSegment
      obtain ⟨e₂, l1, l2⟩ := R2.openSegment
      set b := min (e₁ / l) e₂ / 2 with hb
      have hm : 0 < min (e₁ / l) e₂ := lt_min (div_pos k1 hl) l1
      have hb0 : 0 < b := by positivity
      have b1 : b < e₁ / l := by have := min_le_left (e₁ / l) e₂; linarith
      have b2 : b < e₂ := by have := min_le_right (e₁ / l) e₂; linarith
      have h1 := k2 (b * l) (mul_pos hb0 hl) ((lt_div_iff₀ hl).1 b1)
      have h2 := l2 b hb0 b2
      rw [e, smul_smul] at h2
      exact Set.disjoint_left.1 (H.disj (v, true) (σ v, false) (by simp)) h1 (openSegment_subset_segment ℝ _ _ h2)
  · rcases H.at_r v k hk with h | h
    · exact h2 h
    · exact h1 h

/-- **Two points beside both halves of an edge** if no other strand from `Ab` passes through the middle. -/
lemma corner_m (v : V) {Ab : Set (V × Bool)} (hv : ∀ k ∈ Ab, H.m v ∈ segment ℝ (S.t k) (S.h k) → k.1 = v) {U : Set (ℝ × ℝ)}
    (hU : U ∈ nhds (H.m v)) : ∃ p q, Beside S.t S.h Ab U 1 (v, false) p ∧
    Beside S.t S.h Ab U 1 (v, true) p ∧ Beside S.t S.h Ab U (-1) (v, false) q ∧ Beside S.t S.h Ab U (-1) (v, true) q := by
  have hne : H.r v - H.m v ≠ 0 := sub_ne_zero.2 (H.ne v)
  refine exists_beside_corner (H.ray0 v) (H.ray1 v) hU hne (fun l hl e => ?_) fun k hkA h1 h2 hk => ?_
  · have : (l + 1) • (H.r v - H.m v) = 0 := by rw [add_smul, ← e]; module
    exact hne ((smul_eq_zero.1 this).resolve_left (by linarith))
  · obtain ⟨w, i⟩ := k
    obtain rfl : w = v := hv _ hkA hk
    cases i
    · exact h1 rfl
    · exact h2 rfl

omit [Finite V] in
lemma eq_or (x : X) : (ovr a c ε x = a x ∧ und a c ε x = c x ∧ ε x = true) ∨ (ovr a c ε x = c x ∧ und a c ε x = a x ∧ ε x = false) := by
  unfold ovr und; cases ε x <;> simp

omit [Finite V] in
/-- The strands through a crossing. -/
lemma at_cross (x : X) (k : V × Bool) (hk : H.m (ovr a c ε x) ∈ segment ℝ (S.t k) (S.h k)) : k.1 = ovr a c ε x ∨ k.1 = und a c ε x := by
  rcases H.at_m _ k hk with h | ⟨y, h⟩
  · exact Or.inl h
  · rcases H.eq_or x with ⟨e1, e2, -⟩ | ⟨e1, e2, -⟩ <;> rw [e1] at h <;> rw [e1, e2] <;> rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [(H.inj _ _).1 h1]; exact Or.inr h2
    · exact absurd h1 (H.inj _ _).2.2
    · exact absurd h1.symm (H.inj _ _).2.2
    · rw [(H.inj _ _).2.1 h1]; exact Or.inr h2

omit [Finite V] in
lemma m_und (x : X) : H.m (und a c ε x) = H.m (ovr a c ε x) := by
  rcases H.eq_or x with ⟨e1, e2, -⟩ | ⟨e1, e2, -⟩ <;> rw [e1, e2, H.cross]

/-- **The four corners at a crossing.** With `δ` the determinant of the two directions, the signs say on which side of the strands they lie. -/
lemma corners (x : X) {U : Set (ℝ × ℝ)} (hU : U ∈ nhds (H.m (ovr a c ε x))) : ∃ (δ : ℝ) (P₁ P₂ P₃ P₄ : ℝ × ℝ), (0 < δ ↔ ε x = true) ∧ δ ≠ 0 ∧
    Beside S.t S.h univ U (-δ) (ovr a c ε x, false) P₁ ∧ Beside S.t S.h univ U δ (und a c ε x, false) P₁ ∧
    Beside S.t S.h univ U δ (ovr a c ε x, false) P₂ ∧ Beside S.t S.h univ U δ (und a c ε x, true) P₂ ∧
    Beside S.t S.h univ U δ (ovr a c ε x, true) P₃ ∧ Beside S.t S.h univ U (-δ) (und a c ε x, true) P₃ ∧
    Beside S.t S.h univ U (-δ) (ovr a c ε x, true) P₄ ∧ Beside S.t S.h univ U (-δ) (und a c ε x, false) P₄ := by
  set o := ovr a c ε x with ho
  set w := und a c ε x with hw
  set p := H.m o with hp
  set α := H.r o - p with hα
  set γ := H.r w - p with hγ
  have hmw : H.m w = p := H.m_und x
  have o0 : Ray S.t S.h (o, false) p α (-1) := H.ray0 o
  have o1 : Ray S.t S.h (o, true) p (-α) 1 := H.ray1 o
  have w0 : Ray S.t S.h (w, false) p γ (-1) := by have := H.ray0 w; rwa [hmw] at this
  have w1 : Ray S.t S.h (w, true) p (-γ) 1 := by have := H.ray1 w; rwa [hmw] at this
  have hsw : ∀ u v : ℝ × ℝ, det2 u v = -det2 v u := fun u v => by unfold det2; ring
  have hδ : (0 < det2 α γ ↔ ε x = true) ∧ det2 α γ ≠ 0 := by
    have hd := H.dir x
    rcases H.eq_or x with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩
    · have : det2 α γ = det2 (H.r (a x) - H.m (a x)) (H.r (c x) - H.m (c x)) := by
        rw [hα, hγ, hp, ho, hw, e1, e2, H.cross]
      rw [this]; exact ⟨iff_of_true hd e3, hd.ne'⟩
    · have : det2 α γ = -det2 (H.r (a x) - H.m (a x)) (H.r (c x) - H.m (c x)) := by
        rw [hα, hγ, hp, ho, hw, e1, e2, H.cross, hsw]
      rw [this]; exact ⟨iff_of_false (by linarith) (by rw [e3]; decide), by linarith [neg_neg_of_pos hd] |> fun h : -_ < 0 => h.ne⟩
  have thr : ∀ k : V × Bool, p ∈ segment ℝ (S.t k) (S.h k) → k = (o, false) ∨ k = (o, true) ∨ k = (w, false) ∨ k = (w, true) := by
    rintro ⟨v, i⟩ hk
    rcases H.at_cross x _ hk with h | h <;> cases i <;> simp only at h <;> subst h <;> simp [ho, hw]
  have n1 : ∀ u v : ℝ × ℝ, det2 (-u) v = -det2 u v := fun u v => by simp only [det2, Prod.fst_neg, Prod.snd_neg]; ring
  have n2 : ∀ u v : ℝ × ℝ, det2 u (-v) = -det2 u v := fun u v => by simp only [det2, Prod.fst_neg, Prod.snd_neg]; ring
  have swp := hsw γ α
  have hδ' : det2 γ α ≠ 0 := by rw [swp]; exact neg_ne_zero.2 hδ.2
  have key : ∀ (f : V × Bool) (α' γ' : ℝ × ℝ) (s : ℝ), Ray S.t S.h f p α' s → det2 α' γ' ≠ 0 → s = 1 ∨ s = -1 →
      (∀ k, k ≠ f → p ∈ segment ℝ (S.t k) (S.h k) → ∃ s₁, Ray S.t S.h k p (-α') s₁ ∨ Ray S.t S.h k p γ' s₁ ∨ Ray S.t S.h k p (-γ') s₁) →
      ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → Beside S.t S.h univ U (s * det2 α' γ') f (p + e • (α' + γ')) :=
    fun f α' γ' s h1 h2 h3 h4 => beside_cross h1 hU h2 h3 rfl fun k _ => h4 k
  have co0 : ∀ γ', γ' = γ ∨ γ' = -γ → ∀ k, k ≠ (o, false) → p ∈ segment ℝ (S.t k) (S.h k) →
      ∃ s₁, Ray S.t S.h k p (-α) s₁ ∨ Ray S.t S.h k p γ' s₁ ∨ Ray S.t S.h k p (-γ') s₁ := by
    intro γ' h k hk hpk
    rcases thr k hpk with rfl | rfl | rfl | rfl <;> rcases h with rfl | rfl <;> first | exact absurd rfl hk | skip
    exacts [⟨_, Or.inl o1⟩, ⟨_, Or.inl o1⟩, ⟨_, Or.inr (Or.inl w0)⟩, ⟨_, Or.inr (Or.inr (by rwa [neg_neg]))⟩, ⟨_, Or.inr (Or.inr w1)⟩,
      ⟨_, Or.inr (Or.inl w1)⟩]
  have co1 : ∀ γ', γ' = γ ∨ γ' = -γ → ∀ k, k ≠ (o, true) → p ∈ segment ℝ (S.t k) (S.h k) →
      ∃ s₁, Ray S.t S.h k p (-(-α)) s₁ ∨ Ray S.t S.h k p γ' s₁ ∨ Ray S.t S.h k p (-γ') s₁ := by
    intro γ' h k hk hpk
    rcases thr k hpk with rfl | rfl | rfl | rfl <;> rcases h with rfl | rfl <;> first | exact absurd rfl hk | skip
    exacts [⟨_, Or.inl (by rwa [neg_neg])⟩, ⟨_, Or.inl (by rwa [neg_neg])⟩, ⟨_, Or.inr (Or.inl w0)⟩, ⟨_, Or.inr (Or.inr (by rwa [neg_neg]))⟩,
      ⟨_, Or.inr (Or.inr w1)⟩, ⟨_, Or.inr (Or.inl w1)⟩]
  have cw0 : ∀ α', α' = α ∨ α' = -α → ∀ k, k ≠ (w, false) → p ∈ segment ℝ (S.t k) (S.h k) →
      ∃ s₁, Ray S.t S.h k p (-γ) s₁ ∨ Ray S.t S.h k p α' s₁ ∨ Ray S.t S.h k p (-α') s₁ := by
    intro γ' h k hk hpk
    rcases thr k hpk with rfl | rfl | rfl | rfl <;> rcases h with rfl | rfl <;> first | exact absurd rfl hk | skip
    exacts [⟨_, Or.inr (Or.inl o0)⟩, ⟨_, Or.inr (Or.inr (by rwa [neg_neg]))⟩, ⟨_, Or.inr (Or.inr o1)⟩, ⟨_, Or.inr (Or.inl o1)⟩,
      ⟨_, Or.inl w1⟩, ⟨_, Or.inl w1⟩]
  have cw1 : ∀ α', α' = α ∨ α' = -α → ∀ k, k ≠ (w, true) → p ∈ segment ℝ (S.t k) (S.h k) →
      ∃ s₁, Ray S.t S.h k p (-(-γ)) s₁ ∨ Ray S.t S.h k p α' s₁ ∨ Ray S.t S.h k p (-α') s₁ := by
    intro γ' h k hk hpk
    rcases thr k hpk with rfl | rfl | rfl | rfl <;> rcases h with rfl | rfl <;> first | exact absurd rfl hk | skip
    exacts [⟨_, Or.inr (Or.inl o0)⟩, ⟨_, Or.inr (Or.inr (by rwa [neg_neg]))⟩, ⟨_, Or.inr (Or.inr o1)⟩, ⟨_, Or.inr (Or.inl o1)⟩,
      ⟨_, Or.inl (by rwa [neg_neg])⟩, ⟨_, Or.inl (by rwa [neg_neg])⟩]
  have nz := hδ.2
  have L : (1 : ℝ) = 1 ∨ (1 : ℝ) = -1 := Or.inl rfl
  have L' : (-1 : ℝ) = 1 ∨ (-1 : ℝ) = -1 := Or.inr rfl
  obtain ⟨e₁, a1, b1⟩ := key _ _ γ _ o0 nz L' (co0 _ (Or.inl rfl))
  obtain ⟨e₂, a2, b2⟩ := key _ _ α _ w0 hδ' L' (cw0 _ (Or.inl rfl))
  obtain ⟨e₃, a3, b3⟩ := key _ _ (-γ) _ o0 (by rw [n2]; exact neg_ne_zero.2 nz) L' (co0 _ (Or.inr rfl))
  obtain ⟨e₄, a4, b4⟩ := key _ _ α _ w1 (by rw [n1]; exact neg_ne_zero.2 hδ') L (cw1 _ (Or.inl rfl))
  obtain ⟨e₅, a5, b5⟩ := key _ _ (-γ) _ o1 (by rw [n1, n2, neg_neg]; exact nz) L (co1 _ (Or.inr rfl))
  obtain ⟨e₆, a6, b6⟩ := key _ _ (-α) _ w1 (by rw [n1, n2, neg_neg]; exact hδ') L (cw1 _ (Or.inr rfl))
  obtain ⟨e₇, a7, b7⟩ := key _ _ γ _ o1 (by rw [n1]; exact neg_ne_zero.2 nz) L (co1 _ (Or.inl rfl))
  obtain ⟨e₈, a8, b8⟩ := key _ _ (-α) _ w0 (by rw [n2]; exact neg_ne_zero.2 hδ') L' (cw0 _ (Or.inr rfl))
  obtain ⟨e, e0, h1, h2, h3, h4, h5, h6, h7, h8⟩ : ∃ e > 0, e < e₁ ∧ e < e₂ ∧ e < e₃ ∧ e < e₄ ∧ e < e₅ ∧ e < e₆ ∧ e < e₇ ∧ e < e₈ := by
    have : ∀ᶠ e in nhdsWithin (0 : ℝ) (Ioi 0), e < e₁ ∧ e < e₂ ∧ e < e₃ ∧ e < e₄ ∧ e < e₅ ∧ e < e₆ ∧ e < e₇ ∧ e < e₈ := by
      have k : ∀ {b : ℝ}, 0 < b → ∀ᶠ e in nhdsWithin (0 : ℝ) (Ioi 0), e < b := fun hb =>
        mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hb)
      filter_upwards [k a1, k a2, k a3, k a4, k a5, k a6, k a7, k a8] with e h1 h2 h3 h4 h5 h6 h7 h8 using ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
    obtain ⟨e, h, h0⟩ := (this.and self_mem_nhdsWithin).exists
    exact ⟨e, h0, h⟩
  have b1 := b1 e e0 h1
  have b2 := b2 e e0 h2
  have b3 := b3 e e0 h3
  have b4 := b4 e e0 h4
  have b5 := b5 e e0 h5
  have b6 := b6 e e0 h6
  have b7 := b7 e e0 h7
  have b8 := b8 e e0 h8
  simp only [n1, n2, swp, neg_neg, one_mul, neg_one_mul] at b1 b2 b3 b4 b5 b6 b7 b8
  refine ⟨det2 α γ, p + e • (α + γ), p + e • (α + -γ), p + e • (-α + -γ), p + e • (-α + γ), hδ.1, nz, b1, ?_, b3, ?_, b5, ?_, b7, ?_⟩
  · rwa [add_comm α γ]
  · rwa [add_comm α (-γ)]
  · rwa [add_comm (-α) (-γ)]
  · rwa [add_comm (-α) γ]

end Strands

end QOU.MathlibExt.PL
