/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.HomogeneousGenus
import QOU.BringsSurface.EssentialSeparatingLinkCount

set_option autoImplicit false

/-!
# The genus of closed homogeneous braids on three strands with two components

`EssentialSeparatingLinkCount` counts components and genera on words in the integers `±1, ±2`. This file reads such a word as a braid on
three strands and compares with the polygonal links in three-space.

* `components_eq`: the count on the word is the number of components of the closure.
* `genus_eq`: **if the word is homogeneous, contains both generators, and its closure has two components, then `braidSeifertGenus` is the
  least genus of a connected Seifert surface of the closure.**
* `spaceLinks`, `stallingsHomogeneous`: so the hypothesis `StallingsHomogeneous` holds for the links in three-space with their Seifert genus.
* `ladder_genus`: the genera of the closures of `σ₀σ₁σ₀`, `σ₀⁴σ₁⁻¹` and `σ₀²σ₁⁻¹σ₀σ₁⁻¹` are `0`, `1`, `1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.BringsSurface.HomogeneousThreeBraidGenus

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid
open QOU.BringsSurface.EssentialSeparatingLinkCount hiding components

/-- The letter of an integer: `±1` is `σ₀^{±1}`, `±2` is `σ₁^{±1}`. -/
def toLetter (x : Int) : Fin 2 × Bool := (if x.natAbs = 1 then 0 else 1, decide (0 < x))

/-- The braid word of a list of integers. -/
def read (w : Word) : BraidWord 3 := toBraidWord (w.map toLetter)

private lemma arrangement_eq (w : Word) (hw : ∀ x ∈ w, x.natAbs = 1 ∨ x.natAbs = 2) :
    arrangement w = List.ofFn fun i => (closurePerm (read w) i).val := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w x ih =>
    have h1 : arrangement (w ++ [x]) = swapAt (x.natAbs - 1) (arrangement w) := by simp [arrangement]
    have h2 : closurePerm (read (w ++ [x])) = closurePerm (read w) * crossingSwap (letter (toLetter x)) := by
      rw [read, List.map_append, toBraidWord_append, closurePerm_append]; exact congrArg _ (mul_one _)
    rw [h1, h2, ih fun y hy => hw y (List.mem_append_left _ hy)]
    generalize closurePerm (read w) = π
    rcases hw x (by simp) with h | h
    · have e : crossingSwap (letter (toLetter x)) = Equiv.swap (0 : Fin 3) 1 := by simp only [toLetter, h, if_true]; rfl
      rw [e, h]; revert π; decide
    · have e : crossingSwap (letter (toLetter x)) = Equiv.swap (1 : Fin 3) 2 := by
        simp only [toLetter, h, if_neg (by decide : ¬ (2 : ℕ) = 1)]; rfl
      rw [e, h]; revert π; decide

/-- **The number of components** counted on the word is that of the closure. -/
theorem components_eq (w : Word) (hw : ∀ x ∈ w, x.natAbs = 1 ∨ x.natAbs = 2) :
    components (read w) = EssentialSeparatingLinkCount.components w := by
  rw [components_eq_numCycles, EssentialSeparatingLinkCount.components, arrangement_eq w hw]
  generalize closurePerm (read w) = π
  revert π; decide

/-- **The genus of a closed homogeneous braid on three strands with two components**, counted on the word. -/
theorem genus_eq (w : Word) (h : isHomogeneous w = true) (hf : isFull w = true) (hc : EssentialSeparatingLinkCount.components w = 2) :
    seifertGenus (closureLink (read w)) = braidSeifertGenus 3 w := by
  simp only [isFull, Bool.and_eq_true, List.all_eq_true, List.mem_cons, List.not_mem_nil, or_false, Bool.or_eq_true, beq_iff_eq,
    List.contains_iff_mem, forall_eq_or_imp, forall_eq] at hf
  obtain ⟨h1, h2, h3⟩ := hf
  simp only [isHomogeneous, List.all_eq_true, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, Bool.not_eq_true',
    Bool.and_eq_false_iff, List.contains_eq_mem, decide_eq_false_iff_not] at h
  have key := two_mul_seifertGenus_homogeneous (w.map toLetter) (fun i => by
    fin_cases i
    · rcases h2 with h2 | h2 <;> exact ⟨_, List.mem_map_of_mem h2, rfl⟩
    · rcases h3 with h3 | h3 <;> exact ⟨_, List.mem_map_of_mem h3, rfl⟩) (by
    intro a ha b hb hab
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 ha
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hb
    have hx' : x = 1 ∨ x = -1 ∨ x = 2 ∨ x = -2 := by have := h1 x hx; omega
    have hy' : y = 1 ∨ y = -1 ∨ y = 2 ∨ y = -2 := by have := h1 y hy; omega
    rcases hx' with rfl | rfl | rfl | rfl <;> rcases hy' with rfl | rfl | rfl | rfl <;> first | rfl | (exact absurd hab (by decide)) | tauto)
  have hk : components (toBraidWord (w.map toLetter)) = 2 := (components_eq w h1).trans hc
  rw [hk, List.length_map] at key
  change seifertGenus (closureLink (toBraidWord (w.map toLetter))) = _
  rw [braidSeifertGenus, hc]; omega

/-- The links in three-space, with their Seifert genus in the braid orientation. The other data are arbitrary. -/
noncomputable def spaceLinks (genus' : Int → PolygonalLink ℝ (Fin 3 → ℝ) → ℕ) (alexander : PolygonalLink ℝ (Fin 3 → ℝ) → Poly2)
    (alternating : PolygonalLink ℝ (Fin 3 → ℝ) → Prop) (weak strict : ℕ → Int → PolygonalLink ℝ (Fin 3 → ℝ) → Prop) : LinkData where
  Link := PolygonalLink ℝ (Fin 3 → ℝ)
  closure w := closureLink (read w)
  genus ε L := if ε = 1 then seifertGenus L else genus' ε L
  alexander := alexander
  alternating := alternating
  embedsWeak := weak
  embedsStrict := strict

/-- **`StallingsHomogeneous` holds for the links in three-space.** -/
instance stallingsHomogeneous (genus' : Int → PolygonalLink ℝ (Fin 3 → ℝ) → ℕ) (alexander : PolygonalLink ℝ (Fin 3 → ℝ) → Poly2)
    (alternating : PolygonalLink ℝ (Fin 3 → ℝ) → Prop) (weak strict : ℕ → Int → PolygonalLink ℝ (Fin 3 → ℝ) → Prop) :
    StallingsHomogeneous (spaceLinks genus' alexander alternating weak strict) where
  genus_eq w h hf hc := by
    change (if (1 : Int) = 1 then seifertGenus (closureLink (read w)) else genus' 1 (closureLink (read w))) = _
    rw [if_pos rfl]; exact genus_eq w h hf hc

/-- The genera of the closures of the three words. -/
theorem ladder_genus : seifertGenus (closureLink (read eWord)) = 0 ∧ seifertGenus (closureLink (read muWord)) = 1 ∧
    seifertGenus (closureLink (read c0Word)) = 1 :=
  ⟨(genus_eq _ (by decide) (by decide) (by decide)).trans (by decide), (genus_eq _ (by decide) (by decide) (by decide)).trans (by decide),
    (genus_eq _ (by decide) (by decide) (by decide)).trans (by decide)⟩

end QOU.BringsSurface.HomogeneousThreeBraidGenus
