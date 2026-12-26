import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.TwistTen

/-!
# jones offDiag

**All off-diagonal units.** Let `r ≥ 5` with `r ≠ 6`. On three or more strands, or on five or more
strands when `r = 10`, the tangent directions contain all off-diagonal units.

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `jones_offDiag`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Main

variable {r : ℕ}

/-- **All off-diagonal units.** Let `r ≥ 5` with `r ≠ 6`. On three or more strands, or on five or
more strands when `r = 10`, the tangent directions contain all off-diagonal units. -/
theorem jones_offDiag (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) {n : ℕ} (hn : 2 ≤ n)
    (h10 : r = 10 → 4 ≤ n) (c : Fin (r - 1)) :
    OffDiag (tanSpan (jonesBraiding (by omega) hq)) (n + 1) c := by
  by_cases h : r = 10
  · subst h
    have hn := h10 rfl
    set B := jonesBraiding (by norm_num : 3 ≤ 10) hq with hB
    have hA : ∀ a b : Fin (10 - 1), B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val :=
      fun _ _ => Iff.rfl
    have hb0 : B.base.val = 0 := rfl
    obtain ⟨h1, h2⟩ := twist_ten hq
    have h4 : ∀ c : Fin (10 - 1), c.val ≠ 0 → OffDiag (tanSpan B) 4 c := by
      intro c hc
      by_cases hc2 : c.val = 2
      · rw [show c = ⟨2, by norm_num⟩ from Fin.ext hc2]
        exact offDiag_four (by norm_num) B hA hb0 (jones_relation _ hq) h1 h2
      · intro x y hxy
        have := end_le hA hb0 x
        exact absurd (subsingleton_P hA hb0 4 c (by omega) x y) hxy
    exact offDiag_of_le hA hb0 (by norm_num) (closed_tower B) (Ne.isUnit B.δ_ne)
      (by norm_num : 3 ≤ 4) h4 (n + 1) (by omega) c
  · obtain ⟨k, h1, h2⟩ := exists_power h5 h6 h hq
    exact offDiag_linear (by omega) (jonesBraiding (by omega) hq) (fun _ _ => Iff.rfl) rfl
      h1 h2 (by omega) c

end Main

end QOU.PathTower
