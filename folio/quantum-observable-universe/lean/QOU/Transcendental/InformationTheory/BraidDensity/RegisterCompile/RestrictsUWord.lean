import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.RestrictsUGate

/-!
# restrictsU word

One step of `RegisterCompile.lean`.

Archimedean step: T3 `restrictsU_word`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

theorem restrictsU_word {N s : ℕ} {c d : V} {Φ : P B.toData (s + 1) c → P B.toData (N + 1) d}
    {J : Fin s → Fin N} (h : ∀ j, Restricts Φ (gen (D := B.toData) N (J j)) (gen s j)) :
    ∀ l : List (Fin s × Bool), RestrictsU Φ
      (wordProd (gate B N) (l.map fun p => (J p.1, p.2))) (wordProd (gate B s) l)
  | [] => fun _ => rfl
  | (j, b) :: l => fun v => by
    have h2 : RestrictsU Φ (if b then gate B N (J j) else (gate B N (J j))⁻¹)
        (if b then gate B s j else (gate B s j)⁻¹) := by
      cases b
      · exact (restrictsU_gate (h j)).inv
      · exact restrictsU_gate (h j)
    have h3 := h2 ((wordProd (gate B N) (l.map fun p => (J p.1, p.2))).1 d v)
    rw [restrictsU_word h l v] at h3
    cases b <;> exact h3

end Words

end QOU.PathTower
