/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Fan

/-!
# Edges of a fan

Bean `qou-eutb` (the Euler number of the unit tangent bundle, smooth case), step 1: the
combinatorics of one coned cell.

The fan over an `m`-gon, `m ≥ 3`, has the centre `none` and the boundary vertices `some k`. Its
faces are `{none, some k, some (k + 1)}`. Each spoke `{none, some k}` lies in exactly two faces,
the ones over the sectors `k - 1` and `k`. Each rim edge `{some k, some (k + 1)}` lies in exactly
one face, the one over sector `k`; the second face along a rim edge comes from the neighbouring
cell. That second fact is what the cell structure has to supply, and it is the next step.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado.Fan

open Finset

variable {m : ℕ}

theorem succ_injective (hm : 0 < m) : Function.Injective (succ hm) := by
  intro a b h
  have h' := congrArg Fin.val h
  simp only [succ] at h'
  have ha := a.isLt
  have hb := b.isLt
  apply Fin.ext
  rcases Nat.lt_or_ge ((a : ℕ) + 1) m with ha1 | ha1 <;>
    rcases Nat.lt_or_ge ((b : ℕ) + 1) m with hb1 | hb1
  · rw [Nat.mod_eq_of_lt ha1, Nat.mod_eq_of_lt hb1] at h'; omega
  · rw [Nat.mod_eq_of_lt ha1, show (b : ℕ) + 1 = m by omega, Nat.mod_self] at h'; omega
  · rw [show (a : ℕ) + 1 = m by omega, Nat.mod_self, Nat.mod_eq_of_lt hb1] at h'; omega
  · omega

theorem succ_bijective (hm : 0 < m) : Function.Bijective (succ hm) :=
  (Finite.injective_iff_bijective).1 (succ_injective hm)

theorem face_injective (hm : 3 ≤ m) : Function.Injective (face m (by omega : 0 < m)) := by
  intro a b h
  have hm0 : 0 < m := by omega
  have ha : some a ∈ face m hm0 b := by rw [← h]; simp [face]
  have hb : some (succ hm0 a) ∈ face m hm0 b := by rw [← h]; simp [face]
  simp only [face, mem_insert, mem_singleton, reduceCtorEq, false_or, Option.some.injEq] at ha hb
  rcases ha with ha | ha
  · exact ha
  · rcases hb with hb | hb
    · exact absurd (by rw [← ha]; exact hb) (succ_succ_ne_self hm b)
    · exact succ_injective hm0 hb

/-- The faces of the fan that contain a given set of vertices are the images of the sectors
whose face contains it. -/
theorem card_faces_filter (hm : 3 ≤ m) (s : Finset (Option (Fin m))) :
    #{t ∈ faces m (by omega) | s ⊆ t} = #{k | s ⊆ face m (by omega) k} := by
  rw [faces, filter_image, card_image_of_injective _ (face_injective hm)]

theorem some_mem_face (hm : 0 < m) (k j : Fin m) :
    some k ∈ face m hm j ↔ j = k ∨ succ hm j = k := by
  simp [face, eq_comm]

/-- **A spoke lies in exactly two faces.** -/
theorem card_faces_spoke (hm : 3 ≤ m) (k : Fin m) :
    #{t ∈ faces m (by omega) | {none, some k} ⊆ t} = 2 := by
  have hm0 : 0 < m := by omega
  rw [card_faces_filter hm]
  obtain ⟨j₀, hj₀⟩ := (succ_bijective hm0).2 k
  have hne : j₀ ≠ k := fun h => succ_ne_self (by omega) j₀ (hj₀.trans h.symm)
  have : ({j | ({none, some k} : Finset (Option (Fin m))) ⊆ face m hm0 j} : Finset (Fin m)) =
      {k, j₀} := by
    ext j
    simp only [mem_filter, mem_univ, true_and, insert_subset_iff, singleton_subset_iff,
      mem_insert, mem_singleton]
    rw [some_mem_face]
    constructor
    · rintro ⟨-, h | h⟩
      · exact Or.inl h
      · exact Or.inr (succ_injective hm0 (h.trans hj₀.symm))
    · rintro (h | h)
      · exact ⟨by simp [face], Or.inl h⟩
      · exact ⟨by simp [face], Or.inr (h ▸ hj₀)⟩
  rw [this, card_pair hne.symm]

/-- **A rim edge lies in exactly one face of its fan.** -/
theorem card_faces_rim (hm : 3 ≤ m) (k : Fin m) :
    #{t ∈ faces m (by omega) | {some k, some (succ (by omega) k)} ⊆ t} = 1 := by
  have hm0 : 0 < m := by omega
  rw [card_faces_filter hm, card_eq_one]
  refine ⟨k, ?_⟩
  ext j
  simp only [mem_filter, mem_univ, true_and, insert_subset_iff, singleton_subset_iff,
    mem_singleton]
  rw [some_mem_face, some_mem_face]
  constructor
  · rintro ⟨h | h, h' | h'⟩
    · exact h
    · exact h
    · subst h'
      exact absurd h (succ_succ_ne_self hm k)
    · have hjk : j = k := succ_injective hm0 h'
      subst hjk
      exact absurd h (succ_ne_self (by omega) j)
  · rintro rfl
    exact ⟨Or.inl rfl, Or.inr rfl⟩

end MathlibExt.Rado.Fan
