import MathlibExt.CurvePieces.Joined

/-!
# Equal steps, and closed polygons

The times `j / K` (`grid`), the places on a circle (`wrap`), and the polygon with given edges
(`poly`).
-/

set_option autoImplicit false

open Set

namespace MathlibExt.KhesinClosed

section

variable {K : ℕ} (hK : 0 < K)
include hK

/-- The times `j / K`. -/
noncomputable def grid (K : ℕ) (j : ℕ) : ℝ := min 1 (j / K)

omit hK in
lemma grid_zero : grid K 0 = 0 := by simp [grid]

lemma grid_of_le {j : ℕ} (hj : j ≤ K) : grid K j = j / K :=
  min_eq_right ((div_le_one (Nat.cast_pos.2 hK)).2 (Nat.cast_le.2 hj))

lemma grid_step {j : ℕ} (hj : j < K) : grid K (j + 1) - grid K j = 1 / K := by
  rw [grid_of_le hK hj, grid_of_le hK hj.le]; push_cast; ring

lemma grid_lt {j : ℕ} (hj : j < K) : grid K j < grid K (j + 1) := by
  have h1 := grid_step hK hj
  have : (0 : ℝ) < 1 / K := by have := (Nat.cast_pos (α := ℝ)).2 hK; positivity
  linarith

lemma grid_self : grid K K = 1 := by
  rw [grid_of_le hK le_rfl, div_self (Nat.cast_pos.2 hK).ne']

omit hK in
lemma grid_mem (j : ℕ) : grid K j ∈ Icc (0 : ℝ) 1 :=
  ⟨le_min zero_le_one (by positivity), min_le_left _ _⟩

/-- Every time is in a step. -/
lemma exists_step {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) : ∃ j < K, grid K j ≤ s ∧
    s < grid K (j + 1) := by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h2 : 0 ≤ s * K := by positivity
  have h3 : ⌊s * K⌋₊ < K := (Nat.floor_lt h2).2 (by nlinarith)
  refine ⟨⌊s * K⌋₊, h3, ?_, ?_⟩
  · rw [grid_of_le hK h3.le, div_le_iff₀ hKr]; exact Nat.floor_le h2
  · rw [grid_of_le hK h3, lt_div_iff₀ hKr]; push_cast; exact Nat.lt_floor_add_one _

end

section

variable {M : Type*}

/-- The index on the circle with `K` places. -/
def wrap (K : ℕ) (hK : 0 < K) (j : ℕ) : Fin K := if h : j < K then ⟨j, h⟩ else ⟨0, hK⟩

lemma wrap_of_lt {K : ℕ} (hK : 0 < K) {j : ℕ} (h : j < K) : wrap K hK j = ⟨j, h⟩ := dif_pos h

lemma wrap_ne {K : ℕ} (hK : 0 < K) (h2 : 2 ≤ K) (j : Fin K) : j ≠ wrap K hK (j + 1) := fun h => by
  have h1 := congrArg Fin.val h
  rcases Nat.lt_or_ge (j + 1 : ℕ) K with h3 | h3
  · rw [wrap_of_lt hK h3] at h1; simp at h1
  · rw [wrap, dif_neg (not_lt.2 h3)] at h1
    have := j.2; simp at h1; omega

lemma wrap_self {K : ℕ} (hK : 0 < K) : wrap K hK K = wrap K hK 0 := by
  rw [wrap, dif_neg (lt_irrefl K), wrap_of_lt hK hK]

lemma loop_wrap {K : ℕ} (hK : 0 < K) {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) {c : ℝ → M}
    (hc : c 1 = c 0) {j : ℕ} (hj : j ≤ K) : c (t (wrap K hK j)) = c (t j) := by
  rcases Nat.lt_or_eq_of_le hj with h | rfl
  · rw [wrap_of_lt hK h]
  · rw [wrap, dif_neg (lt_irrefl _), t0, tK, hc]

/-- A property of all points of the pieces holds for all points. -/
lemma forall_of_pieces {K : ℕ} (hK : 0 < K) {b : ℝ → M} {p : M → Prop}
    (h : ∀ j < K, ∀ s ∈ Icc (0 : ℝ) 1, p (piece b (grid K j) (grid K (j + 1)) s)) :
    ∀ s ∈ Icc (0 : ℝ) 1, p (b s) := fun s hs => by
  have key : ∀ j < K, grid K j ≤ s → s ≤ grid K (j + 1) → p (b s) := fun j hj h1 h2 => by
    have hw : 0 < grid K (j + 1) - grid K j := sub_pos.2 (grid_lt hK hj)
    have h3 := h j hj ((s - grid K j) / (grid K (j + 1) - grid K j))
      ⟨div_nonneg (by linarith) hw.le, (div_le_one hw).2 (by linarith)⟩
    rwa [piece, div_mul_cancel₀ _ hw.ne', add_sub_cancel] at h3
  rcases hs.2.lt_or_eq with h4 | rfl
  · obtain ⟨j, hj, h1, h2⟩ := exists_step hK hs.1 h4
    exact key j hj h1 h2.le
  · obtain ⟨n, rfl⟩ : ∃ n, K = n + 1 := ⟨K - 1, by omega⟩
    exact key n (by omega) (grid_mem _).2 (grid_self hK).ge

/-- The polygon with the edges `e j`. -/
noncomputable def poly {K : ℕ} (hK : 0 < K) (e : Fin K → ℝ → M) (t : ℝ) : M :=
  e (wrap K hK ⌊t * K⌋₊) (t * K - ⌊t * K⌋₊)

lemma poly_piece {K : ℕ} (hK : 0 < K) {e : Fin K → ℝ → M}
    (he : ∀ j : Fin K, e j 1 = e (wrap K hK (j + 1)) 0) (j : Fin K) :
    ∀ s ∈ Icc (0 : ℝ) 1, piece (poly hK e) (grid K j) (grid K (j + 1)) s = e j s := fun s hs => by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h1 : (grid K j + s * (grid K (j + 1) - grid K j)) * K = j + s := by
    rw [grid_step hK j.2, grid_of_le hK j.2.le]
    linear_combination (j + s) * mul_inv_cancel₀ hKr.ne'
  rw [piece, poly, h1]
  rcases hs.2.lt_or_eq with h | rfl
  · have h2 : ⌊(j : ℝ) + s⌋₊ = j := by
      rw [Nat.floor_eq_iff (add_nonneg (Nat.cast_nonneg _) hs.1)]
      exact ⟨by linarith [hs.1], by linarith⟩
    rw [h2, wrap_of_lt hK j.2, add_sub_cancel_left]
  · have h2 : ⌊(j : ℝ) + 1⌋₊ = j + 1 := by
      have : ((j : ℝ) + 1) = ((j + 1 : ℕ) : ℝ) := by push_cast; rfl
      rw [this, Nat.floor_natCast]
    rw [h2, he j]; congr 1; push_cast; ring

end

end MathlibExt.KhesinClosed
