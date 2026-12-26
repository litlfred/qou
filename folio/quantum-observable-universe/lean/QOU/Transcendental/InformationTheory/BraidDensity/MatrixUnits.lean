import QOU.Transcendental.InformationTheory.BraidDensity.MatrixUnits.StarMemCspan

/-!
# Units of the blocks: products, adjoints and expansion

Archimedean step: T3 `star_mem_tanSpan`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem star_mem_tanSpan {n : ℕ} {c : V} {x y : P B.toData n c} (h : E x y ∈ tanSpan B n) :
    E y x ∈ tanSpan B n := by
  rw [mem_tanSpan] at h ⊢
  rw [← star_E]; exact star_mem_cspan B h

end QOU.PathTower
