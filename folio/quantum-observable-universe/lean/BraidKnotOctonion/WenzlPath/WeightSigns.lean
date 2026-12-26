import BraidKnotOctonion.WenzlPath.SchurWeights

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The signs of the Markov weights (Wenzl 1988, Theorem 3.6(a))

Let `K` be an ordered commutative ring, `q > 0` with all `1 - q^m`, `m ≠ 0`, units, and `Q = q²`. For
`a - b = 1 - Q` the weights `s_λ(a, b)` (`schurWeight`) have these signs.

* If `a ≤ 0 ≤ b` (for `Q > 1`), or `b ≤ 0 ≤ a` (for `Q < 1`), all weights are positive.
* If `a = b Q^k`, `k ≥ 1`, the weight of `λ` is positive if `λ` has at most `k` columns, and zero
  otherwise.
* If `b = a Q^k`, `k ≥ 1`, the same holds with rows in place of columns.
* If `K` is Archimedean and all weights are nonnegative, then one of these cases occurs.

For `a = 1 - η (1 + Q)` and `b = Q - η (1 + Q)` the first case is `1/(1+Q) ≤ η ≤ Q/(1+Q)`, or the
reverse for `Q < 1`, and the others are `η = a_k(q)` and `η = a_{-k}(q)`.

Each weight is a product over the cells `(i, j)`. The sign of its factor is that of `ε (a Q^i - b Q^j)`,
with `ε = 1` for `Q < 1` and `ε = -1` for `Q > 1`, and depends on `j - i` only.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.Mathlib

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The sign `ε`: `1` if `Q < 1`, and `-1` if not. -/
def sgn (Q : K) : K := if Q < 1 then 1 else -1

theorem sgn_mul_one_sub_pow_pos {Q : K} (h0 : 0 < Q) (h1 : Q ≠ 1) {k : ℕ} (hk : k ≠ 0) :
    0 < sgn Q * (1 - Q ^ k) := by
  unfold sgn
  split_ifs with h
  · have := pow_lt_one₀ h0.le h hk
    linarith
  · have := one_lt_pow₀ (lt_of_le_of_ne (not_lt.1 h) h1.symm) hk
    linarith

/-- `ε (Q^c - Q^k) > 0` for `c < k`. -/
theorem sgn_mul_pow_sub_pos {Q : K} (h0 : 0 < Q) (h1 : Q ≠ 1) {c k : ℕ} (hk : c < k) :
    0 < sgn Q * (Q ^ c - Q ^ k) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hk
  have := mul_pos (pow_pos h0 c) (sgn_mul_one_sub_pow_pos h0 h1 (Nat.succ_ne_zero d))
  refine this.trans_eq ?_
  rw [Nat.succ_eq_add_one]; ring

theorem hookLength_pos' {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ.cells) : hookLength μ c ≠ 0 := by
  rw [show c = (c.1, c.2) from rfl, hookLength_eq_hook hc]
  exact Nat.one_le_iff_ne_zero.1 (QOU.QBeta.WenzlWeight.one_le_hook hc)

/-- The weight, up to a positive factor, is the product of `ε (a Q^i - b Q^j)`. -/
theorem exists_pos_mul_schurWeight {q : K} (hq : 0 < q) (hg : GenericUnits q) (a b : K)
    (μ : YoungDiagram) : ∃ D : K, 0 < D ∧ D * schurWeight q a b μ
      = ∏ c ∈ μ.cells, sgn (q ^ 2) * (a * (q ^ 2) ^ c.1 - b * (q ^ 2) ^ c.2) := by
  have h1 : q ^ 2 ≠ 1 := fun h => by
    have := WenzlRingTransfer.isUnit_one_sub_pow hg two_pos
    rw [h, sub_self] at this
    exact not_isUnit_zero this
  refine ⟨∏ c ∈ μ.cells, sgn (q ^ 2) * (1 - (q ^ 2) ^ hookLength μ c), prod_pos fun c hc =>
    sgn_mul_one_sub_pow_pos (pow_pos hq 2) h1 (hookLength_pos' hc), ?_⟩
  rw [prod_mul_distrib, prod_mul_distrib, schurWeight]
  linear_combination (∏ _c ∈ μ.cells, sgn (q ^ 2)) * (∏ c ∈ μ.cells, (a * (q ^ 2) ^ c.1
    - b * (q ^ 2) ^ c.2)) * Ring.mul_inverse_cancel _ (isUnit_hooks hg μ)

theorem schurWeight_pos {q : K} (hq : 0 < q) (hg : GenericUnits q) {a b : K} {μ : YoungDiagram}
    (h : ∀ c ∈ μ.cells, 0 < sgn (q ^ 2) * (a * (q ^ 2) ^ c.1 - b * (q ^ 2) ^ c.2)) :
    0 < schurWeight q a b μ := by
  obtain ⟨D, hD, e⟩ := exists_pos_mul_schurWeight hq hg a b μ
  have h1 := prod_pos h
  rw [← e] at h1
  exact pos_of_mul_pos_of_pos_left' h1 hD
where
  pos_of_mul_pos_of_pos_left' {x y : K} (h : 0 < x * y) (hx : 0 < x) : 0 < y :=
    (mul_pos_iff_of_pos_left hx).1 h

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem schurWeight_eq_zero {q a b : K} {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ.cells)
    (h : a * (q ^ 2) ^ c.1 = b * (q ^ 2) ^ c.2) : schurWeight q a b μ = 0 := by
  rw [schurWeight, prod_eq_zero hc (by rw [h, sub_self]), zero_mul]

/-- `ε (a Q^i - b Q^j)` is a power of `Q` times the value at `(0, j - i)` or `(i - j, 0)`. -/
theorem factor_pos {Q a b : K} (h0 : 0 < Q) {i j : ℕ}
    (h1 : i ≤ j → 0 < sgn Q * (a - b * Q ^ (j - i)))
    (h2 : j ≤ i → 0 < sgn Q * (a * Q ^ (i - j) - b)) : 0 < sgn Q * (a * Q ^ i - b * Q ^ j) := by
  rcases le_total i j with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    have := mul_pos (pow_pos h0 i) (h1 h)
    rw [Nat.add_sub_cancel_left] at this
    exact this.trans_eq (by ring)
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    have := mul_pos (pow_pos h0 j) (h2 h)
    rw [Nat.add_sub_cancel_left] at this
    exact this.trans_eq (by ring)

/-- The diagram with one row of `n` cells. -/
def rowDiagram (n : ℕ) : YoungDiagram where
  cells := (range n).map ⟨fun j => (0, j), fun _ _ h => (Prod.ext_iff.1 h).2⟩
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ h hx
    simp only [coe_map, Function.Embedding.coeFn_mk, coe_range, Set.mem_image, Set.mem_Iio,
      Prod.mk.injEq] at hx ⊢
    obtain ⟨x, hx, rfl, rfl⟩ := hx
    exact ⟨j', lt_of_le_of_lt h.2 hx, (Nat.le_zero.1 h.1).symm, rfl⟩

/-- The diagram with one column of `n` cells. -/
def colDiagram (n : ℕ) : YoungDiagram where
  cells := (range n).map ⟨fun i => (i, 0), fun _ _ h => (Prod.ext_iff.1 h).1⟩
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ h hx
    simp only [coe_map, Function.Embedding.coeFn_mk, coe_range, Set.mem_image, Set.mem_Iio,
      Prod.mk.injEq] at hx ⊢
    obtain ⟨x, hx, rfl, rfl⟩ := hx
    exact ⟨i', lt_of_le_of_lt h.1 hx, rfl, (Nat.le_zero.1 h.2).symm⟩

theorem rowDiagram_cells (n : ℕ) : (rowDiagram n).cells
    = (range n).map ⟨fun j => (0, j), fun _ _ h => (Prod.ext_iff.1 h).2⟩ := rfl

theorem colDiagram_cells (n : ℕ) : (colDiagram n).cells
    = (range n).map ⟨fun i => (i, 0), fun _ _ h => (Prod.ext_iff.1 h).1⟩ := rfl

section

variable {q a b : K} (hq : 0 < q) (hg : GenericUnits q) (hab : a - b = 1 - q ^ 2)

include hq hg

theorem sq_ne_one : q ^ 2 ≠ 1 := fun h => by
  have := WenzlRingTransfer.isUnit_one_sub_pow hg two_pos
  rw [h, sub_self] at this
  exact not_isUnit_zero this

include hab

/-- **The interval**: all weights are positive. -/
theorem schurWeight_pos_of_interval (h : 0 ≤ sgn (q ^ 2) * a ∧ sgn (q ^ 2) * b ≤ 0)
    (μ : YoungDiagram) : 0 < schurWeight q a b μ := by
  have h0 : (0 : K) < q ^ 2 := pow_pos hq 2
  have h1 := sgn_mul_one_sub_pow_pos h0 (sq_ne_one hq hg) one_ne_zero
  rw [pow_one, ← hab, mul_sub] at h1
  have key : ∀ x y : K, 0 ≤ x → y ≤ 0 → 0 < x - y → ∀ d : ℕ, 0 < x - y * (q ^ 2) ^ d ∧
      0 < x * (q ^ 2) ^ d - y := fun x y hx hy hxy d => by
    have hd := pow_pos h0 d
    rcases hx.eq_or_lt with rfl | hx
    · have hy : y < 0 := by linarith
      exact ⟨by nlinarith, by linarith⟩
    · exact ⟨by nlinarith, by nlinarith⟩
  refine schurWeight_pos hq hg fun c _ => factor_pos h0 (fun _ => ?_) fun _ => ?_
  · exact ((key _ _ h.1 h.2 h1 (c.2 - c.1)).1).trans_eq (by ring)
  · exact ((key _ _ h.1 h.2 h1 (c.1 - c.2)).2).trans_eq (by ring)

/-- **The points `a = b Q^k`**: positive with at most `k` columns. -/
theorem schurWeight_pos_of_columns {k : ℕ} (hk : k ≠ 0) (h : a = b * (q ^ 2) ^ k)
    {μ : YoungDiagram} (hμ : ∀ c ∈ μ.cells, c.2 < k) : 0 < schurWeight q a b μ := by
  have h0 : (0 : K) < q ^ 2 := pow_pos hq 2
  have h1 := sq_ne_one hq hg
  have hb : b < 0 := by
    have h2 := sgn_mul_one_sub_pow_pos h0 h1 one_ne_zero
    have h3 := sgn_mul_one_sub_pow_pos h0 h1 hk
    rw [pow_one, ← hab, h] at h2
    have h4 : 0 < sgn (q ^ 2) * (1 - (q ^ 2) ^ k) * -b := h2.trans_eq (by ring)
    exact neg_pos.1 ((mul_pos_iff_of_pos_left h3).1 h4)
  refine schurWeight_pos hq hg fun c hc => factor_pos h0 (fun _ => ?_) fun _ => ?_
  · have := mul_pos (neg_pos.2 hb) (sgn_mul_pow_sub_pos h0 h1
      (show c.2 - c.1 < k from (Nat.sub_le _ _).trans_lt (hμ c hc)))
    exact this.trans_eq (by rw [h]; ring)
  · have := mul_pos (neg_pos.2 hb) (sgn_mul_one_sub_pow_pos h0 h1
      (show k + (c.1 - c.2) ≠ 0 by omega))
    exact this.trans_eq (by rw [h]; ring)

/-- **The points `b = a Q^k`**: positive with at most `k` rows. -/
theorem schurWeight_pos_of_rows {k : ℕ} (hk : k ≠ 0) (h : b = a * (q ^ 2) ^ k)
    {μ : YoungDiagram} (hμ : ∀ c ∈ μ.cells, c.1 < k) : 0 < schurWeight q a b μ := by
  have h0 : (0 : K) < q ^ 2 := pow_pos hq 2
  have h1 := sq_ne_one hq hg
  have ha : 0 < a := by
    have h2 := sgn_mul_one_sub_pow_pos h0 h1 one_ne_zero
    have h3 := sgn_mul_one_sub_pow_pos h0 h1 hk
    rw [pow_one, ← hab, h] at h2
    have h4 : 0 < sgn (q ^ 2) * (1 - (q ^ 2) ^ k) * a := h2.trans_eq (by ring)
    exact (mul_pos_iff_of_pos_left h3).1 h4
  refine schurWeight_pos hq hg fun c hc => factor_pos h0 (fun _ => ?_) fun _ => ?_
  · have := mul_pos ha (sgn_mul_one_sub_pow_pos h0 h1 (show k + (c.2 - c.1) ≠ 0 by omega))
    exact this.trans_eq (by rw [h]; ring)
  · have := mul_pos ha (sgn_mul_pow_sub_pos h0 h1
      (show c.1 - c.2 < k from (Nat.sub_le _ _).trans_lt (hμ c hc)))
    exact this.trans_eq (by rw [h]; ring)

omit hab in
/-- If `x > y Q^c` and `x Q^c > y` for all `c ≥ 0`, then `x ≥ 0 ≥ y`. -/
theorem sign_of_forall [Archimedean K] {qi : K} (hqi : q * qi = 1) {x y : K}
    (h : ∀ c : ℕ, 0 < x - y * (q ^ 2) ^ c) (h' : ∀ c : ℕ, 0 < x * (q ^ 2) ^ c - y) :
    0 ≤ x ∧ y ≤ 0 := by
  have h0 : (0 : K) < q ^ 2 := pow_pos hq 2
  -- a positive `z` with `z Q^c < w` for all `c` is impossible if `Q > 1`
  have big : ∀ {P z w : K}, 1 < P → 0 < z → (∀ c : ℕ, z * P ^ c < w) → False := by
    intro P z w hP hz hw
    obtain ⟨m, hm⟩ := Archimedean.arch w hz
    obtain ⟨c, hc⟩ := pow_unbounded_of_one_lt (m : K) hP
    have h1 := hw c
    have h2 := mul_lt_mul_of_pos_left hc hz
    rw [nsmul_eq_mul, mul_comm] at hm
    linarith
  rcases lt_or_gt_of_ne (sq_ne_one hq hg) with h1 | h1
  · -- `Q < 1`: use the inverse
    have hP : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqi, one_pow]
    have hP0 : 0 < qi ^ 2 := (mul_pos_iff_of_pos_left h0).1 (hP ▸ one_pos)
    have hP1 : 1 < qi ^ 2 := by nlinarith
    have hc : ∀ c : ℕ, (q ^ 2) ^ c * (qi ^ 2) ^ c = 1 := fun c => by rw [← mul_pow, hP, one_pow]
    refine ⟨?_, ?_⟩
    · by_contra hx
      push_neg at hx
      refine big (w := -y) hP1 (neg_pos.2 hx) fun c => ?_
      have h2 := mul_pos (h c) (pow_pos hP0 c)
      linear_combination h2 - y * hc c
    · by_contra hy
      push_neg at hy
      refine big (w := x) hP1 hy fun c => ?_
      have h2 := mul_pos (h' c) (pow_pos hP0 c)
      linear_combination h2 + x * hc c
  · refine ⟨?_, ?_⟩
    · by_contra hx
      push_neg at hx
      exact big (w := -y) h1 (neg_pos.2 hx) fun c => by linarith [h' c]
    · by_contra hy
      push_neg at hy
      exact big (w := x) h1 hy fun c => by linarith [h c]

/-- **The converse**: if all weights of rows and columns are nonnegative, then `(a, b)` is in the
interval or one of the points. -/
theorem interval_or_point [Archimedean K] {qi : K} (hqi : q * qi = 1)
    (h : ∀ μ : YoungDiagram, μ.cells.Nonempty → 0 ≤ schurWeight q a b μ) :
    (0 ≤ sgn (q ^ 2) * a ∧ sgn (q ^ 2) * b ≤ 0) ∨
      ∃ k : ℕ, k ≠ 0 ∧ (a = b * (q ^ 2) ^ k ∨ b = a * (q ^ 2) ^ k) := by
  have h0 : (0 : K) < q ^ 2 := pow_pos hq 2
  have h1 := sgn_mul_one_sub_pow_pos h0 (sq_ne_one hq hg) one_ne_zero
  rw [pow_one, ← hab] at h1
  by_contra hcon
  push_neg at hcon
  obtain ⟨hc1, hc2⟩ := hcon
  have hs : sgn (q ^ 2) ≠ 0 := fun h2 => by rw [h2, zero_mul] at h1; exact lt_irrefl _ h1
  have hw : ∀ μ : YoungDiagram, μ.cells.Nonempty →
      0 ≤ ∏ c ∈ μ.cells, sgn (q ^ 2) * (a * (q ^ 2) ^ c.1 - b * (q ^ 2) ^ c.2) := fun μ hμ => by
    obtain ⟨D, hD, e⟩ := exists_pos_mul_schurWeight hq hg a b μ
    rw [← e]
    exact mul_nonneg hD.le (h μ hμ)
  have row : ∀ c : ℕ, 0 < sgn (q ^ 2) * (a - b * (q ^ 2) ^ c) := by
    intro c
    induction c using Nat.strong_induction_on with
    | _ c ih =>
      rcases Nat.eq_zero_or_pos c with rfl | hc
      · simpa using h1
      have h2 := hw (rowDiagram (c + 1)) ⟨(0, 0), by simp [rowDiagram_cells]⟩
      rw [rowDiagram_cells, prod_map, prod_range_succ] at h2
      have h3 : 0 < ∏ x ∈ range c, sgn (q ^ 2) * (a - b * (q ^ 2) ^ x) :=
        prod_pos fun x hx => ih x (mem_range.1 hx)
      simp only [Function.Embedding.coeFn_mk, pow_zero, mul_one] at h2
      have h4 := (mul_nonneg_iff_of_pos_left h3).1 h2
      refine lt_of_le_of_ne h4 fun h5 => ?_
      exact (hc2 c hc.ne').1 (sub_eq_zero.1 ((mul_eq_zero.1 h5.symm).resolve_left hs))
  have col : ∀ c : ℕ, 0 < sgn (q ^ 2) * (a * (q ^ 2) ^ c - b) := by
    intro c
    induction c using Nat.strong_induction_on with
    | _ c ih =>
      rcases Nat.eq_zero_or_pos c with rfl | hc
      · simpa using h1
      have h2 := hw (colDiagram (c + 1)) ⟨(0, 0), by simp [colDiagram_cells]⟩
      rw [colDiagram_cells, prod_map, prod_range_succ] at h2
      have h3 : 0 < ∏ x ∈ range c, sgn (q ^ 2) * (a * (q ^ 2) ^ x - b) :=
        prod_pos fun x hx => ih x (mem_range.1 hx)
      simp only [Function.Embedding.coeFn_mk, pow_zero, mul_one] at h2
      have h4 := (mul_nonneg_iff_of_pos_left h3).1 h2
      refine lt_of_le_of_ne h4 fun h5 => ?_
      exact (hc2 c hc.ne').2 (sub_eq_zero.1 ((mul_eq_zero.1 h5.symm).resolve_left hs)).symm
  have h2 := sign_of_forall hq hg hqi (x := sgn (q ^ 2) * a) (y := sgn (q ^ 2) * b)
    (fun c => (row c).trans_eq (by ring)) fun c => (col c).trans_eq (by ring)
  exact absurd h2.2 (not_le.2 (hc1 h2.1))

end

end QOU.WenzlPath
