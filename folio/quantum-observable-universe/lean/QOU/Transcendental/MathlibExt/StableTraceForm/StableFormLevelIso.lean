import QOU.Transcendental.MathlibExt.StableTraceForm.EqZeroOfTrivialMap

/-!
# The trace forms on the homology of `GL(R)`, step 7 of 10: `stableForm_levelIso`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.stableForm_levelIso`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

section Stable

variable [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

/-- The homology of `GL(R)` is that of `GL_N(R)`, `N` large. -/
noncomputable def levelIso {N p : ℕ} (hN : 2 * p + s + 1 ≤ N) :
    groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p ≃ₗ[ℚ]
      groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p :=
  LinearEquiv.ofBijective _ (homologyMap_levelGL_stableGL_bijective_of_stableRange ℚ hs hR hN)

/-- The linear forms on the homology of `GL(R)`. -/
noncomputable def stableForm (p : ℕ) :
    Dual ℝ (∀ i, 𝕜 i) →ₗ[ℝ] (groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p →ₗ[ℚ] ℝ) :=
  LinearMap.lcomp ℝ ℝ (levelIso hs hR (le_refl (2 * p + s + 1))).symm.toLinearMap ∘ₗ
    levelForm φ hφ (2 * p + s + 1) p

theorem stableForm_levelIso (p : ℕ) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R (2 * p + s + 1)) ℚ) p) :
    stableForm φ hφ hs hR p l (levelIso hs hR le_rfl x) = levelForm φ hφ (2 * p + s + 1) p l x :=
  congrArg (levelForm φ hφ (2 * p + s + 1) p l) (LinearEquiv.symm_apply_apply _ x)

end Stable

end MathlibExt.BorelRegulator
