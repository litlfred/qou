/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.PlaneSplit

set_option autoImplicit false

/-!
# The closure of a braid split along one strand

Let `B` be a braid on `k + b + 1` strands that is a braid `B₁` on the positions `0, …, k`,
followed by a braid `B₂` on the positions `k, …, k + b` (`Juxt`). Between the two, a strand at a
position `q < k` runs straight past `B₂`, and a strand at a position `q > k` runs straight past
`B₁`.

In the side closure of `B` each of these straight runs lies, with its closing arc, in a plane of
its own. So the arc can be pulled back, within that plane, until it goes up at the end of `B₁`
(for `q < k`) or comes down at the start of `B₂` (for `q > k`). What is left is the picture of
`GenBraid.exists_planeSplit`: the two side closures next to each other, joined along the strand
at position `k`.

## What is a DEFINITION here

* `GenBraid.xn`, `GenBraid.posn` : breakpoints and positions with an index in `ℕ`.
* `GenBraid.Juxt B B₁ B₂ π` : `B` is `B₁` followed by `B₂` along one shared strand; `π` is the
  permutation of the strands between the two.
* `GenBraid.Juxt.Active`, `GenBraid.Juxt.left`, `GenBraid.Juxt.right` : the strand pieces that
  are not straight runs, and the ends of the arcs when these runs are left out.

## What is a THEOREM here

* `GenBraid.Juxt.edgeSystem` : the braid without the straight runs, closed by arcs, is an edge
  system.
* `GenBraid.Juxt.deltaEquiv_join` : the closure of `B` is Δ-equivalent to the joined link.
* `GenBraid.Juxt.isConnectedSum` : **the closure of `B` is a connected sum of the closures of
  `B₁` and `B₂`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

namespace GenBraid

section nat

variable {n K : ℕ} (B : GenBraid n K)

/-- The breakpoint number `j`, for `j ≤ K`. -/
def xn (j : ℕ) : ℝ := B.x ⟨min j K, by omega⟩

/-- The `(y, z)` of strand `p` at breakpoint number `j`, for `j ≤ K`. -/
def posn (p : Fin n) (j : ℕ) : ℝ × ℝ := B.pos p ⟨min j K, by omega⟩

/-- The vertex of strand `p` at breakpoint number `j`, for `j ≤ K`. -/
def vn (p : Fin n) (j : ℕ) : Fin 3 → ℝ := ![B.xn j, (B.posn p j).1, (B.posn p j).2]

lemma x_eq (j : Fin (K + 1)) : B.x j = B.xn j := by
  unfold xn; congr 1; exact Fin.ext (by have := j.isLt; simp; omega)

lemma pos_eq (p : Fin n) (j : Fin (K + 1)) : B.pos p j = B.posn p j := by
  unfold posn; congr 1; exact Fin.ext (by have := j.isLt; simp; omega)

lemma vtx_eq (p : Fin n) (j : Fin (K + 1)) : B.vtx p j = B.vn p j := by
  simp only [vtx, vn, x_eq, pos_eq]

lemma stripS_eq (p : Fin n) (j : Fin K) : B.stripS (p, j) = B.vn p j := B.vtx_eq p j.castSucc

lemma stripT_eq (p : Fin n) (j : Fin K) : B.stripT (p, j) = B.vn p (j + 1) := B.vtx_eq p j.succ

lemma xn_zero : B.xn 0 = 0 := by
  rw [← B.x_zero, x_eq]; rfl

lemma xn_last : B.xn K = B.x (Fin.last K) := by rw [x_eq]; rfl

lemma posn_zero (p : Fin n) : B.posn p 0 = (-lvl p, 0) := by
  rw [← B.pos_zero, pos_eq]; rfl

lemma posn_last (p : Fin n) : B.posn p K = (-lvl (B.perm p), 0) := by
  rw [← B.pos_last, pos_eq]; rfl

lemma vn_eq {p q : Fin n} {j : ℕ} (h : B.posn p j = (-lvl q, 0)) :
    B.vn p j = arcPt (-lvl q) (B.xn j, 0) := by
  simp [vn, h, arcPt]

lemma xn_lt {i j : ℕ} (hij : i < j) (hj : j ≤ K) : B.xn i < B.xn j :=
  B.x_strictMono (Fin.lt_def.2 (by simp; omega))

lemma xn_le {i j : ℕ} (hij : i ≤ j) (hj : j ≤ K) : B.xn i ≤ B.xn j :=
  B.x_strictMono.monotone (Fin.le_def.2 (by simp; omega))

lemma posn_fst_le (p : Fin n) (j : ℕ) : (B.posn p j).1 ≤ -1 := B.pos_fst_le _ _

end nat

variable {k b K₁ K₂ : ℕ}

/-- Position `p` of the first braid as a position of the product. -/
def upL (b : ℕ) (p : Fin (k + 1)) : Fin (k + b + 1) := ⟨p, by omega⟩

/-- Position `r` of the second braid as a position of the product. -/
def upR (k : ℕ) (r : Fin (b + 1)) : Fin (k + b + 1) := ⟨k + r, by omega⟩

/-- **`B` is `B₁` followed by `B₂`, sharing the strand at position `k`.** The braid `B₁` is on the
positions `0, …, k`, the braid `B₂` on the positions `k, …, k + b`. The strand that starts at `p`
is at position `π p` between the two. -/
structure Juxt (B : GenBraid (k + b + 1) (K₁ + K₂)) (B₁ : GenBraid (k + 1) K₁)
    (B₂ : GenBraid (b + 1) K₂) (π : Equiv.Perm (Fin (k + b + 1))) : Prop where
  x₁ : ∀ j ≤ K₁, B.xn j = B₁.xn j
  x₂ : ∀ j ≤ K₂, B.xn (K₁ + j) = B₁.xn K₁ + B₂.xn j
  π₁ : ∀ p : Fin (k + 1), π (upL b p) = upL b (B₁.perm p)
  π₂ : ∀ p, k < p.val → π p = p
  pos₁ : ∀ p : Fin (k + 1), ∀ j ≤ K₁, B.posn (upL b p) j = B₁.posn p j
  low : ∀ p, k < p.val → ∀ j ≤ K₁, B.posn p j = (-lvl p, 0)
  pos₂ : ∀ p (r : Fin (b + 1)), (π p).val = k + r.val → ∀ j ≤ K₂,
    B.posn p (K₁ + j) = ((B₂.posn r j).1 - k, (B₂.posn r j).2)
  high : ∀ p, (π p).val < k → ∀ j ≤ K₂, B.posn p (K₁ + j) = (-lvl (π p), 0)
  /-- The strands of `B₁` stay on one side of its last position. -/
  le : ∀ p, ∀ j ≤ K₁, -((k : ℝ) + 1) ≤ (B₁.posn p j).1

namespace Juxt

variable {B : GenBraid (k + b + 1) (K₁ + K₂)} {B₁ : GenBraid (k + 1) K₁}
  {B₂ : GenBraid (b + 1) K₂} {π : Equiv.Perm (Fin (k + b + 1))}

lemma exists_upL {p : Fin (k + b + 1)} (hp : p.val ≤ k) : ∃ p', p = upL b p' :=
  ⟨⟨p, by omega⟩, rfl⟩

lemma exists_upR {p : Fin (k + b + 1)} (hp : k ≤ p.val) : ∃ r : Fin (b + 1), p.val = k + r.val :=
  ⟨⟨p - k, by omega⟩, by simp; omega⟩

lemma π_le (h : Juxt B B₁ B₂ π) {p : Fin (k + b + 1)} : (π p).val ≤ k ↔ p.val ≤ k := by
  constructor
  · intro hp
    by_contra hlt
    rw [h.π₂ p (by omega)] at hp
    omega
  · intro hp
    obtain ⟨p', rfl⟩ := exists_upL hp
    rw [h.π₁]
    exact Nat.lt_succ_iff.1 (B₁.perm p').isLt

lemma posn_mid (h : Juxt B B₁ B₂ π) (p : Fin (k + b + 1)) : B.posn p K₁ = (-lvl (π p), 0) := by
  by_cases hp : p.val ≤ k
  · obtain ⟨p', rfl⟩ := exists_upL hp
    rw [h.pos₁ _ _ le_rfl, posn_last, h.π₁]; rfl
  · rw [h.low p (by omega) _ le_rfl, h.π₂ p (by omega)]

lemma vn_mid (h : Juxt B B₁ B₂ π) (p : Fin (k + b + 1)) :
    B.vn p K₁ = arcPt (-lvl (π p)) (B.xn K₁, 0) := B.vn_eq (h.posn_mid p)

lemma perm_eq (h : Juxt B B₁ B₂ π) {p : Fin (k + b + 1)} (hp : (π p).val < k) :
    B.perm p = π p := by
  have h1 := h.high p hp K₂ le_rfl
  rw [posn_last] at h1
  exact lvl_injective (neg_injective (congrArg Prod.fst h1))

lemma y_ge (h : Juxt B B₁ B₂ π) {p : Fin (k + b + 1)} (hp : p.val ≤ k) {j : ℕ} (hj : j ≤ K₁) :
    -((k : ℝ) + 1) ≤ (B.posn p j).1 := by
  obtain ⟨p', rfl⟩ := exists_upL hp
  rw [h.pos₁ _ _ hj]
  exact h.le _ _ hj

lemma y_le (h : Juxt B B₁ B₂ π) {p : Fin (k + b + 1)} (hp : k ≤ (π p).val) {j : ℕ}
    (hj : K₁ ≤ j) (hj' : j ≤ K₁ + K₂) : (B.posn p j).1 ≤ -((k : ℝ) + 1) := by
  obtain ⟨r, hr⟩ := exists_upR hp
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [h.pos₂ p r hr i (by omega)]
  have := B₂.posn_fst_le r i
  simp only
  linarith

lemma le_perm (h : Juxt B B₁ B₂ π) {p : Fin (k + b + 1)} (hp : k ≤ (π p).val) :
    k ≤ (B.perm p).val := by
  have h1 := h.y_le hp (Nat.le_add_right K₁ K₂) le_rfl
  rw [posn_last] at h1
  have h2 : (k : ℝ) + 1 ≤ lvl (B.perm p) := by simpa using h1
  unfold lvl at h2
  exact_mod_cast (by linarith : (k : ℝ) ≤ (B.perm p).val)

variable (π) in
/-- The strand pieces that are not straight runs past the other braid. -/
def Active (i : Fin (k + b + 1) × Fin (K₁ + K₂)) : Prop :=
  (i.2.val < K₁ ∧ i.1.val ≤ k) ∨ (K₁ ≤ i.2.val ∧ k ≤ (π i.1).val)

variable (B) in
/-- The left end of the arc of position `q`. -/
noncomputable def left (q : Fin (k + b + 1)) : ℝ := if q.val ≤ k then 0 else B.xn K₁

variable (B) in
/-- The right end of the arc of position `q`. -/
noncomputable def right (q : Fin (k + b + 1)) : ℝ :=
  if q.val < k then B.xn K₁ else B.xn (K₁ + K₂)

variable (B π) in
/-- Starts of the edges: the pieces of `Active` and the plane arcs `a q`. -/
def srcA (M : ℕ) (a : Fin (k + b + 1) → ℕ → ℝ × ℝ) :
    {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin M) → Fin 3 → ℝ :=
  Sum.elim (fun i => B.stripS i.1) (arcS (fun q => -lvl q) M a)

variable (B π) in
/-- Ends of the edges: the pieces of `Active` and the plane arcs `a q`. -/
def tgtA (M : ℕ) (a : Fin (k + b + 1) → ℕ → ℝ × ℝ) :
    {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin M) → Fin 3 → ℝ :=
  Sum.elim (fun i => B.stripT i.1) (arcT (fun q => -lvl q) M a)

lemma left_lt_right (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (q : Fin (k + b + 1)) :
    left B q < right B q := by
  have h1 : 0 < B.xn K₁ := by rw [← B.xn_zero]; exact B.xn_lt hK₁ (by omega)
  have h2 : B.xn K₁ < B.xn (K₁ + K₂) := B.xn_lt (by omega) le_rfl
  unfold left right
  split_ifs
  · exact h1
  · linarith
  · omega
  · exact h2

/-- **The braid without the straight runs, closed by plane arcs, is an edge system.** -/
theorem edgeSystem (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct) {H : ℝ}
    (hH : ∀ p j, (B.pos p j).2 < H) {M : ℕ} (hM : 0 < M) {a : Fin (k + b + 1) → ℕ → ℝ × ℝ}
    (hP : ∀ q, PathInj M (a q))
    (hA : ∀ q, ∀ j < M, ∀ u ∈ Ico (0 : ℝ) 1, ∀ x z, left B q ≤ x → x < right B q → z < H →
      (x = left B q → z = 0) → (1 - u) • a q j + u • a q (j + 1) ≠ (x, z))
    (h0 : ∀ q, a q 0 = (right B q, 0)) (h1 : ∀ q, a q M = (left B q, 0)) :
    EdgeSystem ℝ (srcA B π M a) (tgtA B π M a) := by
  have x0 : 0 < B.xn K₁ := by rw [← B.xn_zero]; exact B.xn_lt hK₁ (by omega)
  have xK : B.xn K₁ < B.xn (K₁ + K₂) := B.xn_lt (by omega) le_rfl
  have xl : B.xn (K₁ + K₂) = B.x (Fin.last (K₁ + K₂)) := B.xn_last
  have lvlk : ∀ q : Fin (k + b + 1), lvl q ≤ (k : ℝ) + 1 ↔ q.val ≤ k := fun q => by
    unfold lvl
    exact ⟨fun h => by exact_mod_cast (by linarith : (q.val : ℝ) ≤ k),
      fun h => by have : (q.val : ℝ) ≤ k := by exact_mod_cast h
                  linarith⟩
  have lvlk' : ∀ q : Fin (k + b + 1), (k : ℝ) + 1 ≤ lvl q ↔ k ≤ q.val := fun q => by
    unfold lvl
    exact ⟨fun h => by exact_mod_cast (by linarith : (k : ℝ) ≤ q.val),
      fun h => by have : (k : ℝ) ≤ q.val := by exact_mod_cast h
                  linarith⟩
  refine edgeSystem_stripArcs hM ?_ (fun q q' hq => lvl_injective (neg_injective hq)) hP ?_ ?_ ?_
    ?_ ?_
  · rintro ⟨i, hi⟩ ⟨j, hj⟩ u u' hu hu' he
    obtain ⟨h1, h2⟩ := B.strip_inj hB i j u u' hu hu' he
    exact ⟨Subtype.ext h1, h2⟩
  · rintro ⟨⟨p, j⟩, hi⟩ u hu q hy i hiM u' hu'
    obtain ⟨r1, r2, -, r4, r5⟩ := B.strip_region hH (p, j) hu
    have hx := B.xlerp_mem j hu
    rw [x_eq, x_eq] at hx
    simp only [Fin.coe_castSucc, Fin.val_succ] at hx
    simp only [strip_lerp] at hy ⊢
    have hy' : (B.lerpYZ p j u).1 = -lvl q := hy
    have ey : (B.lerpYZ p j u).1 = (1 - u) * (B.posn p j).1 + u * (B.posn p (j + 1)).1 := by
      simp only [lerpYZ, pos_eq]; rfl
    rw [ey] at hy'
    refine hA q i hiM u' hu' (B.xlerp j u) (B.lerpYZ p j u).2 ?_ ?_ r4 ?_ <;>
      rcases hi with ⟨hj, hp⟩ | ⟨hj, hp⟩ <;> simp only at hj hp
    -- a piece of `B₁`
    · have y1 := h.y_ge hp (show j.val ≤ K₁ by omega)
      have y2 := h.y_ge hp (show j.val + 1 ≤ K₁ by omega)
      have : q.val ≤ k := (lvlk q).1 (by nlinarith [hu.1, hu.2])
      rw [left, if_pos this]; exact r1
    · have : B.xn K₁ ≤ B.xn j := B.xn_le hj (by omega)
      unfold left; split_ifs <;> linarith
    · have : B.xn (j + 1) ≤ B.xn K₁ := B.xn_le (by omega) (by omega)
      unfold right; split_ifs <;> linarith
    -- a piece of `B₂`
    · have y1 := h.y_le hp hj (by omega)
      have y2 := h.y_le hp (show K₁ ≤ j.val + 1 by omega) (by omega)
      have : k ≤ q.val := (lvlk' q).1 (by nlinarith [hu.1, hu.2])
      rw [right, if_neg (by omega), xl]; exact r2
    · have y1 := h.y_ge hp (show j.val ≤ K₁ by omega)
      have y2 := h.y_ge hp (show j.val + 1 ≤ K₁ by omega)
      have : q.val ≤ k := (lvlk q).1 (by nlinarith [hu.1, hu.2])
      rw [left, if_pos this]; exact r5
    · intro hxl
      have h3 : B.xn K₁ ≤ B.xn j := B.xn_le hj (by omega)
      have h5 : B.xlerp j u = B.xn K₁ := by
        unfold left at hxl; split_ifs at hxl
        · linarith
        · exact hxl
      have h6 : j.val = K₁ := by
        by_contra hne
        have := B.xn_lt (show K₁ < j.val by omega) (show j.val ≤ K₁ + K₂ by omega)
        linarith
      have h7 : B.xlerp j u = B.xlerp j 0 := by
        rw [h5, xlerp_zero, x_eq]; simp [h6]
      obtain ⟨-, rfl⟩ := B.xlerp_injective hu ⟨le_rfl, one_pos⟩ h7
      show (B.lerpYZ p j 0).2 = 0
      rw [lerpYZ_zero, pos_eq]
      simp only [Fin.coe_castSucc]
      rw [h6, h.posn_mid]
  · rintro ⟨⟨p, j⟩, hi⟩
    show (∃ i : {i // Active (K₁ := K₁) (K₂ := K₂) π i}, B.stripS i.1 = B.stripT (p, j)) ∨ _
    rw [stripT_eq]
    rcases hi with ⟨hj, hp⟩ | ⟨hj, hp⟩ <;> simp only at hj hp
    · by_cases hj1 : j.val + 1 < K₁
      · exact Or.inl ⟨⟨(p, ⟨j + 1, by omega⟩), Or.inl ⟨hj1, hp⟩⟩, B.stripS_eq _ _⟩
      · have e : j.val + 1 = K₁ := by omega
        by_cases hq : (π p).val < k
        · right
          exact ⟨π p, by rw [h0, right, if_pos hq, e, h.vn_mid]⟩
        · left
          refine ⟨⟨(p, ⟨j + 1, by omega⟩), Or.inr ⟨e.ge, by simp only; omega⟩⟩, B.stripS_eq _ _⟩
    · by_cases hj1 : j.val + 1 < K₁ + K₂
      · exact Or.inl ⟨⟨(p, ⟨j + 1, hj1⟩), Or.inr ⟨by simp only; omega, hp⟩⟩, B.stripS_eq _ _⟩
      · right
        have e : j.val + 1 = K₁ + K₂ := by omega
        have := h.le_perm hp
        exact ⟨B.perm p, by rw [h0, right, if_neg (by omega), e, B.vn_eq (B.posn_last p)]⟩
  · rintro ⟨⟨p, j⟩, hi⟩
    show (∃ i : {i // Active (K₁ := K₁) (K₂ := K₂) π i}, B.stripT i.1 = B.stripS (p, j)) ∨ _
    rw [stripS_eq]
    have prev : ∀ hj0 : 0 < j.val, Active (K₁ := K₁) (K₂ := K₂) π (p, ⟨j - 1, by omega⟩) →
        ∃ i : {i // Active (K₁ := K₁) (K₂ := K₂) π i}, B.stripT i.1 = B.vn p j := fun hj0 ha =>
      ⟨⟨_, ha⟩, by rw [stripT_eq]; simp only; rw [Nat.sub_add_cancel hj0]⟩
    rcases hi with ⟨hj, hp⟩ | ⟨hj, hp⟩ <;> simp only at hj hp
    · by_cases hj0 : 0 < j.val
      · exact Or.inl (prev hj0 (Or.inl ⟨by simp only; omega, hp⟩))
      · right
        have e : j.val = 0 := by omega
        exact ⟨p, by rw [h1, left, if_pos hp, e, B.vn_eq (B.posn_zero p), B.xn_zero]⟩
    · by_cases hj1 : K₁ < j.val
      · exact Or.inl (prev (by omega) (Or.inr ⟨by simp only; omega, hp⟩))
      · have e : j.val = K₁ := by omega
        by_cases hq : (π p).val = k
        · exact Or.inl (prev (by omega) (Or.inl ⟨by simp only; omega, h.π_le.1 hq.le⟩))
        · right
          exact ⟨π p, by rw [h1, left, if_neg (by omega), e, h.vn_mid]⟩
  · intro q
    rw [h1, left]
    split_ifs with hq
    · refine ⟨⟨(q, ⟨0, by omega⟩), Or.inl ⟨hK₁, hq⟩⟩, ?_⟩
      show B.stripS _ = _
      rw [stripS_eq, B.vn_eq (B.posn_zero q), B.xn_zero]
    · refine ⟨⟨(π.symm q, ⟨K₁, by omega⟩), Or.inr ⟨le_rfl, ?_⟩⟩, ?_⟩
      · simp only [Equiv.apply_symm_apply]; omega
      · show B.stripS _ = _
        rw [stripS_eq, h.vn_mid, Equiv.apply_symm_apply]
  · intro q
    rw [h0, right]
    split_ifs with hq
    · have hp : (π.symm q).val ≤ k := h.π_le.1 (by rw [Equiv.apply_symm_apply]; omega)
      refine ⟨⟨(π.symm q, ⟨K₁ - 1, by omega⟩), Or.inl ⟨by simp only; omega, hp⟩⟩, ?_⟩
      show B.stripT _ = _
      rw [stripT_eq]
      simp only
      rw [Nat.sub_add_cancel hK₁, h.vn_mid, Equiv.apply_symm_apply]
    · have hp : k ≤ (π (B.perm.symm q)).val := by
        by_contra hlt
        have := h.perm_eq (p := B.perm.symm q) (by omega)
        rw [Equiv.apply_symm_apply] at this
        rw [← this] at hlt
        omega
      refine ⟨⟨(B.perm.symm q, ⟨K₁ + K₂ - 1, by omega⟩), Or.inr ⟨by simp only; omega, hp⟩⟩, ?_⟩
      show B.stripT _ = _
      rw [stripT_eq]
      simp only
      rw [Nat.sub_add_cancel (by omega), B.vn_eq (B.posn_last _), Equiv.apply_symm_apply]

/-! ## Pulling the arcs back -/

variable (B) in
/-- The arcs at time `t`: pulled back at `t = 0`, of full length at `t = 1`. -/
noncomputable def pullArc (H t : ℝ) (q : Fin (k + b + 1)) : ℕ → ℝ × ℝ :=
  arc₅ (left B q) (right B q) H (t * (B.xn (K₁ + K₂) - right B q))
    (if q.val < k then (1 - t) * (H / 2) else H / 2) (t * left B q)
    (if k < q.val then (1 - t) * (H / 2) else H / 2)

lemma arcOK (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) {H : ℝ} (hH0 : 0 < H) {t : ℝ} (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) (q : Fin (k + b + 1)) :
    ArcOK (left B q) (right B q) H (t * (B.xn (K₁ + K₂) - right B q))
      (if q.val < k then (1 - t) * (H / 2) else H / 2) (t * left B q)
      (if k < q.val then (1 - t) * (H / 2) else H / 2) := by
  have x0 : 0 < B.xn K₁ := by rw [← B.xn_zero]; exact B.xn_lt hK₁ (by omega)
  have xK : B.xn K₁ < B.xn (K₁ + K₂) := B.xn_lt (by omega) le_rfl
  have hh : 0 ≤ (1 - t) * (H / 2) := mul_nonneg (by linarith) (by linarith)
  have hh' : (1 - t) * (H / 2) < H := by nlinarith
  refine ⟨left_lt_right hK₁ hK₂ q, mul_nonneg ht0 ?_, ?_, ?_, ?_, mul_nonneg ht0 ?_, ?_, ?_, ?_⟩
  · unfold right; split_ifs <;> linarith
  · split_ifs <;> linarith
  · split_ifs <;> linarith
  · unfold right; split_ifs
    · rcases ht1.lt_or_eq with h | rfl
      · right; exact mul_pos (by linarith) (by linarith)
      · left; linarith
    · right; linarith
  · unfold left; split_ifs <;> linarith
  · split_ifs <;> linarith
  · split_ifs <;> linarith
  · unfold left; split_ifs with h1 h2
    · omega
    · right; linarith
    · rcases ht1.lt_or_eq with h | rfl
      · right; exact mul_pos (by linarith) (by linarith)
      · left; linarith
    · omega

lemma edgeSystem_pull (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct)
    {H : ℝ} (hH0 : 0 < H) (hH : ∀ p j, (B.pos p j).2 < H) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    EdgeSystem ℝ (srcA B π 5 (pullArc B H t)) (tgtA B π 5 (pullArc B H t)) :=
  h.edgeSystem hK₁ hK₂ hB hH (by norm_num) (fun q => arc₅_pathInj (arcOK hK₁ hK₂ hH0 ht0 ht1 q))
    (fun q _ hj _ hu _ _ hx hx' hz h0 =>
      arc₅_avoid (arcOK hK₁ hK₂ hH0 ht0 ht1 q) hj hu hx hx' hz h0)
    (fun _ => rfl) (fun _ => rfl)

/-- A point of a horizontal segment. -/
lemma arcPt_openSegment {y a x c z : ℝ} (h1 : a < x) (h2 : x < c) :
    arcPt y (x, z) ∈ openSegment ℝ (arcPt y (a, z)) (arcPt y (c, z)) := by
  have hd : 0 < c - a := by linarith
  have e : (x - a) / (c - a) * (c - a) = x - a := div_mul_cancel₀ _ hd.ne'
  refine ⟨1 - (x - a) / (c - a), (x - a) / (c - a),
    sub_pos.2 ((div_lt_one hd).2 (by linarith)), div_pos (by linarith) hd, by ring, ?_⟩
  ext i
  fin_cases i <;> simp [arcPt] <;> linarith

lemma arcPt_mid {y x H : ℝ} :
    arcPt y (x, H / 2) ∈ openSegment ℝ (arcPt y (x, 0)) (arcPt y (x, H)) ∧
    arcPt y (x, H / 2) ∈ openSegment ℝ (arcPt y (x, H)) (arcPt y (x, 0)) := by
  constructor <;> refine ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, ?_⟩ <;>
    ext i <;> fin_cases i <;> simp [arcPt] <;> ring

variable (B) in
/-- The number of points inserted on side `j` of the full arc of `q`. -/
def runLen (q : Fin (k + b + 1)) : ℕ → ℕ
  | 0 => if q.val < k then K₂ - 1 else 0
  | 1 => if q.val < k then 1 else 0
  | 2 => 0
  | 3 => if k < q.val then 1 else 0
  | _ => if k < q.val then K₁ - 1 else 0

variable (B) in
/-- The points on side `j` of the full arc of `q`: the breakpoints of the straight run, and the
midpoints of the vertical sides. -/
noncomputable def runPt (H : ℝ) (q : Fin (k + b + 1)) : ℕ → ℕ → ℝ × ℝ
  | 0, i => if q.val < k then (B.xn (K₁ + i), 0)
      else if i = 0 then (B.xn (K₁ + K₂), 0) else (B.xn (K₁ + K₂), H / 2)
  | 1, i => if q.val < k then
        if i = 0 then (B.xn (K₁ + K₂), 0) else if i = 1 then (B.xn (K₁ + K₂), H / 2)
          else (B.xn (K₁ + K₂), H)
      else if i = 0 then (B.xn (K₁ + K₂), H / 2) else (B.xn (K₁ + K₂), H)
  | 2, i => if i = 0 then (B.xn (K₁ + K₂), H) else (0, H)
  | 3, i => if k < q.val then if i = 0 then (0, H) else if i = 1 then (0, H / 2) else (0, 0)
      else if i = 0 then (0, H) else (0, H / 2)
  | _, i => if k < q.val then (B.xn i, 0) else if i = 0 then (0, H / 2) else (0, 0)

/-- **Restoring the straight runs**: the closure of `B` is Δ-equivalent to the link of its
active pieces and the pulled back arcs. -/
theorem deltaEquiv_pull (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct)
    {H : ℝ} (hH0 : 0 < H) (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (srcA B π 5 (pullArc B H 0)) (tgtA B π 5 (pullArc B H 0))) :
    DeltaEquiv (B.genClosure hB) L := by
  have E1 := h.edgeSystem_pull hK₁ hK₂ hB hH0 hH zero_le_one le_rfl
  obtain ⟨L₁, hL₁⟩ := E1.exists_link
  -- push the arcs out
  have d1 : DeltaEquiv L L₁ := by
    refine EdgeSystem.deltaEquiv_of_family (fun t => srcA B π 5 (pullArc B H t.1))
      (fun t => tgtA B π 5 (pullArc B H t.1)) ?_ ?_
      (fun t => h.edgeSystem_pull hK₁ hK₂ hB hH0 hH t.2.1 t.2.2) hL hL₁
    all_goals
      rintro (i | ⟨q, j⟩)
      · exact continuous_const
      · refine continuous_pi fun x => ?_
        fin_cases j <;> fin_cases x <;>
          simp [srcA, tgtA, arcS, arcT, arcPt, pullArc, arc₅] <;> (try split_ifs) <;> fun_prop
  -- insert the points of the straight runs
  let d : {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin 5) → ℕ :=
    Sum.elim (fun _ => 0) fun i => runLen (K₁ := K₁) (K₂ := K₂) i.1 i.2
  let c : {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin 5) → ℕ →
      Fin 3 → ℝ := Sum.elim (fun i j => if j = 0 then B.stripS i.1 else B.stripT i.1)
    fun i j => arcPt (-lvl i.1) (runPt B H i.1 i.2 j)
  obtain ⟨L₂, hd, hL₂⟩ := E1.exists_refine hL₁ d c
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · fin_cases j <;> simp only [c, srcA, Sum.elim_inr, arcS, pullArc, arc₅, runPt, left, right]
          <;> split_ifs <;> first | omega | (simp [B.xn_zero]; done) | simp)
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · fin_cases j <;> simp only [c, d, tgtA, Sum.elim_inr, arcT, pullArc, arc₅, runPt, runLen,
          left, right] <;> split_ifs <;> first | omega | contradiction | skip
        all_goals first
          | (simp; done)
          | (rw [show K₁ + (K₂ - 1 + 1) = K₁ + K₂ by omega]; simp)
          | (rw [show K₁ - 1 + 1 = K₁ by omega]))
    (by
      rintro (i | ⟨q, j⟩) i hi hi'
      · simp [d] at hi'; omega
      · fin_cases j <;> simp only [d, Sum.elim_inr, runLen] at hi' <;> (try split_ifs at hi' with hq) <;>
          first | omega | skip
        · have e1 : B.xn K₁ < B.xn (K₁ + i) := B.xn_lt (by omega) (by omega)
          have e2 : B.xn (K₁ + i) < B.xn (K₁ + (i + 1)) := B.xn_lt (by omega) (by omega)
          simpa [c, srcA, arcS, pullArc, arc₅, runPt, right, hq] using
            arcPt_openSegment (y := -lvl q) (z := 0) e1 e2
        · obtain rfl : i = 1 := by omega
          simpa [c, srcA, arcS, pullArc, arc₅, runPt, right, hq] using
            (arcPt_mid (y := -lvl q) (x := B.xn (K₁ + K₂)) (H := H)).1
        · obtain rfl : i = 1 := by omega
          simpa [c, srcA, arcS, pullArc, arc₅, runPt, right, hq] using
            (arcPt_mid (y := -lvl q) (x := 0) (H := H)).2
        · have e1 : B.xn 0 < B.xn i := B.xn_lt (by omega) (by omega)
          have e2 : B.xn i < B.xn (i + 1) := B.xn_lt (by omega) (by omega)
          rw [B.xn_zero] at e1
          simpa [c, srcA, arcS, pullArc, arc₅, runPt, hq] using
            arcPt_openSegment (y := -lvl q) (z := 0) e1 e2)
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_side₅ (by omega) hB hH0 hH (L := L₂) ?_)
    (Relation.EqvGen.symm _ _ (Relation.EqvGen.trans _ _ _ d1 hd))
  rw [hL₂, ← B.xn_last]
  -- compare the edges
  have side : ∀ (q : Fin (k + b + 1)) (j : Fin 5),
      ((B.sideS 5 fun _ => arc₅ 0 (B.xn (K₁ + K₂)) H 0 (H / 2) 0 (H / 2)) (Sum.inr (q, j)),
        (B.sideT 5 fun _ => arc₅ 0 (B.xn (K₁ + K₂)) H 0 (H / 2) 0 (H / 2)) (Sum.inr (q, j))) =
      (arcPt (-lvl q) (arc₅ 0 (B.xn (K₁ + K₂)) H 0 (H / 2) 0 (H / 2) j),
        arcPt (-lvl q) (arc₅ 0 (B.xn (K₁ + K₂)) H 0 (H / 2) 0 (H / 2) (j + 1))) := fun _ _ => rfl
  ext e
  constructor
  · rintro ⟨i | ⟨q, j⟩, i', hi', rfl⟩
    · obtain rfl : i' = 0 := by simpa [d] using hi'
      exact ⟨Sum.inl i.1, rfl⟩
    · fin_cases j <;> simp only [d, Sum.elim_inr, runLen] at hi' <;> (try split_ifs at hi' with hq)
      · -- the run of position `q < k` past `B₂`
        refine ⟨Sum.inl (π.symm q, ⟨K₁ + i', by omega⟩), ?_⟩
        have e1 := h.high (π.symm q) (by rw [Equiv.apply_symm_apply]; exact hq)
        rw [Equiv.apply_symm_apply] at e1
        refine Prod.ext ?_ ?_
        · refine (B.stripS_eq _ _).trans ((B.vn_eq (e1 i' (by omega))).trans ?_)
          simp [c, runPt, hq]
        · refine (B.stripT_eq _ _).trans ((B.vn_eq (e1 (i' + 1) (by omega))).trans ?_)
          simp [c, runPt, hq, Nat.add_assoc]
      · obtain rfl : i' = 0 := by omega
        exact ⟨Sum.inr (q, 0), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
      · interval_cases i'
        · exact ⟨Sum.inr (q, 0), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
        · exact ⟨Sum.inr (q, 1), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
      · obtain rfl : i' = 0 := by omega
        exact ⟨Sum.inr (q, 1), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
      · obtain rfl : i' = 0 := by omega
        exact ⟨Sum.inr (q, 2), (side _ _).trans (by simp [c, runPt, arc₅])⟩
      · interval_cases i'
        · exact ⟨Sum.inr (q, 3), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
        · exact ⟨Sum.inr (q, 4), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
      · obtain rfl : i' = 0 := by omega
        exact ⟨Sum.inr (q, 3), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
      · -- the run of position `q > k` past `B₁`
        refine ⟨Sum.inl (q, ⟨i', by omega⟩), ?_⟩
        refine Prod.ext ?_ ?_
        · refine (B.stripS_eq _ _).trans ((B.vn_eq (h.low q hq i' (by omega))).trans ?_)
          simp [c, runPt, hq]
        · refine (B.stripT_eq _ _).trans ((B.vn_eq (h.low q hq (i' + 1) (by omega))).trans ?_)
          simp [c, runPt, hq]
      · obtain rfl : i' = 0 := by omega
        exact ⟨Sum.inr (q, 4), (side _ _).trans (by simp [c, runPt, hq, arc₅])⟩
  · rintro ⟨⟨p, j⟩ | ⟨q, j⟩, rfl⟩
    · by_cases ha : Active (K₁ := K₁) (K₂ := K₂) π (p, j)
      · exact ⟨Sum.inl ⟨(p, j), ha⟩, 0, le_rfl, rfl⟩
      · have hj := j.isLt
        simp only [Active, not_or, not_and, not_le] at ha
        by_cases hjK : j.val < K₁
        · have hp := ha.1 hjK
          refine ⟨Sum.inr (p, 4), j, ?_, ?_⟩
          · simp only [d, Sum.elim_inr, runLen]
            show j.val ≤ if k < p.val then K₁ - 1 else 0
            rw [if_pos hp]; omega
          · refine Prod.ext ?_ ?_
            · refine (B.stripS_eq _ _).trans ((B.vn_eq (h.low p hp j (by omega))).trans ?_)
              simp [c, runPt, hp]
            · refine (B.stripT_eq _ _).trans ((B.vn_eq (h.low p hp (j + 1) (by omega))).trans ?_)
              simp [c, runPt, hp]
        · have hp := ha.2 (by omega)
          have e1 := h.high p hp
          refine ⟨Sum.inr (π p, 0), j - K₁, ?_, ?_⟩
          · show j.val - K₁ ≤ if (π p).val < k then K₂ - 1 else 0
            rw [if_pos hp]; omega
          · have e2 := e1 (j - K₁) (by omega)
            have e3 := e1 (j - K₁ + 1) (by omega)
            rw [show K₁ + (j.val - K₁) = j.val by omega] at e2
            rw [show K₁ + (j.val - K₁ + 1) = j.val + 1 by omega] at e3
            refine Prod.ext ?_ ?_
            · refine (B.stripS_eq _ _).trans ((B.vn_eq e2).trans ?_)
              simp [c, runPt, hp, show K₁ + (j.val - K₁) = j.val by omega]
            · refine (B.stripT_eq _ _).trans ((B.vn_eq e3).trans ?_)
              simp [c, runPt, hp, show K₁ + (j.val - K₁ + 1) = j.val + 1 by omega]
    · show (_, _) ∈ _
      rw [side]
      fin_cases j
      · by_cases hq : q.val < k
        · exact ⟨Sum.inr (q, 1), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩
        · exact ⟨Sum.inr (q, 0), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩
      · by_cases hq : q.val < k
        · exact ⟨Sum.inr (q, 1), 1, by simp [d, runLen, hq], by simp [c, runPt, hq, arc₅]⟩
        · exact ⟨Sum.inr (q, 1), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩
      · exact ⟨Sum.inr (q, 2), 0, Nat.zero_le _, by simp [c, runPt, arc₅]⟩
      · by_cases hq : k < q.val
        · exact ⟨Sum.inr (q, 3), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩
        · exact ⟨Sum.inr (q, 3), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩
      · by_cases hq : k < q.val
        · exact ⟨Sum.inr (q, 3), 1, by simp [d, runLen, hq], by simp [c, runPt, hq, arc₅]⟩
        · exact ⟨Sum.inr (q, 4), 0, Nat.zero_le _, by simp [c, runPt, hq, arc₅]⟩

/-- **The closure of `B` is Δ-equivalent to the joined link** of the side closures of `B₁` and
`B₂`. -/
theorem deltaEquiv_join (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct)
    {H : ℝ} (hH0 : 0 < H) (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = JoinEdges B₁ B₂ H) : DeltaEquiv (B.genClosure hB) L := by
  have x0 : 0 < B.xn K₁ := by rw [← B.xn_zero]; exact B.xn_lt hK₁ (by omega)
  have xK : B.xn K₁ < B.xn (K₁ + K₂) := B.xn_lt (by omega) le_rfl
  -- the pulled back arcs, without and with corners
  have E3 : EdgeSystem ℝ (srcA B π 3 fun q => arc₃ (left B q) (right B q) H)
      (tgtA B π 3 fun q => arc₃ (left B q) (right B q) H) :=
    h.edgeSystem hK₁ hK₂ hB hH (by norm_num)
      (fun q => arc₃_pathInj (left_lt_right hK₁ hK₂ q) hH0)
      (fun q _ hj _ hu _ _ hx hx' hz h0 =>
        arc₃_avoid (left_lt_right hK₁ hK₂ q) hH0 hj hu hx hx' hz h0)
      (fun _ => rfl) (fun _ => rfl)
  have E5 := h.edgeSystem_pull hK₁ hK₂ hB hH0 hH le_rfl zero_le_one
  obtain ⟨L₃, hL₃⟩ := E3.exists_link
  obtain ⟨L₅, hL₅⟩ := E5.exists_link
  have d5 := h.deltaEquiv_pull hK₁ hK₂ hB hH0 hH hL₅
  have d3 : DeltaEquiv L₃ L₅ := by
    refine deltaEquiv_arc₃_arc₅ hH0 E3 hL₃ (hL₅.trans ?_)
    have : pullArc B H 0 = fun q => arc₅ (left B q) (right B q) H 0 (H / 2) 0 (H / 2) := by
      funext q; simp [pullArc]
    rw [this]; rfl
  refine Relation.EqvGen.trans _ _ _ d5 (Relation.EqvGen.trans _ _ _
    (Relation.EqvGen.symm _ _ d3) ?_)
  -- insert the point above the end of `B₁` on the arc of position `k`
  let d : {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin 3) → ℕ :=
    Sum.elim (fun _ => 0) fun i => if i.2 = 1 ∧ i.1.val = k then 1 else 0
  let P : Fin (k + b + 1) → ℕ → ℕ → ℝ × ℝ := fun q j i =>
    if j = 1 ∧ q.val = k then
      if i = 0 then (B.xn (K₁ + K₂), H) else if i = 1 then (B.xn K₁, H) else (0, H)
    else arc₃ (left B q) (right B q) H (j + i)
  let c : {i // Active (K₁ := K₁) (K₂ := K₂) π i} ⊕ (Fin (k + b + 1) × Fin 3) → ℕ →
      Fin 3 → ℝ := Sum.elim (fun i j => if j = 0 then B.stripS i.1 else B.stripT i.1)
    fun i j => arcPt (-lvl i.1) (P i.1 i.2 j)
  obtain ⟨L', hd, hL'⟩ := E3.exists_refine hL₃ d c
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · show arcPt _ (P q j 0) = arcPt _ _
        congr 1
        show (if _ then _ else _) = _
        by_cases hq : j.val = 1 ∧ q.val = k
        · rw [if_pos hq, if_pos rfl]
          simp only [hq.1]; simp [arc₃, right, hq.2]
        · rw [if_neg hq]; rfl)
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · show arcPt _ (P q j ((if j = 1 ∧ q.val = k then 1 else 0) + 1)) = arcPt _ _
        congr 1
        by_cases hq : j = 1 ∧ q.val = k
        · obtain ⟨rfl, hq⟩ := hq
          simp [P, hq, arc₃, left]
        · have hq' : ¬ (j.val = 1 ∧ q.val = k) := fun h' => hq ⟨Fin.ext h'.1, h'.2⟩
          rw [if_neg hq]
          show (if _ then _ else _) = _
          rw [if_neg hq'])
    (by
      rintro (i | ⟨q, j⟩) i hi hi'
      · simp [d] at hi'; omega
      · change i ≤ if j = 1 ∧ q.val = k then 1 else 0 at hi'
        split_ifs at hi' with hq
        · obtain rfl : i = 1 := by omega
          obtain ⟨rfl, hq⟩ := hq
          have : arcPt (-lvl q) (B.xn K₁, H) ∈ openSegment ℝ
              (arcPt (-lvl q) (B.xn (K₁ + K₂), H)) (arcPt (-lvl q) (0, H)) := by
            rw [openSegment_symm]; exact arcPt_openSegment x0 xK
          simpa [c, P, srcA, arcS, arc₃, right, hq] using this
        · omega)
  refine Relation.EqvGen.trans _ _ _ hd (PolygonalLink.deltaEquiv_of_dedges_eq ?_)
  rw [hL', hL]
  -- the pieces of the two side closures, in terms of `B`
  have m₁ : B₁.x (Fin.last K₁) = B.xn K₁ := by rw [← B₁.xn_last, h.x₁ _ le_rfl]
  have m₂ : B₂.x (Fin.last K₂) + B.xn K₁ = B.xn (K₁ + K₂) := by
    rw [← B₂.xn_last, h.x₂ _ le_rfl, h.x₁ _ le_rfl]; ring
  have lvlR : ∀ r : Fin (b + 1), -lvl r + -(k : ℝ) = -lvl (upR k r) := fun r => by
    simp [lvl, upR]; ring
  have v₁ : ∀ (p : Fin (k + 1)) (j : ℕ), j ≤ K₁ → B₁.vn p j = B.vn (upL b p) j := fun p j hj => by
    rw [vn, vn, h.x₁ j hj, h.pos₁ p j hj]
  have v₂ : ∀ (r : Fin (b + 1)) (j : ℕ), j ≤ K₂ →
      B₂.vn r j + shiftVec (B₁.x (Fin.last K₁)) k = B.vn (π.symm (upR k r)) (K₁ + j) :=
    fun r j hj => by
      have h2 := h.pos₂ (π.symm (upR k r)) r (by rw [Equiv.apply_symm_apply]; rfl) j hj
      rw [vn, vn, h.x₂ j hj, h2, ← B₁.xn_last]
      ext x; fin_cases x <;> simp [shiftVec] <;> ring
  have a₂ : ∀ (r : Fin (b + 1)) (w : ℝ × ℝ), arcPt (-lvl r) w + shiftVec (B₁.x (Fin.last K₁)) k =
      arcPt (-lvl (upR k r)) (w.1 + B.xn K₁, w.2) := fun r w => by
    rw [← lvlR, m₁]
    ext x; fin_cases x <;> simp [arcPt, shiftVec]
  -- one side closure at a time
  have s₁ : ∀ (r : Fin (k + 1)) (j : Fin 3),
      (B₁.sideS 3 (B₁.sideArc H) (Sum.inr (r, j)), B₁.sideT 3 (B₁.sideArc H) (Sum.inr (r, j))) =
      (arcPt (-lvl (upL b r)) (arc₃ 0 (B.xn K₁) H j),
        arcPt (-lvl (upL b r)) (arc₃ 0 (B.xn K₁) H (j + 1))) := fun r j => by
    rw [← m₁]; rfl
  have s₂ : ∀ (r : Fin (b + 1)) (j : Fin 3),
      (B₂.sideS 3 (B₂.sideArc H) (Sum.inr (r, j)) + shiftVec (B₁.x (Fin.last K₁)) k,
        B₂.sideT 3 (B₂.sideArc H) (Sum.inr (r, j)) + shiftVec (B₁.x (Fin.last K₁)) k) =
      (arcPt (-lvl (upR k r)) (arc₃ (B.xn K₁) (B.xn (K₁ + K₂)) H j),
        arcPt (-lvl (upR k r)) (arc₃ (B.xn K₁) (B.xn (K₁ + K₂)) H (j + 1))) := fun r j => by
    refine Prod.ext ((a₂ r _).trans ?_) ((a₂ r _).trans ?_) <;>
      fin_cases j <;> simp [sideArc, arc₃, m₂]
  have cq : ∀ (q : Fin (k + b + 1)) (j : Fin 3) (i : ℕ), c (Sum.inr (q, j)) i =
      arcPt (-lvl q) (P q j i) := fun _ _ _ => rfl
  ext e
  constructor
  · rintro ⟨⟨⟨p, j⟩, ha⟩ | ⟨q, j⟩, i, hi, rfl⟩
    · obtain rfl : i = 0 := by simpa [d] using hi
      show (B.stripS (p, j), B.stripT (p, j)) ∈ _
      rw [stripS_eq, stripT_eq]
      rcases ha with ⟨hj, hp⟩ | ⟨hj, hp⟩ <;> simp only at hj hp
      · obtain ⟨p', rfl⟩ := exists_upL hp
        refine Or.inl ⟨Sum.inl (p', ⟨j, hj⟩), by simp, ?_⟩
        exact (Prod.ext ((B₁.stripS_eq _ _).trans (v₁ p' j (by omega)))
          ((B₁.stripT_eq _ _).trans (v₁ p' (j + 1) (by omega)))).symm
      · obtain ⟨r, hr⟩ := exists_upR hp
        have hr' : π.symm (upR k r) = p := by
          rw [Equiv.symm_apply_eq]; exact Fin.ext hr.symm
        have hjj := j.isLt
        refine Or.inr ⟨Sum.inl (r, ⟨j - K₁, by omega⟩), by simp, ?_⟩
        have e1 := v₂ r (j - K₁) (by omega)
        have e2 := v₂ r (j - K₁ + 1) (by omega)
        rw [hr', show K₁ + (j.val - K₁) = j.val by omega] at e1
        rw [hr', show K₁ + (j.val - K₁ + 1) = j.val + 1 by omega] at e2
        refine (Prod.ext ?_ ?_).symm
        · show B₂.stripS _ + _ = _
          rw [stripS_eq]; exact e1
        · show B₂.stripT _ + _ = _
          rw [stripT_eq]; exact e2
    · change i ≤ if j = 1 ∧ q.val = k then 1 else 0 at hi
      show (arcPt _ (P q j i), arcPt _ (P q j (i + 1))) ∈ _
      rcases lt_trichotomy q.val k with hq | hq | hq
      · obtain rfl : i = 0 := by rw [if_neg (by omega)] at hi; omega
        obtain ⟨r, rfl⟩ := exists_upL (b := b) hq.le
        refine Or.inl ⟨Sum.inr (r, j), ?_, ?_⟩
        · intro h'
          have h2 := congrArg (fun x : Fin (k + 1) × Fin 3 => x.1.val) (Sum.inr_injective h')
          exact hq.ne h2
        · have hq' : ¬ (upL b r).val = k := hq.ne
          rw [s₁]
          simp [P, hq', left, right, hq, hq.le]
      · -- the shared strand
        have hL0 : left B q = 0 := by rw [left, if_pos hq.le]
        have hR0 : right B q = B.xn (K₁ + K₂) := by rw [right, if_neg (by omega)]
        have q1 : q = upL b (Fin.last k) := Fin.ext hq
        have q2 : q = upR k (0 : Fin (b + 1)) := Fin.ext (by simpa [upR] using hq)
        fin_cases j
        · obtain rfl : i = 0 := by simpa using hi
          refine Or.inr ⟨Sum.inr (0, 0), by simp, ?_⟩
          rw [s₂, ← q2]; simp [P, arc₃, hR0]
        · have hi1 : i ≤ 1 := by simpa [hq] using hi
          interval_cases i
          · refine Or.inr ⟨Sum.inr (0, 1), by simp, ?_⟩
            rw [s₂, ← q2]; simp [P, arc₃, hq]
          · refine Or.inl ⟨Sum.inr (Fin.last k, 1), by simp, ?_⟩
            rw [s₁, ← q1]; simp [P, arc₃, hq]
        · obtain rfl : i = 0 := by simpa using hi
          refine Or.inl ⟨Sum.inr (Fin.last k, 2), by simp, ?_⟩
          rw [s₁, ← q1]; simp [P, arc₃, hL0]
      · obtain rfl : i = 0 := by rw [if_neg (by omega)] at hi; omega
        obtain ⟨r, hr⟩ := exists_upR hq.le
        have q2 : q = upR k r := Fin.ext hr
        refine Or.inr ⟨Sum.inr (r, j), ?_, ?_⟩
        · intro h'
          have h2 := congrArg (fun x : Fin (b + 1) × Fin 3 => x.1.val) (Sum.inr_injective h')
          simp only [Fin.val_zero] at h2
          omega
        · have hq' : ¬ q.val = k := hq.ne'
          rw [s₂, ← q2]
          simp [P, hq', left, right, show ¬ q.val < k by omega, show ¬ q.val ≤ k by omega]
  · rintro (⟨⟨p, j⟩ | ⟨r, j⟩, hne, rfl⟩ | ⟨⟨p, j⟩ | ⟨r, j⟩, hne, rfl⟩)
    · have hj := j.isLt
      refine ⟨Sum.inl ⟨(upL b p, ⟨j, by omega⟩), Or.inl ⟨hj, Nat.lt_succ_iff.1 p.isLt⟩⟩, 0,
        le_rfl, ?_⟩
      show (B₁.stripS (p, j), B₁.stripT (p, j)) = (B.stripS _, B.stripT _)
      rw [stripS_eq, stripT_eq, stripS_eq, stripT_eq, v₁ p j (by omega), v₁ p (j + 1) (by omega)]
    · rw [s₁]
      have hr : r.val ≤ k := Nat.lt_succ_iff.1 r.isLt
      by_cases hrk : r.val = k
      · have hr0 : r = Fin.last k := Fin.ext hrk
        subst hr0
        have hq : (upL b (Fin.last k)).val = k := rfl
        fin_cases j
        · exact absurd rfl hne
        · exact ⟨Sum.inr (upL b (Fin.last k), 1), 1, by simp [d, hq], by
            rw [cq, cq]; simp [P, arc₃, hq]⟩
        · exact ⟨Sum.inr (upL b (Fin.last k), 2), 0, Nat.zero_le _, by
            rw [cq, cq]; simp [P, arc₃, left, hq]⟩
      · have hq : (upL b r).val < k := by show r.val < k; omega
        exact ⟨Sum.inr (upL b r, j), 0, Nat.zero_le _, by
          rw [cq, cq]; simp [P, hq.ne, left, right, hq, hq.le]⟩
    · have hj := j.isLt
      refine ⟨Sum.inl ⟨(π.symm (upR k p), ⟨K₁ + j, by omega⟩), Or.inr ⟨by simp, ?_⟩⟩, 0,
        le_rfl, ?_⟩
      · rw [Equiv.apply_symm_apply]; simp [upR]
      show (B₂.stripS (p, j) + _, B₂.stripT (p, j) + _) = (B.stripS _, B.stripT _)
      rw [stripS_eq, stripT_eq, stripS_eq, stripT_eq, v₂ p j (by omega), v₂ p (j + 1) (by omega)]
      rfl
    · rw [s₂]
      by_cases hr0 : r = 0
      · subst hr0
        have hq : (upR k (0 : Fin (b + 1))).val = k := by simp [upR]
        fin_cases j
        · exact ⟨Sum.inr (upR k 0, 0), 0, Nat.zero_le _, by
            rw [cq, cq]; simp [P, arc₃, right, hq]⟩
        · exact ⟨Sum.inr (upR k 0, 1), 0, Nat.zero_le _, by
            rw [cq, cq]; simp [P, arc₃, hq]⟩
        · exact absurd rfl hne
      · have hq : k < (upR k r).val := by
          have : r.val ≠ 0 := fun h' => hr0 (Fin.ext h')
          show k < k + r.val; omega
        exact ⟨Sum.inr (upR k r, j), 0, Nat.zero_le _, by
          rw [cq, cq]
          simp [P, hq.ne', left, right, show ¬ (upR k r).val < k by omega,
            show ¬ (upR k r).val ≤ k by omega]⟩

/-- **The closure of a braid split along one strand is split by a plane** into the closures of its
two parts, up to Δ-equivalence, and the edges that close the two sides correspond to the closing
arcs of the last strand of the first part and of the first strand of the second. -/
theorem exists_splitAt (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct)
    (h₁ : B₁.Distinct) (h₂ : B₂.Distinct) :
    ∃ (L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q : Fin 3 → ℝ),
      DeltaEquiv (B.genClosure hB) L ∧ SplitAt φ c p q L L₁ L₂ ∧
      DeltaEquiv (B₁.genClosure h₁) L₁ ∧ DeltaEquiv (B₂.genClosure h₂) L₂ ∧
      HostEquiv (B₁.genClosure h₁) (B₁.closeS (Fin.last k)) (B₁.closeT (Fin.last k)) L₁ q p ∧
      HostEquiv (B₂.genClosure h₂) (B₂.closeS 0) (B₂.closeT 0) L₂ p q := by
  -- a height above all three braids
  have bdd : ∀ {n K : ℕ} (C : GenBraid n K), ∃ H : ℝ, ∀ p j, (C.pos p j).2 < H := fun C => by
    obtain ⟨H, hH⟩ := (Set.finite_range fun x : _ × _ => (C.pos x.1 x.2).2).bddAbove
    exact ⟨H + 1, fun p j => (hH ⟨(p, j), rfl⟩).trans_lt (lt_add_one H)⟩
  obtain ⟨H, hH⟩ := bdd B
  obtain ⟨H₁, hH₁⟩ := bdd B₁
  obtain ⟨H₂, hH₂⟩ := bdd B₂
  set T := max (max H H₁) (max H₂ 1)
  have t0 : 0 < T := lt_of_lt_of_le one_pos ((le_max_right _ _).trans (le_max_right _ _))
  have t : H ≤ T := (le_max_left _ _).trans (le_max_left _ _)
  have t₁ : H₁ ≤ T := (le_max_right _ _).trans (le_max_left _ _)
  have t₂ : H₂ ≤ T := (le_max_left _ _).trans (le_max_right _ _)
  obtain ⟨L, L₁, L₂, φ, c, p, q, hL, hs⟩ := GenBraid.exists_splitAt B₁ B₂ hK₁ hK₂ h₁ h₂ t0
    (fun p j => (hH₁ p j).trans_le t₁) (fun p j => (hH₂ p j).trans_le t₂)
    (fun p j => by rw [pos_eq]; exact h.le p j (Nat.lt_succ_iff.1 j.isLt))
  exact ⟨L, L₁, L₂, φ, c, p, q,
    h.deltaEquiv_join hK₁ hK₂ hB t0 (fun p j => (hH p j).trans_le t) hL, hs⟩

/-- **The closure of a braid split along one strand is a connected sum** of the closures of its
two parts. -/
theorem isConnectedSum (h : Juxt B B₁ B₂ π) (hK₁ : 0 < K₁) (hK₂ : 0 < K₂) (hB : B.Distinct)
    (h₁ : B₁.Distinct) (h₂ : B₂.Distinct) :
    IsConnectedSum (B.genClosure hB) (B₁.genClosure h₁) (B₂.genClosure h₂) := by
  obtain ⟨L, L₁, L₂, φ, c, p, q, e, hs, e₁, e₂, -, -⟩ := h.exists_splitAt hK₁ hK₂ hB h₁ h₂
  exact ⟨L, L₁, L₂, e, e₁, e₂, planeSplit_iff.2 ⟨φ, c, p, q, hs⟩⟩

end Juxt

end GenBraid

end QOU.MathlibExt.PL
