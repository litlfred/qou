import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.RealPart

/-!
# The Rogers dilogarithm of a tetrahedron

Archimedean step: T3 TileLabels.R_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics TilePt ExtendedBloch QOU.MathlibExt

variable {n : ℕ} {G : Gluing n}

/-- The logarithms of the cross ratios at the three pairs of edges, from the labels. -/
noncomputable def TileLabels.edgeLog (L : TileLabels G) (x : Fin n × Fin 3) : ℂ :=
  ![L.c x.1 (v 1) (v 3) + L.c x.1 (v 0) (v 2) - L.c x.1 (v 1) (v 2) - L.c x.1 (v 0) (v 3),
    L.c x.1 (v 1) (v 2) + L.c x.1 (v 0) (v 3) - L.c x.1 (v 2) (v 3) - L.c x.1 (v 0) (v 1),
    L.c x.1 (v 2) (v 3) + L.c x.1 (v 0) (v 1) - L.c x.1 (v 1) (v 3) - L.c x.1 (v 0) (v 2)] x.2

/-- **The value of a tetrahedron** with the shape parameter `z`: the Rogers dilogarithm of `z` with a minus sign, and terms from the branches `N₀`, `N₁`
of the logarithms. -/
theorem TileLabels.R_eq (L : TileLabels G) (i : Fin n) {z : ℂ} (hz : 0 < z.im) {N₀ N₁ : ℤ} (h0 : L.edgeLog (i, 0) = Complex.log z + N₀ * (Real.pi * I))
    (h1 : L.edgeLog (i, 1) = -Complex.log (1 - z) + N₁ * (Real.pi * I)) (hs : z * (labelP (L.x i) (v 1) (v 2) * labelP (L.x i) (v 0) (v 3)) =
      labelP (L.x i) (v 1) (v 3) * labelP (L.x i) (v 0) (v 2)) :
    L.R i (v 0) (v 1) (v 2) (v 3) = cls (-rogers z + Real.pi ^ 2 / 6 - Real.pi * I / 2 * (N₁ * Complex.log z + N₀ * Complex.log (1 - z)) +
      (N₀ + logSign (labelP (L.x i)) (L.c i) (v 0) (v 2) + logSign (labelP (L.x i)) (L.c i) (v 1) (v 3) : ℤ) * Real.pi ^ 2 / 2) := by
  have hz0 : z ≠ 0 := fun h => hz.ne' (by rw [h]; rfl)
  have h12 := (L.log i (v 1) (v 2) (show (1 : Fin 4) ≠ 2 by decide)).1
  have h03 := (L.log i (v 0) (v 3) (show (0 : Fin 4) ≠ 3 by decide)).1
  have h13 : labelP (L.x i) (v 1) (v 3) * labelP (L.x i) (v 0) (v 2) ≠ 0 := by rw [← hs]; exact mul_ne_zero hz0 (mul_ne_zero h12 h03)
  have hq : quadLift (labelP (L.x i)) (L.c i) (v 0) (v 1) (v 2) (v 3) =
      (z⁻¹, -(L.edgeLog (i, 0)), L.edgeLog (i, 1) + L.edgeLog (i, 0)) := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · show labelP (L.x i) (v 0) (v 3) * labelP (L.x i) (v 1) (v 2) / (labelP (L.x i) (v 0) (v 2) * labelP (L.x i) (v 1) (v 3)) = z⁻¹
      rw [div_eq_iff (by rw [mul_comm]; exact h13), eq_inv_mul_iff_mul_eq₀ hz0]
      linear_combination hs
    · show L.c i (v 0) (v 3) + L.c i (v 1) (v 2) - L.c i (v 0) (v 2) - L.c i (v 1) (v 3) =
        -(L.c i (v 1) (v 3) + L.c i (v 0) (v 2) - L.c i (v 1) (v 2) - L.c i (v 0) (v 3))
      ring
    · show -(L.c i (v 0) (v 1) + L.c i (v 2) (v 3) - L.c i (v 0) (v 2) - L.c i (v 1) (v 3)) =
        (L.c i (v 1) (v 2) + L.c i (v 0) (v 3) - L.c i (v 2) (v 3) - L.c i (v 0) (v 1)) +
          (L.c i (v 1) (v 3) + L.c i (v 0) (v 2) - L.c i (v 1) (v 2) - L.c i (v 0) (v 3))
      ring
  have h2 : 1 - z ≠ 0 := fun h => hz.ne' (by rw [← sub_eq_zero.1 h]; rfl)
  have hi := rog_inv (z := z) (a := L.edgeLog (i, 0)) (b := L.edgeLog (i, 1)) hz.ne' ⟨hz0, fun h => h2 (by rw [show z = 1 from h, sub_self]), ⟨N₀, h0⟩, ⟨N₁, h1⟩⟩ (p := N₀) (by
    rw [h0, add_sub_cancel_right, exp_log hz0])
  show rogQuad _ _ _ _ _ _ + _ = _
  unfold rogQuad
  rw [hq, hi, rog, if_pos (show (z, L.edgeLog (i, 0), L.edgeLog (i, 1)).1 ∈ notCut from mem_notCut_iff.2 (Or.inl hz.ne')), ← map_neg, ← map_add, ← map_add]
  congr 1
  show -(cLiTwoExt z + (L.edgeLog (i, 0) * Complex.log (1 - z) + L.edgeLog (i, 1) * Complex.log z + Complex.log z * Complex.log (1 - z)) / 2 - (Real.pi : ℂ) ^ 2 / 6) + _ + _ = _
  rw [h0, h1, rogers]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
