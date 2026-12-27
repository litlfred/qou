import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.EdgeLogTangent
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueFormula.ExistsOfClsEq

/-!
# The sum of Rogers dilogarithms in Neumann's form: `sum_value`

Archimedean step: T3 LabelData.sum_value
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The sum over the tetrahedra**, written out. -/
theorem LabelData.sum_value (E : LabelData h Γ z) (hz : ∀ i, 0 < (z i).im) {N : Fin n × Fin 3 → ℤ}
    (hN : ∀ x, E.L.edgeLog x = logParam z x + N x * (Real.pi * I)) {X : ℂ} {C : ℤ}
    (hX : cls X = ∑ i, E.L.R i (.v 0) (.v 1) (.v 2) (.v 3) - ∑ p ∈ faceRep G, E.L.defect p + C • cls (Real.pi ^ 2 / 3)) (c' c'' : Fin n → ℂ) :
    ∃ j : ℤ, X + simplicialSum c' c'' z = n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) - Real.pi * I / 2 * ∑ i, ((N (i, 1) - c'' i) * log (z i) +
      (N (i, 0) + c' i) * log (1 - z i)) + E.L.total N * Real.pi ^ 2 / 2 + j * Real.pi ^ 2 := by
  have h1 := fun i => E.L.R_eq i (hz i) (N₀ := N (i, 0)) (N₁ := N (i, 1)) (hN (i, 0)) (hN (i, 1)) (by
    have hs := E.shape i 1 Perm.sign_one
    rw [show logParam z (edgeKey (edgeFlag (i, (1 : Perm (Fin 4))))) = log (z i) from rfl, exp_log fun h => (hz i).ne' (by rw [h]; rfl)] at hs
    simpa only [Perm.coe_one, id_eq] using hs)
  simp only [h1, TileLabels.defect, ← map_sum, ← map_zsmul, ← map_sub, ← map_add] at hX
  obtain ⟨j, hj⟩ := exists_of_cls_eq hX
  refine ⟨j, ?_⟩
  rw [hj, simplicialSum, TileLabels.total]
  have e1 : ((∑ i, (N (i, 0) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 2) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 1) (.v 3)) -
      ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, E.L.χ p.1 p.2 a : ℤ) : ℂ) * Real.pi ^ 2 / 2 =
      ∑ i, ((N (i, 0) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 2) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 1) (.v 3) : ℤ) : ℂ) * Real.pi ^ 2 / 2 -
        ∑ p ∈ faceRep G, ((∑ a ∈ univ.erase p.2, E.L.χ p.1 p.2 a : ℤ) : ℂ) * Real.pi ^ 2 / 2 := by
    rw [Int.cast_sub, Int.cast_sum, Int.cast_sum, sub_mul, sub_div, sum_mul, sum_mul, sum_div, sum_div]
  rw [e1]
  have e2 : (n : ℂ) * (Real.pi ^ 2 / 6) = ∑ _i : Fin n, (Real.pi : ℂ) ^ 2 / 6 := by simp
  rw [e2, zsmul_eq_mul]
  have e3 : ∀ a b c d s t w p q : ℂ, (∀ _ : Unit, a + s = p - w + b) → a - c + d + q + s = p + d - w + (b - c) + q := fun a b c d s t w p q h => by
    linear_combination h ()
  refine e3 _ _ _ _ _ 0 _ _ _ fun _ => ?_
  rw [mul_sum, ← sum_add_distrib, ← sum_sub_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  ring

end QOU.HyperbolicVolume.Neumann
