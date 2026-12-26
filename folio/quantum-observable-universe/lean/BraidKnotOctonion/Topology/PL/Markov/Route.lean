/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.StabData

set_option autoImplicit false

/-!
# A short path once round the axis, on given half-planes

Let `d 0, …, d (M - 1)` be the directions of half-planes that go once round the axis. Let `b` lie on the
first one and `a` on the last one, and let the path `a, p, q, b` go once round the axis, with `p` and `q`
on half-planes too. We mark the points `X k` where the path meets the half-planes (`Route`). Consecutive
points lie on one edge of the path, because `p` and `q` are among them.

When `p` and `q` move towards the axis with ratio `ρ`, all points `X k` do so too (`exists_route`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {M : ℕ} {d : ℕ → ℝ × ℝ} {a b p q s t : Fin 3 → ℝ}

/-- **The points of a path on the half-planes.** -/
structure Route (M : ℕ) (d : ℕ → ℝ × ℝ) (a b p q : Fin 3 → ℝ) (X : ℕ → Fin 3 → ℝ) (r : ℕ → ℝ) :
    Prop where
  pos : ∀ k, k < M → 0 < r k
  hor : ∀ k, k < M → hor (X k) = r k • d k
  step : ∀ k, k + 1 < M → ∃ s t, ((s, t) = (a, p) ∨ (s, t) = (p, q) ∨ (s, t) = (q, b)) ∧
    ∃ τ τ' : ℝ, 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ X k = pt s t τ ∧ X (k + 1) = pt s t τ'
  first : ∃ τ : ℝ, 0 < τ ∧ τ ≤ 1 ∧ X 0 = pt a p τ
  last : ∃ τ : ℝ, 0 ≤ τ ∧ τ < 1 ∧ X (M - 1) = pt q b τ
  hitP : ∃ k < M, X k = p
  hitQ : ∃ k < M, X k = q

/-! ## Directions -/

lemma det2_neg (x y : ℝ × ℝ) : det2 x y = - det2 y x := det2_swap y x

/-- Three directions in the plane. -/
lemma det2_three (x y z : ℝ × ℝ) : det2 x z • y = det2 y z • x + det2 x y • z := by
  ext <;> simp only [det2, Prod.smul_fst, Prod.smul_snd, Prod.fst_add, Prod.snd_add, smul_eq_mul] <;> ring

lemma det2_three_left (x y z w : ℝ × ℝ) :
    det2 x z * det2 y w = det2 y z * det2 x w + det2 x y * det2 z w := by unfold det2; ring

lemma det2_three_right (x y z w : ℝ × ℝ) :
    det2 x z * det2 w y = det2 y z * det2 w x + det2 x y * det2 w z := by unfold det2; ring

/-- No half-plane lies strictly between consecutive ones. -/
lemma no_between (hsec : SectorsDisjoint M d) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    {k j : ℕ} (hk : k < M) (hj : j < M) {l : ℝ} (hl : 0 < l) {y : ℝ × ℝ} (hy : d j = l • y)
    (h1 : 0 < det2 (d k) y) : det2 y (angDirNext M d k) ≤ 0 := by
  by_contra h2
  push_neg at h2
  have hD := hdet k hk
  have e := det2_three (d k) y (angDirNext M d k)
  have : k = j := hsec k j hk hj _ _ (det2 (d k) (angDirNext M d k) * l⁻¹) 0 h2 h1.le
    (mul_pos hD (inv_pos.2 hl)) le_rfl (by
      rw [← e, hy, smul_smul, mul_assoc, inv_mul_cancel₀ hl.ne', mul_one, zero_smul, add_zero])
  subst this
  rw [hy, det2_smul_left, det2_self, mul_zero] at h1
  exact lt_irrefl _ h1

/-- **The point of an edge on a half-plane.** -/
lemma exists_cell_pt {e : ℝ × ℝ} (h0 : 0 ≤ det2 (hor s) e) (h1 : 0 < det2 e (hor t)) :
    ∃ κ : ℝ, 0 ≤ κ ∧ κ < 1 ∧
      hor (pt s t κ) = (turn s t / (det2 (hor s) e + det2 e (hor t))) • e ∧
      (det2 (hor s) e = 0 → κ = 0) ∧ (0 < det2 (hor s) e → 0 < κ) := by
  have hN : 0 < det2 (hor s) e + det2 e (hor t) := by linarith
  set N := det2 (hor s) e + det2 e (hor t) with hNe
  refine ⟨det2 (hor s) e / N, div_nonneg h0 hN.le, by rw [div_lt_one hN]; linarith, ?_,
    fun h => by rw [h, zero_div], fun h => div_pos h hN⟩
  have e1 := det2_three (hor s) e (hor t)
  have e2 : hor (pt s t (det2 (hor s) e / N)) =
      N⁻¹ • (det2 e (hor t) • hor s + det2 (hor s) e • hor t) := by
    have e3 : 1 - det2 (hor s) e / N = N⁻¹ * det2 e (hor t) := by
      rw [eq_comm, inv_mul_eq_div, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq hN.ne', hNe]; ring
    rw [smul_add, smul_smul, smul_smul, ← e3, inv_mul_eq_div]
    ext <;> simp [hor, pt] <;> ring
  rw [e2, ← e1, smul_smul, inv_mul_eq_div, turn_eq_det2]

/-- The later point of an edge is on the later half-plane. -/
lemma lt_of_turn (hst : 0 < turn s t) {κ κ' r r' : ℝ} {e e' : ℝ × ℝ} (h : hor (pt s t κ) = r • e)
    (h' : hor (pt s t κ') = r' • e') (hr : 0 < r) (hr' : 0 < r') (he : 0 < det2 e e') : κ < κ' := by
  have h1 := turn_pt s t κ κ'
  rw [turn_eq_det2, h, h', det2_smul_left, det2_smul_right] at h1
  have h2 := mul_pos hr (mul_pos hr' he)
  rw [h1] at h2
  exact sub_pos.1 (pos_of_mul_pos_left h2 hst.le)

/-! ## Which edge meets which half-plane -/

/-- The half-plane `e` meets the edge number `i` of the path. -/
def Cell (a b p q : ℝ × ℝ) : ℕ → ℝ × ℝ → Prop
  | 0, e => 0 ≤ det2 b e ∧ 0 < det2 e p
  | 1, e => 0 ≤ det2 p e ∧ 0 < det2 e q
  | 2, e => 0 ≤ det2 q e ∧ 0 ≤ det2 e a ∧ 0 < det2 e b
  | _, _ => False

/-- The directions of a path once round the axis. -/
structure Turns (a b p q : ℝ × ℝ) : Prop where
  ab : 0 < det2 a b
  ap : 0 < det2 a p
  bp : 0 < det2 b p
  pq : 0 < det2 p q
  qa : 0 < det2 q a
  qb : 0 < det2 q b

section cells
variable {a b p q e e' s t w : ℝ × ℝ}

/-- A half-plane meets only one edge of the path. -/
lemma Cell.unique {i j : ℕ} (h : Cell a b p q i e) (h' : Cell a b p q j e) : i = j := by
  have n1 := det2_neg b e; have n2 := det2_neg p e; have n3 := det2_neg q e
  rcases i with _ | _ | _ | i <;> rcases j with _ | _ | _ | j <;>
    first
    | rfl
    | exact h.elim
    | exact h'.elim
    | (exfalso; unfold Cell at h h'
       first
       | linarith [h.1, h'.2]
       | linarith [h.2, h'.1])

/-- The next half-plane meets the same edge or its end. -/
lemma next_cell (hee : 0 < det2 e e') (h1 : 0 ≤ det2 s e) (h2 : 0 < det2 e t) (hst : 0 < det2 s t)
    (htw : 0 < det2 t w) (hn : det2 t e' ≤ 0) :
    (0 ≤ det2 s e' ∧ 0 < det2 e' t) ∨ ∃ c : ℝ, 0 < c ∧ e' = c • t := by
  have h3 : 0 ≤ det2 e' t := by rw [det2_neg]; linarith
  rcases h3.eq_or_lt with h3 | h3
  · right
    have h4 : 0 < det2 e' w := by
      have := det2_three_left e e' t w
      rw [← h3, zero_mul, zero_add] at this
      have h5 := mul_pos hee htw
      rw [← this] at h5
      exact pos_of_mul_pos_right h5 h2.le
    exact eq_smul_of_det2_eq_zero htw (by rw [det2_neg, ← h3, neg_zero]) h4
  · left
    refine ⟨?_, h3⟩
    have := det2_three_right e e' t s
    have h5 := mul_pos hee hst
    have h6 := mul_nonneg h3.le h1
    exact (pos_of_mul_pos_right (show 0 < det2 e t * det2 s e' by linarith) h2.le).le

lemma Turns.cell_two (T : Turns a b p q) (h1 : 0 ≤ det2 q e) (h2 : 0 < det2 e a) : Cell a b p q 2 e := by
  refine ⟨h1, h2.le, ?_⟩
  have := det2_three_left q e a b
  have h3 := mul_pos h2 T.qb
  have h4 := mul_nonneg h1 T.ab.le
  exact pos_of_mul_pos_right (show 0 < det2 q a * det2 e b by linarith) T.qa.le

lemma Turns.cell_a (T : Turns a b p q) {c : ℝ} (hc : 0 < c) : Cell a b p q 2 (c • a) :=
  ⟨by rw [det2_smul_right]; exact (mul_pos hc T.qa).le, by rw [det2_smul_left, det2_self, mul_zero],
    by rw [det2_smul_left]; exact mul_pos hc T.ab⟩

lemma Turns.cell_b (T : Turns a b p q) {c : ℝ} (hc : 0 < c) : Cell a b p q 0 (c • b) :=
  ⟨by rw [det2_smul_right, det2_self, mul_zero], by rw [det2_smul_left]; exact mul_pos hc T.bp⟩

lemma Turns.cell_p (T : Turns a b p q) {c : ℝ} (hc : 0 < c) : Cell a b p q 1 (c • p) :=
  ⟨by rw [det2_smul_right, det2_self, mul_zero], by rw [det2_smul_left]; exact mul_pos hc T.pq⟩

lemma Turns.cell_q (T : Turns a b p q) {c : ℝ} (hc : 0 < c) : Cell a b p q 2 (c • q) :=
  ⟨by rw [det2_smul_right, det2_self, mul_zero], by rw [det2_smul_left]; exact (mul_pos hc T.qa).le,
    by rw [det2_smul_left]; exact mul_pos hc T.qb⟩

/-- **Every half-plane meets the path.** -/
lemma Turns.exists_cell (T : Turns a b p q) (hM : 3 ≤ M) (hsec : SectorsDisjoint M d)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) {l l' : ℝ} (hl : 0 < l) (hl' : 0 < l')
    (hb : d 0 = l • b) (ha : d (M - 1) = l' • a) {j : ℕ} (hj : j < M) :
    ∃ i, i ≤ 2 ∧ Cell a b p q i (d j) := by
  have hx : d j ≠ 0 := fun h => by
    have := hdet j hj; rw [h] at this; simp [det2] at this
  obtain ⟨k, hk, h1, h2⟩ := exists_mem_cone_of_cycle (M := 4) (by norm_num)
    (fun k => if k % 4 = 0 then b else if k % 4 = 1 then p else if k % 4 = 2 then q else a)
    (fun k => by simp) (fun k => by
      have : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
      rcases this with h | h | h | h
      · simpa [h, show (k + 1) % 4 = 1 by omega] using T.bp
      · simpa [h, show (k + 1) % 4 = 2 by omega] using T.pq
      · simpa [h, show (k + 1) % 4 = 3 by omega] using T.qa
      · simpa [h, show (k + 1) % 4 = 0 by omega] using T.ab) hx
  interval_cases k
  · exact ⟨0, by norm_num, by simpa using h2, by simpa using h1⟩
  · exact ⟨1, by norm_num, by simpa using h2, by simpa using h1⟩
  · exact ⟨2, le_rfl, T.cell_two (by simpa using h2) (by simpa using h1)⟩
  · have h1 : 0 < det2 (d j) b := by simpa using h1
    have h2 : 0 ≤ det2 a (d j) := by simpa using h2
    rcases h2.eq_or_lt with h2 | h2
    · obtain ⟨c, hc, h3⟩ := eq_smul_of_det2_eq_zero T.ab h2.symm h1
      exact ⟨2, le_rfl, by rw [h3]; exact T.cell_a hc⟩
    · exfalso
      have := no_between hsec hdet (k := M - 1) (by omega) hj one_pos (one_smul _ _).symm
        (by rw [ha, det2_smul_left]; exact mul_pos hl' h2)
      rw [angDirNext, if_neg (by omega), hb, det2_smul_right] at this
      linarith [mul_pos hl h1]

/-- **The next half-plane** meets the same edge of the path or its end. -/
lemma Turns.next (T : Turns a b p q) (hsec : SectorsDisjoint M d)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) {la lp lq : ℝ} (hla : 0 < la) (hlp : 0 < lp)
    (hlq : 0 < lq) (ha : d (M - 1) = la • a) {kp kq : ℕ} (hkp : kp < M) (hkq : kq < M) (hp : d kp = lp • p)
    (hq : d kq = lq • q) {k : ℕ} (hk : k + 1 < M) {i : ℕ} (h : Cell a b p q i (d k)) :
    Cell a b p q i (d (k + 1)) ∨ (i = 0 ∧ ∃ c : ℝ, 0 < c ∧ d (k + 1) = c • p) ∨
      (i = 1 ∧ ∃ c : ℝ, 0 < c ∧ d (k + 1) = c • q) := by
  have hD := hdet k (by omega)
  have e1 : angDirNext M d k = d (k + 1) := by rw [angDirNext, if_pos hk]
  rw [e1] at hD
  rcases i with _ | _ | _ | i
  · have hn := no_between hsec hdet (by omega) hkp hlp hp h.2
    rw [e1] at hn
    rcases next_cell hD h.1 h.2 T.bp T.pq hn with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl ⟨rfl, h⟩)
  · have hn := no_between hsec hdet (by omega) hkq hlq hq h.2
    rw [e1] at hn
    rcases next_cell hD h.1 h.2 T.pq T.qa hn with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inr ⟨rfl, h⟩)
  · left
    obtain ⟨h1, h2, h3⟩ := h
    rcases h2.eq_or_lt with h2 | h2
    · exfalso
      obtain ⟨c, hc, h4⟩ := eq_smul_of_det2_eq_zero T.ab
        (show det2 a (d k) = 0 by rw [det2_neg, ← h2, neg_zero]) h3
      have := hsec k (M - 1) (by omega) (by omega) la 0 c 0 hla le_rfl hc le_rfl (by
        rw [h4, ha, smul_smul, smul_smul, mul_comm]; simp)
      omega
    · have hn := no_between hsec hdet (by omega) (show M - 1 < M by omega) hla ha h2
      rw [e1] at hn
      rcases next_cell hD h1 h2 T.qa T.ab hn with h | ⟨c, hc, h⟩
      · exact T.cell_two h.1 h.2
      · rw [h]; exact T.cell_a hc
  · exact h.elim

end cells

/-! ## The points -/

/-- What we need to know of the point `x` on the half-plane `e`. -/
structure IsPt (a b p q p' q' : Fin 3 → ℝ) (e : ℝ × ℝ) (i : ℕ) (x : Fin 3 → ℝ) (r : ℝ) : Prop where
  pos : 0 < r
  dir : hor x = r • e
  zero : i = 0 → ∃ κ : ℝ, 0 ≤ κ ∧ κ < 1 ∧ x = pt a p' κ ∧ (0 < det2 (hor a) e → 0 < κ)
  one : i = 1 → ∃ κ : ℝ, 0 ≤ κ ∧ κ < 1 ∧ x = pt p' q' κ ∧ (det2 (hor p) e = 0 → κ = 0)
  two : i = 2 → ∃ κ : ℝ, 0 ≤ κ ∧ κ < 1 ∧ x = pt q' b κ ∧ (det2 (hor q) e = 0 → κ = 0)

/-- The point on one half-plane, and how close it is to the axis. -/
lemma exists_isPt (T : Turns (hor a) (hor b) (hor p) (hor q)) {e : ℝ × ℝ} {i : ℕ}
    (h : Cell (hor a) (hor b) (hor p) (hor q) i e) :
    ∃ C : ℝ, 0 < C ∧ ∀ ρ : ℝ, 0 < ρ → ρ < 1 → ∀ p' q', hor p' = ρ • hor p → hor q' = ρ • hor q →
      ∃ x r, IsPt a b p q p' q' e i x r ∧ r ≤ ρ * C := by
  rcases i with _ | _ | _ | i
  · obtain ⟨h1, h2⟩ := h
    have h3 : 0 < det2 (hor a) e := by
      have := det2_three_right (hor b) e (hor p) (hor a)
      have p1 := mul_pos h2 T.ab
      have p2 := mul_nonneg h1 T.ap.le
      exact pos_of_mul_pos_right (show 0 < det2 (hor b) (hor p) * det2 (hor a) e by linarith) T.bp.le
    refine ⟨det2 (hor a) (hor p) / det2 (hor a) e, div_pos T.ap h3, fun ρ hρ _ p' q' hp hq => ?_⟩
    have h4 : 0 < det2 e (hor p') := by rw [hp, det2_smul_right]; exact mul_pos hρ h2
    have h5 : turn a p' = ρ * det2 (hor a) (hor p) := by rw [turn_eq_det2, hp, det2_smul_right]
    have h6 : 0 < turn a p' := by rw [h5]; exact mul_pos hρ T.ap
    obtain ⟨κ, k0, k1, k2, -, k4⟩ := exists_cell_pt h3.le h4
    refine ⟨_, _, ⟨div_pos h6 (by linarith), k2, fun _ => ⟨κ, k0, k1, rfl, k4⟩, by simp, by simp⟩, ?_⟩
    rw [h5, ← mul_div_assoc]
    exact div_le_div_of_nonneg_left (mul_pos hρ T.ap).le h3 (by linarith)
  · obtain ⟨h1, h2⟩ := h
    have hN : 0 < det2 (hor p) e + det2 e (hor q) := by linarith
    refine ⟨det2 (hor p) (hor q) / (det2 (hor p) e + det2 e (hor q)), div_pos T.pq hN,
      fun ρ hρ _ p' q' hp hq => ?_⟩
    have h3 : 0 ≤ det2 (hor p') e := by rw [hp, det2_smul_left]; exact mul_nonneg hρ.le h1
    have h4 : 0 < det2 e (hor q') := by rw [hq, det2_smul_right]; exact mul_pos hρ h2
    have h5 : turn p' q' = ρ * (ρ * det2 (hor p) (hor q)) := by
      rw [turn_eq_det2, hp, hq, det2_smul_left, det2_smul_right]
    have h6 : 0 < turn p' q' := by rw [h5]; exact mul_pos hρ (mul_pos hρ T.pq)
    obtain ⟨κ, k0, k1, k2, k3, -⟩ := exists_cell_pt h3 h4
    refine ⟨_, _, ⟨div_pos h6 (by linarith), k2, by simp, fun _ => ⟨κ, k0, k1, rfl, fun h => k3 (by
      rw [hp, det2_smul_left, h, mul_zero])⟩, by simp⟩, le_of_eq ?_⟩
    rw [h5, hp, hq, det2_smul_left, det2_smul_right, ← mul_add, mul_div_mul_left _ _ hρ.ne', mul_div_assoc]
  · obtain ⟨h1, -, h2⟩ := h
    refine ⟨det2 (hor q) (hor b) / det2 e (hor b), div_pos T.qb h2, fun ρ hρ _ p' q' hp hq => ?_⟩
    have h3 : 0 ≤ det2 (hor q') e := by rw [hq, det2_smul_left]; exact mul_nonneg hρ.le h1
    have h5 : turn q' b = ρ * det2 (hor q) (hor b) := by rw [turn_eq_det2, hq, det2_smul_left]
    have h6 : 0 < turn q' b := by rw [h5]; exact mul_pos hρ T.qb
    obtain ⟨κ, k0, k1, k2, k3, -⟩ := exists_cell_pt h3 h2
    refine ⟨_, _, ⟨div_pos h6 (by linarith), k2, by simp, by simp, fun _ => ⟨κ, k0, k1, rfl, fun h => k3 (by
      rw [hq, det2_smul_left, h, mul_zero])⟩⟩, ?_⟩
    rw [h5, ← mul_div_assoc]
    exact div_le_div_of_nonneg_left (mul_pos hρ T.qb).le h2 (by linarith)
  · exact h.elim

/-- **The points of a short path on given half-planes**, and how close they are to the axis. -/
theorem exists_route (hM : 3 ≤ M) (hsec : SectorsDisjoint M d)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (T : Turns (hor a) (hor b) (hor p) (hor q)) {la lb lp lq : ℝ} (hla : 0 < la) (hlb : 0 < lb)
    (hlp : 0 < lp) (hlq : 0 < lq) (ha : d (M - 1) = la • hor a) (hb : d 0 = lb • hor b) {kp kq : ℕ}
    (hkp : kp < M) (hkq : kq < M) (hp : d kp = lp • hor p) (hq : d kq = lq • hor q) :
    ∃ C : ℝ, 0 < C ∧ ∀ ρ : ℝ, 0 < ρ → ρ < 1 → ∀ p' q', hor p' = ρ • hor p → hor q' = ρ • hor q →
      ∃ X r, Route M d a b p' q' X r ∧ ∀ k, k < M → r k ≤ ρ * C := by
  have hc : ∀ k, ∃ i, k < M → Cell (hor a) (hor b) (hor p) (hor q) i (d k) := fun k => by
    by_cases hk : k < M
    · obtain ⟨i, -, h⟩ := T.exists_cell hM hsec hdet hlb hla hb ha hk; exact ⟨i, fun _ => h⟩
    · exact ⟨0, fun h => absurd h hk⟩
  choose c hc using hc
  have hC : ∀ k, ∃ C : ℝ, 0 < C ∧ (k < M → ∀ ρ : ℝ, 0 < ρ → ρ < 1 → ∀ p' q', hor p' = ρ • hor p →
      hor q' = ρ • hor q → ∃ x r, IsPt a b p q p' q' (d k) (c k) x r ∧ r ≤ ρ * C) := fun k => by
    by_cases hk : k < M
    · obtain ⟨C, h1, h2⟩ := exists_isPt T (hc k hk); exact ⟨C, h1, fun _ => h2⟩
    · exact ⟨1, one_pos, fun h => absurd h hk⟩
  choose C hC0 hC using hC
  refine ⟨∑ k ∈ Finset.range M, C k, Finset.sum_pos (fun k _ => hC0 k) ⟨0, by simp; omega⟩,
    fun ρ hρ hρ' p' q' hp' hq' => ?_⟩
  have hx : ∀ k, ∃ x r, k < M → IsPt a b p q p' q' (d k) (c k) x r ∧ r ≤ ρ * C k := fun k => by
    by_cases hk : k < M
    · obtain ⟨x, r, h⟩ := hC k hk ρ hρ hρ' p' q' hp' hq'; exact ⟨x, r, fun _ => h⟩
    · exact ⟨0, 0, fun h => absurd h hk⟩
  choose X r hX using hx
  have u : ∀ {k i}, k < M → Cell (hor a) (hor b) (hor p) (hor q) i (d k) → c k = i := fun hk h =>
    (hc _ hk).unique h
  have t1 : 0 < turn a p' := by
    rw [turn_eq_det2, hp', det2_smul_right]; exact mul_pos hρ T.ap
  have t2 : 0 < turn p' q' := by
    rw [turn_eq_det2, hp', hq', det2_smul_right, det2_smul_left]
    exact mul_pos hρ (mul_pos hρ T.pq)
  have t3 : 0 < turn q' b := by
    rw [turn_eq_det2, hq', det2_smul_left]; exact mul_pos hρ T.qb
  have atP : ∀ {k} {l : ℝ}, k < M → 0 < l → d k = l • hor p → X k = p' := fun {k l} hk hl h => by
    obtain ⟨κ, -, -, e, h0⟩ := (hX k hk).1.one (u hk (by rw [h]; exact T.cell_p hl))
    rw [e, h0 (by rw [h, det2_smul_right, det2_self, mul_zero]), pt_zero]
  have atQ : ∀ {k} {l : ℝ}, k < M → 0 < l → d k = l • hor q → X k = q' := fun {k l} hk hl h => by
    obtain ⟨κ, -, -, e, h0⟩ := (hX k hk).1.two (u hk (by rw [h]; exact T.cell_q hl))
    rw [e, h0 (by rw [h, det2_smul_right, det2_self, mul_zero]), pt_zero]
  refine ⟨X, r, ⟨fun k hk => (hX k hk).1.pos, fun k hk => (hX k hk).1.dir, fun k hk => ?_, ?_, ?_,
    ⟨kp, hkp, atP hkp hlp hp⟩, ⟨kq, hkq, atQ hkq hlq hq⟩⟩, fun k hk => ?_⟩
  · have hk' : k < M := by omega
    have hD := hdet k hk'
    rw [angDirNext, if_pos hk] at hD
    have x1 := (hX k hk').1
    have x2 := (hX (k + 1) hk).1
    have hi := hc k hk'
    have hnext := T.next hsec hdet hla hlp hlq ha hkp hkq hp hq hk hi
    obtain ⟨i, hi'⟩ : ∃ i, c k = i := ⟨_, rfl⟩
    rw [hi'] at hi hnext
    -- both points on one edge
    have same : ∀ {s t : Fin 3 → ℝ} {κ κ' : ℝ}, 0 < turn s t → X k = pt s t κ → X (k + 1) = pt s t κ' →
        κ < κ' := fun hst e1 e2 =>
      lt_of_turn hst (by rw [← e1]; exact x1.dir) (by rw [← e2]; exact x2.dir) x1.pos x2.pos hD
    rcases i with _ | _ | _ | i
    · obtain ⟨κ, k0, k1, e1, -⟩ := x1.zero hi'
      refine ⟨a, p', Or.inl rfl, κ, ?_⟩
      rcases hnext with h | ⟨-, l, hl, h⟩ | ⟨h, -⟩
      · obtain ⟨κ', -, k1', e2, -⟩ := x2.zero (u hk h)
        exact ⟨κ', k0, same t1 e1 e2, k1'.le, e1, e2⟩
      · exact ⟨1, k0, k1, le_rfl, e1, by rw [atP hk hl h, pt_one]⟩
      · simp at h
    · obtain ⟨κ, k0, k1, e1, -⟩ := x1.one hi'
      refine ⟨p', q', Or.inr (Or.inl rfl), κ, ?_⟩
      rcases hnext with h | ⟨h, -⟩ | ⟨-, l, hl, h⟩
      · obtain ⟨κ', -, k1', e2, -⟩ := x2.one (u hk h)
        exact ⟨κ', k0, same t2 e1 e2, k1'.le, e1, e2⟩
      · simp at h
      · exact ⟨1, k0, k1, le_rfl, e1, by rw [atQ hk hl h, pt_one]⟩
    · obtain ⟨κ, k0, k1, e1, -⟩ := x1.two hi'
      refine ⟨q', b, Or.inr (Or.inr rfl), κ, ?_⟩
      rcases hnext with h | ⟨h, -⟩ | ⟨h, -⟩
      · obtain ⟨κ', -, k1', e2, -⟩ := x2.two (u hk h)
        exact ⟨κ', k0, same t3 e1 e2, k1'.le, e1, e2⟩
      · simp at h
      · simp at h
    · exact hi.elim
  · obtain ⟨κ, k0, k1, e, h0⟩ := (hX 0 (by omega)).1.zero (u (by omega) (by rw [hb]; exact T.cell_b hlb))
    exact ⟨κ, h0 (by rw [hb, det2_smul_right]; exact mul_pos hlb T.ab), k1.le, e⟩
  · obtain ⟨κ, k0, k1, e, -⟩ := (hX (M - 1) (by omega)).1.two
      (u (by omega) (by rw [ha]; exact T.cell_a hla))
    exact ⟨κ, k0, k1, e⟩
  · refine (hX k hk).2.trans (mul_le_mul_of_nonneg_left ?_ hρ.le)
    exact Finset.single_le_sum (f := C) (fun i _ => (hC0 i).le) (Finset.mem_range.2 hk)

end QOU.MathlibExt.PL
