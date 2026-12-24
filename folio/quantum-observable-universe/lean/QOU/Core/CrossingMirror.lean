import QOU.Core.RowFlips

/-!
# QOU.Core.CrossingMirror — the two letters are mirror images

The flips of a crossing with the letter `true` are those of a crossing with the letter `false`, after the four
triangles are numbered backwards and the first two vertices of each are exchanged.

* `mirror_flips`: the three flips, and the last row.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {X : Type*}

/-- **A crossing with the letter `true` is the mirror image of one with the letter `false`.** -/
theorem mirror_flips {ν M₁ M₂ M₃ : Fin 4 → Point (Fin 3) R 2 → X} {q₀ q₁ q₂ : Point (Fin 4) R 2 → X}
    (h₀ : FlipMaps 3 2 q₀ ν M₁)
    (h₁ : FlipMaps 1 2 q₁ (fun s (a : Point (Fin 3) R 2) => M₁ s (a.map (Glue.blockρ true 0 s))) M₂)
    (h₂ : FlipMaps 3 2 q₂ (fun s (a : Point (Fin 3) R 2) => M₂ s (a.map (Glue.blockρ true 1 s))) M₃) :
    ∃ N₁ N₂ N₃ : Fin 4 → Point (Fin 3) R 2 → X,
      FlipMaps 0 1 (fun p => q₀ (p.map (Equiv.swap 0 1))) (fun s a => ν s.rev (a.map (Equiv.swap 0 1))) N₁ ∧
      FlipMaps 2 0 q₁ (fun s (a : Point (Fin 3) R 2) => N₁ s (a.map (Glue.blockρ false 0 s))) N₂ ∧
      FlipMaps 1 0 (fun p => q₂ (p.map (Equiv.swap 0 1)))
        (fun s (a : Point (Fin 3) R 2) => N₂ s (a.map (Glue.blockρ false 1 s))) N₃ ∧
      N₁ = ![M₁ 2, M₁ 3, fun a => M₁ 1 (a.map (Equiv.swap 0 1)), fun a => M₁ 0 (a.map (Equiv.swap 0 1))] ∧
      N₂ = ![M₂ 2, M₂ 3, M₂ 1, fun a => M₂ 0 (a.map (Equiv.swap 0 1))] ∧
      ∀ s (a : Point (Fin 3) R 2), N₃ s (a.map (Glue.blockρ false 2 s)) =
        M₃ s.rev ((a.map (Equiv.swap 0 1)).map (Glue.blockρ true 2 s.rev)) := by
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  -- Two renamings of a point agree when they agree on the vertices.
  have e3 : ∀ (a : Point (Fin 3) R 2) (σ τ ρ : Equiv.Perm (Fin 3)), (∀ i, σ.symm (τ.symm i) = ρ.symm i) →
      (a.map σ).map τ = a.map ρ := fun a σ τ ρ h =>
    Point.ext (funext fun i => congrArg a.coord (h i))
  have ss : ∀ a : Point (Fin 3) R 2, (a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1) = a := fun a =>
    Point.ext (funext fun i => congrArg a.coord (by revert i; decide))
  have ef : ∀ a : Point (Fin 3) R 2, face (a.map (Equiv.swap 0 1)) = (face a).map (Equiv.swap 0 1) := fun a =>
    Point.ext (funext fun i => by fin_cases i <;> rfl)
  have eb : ∀ a : Point (Fin 3) R 2, (face (a.map (Equiv.swap 0 1))).map permB₂ =
      ((face a).map permB₂).map (Equiv.swap 0 1) := fun a => Point.ext (funext fun i => by fin_cases i <;> rfl)
  have e1 : ∀ a : Point (Fin 3) R 2, (face a).map permT₀ = ((face a).map permT₁).map (Equiv.swap 0 1) := fun a =>
    Point.ext (funext fun i => by fin_cases i <;> rfl)
  have e0 : ∀ a : Point (Fin 3) R 2, (face a).map permT₁ = ((face a).map permT₀).map (Equiv.swap 0 1) := fun a =>
    Point.ext (funext fun i => by fin_cases i <;> rfl)
  refine ⟨_, _, ![M₃ 3, M₃ 2, M₃ 1, fun a => M₃ 0 (a.map (Equiv.swap 0 1))], ⟨?_, ?_, ?_, ?_, ?_⟩,
    ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, rfl, rfl, ?_⟩
  · intro a; rw [← ef]; exact h₀.bot_f _
  · intro a; rw [← eb]; exact h₀.bot_g _
  · intro a; rw [← e1]; exact h₀.top_g _
  · intro a; rw [← e0]; exact h₀.top_f _
  · intro s a hf hg
    rcases four s with rfl | rfl | rfl | rfl
    · exact absurd rfl hf
    · exact absurd rfl hg
    · exact h₀.other 1 _ (by decide) (by decide)
    · exact h₀.other 0 _ (by decide) (by decide)
  · intro a
    refine Eq.trans (congrArg (M₁ 1) ?_) (h₁.bot_f a)
    exact e3 a _ _ _ (by decide)
  · intro a; exact h₁.bot_g a
  · intro a; exact h₁.top_f a
  · intro a; exact h₁.top_g a
  · intro s a hf hg
    rcases four s with rfl | rfl | rfl | rfl
    · exact absurd rfl hg
    · exact h₁.other 3 a (by decide) (by decide)
    · exact absurd rfl hf
    · exact h₁.other 0 _ (by decide) (by decide)
  · intro a
    rw [← ef, ← h₂.bot_f]
    exact (congrArg (M₂ 3) (ss a)).symm
  · intro a
    rw [← eb, ← h₂.bot_g]
    exact (congrArg (M₂ 2) (e3 a _ _ _ (by decide))).symm
  · intro a; rw [← e1]; exact h₂.top_g _
  · intro a; rw [← e0]; exact h₂.top_f _
  · intro s a hf hg
    rcases four s with rfl | rfl | rfl | rfl
    · exact absurd rfl hg
    · exact absurd rfl hf
    · exact h₂.other 1 a (by decide) (by decide)
    · exact h₂.other 0 _ (by decide) (by decide)
  · intro s a
    rcases four s with rfl | rfl | rfl | rfl
    · exact (congrArg (M₃ 3) (ss a)).symm
    · exact (congrArg (M₃ 2) (ss a)).symm
    · exact (congrArg (M₃ 1) (e3 a _ _ _ (by decide))).symm
    · rfl

end QOU.Core.SimplexGluing
