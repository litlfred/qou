import Mathlib.Data.Real.Basic
import QOU.Core.BorromeanComplement.BraidIsotopy
import QOU.Core.BorromeanComplement.Octant
import QOU.Core.PolygonMoves.Sound

/-!
# The edges of the three rhombi

An affine map of space carries the three rhombi `rings ℝ` onto the union of the edges in the list `rhombi`.

Archimedean step: T3 `mem_carrier_rhombi`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Set QOU.Core.PolygonMoves

/-- The affine map of `place`, on real points. -/
def placeReal (x : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![36 + 48 * (x 0 - x 1), 24 * (x 0 + x 1 - 2 * x 2), -18 * (x 0 + x 1 + x 2)]

/-- **The three rhombi are the union of the edges in the list.** -/
theorem mem_carrier_rhombi (x : Fin 3 → ℝ) : placeReal x ∈ carrier ℝ rhombi ↔ x ∈ rings ℝ := by
  have hinj : ∀ {x y : Fin 3 → ℝ}, placeReal x = placeReal y → x = y := by
    intro x y h
    have h0 : 36 + 48 * (x 0 - x 1) = 36 + 48 * (y 0 - y 1) := congrFun h 0
    have h1 : 24 * (x 0 + x 1 - 2 * x 2) = 24 * (y 0 + y 1 - 2 * y 2) := congrFun h 1
    have h2 : -18 * (x 0 + x 1 + x 2) = -18 * (y 0 + y 1 + y 2) := congrFun h 2
    funext i
    fin_cases i
    · show x 0 = y 0; linarith
    · show x 1 = y 1; linarith
    · show x 2 = y 2; linarith
  -- the points of an edge
  let point : Fin 3 → Bool → Bool → ℝ → Fin 3 → ℝ := fun i s s' t j =>
    if j = i + 1 then (1 - t) * (sign s / 2) else if j = i + 2 then t * (2 * sign s') else 0
  have hp : ∀ i s s' t, placeReal (point i s s' t) =
      pt ℝ (rhombusEdge i s s').1 + t • (pt ℝ (rhombusEdge i s s').2 - pt ℝ (rhombusEdge i s s').1) := by
    intro i s s' t
    funext j
    fin_cases i <;> fin_cases j <;> simp [placeReal, point, rhombusEdge, place, pt] <;> ring
  have hmem : ∀ e : Edge, e ∈ rhombi ↔ ∃ i s s', e = rhombusEdge i s s' ∨ e = ((rhombusEdge i s s').2, (rhombusEdge i s s').1) := by
    intro e
    simp only [rhombi, List.mem_flatMap, List.mem_finRange, true_and, List.mem_cons, List.not_mem_nil, or_false]
    constructor
    · rintro ⟨i, s, -, s', -, h⟩; exact ⟨i, s, s', h⟩
    · rintro ⟨i, s, s', h⟩; exact ⟨i, s, by cases s <;> simp, s', by cases s' <;> simp, h⟩
  have hcar : placeReal x ∈ carrier ℝ rhombi ↔ ∃ i s s' t, 0 ≤ t ∧ t ≤ 1 ∧ x = point i s s' t := by
    constructor
    · rintro ⟨e, he, hx⟩
      obtain ⟨i, s, s', rfl | rfl⟩ := (hmem e).1 he
      · obtain ⟨t, h0, h1, h⟩ := mem_segment_iff.1 hx
        exact ⟨i, s, s', t, h0, h1, hinj (h.symm.trans (hp i s s' t).symm)⟩
      · obtain ⟨t, h0, h1, h⟩ := mem_segment_iff.1 ((segment_symm ℝ _ _).subset hx)
        exact ⟨i, s, s', t, h0, h1, hinj (h.symm.trans (hp i s s' t).symm)⟩
    · rintro ⟨i, s, s', t, h0, h1, rfl⟩
      exact ⟨_, (hmem _).2 ⟨i, s, s', Or.inl rfl⟩, mem_segment_iff.2 ⟨t, h0, h1, (hp i s s' t).symm⟩⟩
  rw [hcar]
  have hne : ∀ i : Fin 3, i ≠ i + 1 ∧ i ≠ i + 2 ∧ i + 2 ≠ i + 1 := by decide
  have habs : ∀ s, |(sign s : ℝ)| = 1 := fun s => by cases s <;> simp [sign]
  have hsgn : ∀ a : ℝ, ∃ s, a = |a| * sign s := fun a => by
    rcases le_total 0 a with h | h
    · exact ⟨true, by simp [sign, abs_of_nonneg h]⟩
    · exact ⟨false, by simp [sign, abs_of_nonpos h]⟩
  constructor
  · rintro ⟨i, s, s', t, h0, h1, rfl⟩
    obtain ⟨n1, n2, n3⟩ := hne i
    refine ⟨i, ?_, ?_⟩
    · show (if i = i + 1 then _ else if i = i + 2 then _ else (0 : ℝ)) = 0
      rw [if_neg n1, if_neg n2]
    · show 4 * |if i + 1 = i + 1 then _ else _| + |if i + 2 = i + 1 then _ else if i + 2 = i + 2 then _ else _| = _
      rw [if_pos rfl, if_neg n3, if_pos rfl, abs_mul, abs_mul, abs_mul, abs_div, habs, habs, abs_of_nonneg h0,
        abs_of_nonneg (sub_nonneg.2 h1), abs_two]
      ring
  · rintro ⟨i, hi, h⟩
    obtain ⟨s, hs⟩ := hsgn (x (i + 1))
    obtain ⟨s', hs'⟩ := hsgn (x (i + 2))
    have a1 := abs_nonneg (x (i + 1))
    have a2 := abs_nonneg (x (i + 2))
    refine ⟨i, s, s', |x (i + 2)| / 2, by linarith, by linarith, funext fun j => ?_⟩
    have hj : j = i ∨ j = i + 1 ∨ j = i + 2 := (by decide : ∀ i j : Fin 3, j = i ∨ j = i + 1 ∨ j = i + 2) i j
    obtain ⟨n1, n2, n3⟩ := hne i
    show _ = if j = i + 1 then _ else if j = i + 2 then _ else (0 : ℝ)
    rcases hj with rfl | rfl | rfl
    · rw [if_neg n1, if_neg n2, hi]
    · rw [if_pos rfl]
      refine hs.trans ?_
      linear_combination (sign s / 4 : ℝ) * h
    · rw [if_neg n3, if_pos rfl]
      refine hs'.trans ?_
      ring

end QOU.Core.BorromeanComplement
