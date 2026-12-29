/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollAngular

set_option autoImplicit false

/-!
# Cones of the plane, without angles

A braided link turns positively about the vertical axis, edge by edge. To cut it into angular
sectors we compare horizontal directions, and we do it with the planar determinant `det2` alone:
no angle, no trigonometry, no norm.

* The **half-open cone** from `a` to `b` (`det2 a b > 0`) is `{α a + β b : α > 0, β ≥ 0}`; by
  Cramer's rule `x` lies in it exactly when `det2 x b > 0` and `det2 a x ≥ 0` (`mem_cone_iff`).
* Two half-open cones of opening less than a half-turn that meet: one contains the start of the
  other (`cone_overlap`). So cones that contain no foreign start strictly inside are disjoint
  or start on the same ray.
* **A cyclic chain of positive turns covers the plane** (`exists_mem_cone_of_cycle`): if
  `r 0, r 1, …` is periodic and every step turns positively, every nonzero `x` lies in one of the
  half-open cones `[r k, r (k + 1))`. The proof follows the sign of `det2 (r k) x` around the
  cycle; if it never enters a cone, the whole cycle lies in one half-plane, where the cotangent
  `dot v y / det2 v y` strictly increases along positive turns (`cot_lt_cot`), and a cycle cannot
  increase strictly.
* `nrm v = (|v.1| + |v.2|)⁻¹ • v` picks one point on each ray, so rays are compared by equality.

## What is a THEOREM here

* `cramer`, `mem_cone_iff`, `eq_smul_of_det2_eq_zero` — Cramer's rule and the cone test.
* `sameRay_of_empty` — two empty cones from one ray end on one ray (determinism of the next
  direction).
* `cone_overlap` — overlapping cones: one contains the other's start.
* `cot_lt_cot`, `no_cycle_of_pos` — no cycle of positive turns inside an open half-plane.
* `exists_mem_cone_of_cycle` — a cycle of positive turns covers the plane.
* `nrm_eq_of_sameRay` — `nrm` identifies rays.

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-! ## 1. Cramer's rule and the cone test -/

/-- **Cramer's rule** in the plane. -/
lemma cramer (a b x : ℝ × ℝ) : det2 a b • x = det2 x b • a + det2 a x • b := by
  ext <;> simp [det2] <;> ring

lemma det2_self (a : ℝ × ℝ) : det2 a a = 0 := by unfold det2; ring

lemma det2_swap (a b : ℝ × ℝ) : det2 b a = - det2 a b := by unfold det2; ring

lemma det2_smul_left (c : ℝ) (a b : ℝ × ℝ) : det2 (c • a) b = c * det2 a b := by
  simp [det2]; ring

lemma det2_smul_right (c : ℝ) (a b : ℝ × ℝ) : det2 a (c • b) = c * det2 a b := by
  simp [det2]; ring

lemma det2_add_left (a a' b : ℝ × ℝ) : det2 (a + a') b = det2 a b + det2 a' b := by
  simp [det2]; ring

lemma det2_add_right (a b b' : ℝ × ℝ) : det2 a (b + b') = det2 a b + det2 a b' := by
  simp [det2]; ring

/-- **The cone test.** For `det2 a b > 0`, `x = α a + β b` with `α > 0`, `β ≥ 0` exactly when
`det2 x b > 0` and `det2 a x ≥ 0`. -/
lemma mem_cone_iff {a b x : ℝ × ℝ} (hab : 0 < det2 a b) :
    (∃ α β : ℝ, 0 < α ∧ 0 ≤ β ∧ x = α • a + β • b) ↔ 0 < det2 x b ∧ 0 ≤ det2 a x := by
  constructor
  · rintro ⟨α, β, hα, hβ, rfl⟩
    simp only [det2_add_left, det2_add_right, det2_smul_left, det2_smul_right, det2_self]
    constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    refine ⟨det2 x b / det2 a b, det2 a x / det2 a b, div_pos h1 hab, div_nonneg h2 hab.le, ?_⟩
    have hc := cramer a b x
    have hne : det2 a b ≠ 0 := hab.ne'
    calc x = (det2 a b)⁻¹ • (det2 a b • x) := by rw [smul_smul, inv_mul_cancel₀ hne, one_smul]
      _ = _ := by rw [hc, smul_add, smul_smul, smul_smul, div_eq_inv_mul, div_eq_inv_mul]

/-- A vector on the line of `a` that pairs positively with a vector `b` on the positive side of
`a` is a positive multiple of `a`. -/
lemma eq_smul_of_det2_eq_zero {a b c : ℝ × ℝ} (hab : 0 < det2 a b) (hac : det2 a c = 0)
    (hcb : 0 < det2 c b) : ∃ c' : ℝ, 0 < c' ∧ c = c' • a := by
  refine ⟨det2 c b / det2 a b, div_pos hcb hab, ?_⟩
  have hc := cramer a b c
  rw [hac, zero_smul, add_zero] at hc
  calc c = (det2 a b)⁻¹ • (det2 a b • c) := by
        rw [smul_smul, inv_mul_cancel₀ hab.ne', one_smul]
    _ = _ := by rw [hc, smul_smul, div_eq_inv_mul]

/-- **Determinism of the next direction.** Two positive turns from `r` to `q` and to `q'`, none
of which has the other strictly inside, end on one ray. -/
lemma sameRay_of_empty {r q q' : ℝ × ℝ} (hq : 0 < det2 r q) (hq' : 0 < det2 r q')
    (h1 : ¬ (0 < det2 r q' ∧ 0 < det2 q' q)) (h2 : ¬ (0 < det2 r q ∧ 0 < det2 q q')) :
    ∃ c' : ℝ, 0 < c' ∧ q' = c' • q := by
  have e1 : det2 q' q ≤ 0 := by by_contra h; exact h1 ⟨hq', by linarith⟩
  have e2 : det2 q q' ≤ 0 := by by_contra h; exact h2 ⟨hq, by linarith⟩
  have e0 : det2 q q' = 0 := by rw [det2_swap] at e1; linarith
  -- `q'` is on the line of `q`, on the side of `r`'s positive turn
  have hc := cramer r q q'
  rw [det2_swap q q', e0, neg_zero, zero_smul, zero_add] at hc
  refine ⟨det2 r q' / det2 r q, div_pos hq' hq, ?_⟩
  calc q' = (det2 r q)⁻¹ • (det2 r q • q') := by
        rw [smul_smul, inv_mul_cancel₀ hq.ne', one_smul]
    _ = _ := by rw [hc, smul_smul, div_eq_inv_mul]

/-! ## 2. Overlapping cones -/

lemma det2_cyc (a b x : ℝ × ℝ) (y : ℝ × ℝ) :
    det2 a x * det2 b y = det2 b x * det2 a y + det2 a b * det2 x y := by
  unfold det2; ring

/-- One case of `cone_overlap`: `b` is at or after `a`. -/
lemma cone_overlap_aux {a a' b b' x : ℝ × ℝ} (ha : 0 < det2 a a') (hb : 0 < det2 b b')
    (hxa : 0 < det2 x a' ∧ 0 ≤ det2 a x) (hxb : 0 < det2 x b' ∧ 0 ≤ det2 b x)
    (hab : 0 ≤ det2 a b) : 0 < det2 b a' := by
  obtain ⟨hxa1, hxa2⟩ := hxa
  obtain ⟨hxb1, hxb2⟩ := hxb
  have key := det2_cyc a b x a'
  rcases hxa2.lt_or_eq with hax | hax
  · -- `x` strictly after `a`
    have hP := mul_nonneg hxb2 ha.le
    have hQ := mul_nonneg hab hxa1.le
    have hba : 0 ≤ det2 b a' := by
      by_contra hneg
      push_neg at hneg
      nlinarith [mul_neg_of_pos_of_neg hax hneg]
    rcases hba.lt_or_eq with h | h
    · exact h
    · exfalso
      rw [← h, mul_zero] at key
      have hP0 : det2 b x * det2 a a' = 0 := by linarith
      have hQ0 : det2 a b * det2 x a' = 0 := by linarith
      have h1 : det2 b x = 0 := (mul_eq_zero.1 hP0).resolve_right ha.ne'
      have h2 : det2 a b = 0 := (mul_eq_zero.1 hQ0).resolve_right hxa1.ne'
      -- then `a`, `b`, `x` are on one line through `0`, and `b ≠ 0`
      have hid : det2 a x • b = det2 b x • a + det2 a b • x := by
        ext <;> simp [det2] <;> ring
      rw [h1, h2, zero_smul, zero_smul, add_zero] at hid
      have hb0 : b ≠ 0 := by rintro rfl; simp [det2] at hb
      exact hax.ne' ((eq_zero_or_eq_zero_of_smul_eq_zero hid).resolve_right hb0)
  · -- `x` on the ray of `a`, so `b` is on it too
    obtain ⟨μ, hμ, rfl⟩ := eq_smul_of_det2_eq_zero ha hax.symm hxa1
    rw [det2_smul_right] at hxb2
    rw [det2_smul_left] at hxb1
    have hba : 0 ≤ det2 b a := nonneg_of_mul_nonneg_right (by linarith) hμ
    rw [det2_swap] at hba
    have h0 : det2 a b = 0 := by linarith
    have hab' : 0 < det2 a b' := pos_of_mul_pos_right hxb1 hμ.le
    obtain ⟨ν, hν, rfl⟩ := eq_smul_of_det2_eq_zero hab' h0 hb
    rw [det2_smul_left]
    exact mul_pos hν ha

/-- **Overlapping half-open cones.** Two half-open cones of opening less than a half-turn that
share a point: one of them contains the start of the other. -/
theorem cone_overlap {a a' b b' x : ℝ × ℝ} (ha : 0 < det2 a a') (hb : 0 < det2 b b')
    (hxa : 0 < det2 x a' ∧ 0 ≤ det2 a x) (hxb : 0 < det2 x b' ∧ 0 ≤ det2 b x) :
    (0 < det2 b a' ∧ 0 ≤ det2 a b) ∨ (0 < det2 a b' ∧ 0 ≤ det2 b a) := by
  rcases le_total 0 (det2 a b) with h | h
  · exact Or.inl ⟨cone_overlap_aux ha hb hxa hxb h, h⟩
  · have h' : 0 ≤ det2 b a := by rw [det2_swap]; linarith
    exact Or.inr ⟨cone_overlap_aux hb ha hxb hxa h', h'⟩

/-! ## 3. A cycle of positive turns covers the plane -/

/-- The dot product. -/
def dot2 (a b : ℝ × ℝ) : ℝ := a.1 * b.1 + a.2 * b.2

/-- **The cotangent increases along positive turns** inside the open half-plane
`det2 · y > 0`. -/
lemma cot_lt_cot {v w y : ℝ × ℝ} (hv : 0 < det2 v y) (hw : 0 < det2 w y)
    (hvw : 0 < det2 v w) : dot2 v y / det2 v y < dot2 w y / det2 w y := by
  rw [div_lt_div_iff₀ hv hw]
  have hy : 0 < dot2 y y := by
    unfold dot2
    rcases eq_or_ne y.1 0 with h1 | h1
    · have : y.2 ≠ 0 := by
        rintro h2; simp [det2, h1, h2] at hv
      nlinarith [mul_self_pos.2 this, mul_self_nonneg y.1]
    · nlinarith [mul_self_pos.2 h1, mul_self_nonneg y.2]
  have hid : dot2 w y * det2 v y - dot2 v y * det2 w y = dot2 y y * det2 v w := by
    unfold dot2 det2; ring
  nlinarith

/-- **No cycle of positive turns inside an open half-plane.** -/
theorem no_cycle_of_pos {M : ℕ} (hM : 0 < M) (y : ℝ × ℝ) (s : ℕ → ℝ × ℝ)
    (hper : s M = s 0) (hpos : ∀ t, t ≤ M → 0 < det2 (s t) y)
    (hstep : ∀ t, t < M → 0 < det2 (s t) (s (t + 1))) : False := by
  have hmono : ∀ t, t ≤ M → 0 < t →
      dot2 (s 0) y / det2 (s 0) y < dot2 (s t) y / det2 (s t) y := by
    intro t
    induction t with
    | zero => intro _ h; omega
    | succ t ih =>
      intro ht _
      have h1 := cot_lt_cot (hpos t (by omega)) (hpos (t + 1) ht) (hstep t (by omega))
      rcases Nat.eq_zero_or_pos t with h0 | h0
      · subst h0; exact h1
      · exact (ih (by omega) h0).trans h1
  have := hmono M le_rfl hM
  rw [hper] at this
  exact lt_irrefl _ this

/-- **A cycle of positive turns covers the plane.** If `r` is `M`-periodic and every step turns
positively, every nonzero `x` lies in some half-open cone `[r k, r (k + 1))`, `k < M`. -/
theorem exists_mem_cone_of_cycle {M : ℕ} (hM : 0 < M) (r : ℕ → ℝ × ℝ)
    (hper : ∀ k, r (k + M) = r k) (hstep : ∀ k, 0 < det2 (r k) (r (k + 1))) {x : ℝ × ℝ}
    (hx : x ≠ 0) : ∃ k, k < M ∧ 0 < det2 x (r (k + 1)) ∧ 0 ≤ det2 (r k) x := by
  -- periodicity, read modulo `M`
  have hmod : ∀ k, r k = r (k % M) := by
    intro k
    conv_lhs => rw [← Nat.mod_add_div k M]
    induction k / M with
    | zero => simp
    | succ q ih => rw [Nat.mul_succ, ← Nat.add_assoc, hper, ih]
  by_contra hno
  push_neg at hno
  -- the negation for every index, not only those below `M`
  have hno' : ∀ k, 0 < det2 x (r (k + 1)) → det2 (r k) x < 0 := by
    intro k h
    have h1 : r (k + 1) = r (k % M + 1) := by
      rw [hmod (k + 1), hmod (k % M + 1), Nat.add_mod k 1 M, Nat.add_mod (k % M) 1 M,
        Nat.mod_mod]
    rw [hmod k]
    rw [h1] at h
    exact hno _ (Nat.mod_lt _ hM) h
  by_cases hA : ∃ k0, 0 ≤ det2 (r k0) x
  · obtain ⟨k0, hk0⟩ := hA
    -- the sign `det2 (r k) x ≥ 0` propagates
    have hprop : ∀ j, 0 ≤ det2 (r (k0 + j)) x := by
      intro j
      induction j with
      | zero => simpa using hk0
      | succ j ih =>
        have : ¬ 0 < det2 x (r (k0 + j + 1)) := fun h => (hno' _ h).not_ge ih
        rw [← Nat.add_assoc, det2_swap]; linarith
    -- some step is strictly inside the half-plane
    have hstrict : ∃ j, 0 < det2 (r (k0 + j)) x := by
      by_contra hall
      push_neg at hall
      have h0 : det2 (r k0) x = 0 := le_antisymm (by simpa using hall 0) (by simpa using hk0)
      have h1 : det2 (r (k0 + 1)) x = 0 := le_antisymm (hall 1) (hprop 1)
      have hid : det2 (r k0) x • r (k0 + 1) =
          det2 (r (k0 + 1)) x • r k0 + det2 (r k0) (r (k0 + 1)) • x := by
        ext <;> simp [det2] <;> ring
      rw [h0, h1, zero_smul, zero_smul, zero_add] at hid
      exact hx ((eq_zero_or_eq_zero_of_smul_eq_zero hid.symm).resolve_left (hstep k0).ne')
    obtain ⟨j, hj⟩ := hstrict
    -- and stays strictly inside from there on
    have hall : ∀ t, 0 < det2 (r (k0 + j + t)) x := by
      intro t
      induction t with
      | zero => simpa using hj
      | succ t ih =>
        rcases (hprop (j + t + 1)).lt_or_eq with h | h
        · rwa [show k0 + j + (t + 1) = k0 + (j + t + 1) by omega]
        · exfalso
          -- the next direction would be on the ray of `x`, and the one after it outside
          have hst := hstep (k0 + j + t)
          rw [show k0 + j + t + 1 = k0 + (j + t + 1) by omega] at hst
          set s0 := r (k0 + j + t)
          set s1 := r (k0 + (j + t + 1))
          have hc := cramer s0 x s1
          rw [← h, zero_smul, zero_add] at hc
          have hs1 : s1 = (det2 s0 s1 / det2 s0 x) • x := by
            calc s1 = (det2 s0 x)⁻¹ • (det2 s0 x • s1) := by
                  rw [smul_smul, inv_mul_cancel₀ ih.ne', one_smul]
              _ = _ := by rw [hc, smul_smul, div_eq_inv_mul]
          have hst2 : 0 < det2 s1 (r (k0 + (j + t + 1) + 1)) := hstep (k0 + (j + t + 1))
          rw [hs1, det2_smul_left] at hst2
          have hn := hprop (j + t + 2)
          rw [show k0 + (j + t + 2) = k0 + (j + t + 1) + 1 by omega, det2_swap] at hn
          have hpos : 0 < det2 s0 s1 / det2 s0 x := div_pos hst ih
          nlinarith
    exact no_cycle_of_pos hM x (fun t => r (k0 + j + t))
      (by simp only [Nat.add_zero]; rw [hper]) (fun t _ => hall t)
      (fun t _ => by
        show 0 < det2 (r (k0 + j + t)) (r (k0 + j + (t + 1)))
        rw [show k0 + j + (t + 1) = k0 + j + t + 1 by omega]; exact hstep _)
  · push_neg at hA
    exact no_cycle_of_pos hM (-x) r (by simpa using hper 0)
      (fun t _ => by
        have := hA t
        have e : det2 (r t) (-x) = - det2 (r t) x := by simp [det2]; ring
        rw [e]; linarith)
      (fun t _ => hstep t)

/-! ## 4. One point on each ray -/

/-- The point of the ray of `v` on the unit sphere of the `ℓ¹` norm. -/
noncomputable def nrm (v : ℝ × ℝ) : ℝ × ℝ := (|v.1| + |v.2|)⁻¹ • v

lemma l1_pos {v : ℝ × ℝ} (hv : v ≠ 0) : 0 < |v.1| + |v.2| := by
  rcases eq_or_ne v.1 0 with h1 | h1
  · have : v.2 ≠ 0 := fun h2 => hv (Prod.ext h1 h2)
    have := abs_pos.2 this; have := abs_nonneg v.1; linarith
  · have := abs_pos.2 h1; have := abs_nonneg v.2; linarith

lemma nrm_l1 {v : ℝ × ℝ} (hv : v ≠ 0) : |(nrm v).1| + |(nrm v).2| = 1 := by
  have h := l1_pos hv
  simp only [nrm, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, abs_mul, abs_inv,
    abs_of_pos h]
  rw [← mul_add, inv_mul_cancel₀ h.ne']

lemma nrm_eq_smul (v : ℝ × ℝ) : nrm v = (|v.1| + |v.2|)⁻¹ • v := rfl

/-- `nrm` identifies rays: a positive multiple has the same `nrm`. -/
lemma nrm_smul {c : ℝ} (hc : 0 < c) (v : ℝ × ℝ) : nrm (c • v) = nrm v := by
  have e : |(c • v).1| + |(c • v).2| = c * (|v.1| + |v.2|) := by
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, abs_mul, abs_of_pos hc]; ring
  rw [nrm, nrm, e, smul_smul, mul_inv_rev, mul_assoc, inv_mul_cancel₀ hc.ne', mul_one]

/-- **`nrm` identifies rays.** Two `ℓ¹`-unit vectors on one ray are equal. -/
lemma nrm_eq_of_sameRay {a b : ℝ × ℝ} (ha : |a.1| + |a.2| = 1) (hb : |b.1| + |b.2| = 1)
    {c : ℝ} (hc : 0 < c) (h : b = c • a) : b = a := by
  have : c = 1 := by
    rw [h] at hb
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, abs_mul, abs_of_pos hc] at hb
    rw [← mul_add, ha, mul_one] at hb
    exact hb
  rw [h, this, one_smul]

end QOU.MathlibExt.PL
