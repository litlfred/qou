import QOU.Core.YoungContentSecondDifference
import Mathlib.Algebra.Order.Floor.Semiring

/-!
# The rotated boundary of a Young diagram

Biane identifies a Young diagram `μ` with the piecewise linear function `ω` of slope `±1` whose local minima are the
contents `x_k` of the addable cells and whose local maxima are the contents `y_k` of the removable cells, equal to `|u|` far
out: `ω(u) = Σ |u - x_k| - Σ |u - y_k|` (`boundary`).

`boundary_eq`: `ω(u) = |u| + 2 Σ_c max(0, 1 - |u - c|)`, the sum over the contents `c` of the cells. So every cell raises the
boundary by a tent of height `2` over its content, which is the square cell standing on its corner. This is the second difference of `|u - ·|`, summed
over the cells.

`mem_iff_add_lt_boundary`: `ω` is the boundary of the rotated diagram. Draw the cell in row `i` and column `j` as the square
`[j, j + 1) × [i, i + 1)` and give the point `(p, q)` the coordinates `u = p - q`, `v = p + q`. The point lies in the diagram if
and only if `v < ω(u)`. By rows, `ω(u) = u + K + Σ_{i<K} (|u - s_i| - |u - s_i + 1|)` with `s_i = λ_i - i`; every term lies in
`[-1, 1]`, the rows above the point contribute `1` when the point is in the diagram, the rows below contribute `-1` when it is
not, and the row of the point decides.

It follows that `|ω(u) - ω(u')| ≤ |u - u'|` (`abs_boundary_sub_le`), so `ω` is a continuous diagram in Biane's sense. All statements hold
over any ordered commutative ring with a floor function.

-- Ref: [biane2001] §1.1 (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset QOU.BraidKnot.HookProductRatio

variable (μ : YoungDiagram) {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The rotated boundary `ω(u) = Σ_k |u - x_k| - Σ_k |u - y_k|` of a Young diagram. -/
def boundary (u : R) : R := ∑ x ∈ minima μ, |u - x| - ∑ y ∈ maxima μ, |u - y|

/-- The tent of a cell, `max(0, 1 - |t|)`. -/
def tent (t : R) : R := max 0 (1 - |t|)

omit [IsStrictOrderedRing R] in
theorem tent_nonneg (t : R) : 0 ≤ tent t := le_max_left _ _

theorem two_mul_tent (t : R) : 2 * tent t = |t - 1| - 2 * |t| + |t + 1| := by
  unfold tent
  rcases le_total 0 t with h | h <;> rcases le_total 0 (t - 1) with h1 | h1 <;>
    rcases le_total 0 (t + 1) with h2 | h2 <;>
    simp only [abs_of_nonneg, abs_of_nonpos, h, h1, h2] <;>
    first
      | (rw [max_eq_left (by linarith)]; linarith)
      | (rw [max_eq_right (by linarith)]; linarith)

/-- **Every cell raises the boundary by a tent over its content.** -/
theorem boundary_eq (u : R) : boundary μ u = |u| + 2 * ∑ c ∈ μ.cells, tent (u - content c) := by
  unfold boundary
  rw [sum_minima_sub_sum_maxima μ fun n => |u - n|, mul_sum]
  congr 1
  · simp
  · refine sum_congr rfl fun c _ => ?_
    rw [two_mul_tent, zsmul_eq_mul]
    push_cast
    rw [show u - ((content c : R) + 1) = u - content c - 1 by ring,
      show u - ((content c : R) - 1) = u - content c + 1 by ring]

theorem abs_le_boundary (u : R) : |u| ≤ boundary μ u := by
  rw [boundary_eq]
  have := sum_nonneg fun c (_ : c ∈ μ.cells) => tent_nonneg (u - content c)
  linarith

/-- The boundary is `|u|` outside the contents of the diagram. -/
theorem boundary_eq_abs {u : R} (h : ∀ c ∈ μ.cells, 1 ≤ |u - content c|) : boundary μ u = |u| := by
  rw [boundary_eq, sum_eq_zero fun c hc => show tent (u - (content c : R)) = 0 from max_eq_left (by linarith [h c hc]), mul_zero, add_zero]

/-- The second condition on a continuous diagram: `ω(u) = |u|` for large `|u|`. -/
theorem exists_boundary_eq_abs : ∃ r : R, ∀ u : R, r ≤ |u| → boundary μ u = |u| := by
  refine ⟨∑ c ∈ μ.cells, |(content c : R)| + 1, fun u hu => boundary_eq_abs μ fun c hc => ?_⟩
  have h1 := single_le_sum (f := fun c => |(content c : R)|) (fun c _ => abs_nonneg _) hc
  have h2 := abs_sub_abs_le_abs_sub u (content c)
  try simp only at h1
  linarith

/-- The boundary, row by row. -/
theorem boundary_eq_rows {K : ℕ} (hK : μ.colLen 0 < K) {u : R} (hu : 0 ≤ u + K) :
    boundary μ u = u + K + ∑ i ∈ range K, (|u - shifted μ i| - |u - shifted μ i + 1|) := by
  have h1 : ∑ x ∈ minima μ, |u - (x : R)| - (|u - ((-(K : ℤ) : ℤ) : R)| + ∑ y ∈ maxima μ, |u - (y : R)|) =
      ∑ i ∈ range K, (|u - shifted μ i| - |u - shifted μ i + 1|) := by
    rw [← sum_insert (f := fun y : ℤ => |u - (y : R)|) (neg_notMem_maxima μ hK), minima_eq μ hK, insert_maxima_eq μ hK,
      sum_sub_distrib, sum_sdiff_sub_sum_sdiff, sum_image fun i _ j _ h => shifted_injective μ h,
      sum_image fun i _ j _ h => shifted_injective μ (by simpa using h)]
    congr 1
    refine sum_congr rfl fun i _ => ?_
    push_cast
    congr 1; ring
  rw [boundary, ← h1, show u - ((-(K : ℤ) : ℤ) : R) = u + K by push_cast; ring, abs_of_nonneg hu]
  ring

variable [FloorRing R]

/-- **The boundary function is the boundary of the rotated diagram.** The point with column coordinate `p` and row coordinate
`q` lies in the diagram if and only if `p + q < ω(p - q)`. -/
theorem mem_iff_add_lt_boundary {p q : R} (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (⌊q⌋₊, ⌊p⌋₊) ∈ μ ↔ p + q < boundary μ (p - q) := by
  set i₀ := ⌊q⌋₊ with hi₀
  have hq1 : (i₀ : R) ≤ q := Nat.floor_le hq
  have hq2 : q < i₀ + 1 := Nat.lt_floor_add_one q
  set K := μ.colLen 0 + i₀ + 1 with hKdef
  have hKR : (i₀ : R) + 1 ≤ K := by exact_mod_cast (by omega : i₀ + 1 ≤ K)
  have hi : i₀ ∈ range K := mem_range.2 (by omega)
  have hsplit : ∀ g : ℕ → R, ∑ i ∈ range K, g i = ∑ i ∈ range i₀, g i + g i₀ + ∑ i ∈ Ico (i₀ + 1) K, g i := fun g => by
    rw [← sum_range_succ, sum_range_add_sum_Ico _ (by omega)]
  have hcard : ((Ico (i₀ + 1) K).card : R) = K - i₀ - 1 := by
    rw [Nat.card_Ico, Nat.cast_sub (by omega)]; push_cast; ring
  have hle : ∀ w : R, |w| - |w + 1| ≤ 1 := fun w => by
    have := abs_sub_abs_le_abs_sub w (w + 1)
    simpa using this
  have hge : ∀ w : R, -1 ≤ |w| - |w + 1| := fun w => by
    have := abs_add_le w 1
    rw [abs_one] at this; linarith
  have hs : ∀ i, (shifted μ i : R) = μ.rowLen i - i := fun i => by simp [shifted]
  have hmono : ∀ i j, i < j → (shifted μ j : R) + 1 ≤ shifted μ i := fun i j h => by
    exact_mod_cast shifted_lt μ h
  rw [boundary_eq_rows μ (K := K) (by omega) (by linarith), hsplit, YoungDiagram.mem_iff_lt_rowLen, Nat.floor_lt hp]
  have hs0 := hs i₀
  constructor
  · intro h
    have h1 : ∑ i ∈ range i₀, (1 : R) ≤ ∑ i ∈ range i₀, (|p - q - shifted μ i| - |p - q - shifted μ i + 1|) :=
      sum_le_sum fun i hi => by
        have := hmono i i₀ (mem_range.1 hi)
        rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]; linarith
    have h2 : ∑ i ∈ Ico (i₀ + 1) K, (-1 : R) ≤ ∑ i ∈ Ico (i₀ + 1) K, (|p - q - shifted μ i| - |p - q - shifted μ i + 1|) :=
      sum_le_sum fun i _ => hge _
    have h3 : 2 * (q - i₀) - 1 < |p - q - shifted μ i₀| - |p - q - shifted μ i₀ + 1| := by
      rw [abs_of_nonpos (by linarith : p - q - (shifted μ i₀ : R) ≤ 0)]
      rcases abs_cases (p - q - (shifted μ i₀ : R) + 1) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> linarith
    rw [sum_const, card_range, nsmul_eq_mul, mul_one] at h1
    rw [sum_const, nsmul_eq_mul, hcard] at h2
    linarith
  · intro h
    by_contra hn
    have hn := not_lt.1 hn
    have h1 : ∑ i ∈ range i₀, (|p - q - shifted μ i| - |p - q - shifted μ i + 1|) ≤ ∑ i ∈ range i₀, (1 : R) :=
      sum_le_sum fun i _ => hle _
    have h2 : ∑ i ∈ Ico (i₀ + 1) K, (|p - q - shifted μ i| - |p - q - shifted μ i + 1|) ≤ ∑ i ∈ Ico (i₀ + 1) K, (-1 : R) :=
      sum_le_sum fun i hi => by
        have := hmono i₀ i (by have := (mem_Ico.1 hi).1; omega)
        rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]; linarith
    have h3 : |p - q - shifted μ i₀| - |p - q - shifted μ i₀ + 1| ≤ 2 * (q - i₀) - 1 := by
      rw [abs_of_pos (by linarith : (0 : R) < p - q - (shifted μ i₀ : R) + 1)]
      rcases abs_cases (p - q - (shifted μ i₀ : R)) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> linarith
    rw [sum_const, card_range, nsmul_eq_mul, mul_one] at h1
    rw [sum_const, nsmul_eq_mul, hcard] at h2
    linarith

/-- `ω(u) - u` does not increase. -/
theorem boundary_sub_anti {u u' : R} (h : u ≤ u') : boundary μ u' - u' ≤ boundary μ u - u := by
  -- enough rows for both points
  obtain ⟨c, hc⟩ : ∃ c : ℕ, 0 ≤ u + c := ⟨⌈-u⌉₊, by have := Nat.le_ceil (-u); linarith⟩
  set K := μ.colLen 0 + 1 + c with hKdef
  have hcK : (c : R) ≤ K := by exact_mod_cast (by omega : c ≤ K)
  rw [boundary_eq_rows μ (K := K) (by omega) (by linarith : 0 ≤ u' + (K : R)),
    boundary_eq_rows μ (K := K) (by omega) (by linarith : 0 ≤ u + (K : R))]
  have h1 := sum_le_sum fun i (_ : i ∈ range K) => show
      |u' - shifted μ i| - |u' - shifted μ i + 1| ≤ |u - shifted μ i| - |u - shifted μ i + 1| by
    rcases abs_cases (u' - (shifted μ i : R)) with ⟨e1, _⟩ | ⟨e1, _⟩ <;>
      rcases abs_cases (u' - (shifted μ i : R) + 1) with ⟨e2, _⟩ | ⟨e2, _⟩ <;>
      rcases abs_cases (u - (shifted μ i : R)) with ⟨e3, _⟩ | ⟨e3, _⟩ <;>
      rcases abs_cases (u - (shifted μ i : R) + 1) with ⟨e4, _⟩ | ⟨e4, _⟩ <;> rw [e1, e2, e3, e4] <;> linarith
  linarith

omit [FloorRing R] in
/-- Reflecting the diagram reflects the boundary. -/
theorem boundary_transpose (u : R) : boundary μ.transpose u = boundary μ (-u) := by
  rw [boundary_eq, boundary_eq, abs_neg]
  congr 2
  refine sum_nbij' Prod.swap Prod.swap (fun c hc => ?_) (fun c hc => ?_) (fun _ _ => rfl) (fun _ _ => rfl) fun c _ => ?_
  · rwa [YoungDiagram.mem_cells, ← YoungDiagram.mem_transpose, ← YoungDiagram.mem_cells]
  · rwa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, Prod.swap_swap, ← YoungDiagram.mem_cells]
  · unfold tent content
    rw [← abs_neg]
    congr 3
    push_cast [Prod.fst_swap, Prod.snd_swap]; ring

/-- The first condition on a continuous diagram. -/
theorem abs_boundary_sub_le (u u' : R) : |boundary μ u - boundary μ u'| ≤ |u - u'| := by
  have key : ∀ {v w : R}, v ≤ w → |boundary μ v - boundary μ w| ≤ |v - w| := fun {v w} h => by
    have h1 := boundary_sub_anti μ h
    have h2 := boundary_sub_anti μ.transpose (neg_le_neg h)
    rw [boundary_transpose, boundary_transpose, neg_neg, neg_neg] at h2
    rw [abs_of_nonpos (sub_nonpos.2 h), abs_le]
    constructor <;> linarith
  rcases le_total u u' with h | h
  · exact key h
  · rw [abs_sub_comm, abs_sub_comm u]; exact key h

end QOU.Observations.BianeConcentration
