import QOU.Transcendental.MathlibExt.BasicFormsDimension.MemRangeBasicToAlternating

/-!
# The dimension of the space of basic forms

The basic alternating forms for a product of general linear groups are the alternating maps that are
fixed by the unitary groups and vanish as soon as one argument is the identity.  Their dimension is
a coefficient of `LieCohomology.normOneSeries`.

* `HermitianSquares.basicToAlternating`: a basic form as an alternating map.
* `HermitianSquares.mem_range_basicToAlternating`: the image.
* `GeneralLinear.finrank_basicForms`: the dimension.

Archimedean step: T3 `GeneralLinear.finrank_basicForms`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology HermitianSquares

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]

/-- **The dimension of the space of basic forms of degree at most `|κ|`.** -/
theorem finrank_basicForms [Nonempty ι] (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] {q : ℕ} (hq : q + 1 ≤ Fintype.card κ) :
    Module.Finite ℝ (basicForms 𝕜 κ F q) ∧ Module.finrank ℝ (basicForms 𝕜 κ F q) =
      PowerSeries.coeff (q + 1)
        (normOneSeries (realCount ℝ 𝕜) (complexCount ℝ 𝕜) (Fintype.card κ)) *
          Module.finrank ℝ F := by
  have h := finrank_unitaryInvariants_basic 𝕜 κ (by omega) hq
    (LinearMap.range (basicToAlternating (RealPoints 𝕜 κ) F q)) mem_range_basicToAlternating
  have hi : Function.Injective (basicToAlternating (RealPoints 𝕜 κ) F q) :=
    Subtype.val_injective.comp (unitaryInvariantsEquiv.injective.comp Subtype.val_injective)
  let e := LinearEquiv.ofInjective _ hi
  have := h.1
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans h.2⟩

end MathlibExt.GeneralLinear
