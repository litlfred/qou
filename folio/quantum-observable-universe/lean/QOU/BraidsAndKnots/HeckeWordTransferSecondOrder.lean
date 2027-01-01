import MathlibContrib.LowDimTopology.HeckeWordTransferAllLengths

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeWordTransferSecondOrder`

**Degree 2 of the `h`-adic filtration, for every word length and any group.**

`HeckeWordTransferAllLengths` writes the image of a word (last-applied letter first) under the
transfer step `(x · T)(g) = x (g s) + h · d g · x g` as
`eval w = δ_{perm w} + h · firstOrder w + h² · r`. This file carries one more term through the
same induction on letters:

`eval w = δ_{perm w} + h · firstOrder w + h² · secondOrder w + h³ · r`,

where `secondOrder (a :: w) g = secondOrder w (g s) + d g · firstOrder w g`. Unfolding the
recursion, `secondOrder w` is the sum over ordered pairs of letters of the word of the two
descent weights times the word with both letters deleted, taken modulo `h`.

## Results (generic `[CommRing R]`, any group `G`, every word length)

* `eval_filtration_two`: the expansion above.
* `eval_pure_sub_one_filtration_two`: for a word with `perm w = 1` and `firstOrder w = 0`,
  `eval w - δ_1 = h² · secondOrder w + h³ · r`: the degree-2 symbol of a pure word whose
  first-order part vanishes is `secondOrder w`.
* `eval_pure_orders_zero_sub_one`: if moreover `secondOrder w = 0`, `eval w - δ_1 ∈ h³ · A`.

The identification of `secondOrder` on pure three-strand words with linking numbers and the
Gauss triple count is checked on the census of length `≤ 8`
(`docs/audits/2026-12-30-filtration-story-degree-two.md`); it is not proved here.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeWordTransferSecondOrder

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths

variable {G R : Type*} [Group G] [DecidableEq G] [CommRing R]

/-- Second-order part: `secondOrder (a :: w) g = secondOrder w (g s) + d g · firstOrder w g`. -/
def secondOrder : List (Letter G R) → (G → R)
  | [] => 0
  | a :: w => fun g => secondOrder w (g * a.s) + a.d g * firstOrder w g

/-- **Filtration degree 2, every word length.**
`eval w = δ_{perm w} + h • firstOrder w + h² • secondOrder w + h³ • r`. -/
theorem eval_filtration_two (h : R) (w : List (Letter G R)) :
    ∃ r : G → R, ∀ g,
      eval h w g =
        basis (perm w) g + h * firstOrder w g + h ^ 2 * secondOrder w g + h ^ 3 * r g := by
  induction w with
  | nil => exact ⟨0, fun g => by simp [eval, perm, firstOrder, secondOrder]⟩
  | cons a w ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨fun g => r (g * a.s) + a.d g * (secondOrder w g + h * r g), fun g => ?_⟩
    simp only [eval, step, perm, firstOrder, secondOrder]
    rw [hr (g * a.s), hr g, basis_shift]
    ring

/-- **Degree-2 symbol of a pure word with vanishing first-order part** (every length). -/
theorem eval_pure_sub_one_filtration_two (h : R) (w : List (Letter G R))
    (hw : perm w = 1) (h1 : ∀ g, firstOrder w g = 0) :
    ∃ r : G → R, ∀ g, eval h w g - basis 1 g = h ^ 2 * secondOrder w g + h ^ 3 * r g := by
  obtain ⟨r, hr⟩ := eval_filtration_two h w
  exact ⟨r, fun g => by rw [hr g, hw, h1 g]; ring⟩

/-- **Pure words with vanishing first- and second-order parts are `1` modulo `h³`.** -/
theorem eval_pure_orders_zero_sub_one (h : R) (w : List (Letter G R))
    (hw : perm w = 1) (h1 : ∀ g, firstOrder w g = 0) (h2 : ∀ g, secondOrder w g = 0) :
    ∃ r : G → R, ∀ g, eval h w g - basis 1 g = h ^ 3 * r g := by
  obtain ⟨r, hr⟩ := eval_pure_sub_one_filtration_two h w hw h1
  exact ⟨r, fun g => by rw [hr g, h2 g]; ring⟩

end QOU.BraidsAndKnots.HeckeWordTransferSecondOrder
