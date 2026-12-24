import QOU.BraidsAndKnots.HeckeWordTransferAllLengths
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeFirstOrderLinkingThreeStrands`

**Degree 1 of the `h`-adic filtration is the linking numbers, for every word length.**

Three-strand braid words act on the Hecke algebra of `S₃` (`T² = 1 + hT`) through the transfer
step of `HeckeWordTransferAllLengths`, with the right-descent weights. This file identifies the
first-order part `firstOrder w` of an arbitrary word, by induction on its letters:

`2 · firstOrder w = Σ_{u<v} (c_uv(w) - inv_uv(w)) · δ_{(u v) · perm w}`,

where `c_uv` is the signed number of crossings between the strands labelled `u` and `v`,
`inv_uv ∈ {0, 1}` records whether the two strands are currently exchanged, and `(u v) · perm w`
is the arrangement with the two labels swapped. For a **pure** word (`perm w = 1`):

`2 · firstOrder w = Σ_{u<v} c_uv(w) · δ_{(u v)}`, that is `firstOrder w = Σ lk_uv · t_uv`.

So a pure word is `1 + h · Σ lk_uv t_uv` modulo `h²`, and a zero-linking pure word is `1`
modulo `h²`, with no bound on the length of the word.

The only finite check is the one-letter identity `step_constant`, over the 6 arrangements,
4 letters and 6 basis elements.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeFirstOrderLinkingThreeStrands

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths

/-- The group: arrangements of three labelled strands, `π pos = label at that position`. -/
abbrev S3 := Equiv.Perm (Fin 3)

/-- Generator `i ∈ {0, 1}` exchanges positions `i` and `i + 1`. -/
def gen (i : Fin 2) : S3 := Equiv.swap i.castSucc i.succ

/-- Right-descent indicator: the labels at positions `i`, `i + 1` are in decreasing order. -/
def descent (i : Fin 2) (g : S3) : ℤ := if g i.succ < g i.castSucc then 1 else 0

/-- Sign of a letter. -/
def sgn (positive : Bool) : ℤ := if positive then 1 else -1

/-- The Hecke letter `T_i` (`positive = true`) or `T_i⁻¹ = T_i - h` (`positive = false`). -/
def heckeLetter (a : Fin 2 × Bool) : Letter S3 ℤ :=
  ⟨gen a.1, fun g => descent a.1 g - (if a.2 then 0 else 1)⟩

/-- A braid word (last-applied letter first) as a list of Hecke letters. -/
def toLetters (w : List (Fin 2 × Bool)) : List (Letter S3 ℤ) := w.map heckeLetter

/-- The arrangement after a word. -/
def arr (w : List (Fin 2 × Bool)) : S3 := perm (toLetters w)

/-- The letter at position `i` acts on the strands labelled `u` and `v`. -/
def actsOn (π : S3) (i : Fin 2) (u v : Fin 3) : ℤ :=
  if (π i.castSucc = u ∧ π i.succ = v) ∨ (π i.castSucc = v ∧ π i.succ = u) then 1 else 0

/-- Signed number of crossings between the strands labelled `u` and `v`. -/
def cross : List (Fin 2 × Bool) → Fin 3 → Fin 3 → ℤ
  | [], _, _ => 0
  | a :: w, u, v => cross w u v + sgn a.2 * actsOn (arr w) a.1 u v

/-- The strands labelled `u < v` are currently exchanged. -/
def inv (π : S3) (u v : Fin 3) : ℤ := if π.symm v < π.symm u then 1 else 0

/-- Indicator of `g = p`. -/
def ind (g p : S3) : ℤ := if g = p then 1 else 0

/-- The claimed first-order part (times two) for arrangement `π` and crossing counts `c`. -/
def model (c01 c02 c12 : ℤ) (π g : S3) : ℤ :=
  (c01 - inv π 0 1) * ind g (Equiv.swap 0 1 * π) +
  (c02 - inv π 0 2) * ind g (Equiv.swap 0 2 * π) +
  (c12 - inv π 1 2) * ind g (Equiv.swap 1 2 * π)

/-- **One-letter identity** (finite check): the change of the constant part under one letter. -/
theorem step_constant : ∀ (π : S3) (i : Fin 2) (pos : Bool) (g : S3),
    2 * ((descent i g - (if pos then 0 else 1)) * ind g π) =
      (sgn pos * actsOn π i 0 1 - inv (π * (gen i)⁻¹) 0 1 + inv π 0 1) *
          ind g (Equiv.swap 0 1 * (π * (gen i)⁻¹)) +
      (sgn pos * actsOn π i 0 2 - inv (π * (gen i)⁻¹) 0 2 + inv π 0 2) *
          ind g (Equiv.swap 0 2 * (π * (gen i)⁻¹)) +
      (sgn pos * actsOn π i 1 2 - inv (π * (gen i)⁻¹) 1 2 + inv π 1 2) *
          ind g (Equiv.swap 1 2 * (π * (gen i)⁻¹)) := by
  decide

theorem ind_shift (g s p : S3) : ind (g * s) p = ind g (p * s⁻¹) := by
  unfold ind
  by_cases h : g = p * s⁻¹
  · subst h; simp
  · have : g * s ≠ p := fun hp => h (by rw [← hp]; simp)
    simp [h, this]

/-- **Degree 1, every word length.** For every three-strand word `w` and basis element `g`,
`2 · firstOrder w g = Σ_{u<v} (c_uv - inv_uv) · [g = (u v) · arr w]`. -/
theorem two_mul_firstOrder (w : List (Fin 2 × Bool)) (g : S3) :
    2 * firstOrder (toLetters w) g =
      model (cross w 0 1) (cross w 0 2) (cross w 1 2) (arr w) g := by
  induction w generalizing g with
  | nil =>
    simp only [toLetters, List.map_nil, firstOrder, model, cross, arr, perm]
    have h0 : ∀ u v : Fin 3, inv (1 : S3) u v = if v < u then 1 else 0 := fun u v => rfl
    simp [h0]
  | cons a w ih =>
    obtain ⟨i, pos⟩ := a
    have hIH := ih (g * gen i)
    have hK := step_constant (arr w) i pos g
    have hb : basis (arr w) g = (ind g (arr w) : ℤ) := rfl
    simp only [model, ind_shift, mul_assoc] at hIH
    simp only [toLetters, List.map_cons, firstOrder, heckeLetter, arr, perm, cross, model] at *
    rw [hb]
    linear_combination hIH + hK

/-- **Pure words: the first-order part is the linking numbers.** If the word returns every
strand to its place, `2 · firstOrder w g = c₀₁ [g = (0 1)] + c₀₂ [g = (0 2)] + c₁₂ [g = (1 2)]`. -/
theorem two_mul_firstOrder_pure (w : List (Fin 2 × Bool)) (hw : arr w = 1) (g : S3) :
    2 * firstOrder (toLetters w) g =
      cross w 0 1 * ind g (Equiv.swap 0 1) + cross w 0 2 * ind g (Equiv.swap 0 2) +
        cross w 1 2 * ind g (Equiv.swap 1 2) := by
  rw [two_mul_firstOrder, hw]
  have h01 : inv (1 : S3) 0 1 = 0 := by decide
  have h02 : inv (1 : S3) 0 2 = 0 := by decide
  have h12 : inv (1 : S3) 1 2 = 0 := by decide
  simp only [model, h01, h02, h12, mul_one, sub_zero]

/-- **Zero-linking pure words are `1` modulo `h²`, for every word length.** -/
theorem eval_zero_linking_pure_sub_one (h : ℤ) (w : List (Fin 2 × Bool)) (hw : arr w = 1)
    (h01 : cross w 0 1 = 0) (h02 : cross w 0 2 = 0) (h12 : cross w 1 2 = 0) :
    ∃ r : S3 → ℤ, ∀ g, eval h (toLetters w) g - basis 1 g = h ^ 2 * r g := by
  refine eval_pure_firstOrder_zero_sub_one h (toLetters w) hw (fun g => ?_)
  have := two_mul_firstOrder_pure w hw g
  rw [h01, h02, h12] at this
  simp only [zero_mul, add_zero] at this
  omega

end QOU.BraidsAndKnots.HeckeFirstOrderLinkingThreeStrands
