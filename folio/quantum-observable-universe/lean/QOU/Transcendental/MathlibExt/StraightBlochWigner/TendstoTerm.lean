import QOU.Transcendental.MathlibExt.StraightBlochWigner.ListIntegralFour

/-!
# The straight class on two by two matrices, step 8 of 9: `tendsto_term`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tendsto_term`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

attribute [local instance] PlaneConfiguration.leftMul

/-- The integral over one simplex converges to a multiple of the Bloch–Wigner function of its cross-ratio class. -/
theorem tendsto_term (σ : R →+* ℂ) {c : ℝ} (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z)
    (f : LinearMap.GeneralLinearGroup R (Fin 2 → R) →* Planeˣ) (hf : ∀ γ i, matEntry (f γ : Plane) i 0 = σ ((γ • e₀ R) i))
    {a b x y : LinearMap.GeneralLinearGroup R (Fin 2 → R)} (hab : PlaneConfiguration.IsBasis (a • e₀ R) (b • e₀ R))
    (hac : PlaneConfiguration.IsBasis (a • e₀ R) (x • e₀ R)) (had : PlaneConfiguration.IsBasis (a • e₀ R) (y • e₀ R))
    (hbc : PlaneConfiguration.IsBasis (b • e₀ R) (x • e₀ R)) (hbd : PlaneConfiguration.IsBasis (b • e₀ R) (y • e₀ R))
    (hcd : PlaneConfiguration.IsBasis (x • e₀ R) (y • e₀ R)) :
    Tendsto (fun n => listIntegral convex_plane 3 volForm [actPt (f a) (basePt n), actPt (f b) (basePt n), actPt (f x) (basePt n),
      actPt (f y) (basePt n)]) atTop (𝓝 (c * dilogAt σ (crossClass [a • e₀ R, b • e₀ R, x • e₀ R, y • e₀ R]))) := by
  have C (γ) : colVec (f γ : Plane) 0 = σ ∘ (γ • e₀ R) := funext (hf γ)
  have m {u v : LinearMap.GeneralLinearGroup R (Fin 2 → R)} (h : PlaneConfiguration.IsBasis (u • e₀ R) (v • e₀ R)) :
      area (colVec (f u : Plane) 0) (colVec (f v : Plane) 0) ≠ 0 := by
    rw [C, C]; exact isBasis_map σ h
  rw [← idealIntegral_map σ hc hab hac had hbc hbd hcd, ← C, ← C, ← C, ← C]
  simp only [listIntegral_four]
  exact tendsto_tetraIntegral _ _ _ _ (m hab) (m hac) (m had) (m hbc) (m hbd) (m hcd)

end MathlibExt.GeneralLinear
