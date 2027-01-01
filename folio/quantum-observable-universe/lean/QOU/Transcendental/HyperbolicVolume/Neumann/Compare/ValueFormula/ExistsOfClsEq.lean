import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.EdgeLogTangent

/-!
# The sum of Rogers dilogarithms in Neumann's form: `exists_of_cls_eq`

Archimedean step: T3 exists_of_cls_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- The integer that comes from the signs. -/
noncomputable def TileLabels.total (L : TileLabels G) (N : Fin n × Fin 3 → ℤ) : ℤ :=
  ∑ i, (N (i, 0) + logSign (labelP (L.x i)) (L.c i) (.v 0) (.v 2) + logSign (labelP (L.x i)) (L.c i) (.v 1) (.v 3)) -
    ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, L.χ p.1 p.2 a

theorem exists_of_cls_eq {x y : ℂ} (h : cls x = cls y) : ∃ j : ℤ, x = y + j * (Real.pi : ℂ) ^ 2 := by
  have h1 : (x : ℂ ⧸ AddSubgroup.zmultiples ((Real.pi : ℂ) ^ 2)) = y := h
  rw [QuotientAddGroup.eq] at h1
  obtain ⟨j, hj⟩ := AddSubgroup.mem_zmultiples_iff.1 h1
  exact ⟨-j, by push_cast; rw [zsmul_eq_mul] at hj; linear_combination hj⟩

end QOU.HyperbolicVolume.Neumann
