/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.BaryMemPunctured

/-!
# A face of a triangulation with its corners removed: `bary_lt_one`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `bary_lt_one`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- The barycentre of a face with at least two corners has every coordinate below one. -/
theorem bary_lt_one [Fintype V] (s : Finset V) (hs : 2 ≤ s.card) (v : V) : bary s v < 1 := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
  have hnn := (simplex_subset_coords s (bary_mem s hne)).1
  have hsum := sum_eq_one_of_mem_simplex (bary_mem s hne)
  have hle : ∑ u ∈ ({v, w} : Finset V), bary s u ≤ ∑ u, bary s u :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun u _ _ => hnn u)
  rw [Finset.sum_pair (Ne.symm hwv)] at hle
  have := bary_pos s hw
  linarith

end MathlibExt.Rado
