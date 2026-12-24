import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.ExistsExponent

/-!
# jones vertices

One step of `RegisterCompile.lean`.

Archimedean step: T3 `jones_vertices`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Main

variable {r : ℕ}

theorem jones_vertices (h5 : 5 ≤ r) {q : ℂ} (hq : IsRoot r q) :
    ∃ v₁ v₂, (jonesBraiding (three_le h5) hq).A (jonesBraiding (three_le h5) hq).base v₁ ∧
      (jonesBraiding (three_le h5) hq).A v₁ v₂ ∧ v₂ ≠ (jonesBraiding (three_le h5) hq).base :=
  ⟨⟨1, by omega⟩, ⟨2, by omega⟩, Or.inl rfl, Or.inl rfl, fun h => by
    have := congrArg Fin.val h
    exact absurd this (by show ¬ (2 = 0); norm_num)⟩

end Main

end QOU.PathTower
