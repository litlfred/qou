/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.StabData
import BraidKnotOctonion.Topology.PL.Markov.Strand
import BraidKnotOctonion.Topology.PL.Markov.Exist

set_option autoImplicit false

/-!
# Plane geometry of a positive-turn Δ-move

For a Δ-move across the triangle `a b x` whose three edges turn positively round the axis, the two
new edges `[a, x] ∪ [x, b]` meet each half-plane at most once (`chain_inj`), and each of their points
has a point of `[a, b]` on its half-plane (`angPt_wdat`). A point moved along its half-plane with
straight-line data stays on the segment between its ends (`angPt_mix_mem`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b x : Fin 3 → ℝ}

/-- The two new edges of a Δ-move. -/
def chain (a b x : Fin 3 → ℝ) : Set (Fin 3 → ℝ) := segment ℝ a x ∪ segment ℝ x b

lemma turn_swap' (y z : Fin 3 → ℝ) : turn z y = - turn y z := by unfold turn; ring

lemma turn_comb (y z w v : Fin 3 → ℝ) (α β α' β' : ℝ) :
    turn (α • y + β • z) (α' • w + β' • v) =
      α * α' * turn y w + α * β' * turn y v + β * α' * turn z w + β * β' * turn z v := by
  unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

/-- **A segment that turns meets each half-plane once.** -/
lemma seg_inj {u v y y' : Fin 3 → ℝ} (huv : 0 < turn u v) (hy : y ∈ segment ℝ u v)
    (hy' : y' ∈ segment ℝ u v) (h : turn y y' = 0) : y = y' := by
  obtain ⟨α, β, -, -, hαβ, rfl⟩ := hy
  obtain ⟨α', β', -, -, hαβ', rfl⟩ := hy'
  rw [turn_comb] at h
  have e1 : turn u u = 0 := by unfold turn; ring
  have e2 : turn v v = 0 := by unfold turn; ring
  rw [e1, e2, turn_swap' u v] at h
  have h1 : α * β' - β * α' = 0 := by
    have : (α * β' - β * α') * turn u v = 0 := by linear_combination h
    exact (mul_eq_zero.1 this).resolve_right huv.ne'
  have hb : β = β' := by linear_combination (-1 : ℝ) * h1 + β' * hαβ - β * hαβ'
  have ha : α = α' := by linarith
  rw [ha, hb]

lemma chain_cross (hax : 0 < turn a x) (hxb : 0 < turn x b) (hab : 0 < turn a b)
    {y y' : Fin 3 → ℝ} (hy : y ∈ segment ℝ a x) (hy' : y' ∈ segment ℝ x b) (h : turn y y' = 0) :
    y = x ∧ y' = x := by
  obtain ⟨α, β, hα, hβ, hαβ, rfl⟩ := hy
  obtain ⟨α', β', hα', hβ', hαβ', rfl⟩ := hy'
  rw [turn_comb] at h
  have e : turn x x = 0 := by unfold turn; ring
  rw [e] at h
  have h1 := mul_nonneg (mul_nonneg hα hα') hax.le
  have h2 := mul_nonneg (mul_nonneg hα hβ') hab.le
  have h3 := mul_nonneg (mul_nonneg hβ hβ') hxb.le
  have z1 : α * α' * turn a x = 0 := by linarith
  have z2 : α * β' * turn a b = 0 := by linarith
  have z3 : β * β' * turn x b = 0 := by linarith
  rcases hα.eq_or_lt with rfl | hα0
  · have hβ1 : β = 1 := by linarith
    subst hβ1
    have : β' = 0 := by
      have := (mul_eq_zero.1 z3).resolve_right hxb.ne'
      simpa using this
    subst this
    have : α' = 1 := by linarith
    subst this
    constructor <;> simp
  · have h4 : α' = 0 :=
      (mul_eq_zero.1 ((mul_eq_zero.1 z1).resolve_right hax.ne')).resolve_left hα0.ne'
    have h5 : β' = 0 :=
      (mul_eq_zero.1 ((mul_eq_zero.1 z2).resolve_right hab.ne')).resolve_left hα0.ne'
    exfalso; linarith

/-- **The two new edges meet each half-plane at most once.** -/
theorem chain_inj (hax : 0 < turn a x) (hxb : 0 < turn x b) (hab : 0 < turn a b)
    {y y' : Fin 3 → ℝ} (hy : y ∈ chain a b x) (hy' : y' ∈ chain a b x) (h : turn y y' = 0) :
    y = y' := by
  rcases hy with hy | hy <;> rcases hy' with hy' | hy'
  · exact seg_inj hax hy hy' h
  · obtain ⟨e1, e2⟩ := chain_cross hax hxb hab hy hy' h; rw [e1, e2]
  · obtain ⟨e1, e2⟩ := chain_cross hax hxb hab hy' hy (by rw [turn_swap', h, neg_zero])
    rw [e1, e2]
  · exact seg_inj hxb hy hy' h

lemma b_not_mem (hax : 0 < turn a x) (hxb : 0 < turn x b) : b ∉ segment ℝ a x := by
  rintro ⟨α, β, hα, hβ, hαβ, e⟩
  have : turn x b = α * turn x a := by
    rw [← e]; unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [turn_swap' a x] at this
  nlinarith

lemma a_not_mem (hax : 0 < turn a x) (hxb : 0 < turn x b) : a ∉ segment ℝ x b := by
  rintro ⟨α, β, hα, hβ, hαβ, e⟩
  have : turn a x = β * turn b x := by
    rw [← e]; unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [turn_swap' x b] at this
  nlinarith

lemma chain_subset : chain a b x ⊆ convexHull ℝ {a, b, x} := by
  rintro y (hy | hy)
  · exact (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
      (subset_convexHull ℝ _ (by simp)) hy
  · exact (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
      (subset_convexHull ℝ _ (by simp)) hy

lemma seg_ab_subset : segment ℝ a b ⊆ convexHull ℝ {a, b, x} :=
  (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
    (subset_convexHull ℝ _ (by simp))

lemma hor_angPt (u Y : ℝ × ℝ) : hor (angPt u Y) = Y.1⁻¹ • u := rfl

lemma turn_angPt (u Y Y' : ℝ × ℝ) : turn (angPt u Y) (angPt u Y') = 0 := by
  rw [turn_eq_det2, hor_angPt, hor_angPt, det2_smul_left, det2_smul_right, det2_self]; ring

/-- The cone conditions for a point of the new edges. -/
lemma chain_cone (hax : 0 < turn a x) (hxb : 0 < turn x b) (hab : 0 < turn a b) {y : Fin 3 → ℝ}
    (hy : y ∈ chain a b x) : 0 ≤ turn a y ∧ 0 ≤ turn y b ∧ 0 < turn a y + turn y b := by
  rcases hy with ⟨α, β, hα, hβ, hαβ, rfl⟩ | ⟨α, β, hα, hβ, hαβ, rfl⟩
  · have e1 : turn a (α • a + β • x) = β * turn a x := by
      unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    have e2 : turn (α • a + β • x) b = α * turn a b + β * turn x b := by
      unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [e1, e2]
    refine ⟨mul_nonneg hβ hax.le, add_nonneg (mul_nonneg hα hab.le) (mul_nonneg hβ hxb.le), ?_⟩
    rcases hα.eq_or_lt with rfl | h
    · have : β = 1 := by linarith
      subst this; nlinarith
    · nlinarith [mul_pos h hab]
  · have e1 : turn a (α • x + β • b) = α * turn a x + β * turn a b := by
      unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    have e2 : turn (α • x + β • b) b = α * turn x b := by
      unfold turn; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [e1, e2]
    refine ⟨add_nonneg (mul_nonneg hα hax.le) (mul_nonneg hβ hab.le), mul_nonneg hα hxb.le, ?_⟩
    rcases hα.eq_or_lt with rfl | h
    · have : β = 1 := by linarith
      subst this; nlinarith
    · nlinarith [mul_pos h hax, mul_pos h hxb, mul_nonneg hβ hab.le]

/-- The data on the half-plane of `u` of the point of `[a, b]` there. -/
noncomputable def wdat (a b : Fin 3 → ℝ) (u : ℝ × ℝ) : ℝ × ℝ :=
  ((det2 (hor a) u + det2 u (hor b)) / turn a b,
    (det2 (hor a) u + det2 u (hor b)) / turn a b *
      pt a b (det2 (hor a) u / (det2 (hor a) u + det2 u (hor b))) 2)

/-- **The point of `[a, b]` on a half-plane in the cone of `a` and `b`.** -/
theorem angPt_wdat (hab : 0 < turn a b) {u : ℝ × ℝ} (hα : 0 ≤ det2 (hor a) u)
    (hβ : 0 ≤ det2 u (hor b)) (hs : 0 < det2 (hor a) u + det2 u (hor b)) :
    0 < (wdat a b u).1 ∧ angPt u (wdat a b u) ∈ segment ℝ a b := by
  set α := det2 (hor a) u with hαd
  set s := det2 (hor a) u + det2 u (hor b) with hsd
  have hY : 0 < s / turn a b := div_pos hs hab
  refine ⟨hY, ?_⟩
  have hμ0 : 0 ≤ α / s := div_nonneg hα hs.le
  have hμ1 : α / s ≤ 1 := (div_le_one hs).2 (by linarith)
  have hs' : s * s⁻¹ = 1 := mul_inv_cancel₀ hs.ne'
  have hγ : turn a b * (turn a b)⁻¹ = 1 := mul_inv_cancel₀ hab.ne'
  have k0 : turn a b * u.1 = s * a 0 + α * (b 0 - a 0) := by
    rw [hsd, hαd]; unfold turn det2 hor; ring
  have k1 : turn a b * u.2 = s * a 1 + α * (b 1 - a 1) := by
    rw [hsd, hαd]; unfold turn det2 hor; ring
  have e : angPt u (wdat a b u) = pt a b (α / s) := by
    funext i
    fin_cases i
    · show (s / turn a b)⁻¹ * u.1 = a 0 + α / s * (b 0 - a 0)
      rw [inv_div, div_eq_mul_inv, div_eq_mul_inv]
      linear_combination s⁻¹ * k0 + (a 0) * hs'
    · show (s / turn a b)⁻¹ * u.2 = a 1 + α / s * (b 1 - a 1)
      rw [inv_div, div_eq_mul_inv, div_eq_mul_inv]
      linear_combination s⁻¹ * k1 + (a 1) * hs'
    · show (s / turn a b)⁻¹ * (s / turn a b * pt a b (α / s) 2) = pt a b (α / s) 2
      rw [inv_mul_cancel_left₀ hY.ne']
  rw [e]
  exact pt_mem hμ0 hμ1

/-- **Straight-line data move a point along the segment of its ends.** -/
theorem angPt_mix_mem {u X X' : ℝ × ℝ} (h : 0 < X.1) (h' : 0 < X'.1) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) :
    angPt u ((1 - s) • X + s • X') ∈ segment ℝ (angPt u X) (angPt u X') := by
  set Y := (1 - s) * X.1 + s * X'.1 with hYd
  have hY : 0 < Y := by
    rcases hs.1.eq_or_lt with rfl | h0
    · simpa [hYd] using h
    · nlinarith [mul_pos h0 h', mul_nonneg (sub_nonneg.2 hs.2) h.le]
  have c : X.1 * X.1⁻¹ = 1 := mul_inv_cancel₀ h.ne'
  have c' : X'.1 * X'.1⁻¹ = 1 := mul_inv_cancel₀ h'.ne'
  refine ⟨(1 - s) * X.1 / Y, s * X'.1 / Y, div_nonneg (mul_nonneg (sub_nonneg.2 hs.2) h.le) hY.le,
    div_nonneg (mul_nonneg hs.1 h'.le) hY.le, ?_, ?_⟩
  · rw [← add_div, ← hYd, div_self hY.ne']
  have e1 : ((1 - s) • X + s • X').1 = Y := by simp [hYd]
  funext i
  fin_cases i
  · show (1 - s) * X.1 / Y * (X.1⁻¹ * u.1) + s * X'.1 / Y * (X'.1⁻¹ * u.1) =
      ((1 - s) • X + s • X').1⁻¹ * u.1
    rw [e1, div_eq_mul_inv, div_eq_mul_inv]
    linear_combination (Y⁻¹ * u.1 * (1 - s)) * c + (Y⁻¹ * u.1 * s) * c'
  · show (1 - s) * X.1 / Y * (X.1⁻¹ * u.2) + s * X'.1 / Y * (X'.1⁻¹ * u.2) =
      ((1 - s) • X + s • X').1⁻¹ * u.2
    rw [e1, div_eq_mul_inv, div_eq_mul_inv]
    linear_combination (Y⁻¹ * u.2 * (1 - s)) * c + (Y⁻¹ * u.2 * s) * c'
  · show (1 - s) * X.1 / Y * (X.1⁻¹ * X.2) + s * X'.1 / Y * (X'.1⁻¹ * X'.2) =
      ((1 - s) • X + s • X').1⁻¹ * ((1 - s) • X + s • X').2
    rw [e1, div_eq_mul_inv, div_eq_mul_inv]
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination (Y⁻¹ * X.2 * (1 - s)) * c + (Y⁻¹ * X'.2 * s) * c'

/-- **Data are determined by their point on a half-plane.** -/
lemma angPt_inj {u X X' : ℝ × ℝ} (hu : u ≠ 0) (h : 0 < X.1) (h' : 0 < X'.1)
    (e : angPt u X = angPt u X') : X = X' := by
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  have e2 := congrFun e 2
  simp only [angPt, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at e0 e1 e2
  have hi : X.1⁻¹ = X'.1⁻¹ := by
    by_contra hne
    apply hu
    have h0 : u.1 = 0 := by
      have := sub_eq_zero.2 e0; rw [← sub_mul] at this
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hne)
    have h1 : u.2 = 0 := by
      have := sub_eq_zero.2 e1; rw [← sub_mul] at this
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hne)
    exact Prod.ext h0 h1
  have h1 : X.1 = X'.1 := inv_injective hi
  have h2 : X.2 = X'.2 := by
    rw [hi] at e2; exact mul_left_cancel₀ (inv_ne_zero h'.ne') e2
  exact Prod.ext h1 h2

lemma dirAt_ne {M : ℕ} {d : ℕ → ℝ × ℝ} {k : ℕ} (hd : 0 < det2 (d k) (angDirNext M d k)) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : dirAt M d k t ≠ 0 := by
  intro h0
  have e1 : det2 (d k) (dirAt M d k t) = t * det2 (d k) (angDirNext M d k) := by
    unfold dirAt; rw [det2_add_right, det2_smul_right, det2_smul_right, det2_self]; ring
  have e2 : det2 (dirAt M d k t) (angDirNext M d k) = (1 - t) * det2 (d k) (angDirNext M d k) := by
    unfold dirAt; rw [det2_add_left, det2_smul_left, det2_smul_left, det2_self]; ring
  rw [h0] at e1 e2
  have z1 : det2 (d k) 0 = 0 := by unfold det2; simp
  have z2 : det2 0 (angDirNext M d k) = 0 := by unfold det2; simp
  rw [z1] at e1; rw [z2] at e2
  nlinarith

end QOU.MathlibExt.PL
