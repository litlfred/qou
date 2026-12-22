import HeckeTemperleyLieb.AlternantWalk
import HeckeTemperleyLieb.RSSYTSchur
import HeckeTemperleyLieb.YoungLatticeUpOperator
import HeckeTemperleyLieb.TableauContent
import BraidKnotOctonion.YoungDiagramCornerReindex

/-!
# Adding boxes to a Young diagram, on exponent vectors

A diagram `ν` with at most `N` rows has the strictly increasing exponent vector
`expo N ν j = rowLen_{N−1−j}(ν) + j`. Its alternant is the Vandermonde alternant times `s_ν`.

* `sum_addable_eq`: the sum over the addable boxes of `ν` is the sum over the coordinates `j`, for
  every summand that vanishes on exponent vectors with two equal entries. The coordinate of the new
  box is its content plus `N − 1`; a box in row `N` contributes nothing.
* `walkAt_step`, `walkAt_start`: the recursions of `AlternantWalk` on diagrams.
-/

set_option autoImplicit false

namespace QOU.Mathlib.AlternantDiagram

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk QOU.Mathlib.RSSYTSchur
open QOU.BraidKnot.TableauContent

/-- The exponent vector of a diagram: its row lengths, smallest first, plus the staircase. -/
def expo (N : ℕ) (ν : YoungDiagram) : Fin N → ℕ := fun j => seq N ν j + stair N j

theorem expo_apply (N : ℕ) (ν : YoungDiagram) (j : Fin N) :
    expo N ν j = ν.rowLen (N - 1 - j) + j := rfl

theorem expo_strictMono (N : ℕ) (ν : YoungDiagram) : StrictMono (expo N ν) := by
  intro a b h
  have h1 := seq_monotone N ν h.le
  have h2 : (a : ℕ) < b := h
  simp only [expo, stair]
  omega

theorem expo_addCell (N : ℕ) (ν : YoungDiagram) (s : ℕ × ℕ) (hs : IsAddableCell ν s)
    (j : Fin N) (hj : N - 1 - (j : ℕ) = s.1) :
    expo N (addCell ν s hs) = expo N ν + Pi.single j 1 := by
  obtain ⟨a, b⟩ := s
  simp only at hj
  funext i
  rw [expo_apply, rowLen_addCell, Pi.add_apply, expo_apply]
  have := i.2
  have := j.2
  rcases eq_or_ne i j with rfl | hij
  · rw [if_pos hj, Pi.single_eq_same]; omega
  · have h : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
    rw [if_neg (by omega), Pi.single_eq_of_ne hij, add_zero]

/-- **Addable boxes and coordinates.** -/
theorem sum_addable_eq {R : Type*} [CommRing R] (N : ℕ) (ν : YoungDiagram) (hν : ν.rowLen N = 0)
    (Φ : ℤ → (Fin N → ℕ) → R)
    (hΦ : ∀ d α (a b : Fin N), a ≠ b → α a = α b → Φ d α = 0) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
        (if (addCellOrSelf ν s.1).rowLen N = 0 then
          Φ (content s.1 + (N - 1)) (expo N (addCellOrSelf ν s.1)) else 0) =
      ∑ j : Fin N, Φ (expo N ν j) (expo N ν + Pi.single j 1) := by
  have hrow : ∀ s : {s : ℕ × ℕ // IsAddableCell ν s},
      (addCellOrSelf ν s.1).rowLen N = 0 → s.1.1 < N := by
    rintro ⟨⟨a, b⟩, hs⟩ h
    rw [addCellOrSelf_of hs, rowLen_addCell] at h
    obtain ⟨h1, h2⟩ := (addable_iff ν a b).1 hs
    by_contra hc
    rcases eq_or_ne N a with rfl | hNa
    · simp at h
    · have h3 : ν.rowLen (a - 1) ≤ ν.rowLen N := ν.rowLen_anti _ _ (by simp only at hc; omega)
      simp only at hc
      omega
  refine sum_bij_ne_zero (fun s _ h => ⟨N - 1 - s.1.1, ?_⟩) (fun _ _ _ => mem_univ _) ?_ ?_ ?_
  · have := hrow s (by by_contra hc; exact h (if_neg hc)); omega
  · rintro ⟨⟨a, b⟩, hs⟩ _ h ⟨⟨a', b'⟩, hs'⟩ _ h' he
    have h1 := hrow _ (by by_contra hc; exact h (if_neg hc))
    have h2 := hrow _ (by by_contra hc; exact h' (if_neg hc))
    have h3 := congrArg Fin.val he
    simp only at h1 h2 h3
    have h4 : a = a' := by omega
    subst h4
    have := ((addable_iff ν a b).1 hs).1.trans ((addable_iff ν a b').1 hs').1.symm
    subst this
    rfl
  · intro j _ hj
    have hjN := j.2
    have hs : IsAddableCell ν (N - 1 - j, ν.rowLen (N - 1 - j)) := by
      rw [addable_iff]
      refine ⟨rfl, ?_⟩
      by_contra hc
      push_neg at hc
      refine hj (hΦ _ _ j ⟨j + 1, by omega⟩ (fun h => by simpa using congrArg Fin.val h) ?_)
      have h1 : ν.rowLen (N - 1 - j) ≤ ν.rowLen (N - 1 - j - 1) := ν.rowLen_anti _ _ (by omega)
      have h2 : N - 1 - ((j : ℕ) + 1) = N - 1 - j - 1 := by omega
      rw [Pi.add_apply, Pi.add_apply, Pi.single_eq_same,
        Pi.single_eq_of_ne (fun h => by simpa using congrArg Fin.val h), expo_apply, expo_apply]
      simp only [h2]
      omega
    have h1 : (addCellOrSelf ν (N - 1 - j, ν.rowLen (N - 1 - j))).rowLen N = 0 := by
      rw [addCellOrSelf_of hs, rowLen_addCell, if_neg (by omega), hν]
    have h2 : content ((N - 1 - j, ν.rowLen (N - 1 - j)) : ℕ × ℕ) + (N - 1) = (expo N ν j : ℕ) := by
      rw [content, expo_apply]; simp only; omega
    refine ⟨⟨_, hs⟩, mem_univ _, ?_, Fin.ext (by simp only; omega)⟩
    rw [if_pos h1, h2, addCellOrSelf_of hs, expo_addCell N ν _ hs j rfl]
    exact hj
  · rintro ⟨⟨a, b⟩, hs⟩ _ h
    have h0 : (addCellOrSelf ν (a, b)).rowLen N = 0 := by by_contra hc; exact h (if_neg hc)
    have h1 := hrow ⟨(a, b), hs⟩ h0
    simp only at h1
    obtain ⟨h3, -⟩ := (addable_iff ν a b).1 hs
    have h2 : content (a, b) + (N - 1) =
        (expo N ν ⟨N - 1 - a, by omega⟩ : ℕ) := by
      rw [content, expo_apply]
      simp only [show N - 1 - (N - 1 - a) = a by omega, h3]
      omega
    simp only
    rw [if_pos h0]
    exact congrArg₂ Φ h2 ((congrArg (expo N) (addCellOrSelf_of hs)).trans
      (expo_addCell N ν _ hs ⟨N - 1 - a, by omega⟩ (by simp only; omega)))

section Walks

variable {R : Type*} [CommRing R] {N : ℕ} (u : ℤ → R) (x : Fin N → R)

/-- The alternant of a diagram, `0` if it has more than `N` rows. -/
def altOf (ν : YoungDiagram) : R := if ν.rowLen N = 0 then alt x (expo N ν) else 0

theorem altOf_eq (ν : YoungDiagram) :
    altOf x ν = alt x (stair N) * if ν.rowLen N = 0 then schur N (seq N ν) x else 0 := by
  unfold altOf
  split_ifs
  · exact alt_add_stair N _ (seq_monotone N ν) x
  · rw [mul_zero]

/-- The walks of `k` boxes from `ν`, after the box `r`. -/
def walkAt (k : ℕ) (ν : YoungDiagram) (r : ℕ × ℕ) : R :=
  if ν.rowLen N = 0 then walk u x k (content r + (N - 1)) (expo N ν) else 0

theorem walkAt_zero (ν : YoungDiagram) (r : ℕ × ℕ) : walkAt u x 0 ν r = altOf x ν := by
  simp only [walkAt, altOf, walk_zero]

/-- Rows are never lost: a diagram with more than `N` rows keeps them. -/
theorem rowLen_addCellOrSelf_ne (ν : YoungDiagram) (s : ℕ × ℕ) (h : ν.rowLen N ≠ 0) :
    (addCellOrSelf ν s).rowLen N ≠ 0 := by
  by_cases hs : IsAddableCell ν s
  · obtain ⟨a, b⟩ := s
    rw [addCellOrSelf_of hs, rowLen_addCell]
    split_ifs <;> omega
  · rwa [addCellOrSelf, dif_neg hs]

variable {u} (hu : StepWeight u)

include hu

/-- **A box after the corner `r`**, weighted by `u` of the axial distance. -/
theorem walkAt_step (k : ℕ) (ν : YoungDiagram) (r : ℕ × ℕ) (hr : IsCornerCell ν r) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
        u (axialDistance r s.1) * walkAt u x k (addCellOrSelf ν s.1) s.1 =
      walkAt u x (k + 1) ν r := by
  by_cases hν : ν.rowLen N = 0
  · have h := sum_addable_eq N ν hν
      (fun d α => u (d - (content r + (N - 1))) * walk u x k d α)
      (fun d α a b hab h => by simp only [walk_of_tie u x k d α hab h, mul_zero])
    rw [walkAt, if_pos hν, walk_succ x hu k _ _ (expo_strictMono N ν).injective, ← h]
    · refine sum_congr rfl fun s _ => ?_
      rw [walkAt, mul_ite, mul_zero, axialDistance]
      simp only [add_sub_add_right_eq_sub]
    · intro j hj
      obtain ⟨a, b⟩ := r
      obtain ⟨h1, h2⟩ := (corner_iff ν a b).1 hr
      have h3 := j.2
      rw [expo_apply, content] at hj
      simp only at hj
      rcases le_or_gt (N - 1 - (j : ℕ)) a with h4 | h4
      · have := ν.rowLen_anti _ _ h4
        omega
      · have := ν.rowLen_anti (a + 1) (N - 1 - j) h4
        omega
  · rw [walkAt, if_neg hν]
    exact sum_eq_zero fun s _ => by
      rw [walkAt, if_neg (rowLen_addCellOrSelf_ne ν s.1 hν), mul_zero]

/-- **A box without a previous one.** -/
theorem walkAt_start (k : ℕ) (ν : YoungDiagram) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, walkAt u x k (addCellOrSelf ν s.1) s.1 =
      altOf x ν * hookSum u x (k + 1) := by
  by_cases hν : ν.rowLen N = 0
  · have h := sum_addable_eq N ν hν (fun d α => walk u x k d α)
      (fun d α a b hab h => walk_of_tie u x k d α hab h)
    rw [altOf, if_pos hν, ← walkStart_eq, walkStart_succ x hu k _ (expo_strictMono N ν).injective,
      ← h]
    exact sum_congr rfl fun s _ => rfl
  · rw [altOf, if_neg hν, zero_mul]
    exact sum_eq_zero fun s _ => if_neg (rowLen_addCellOrSelf_ne ν s.1 hν)

end Walks

end QOU.Mathlib.AlternantDiagram
