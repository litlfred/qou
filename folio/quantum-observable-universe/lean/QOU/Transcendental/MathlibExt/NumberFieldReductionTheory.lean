import QOU.Transcendental.MathlibExt.NumberFieldReductionTheory.SiegelFinite

/-!
# The comparison theorem in the stable range

Let `K` be a number field and `Γ` a subgroup of `GL_N(K)` commensurable with `GL_N(𝓞)`.  Reduction
theory gives the covering property and the finiteness property of the Siegel sets.  Together with
the integral of the weight they give the comparison of the cohomology of `Γ` with the invariant
forms in a range of degrees that grows with `N`.

* `GeneralLinear.siegelCover`, `GeneralLinear.siegelFinite`: the two properties.
* `GeneralLinear.stable_comparison`: the comparison.

Archimedean step: T3 `GeneralLinear.stable_comparison`
-/

namespace MathlibExt.GeneralLinear

open Set NumberField NumberField.mixedEmbedding MeasureTheory SquareIntegrableForms Module
open scoped nonZeroDivisors

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

/-- **The comparison theorem in the stable range.**  Let `Γ` be a subgroup of `GL_{n+1}(K)` that is
commensurable with `GL_{n+1}(𝓞)`.  If `16 (q + 1) < n [K : ℚ]` and `4 (q + 1)` is less than `n + 3`
at the real places and less than `2 (n + 1)` at the complex places, then the invariant forms on the
product of the symmetric spaces compute the cohomology of `Γ` in degree `q + 1`. -/
theorem stable_comparison {n : ℕ} {Γ : Subgroup (GLK K (Fin (n + 1)))}
    (hΓ : Γ.Commensurable (integerGroup K (Fin (n + 1))))
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E] {q : ℕ}
    (hq : 16 * (q + 1) < n * finrank ℚ K)
    (hn : ∀ w : Places K, 4 * (q + 1) <
      if finrank ℝ (PlaceField w) = 1 then n + 3 else 2 * (n + 1)) :
    FormsComparison E ((realEmbedding K (n + 1)).comp Γ.subtype) q := by
  let _ : MeasurableSpace (PlacePoints K (Fin (n + 1))) := borel _
  have : BorelSpace (PlacePoints K (Fin (n + 1))) := ⟨rfl⟩
  exact comparison_of_commensurable (μ := Measure.addHaar) hΓ (siegelCover K _) (siegelFinite K _)
    (siegelIntegrable K _ hq) hn

end MathlibExt.GeneralLinear
