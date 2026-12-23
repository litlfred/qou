import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.ClLeClosure

/-!
# offDiag linear

On the linear graph with at least four vertices, two eigenvalues with a power at distance less
than one give all off-diagonal units on three or more strands.

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `offDiag_linear`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

/-! ## Density -/

/-- On the linear graph with at least four vertices, two eigenvalues with a power at distance less
than one give all off-diagonal units on three or more strands. -/
theorem offDiag_linear {m : ℕ} (hm : 4 ≤ m) (B : Braiding (Fin m))
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : B.base.val = 0)
    {k : ℕ} (hk : B.a ^ k ≠ B.b ^ k) (hk1 : ‖B.b ^ k - B.a ^ k‖ < 1) {n : ℕ} (hn : 3 ≤ n) :
    ∀ c, OffDiag (tanSpan B) n c := by
  have h3 : ∀ c : Fin m, OffDiag (tanSpan B) 3 c := by
    intro c
    by_cases h1 : c.val = 1
    · rw [show c = ⟨1, by omega⟩ from Fin.ext h1]
      exact offDiag_three (by omega) B hA h0 hk hk1
    · intro x y hxy
      have := end_le hA h0 x
      exact absurd (subsingleton_P hA h0 3 c (by omega) x y) hxy
  rcases hn.eq_or_lt with rfl | hlt
  · exact h3
  · exact offDiag_of_le hA h0 hm (closed_tower B) (Ne.isUnit B.δ_ne) le_rfl (fun c _ => h3 c) n hlt

end QOU.PathTower
