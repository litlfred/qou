import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.MulColumnSmul

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 4 of 12: `exists_pt_act`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.exists_pt_act`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The point given by a matrix with columns `v` and `εw`, and its translates. -/
theorem exists_pt_act {v : Fin 2 → ℂ} (h : v ≠ 0) (g : Planeˣ) (n : ℕ) : ∃ x : cone Plane, hermCoords x = rankOne v + cornerScale n ^ 2 • rankOne (perpVec v) ∧
    hermCoords (actPt g x) = rankOne (mulColumn g v) + cornerScale n ^ 2 • rankOne (mulColumn g (perpVec v)) := by
  have h' : area v ((cornerScale n : ℂ) • perpVec v) ≠ 0 := by
    rw [area_smul_right]
    exact mul_ne_zero (Complex.ofReal_ne_zero.2 (Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne') (area_perpVec h)
  have c₀ := colVec_mkU v _ h'
  have c₁ : colVec (mkU v _ h' : Plane) 1 = (cornerScale n : ℂ) • perpVec v := funext fun i => matEntry_mkP _ i 1
  have e : Complex.normSq (cornerScale n : ℂ) = cornerScale n ^ 2 := by rw [Complex.normSq_ofReal, ← pow_two]
  refine ⟨sqPt (mkU v _ h'), ?_, ?_⟩
  · rw [hermCoords_sqPt, c₀, c₁, rankOne_smul, e]
  · rw [sqPt, ← actPt_mul]
    change hermCoords (sqPt _) = _
    rw [hermCoords_sqPt, Units.val_mul, colVec_mul, colVec_mul, c₀, c₁, mulColumn_smul, rankOne_smul, e]

end MathlibExt.GeneralLinear
