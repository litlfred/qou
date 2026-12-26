import QOU.Transcendental.MathlibExt.GeneralLinearComparison.PlaceStar

/-!
# The comparison theorem for groups of operators at the archimedean places

Let `𝕜ᵢ` be finitely many copies of `ℝ` and `ℂ`, and let `Γ` map to the product of the groups
`GL_N(𝕜ᵢ)`, with `|det|` product equal to one.  The conditions of the comparison theorem on
the algebra `∏ End(𝕜ᵢᴺ)` hold, so only the conditions on `Γ` from reduction theory remain.

* `GeneralLinear.placesEquiv`: the algebra as a product of algebras of linear maps.
* `GeneralLinear.comparison`: the theorem.

Archimedean step: T3 `GeneralLinear.comparison`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

/-- **The comparison theorem at the archimedean places.** -/
theorem comparison [Nonempty ι] {N : ℕ} [NeZero N] {Γ : Type} [Group Γ] [Countable Γ]
    [MeasurableSpace (RealPoints 𝕜 (Fin N))] [BorelSpace (RealPoints 𝕜 (Fin N))]
    {μ : Measure (RealPoints 𝕜 (Fin N))} [μ.IsAddHaarMeasure]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : Γ →* (RealPoints 𝕜 (Fin N))ˣ) (hf : ∀ γ, modulus ℝ (f γ) = 1)
    (F : Finset (RealPoints 𝕜 (Fin N))ˣ) {c c' : ℝ} (hc : 0 < c) (hcc' : c < c')
    (hcover : ∀ g : (RealPoints 𝕜 (Fin N))ˣ, ∃ γ, ∃ t ∈ F,
      IsSiegel (place 𝕜 N) c (pt (t⁻¹ * (f γ⁻¹ * g)) : Herm (RealPoints 𝕜 (Fin N))))
    (hfin : ∀ t ∈ F, ∀ t' ∈ F, {γ | ∃ g : (RealPoints 𝕜 (Fin N))ˣ,
      IsSiegel (place 𝕜 N) c' (pt (t⁻¹ * g) : Herm (RealPoints 𝕜 (Fin N))) ∧
      IsSiegel (place 𝕜 N) c' (pt (t'⁻¹ * (f γ⁻¹ * g)) : Herm (RealPoints 𝕜 (Fin N)))}.Finite)
    {q : ℕ}
    (hint : ∀ b : ℝ, ∫⁻ g in {g | IsSiegel (place 𝕜 N) c (pt g : Herm (RealPoints 𝕜 (Fin N))) ∧
      modulus ℝ g ∈ Icc b⁻¹ b}, ENNReal.ofReal (weight g ^ (16 * (q + 1))) ∂(HaarUnits.haar μ) < ⊤)
    (hn : ∀ i, 4 * (q + 1) < if Module.finrank ℝ (𝕜 i) = 1 then N + 2 else 2 * N) :
    FormsComparison E f q := by
  have : Nontrivial (RealPoints 𝕜 (Fin N)) := NormOneClass.nontrivial
  have hd := abs_det_mulRight (𝕜 := 𝕜) (κ := Fin N)
  have := HaarUnits.isMulRightInvariant_haar (μ := μ) hd
  have := HaarUnits.haar_inv (μ := μ) hd
  have := HaarUnits.isOpenPosMeasure_haar (μ := μ)
  refine siegel_comparison (A := RealPoints 𝕜 (Fin N)) (π := place 𝕜 N) norm_place_le place_star
    (𝕂 := 𝕜) (V := fun i => EuclideanSpace (𝕜 i) (Fin N)) (l := HaarUnits.haar μ)
    (placesEquiv 𝕜 (Fin N)) hd (fun r => convex_bounded_realPoints) convex_squares f hf F hc hcc'
    hcover hfin (fun a b ha => ?_) fun i => ?_
  · obtain ⟨B, hB⟩ := exists_modulus_mem_Icc hd ha b
    refine lt_of_le_of_lt (lintegral_mono_set ?_) (hint B)
    exact fun g hg => ⟨hg.1, hB g hg.2⟩
  · rw [finrank_euclideanSpace, Fintype.card_fin]
    exact hn i

end MathlibExt.GeneralLinear
