import Mathlib.RingTheory.Algebraic.Cardinality
import QOU.Transcendental.MathlibExt.NumberFieldComparison.SiegelFiniteFinite

/-!
# The comparison theorem for groups commensurable with `GL_N` of a ring of integers

Let `K` be a number field and let `Γ` be a subgroup of `GL_N(K)` that is commensurable with
`GL_N(𝓞)`.  The covering property, the finiteness property and the integral of the weight over a
Siegel set are statements about `GL_N(𝓞)` and the product of the groups `GL_N(K_w)`.  They imply the
comparison theorem for `Γ`.

* `GeneralLinear.SiegelCover`, `GeneralLinear.SiegelFinite`, `GeneralLinear.SiegelIntegrable`:
  the three statements.
* `GeneralLinear.comparison_of_commensurable`: the theorem.

Archimedean step: T3 `GeneralLinear.comparison_of_commensurable`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition NumberField
open scoped ENNReal

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

/-- **The comparison theorem for a group commensurable with `GL_N(𝓞)`.** -/
theorem comparison_of_commensurable [NeZero N] {Γ : Subgroup (GLK K (Fin N))}
    (hΓ : Γ.Commensurable (integerGroup K (Fin N)))
    [MeasurableSpace (PlacePoints K (Fin N))] [BorelSpace (PlacePoints K (Fin N))]
    {μ : Measure (PlacePoints K (Fin N))} [μ.IsAddHaarMeasure]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (hcover : SiegelCover K N) (hfin : SiegelFinite K N) {q : ℕ}
    (hint : SiegelIntegrable K N (HaarUnits.haar μ) (16 * (q + 1)))
    (hn : ∀ w : Places K, 4 * (q + 1) <
      if Module.finrank ℝ (PlaceField w) = 1 then N + 2 else 2 * N) :
    FormsComparison E ((realEmbedding K N).comp Γ.subtype) q := by
  have : Countable K := Cardinal.mk_le_aleph0_iff.1
    ((Algebra.IsAlgebraic.cardinalMk_le_max ℚ K).trans (max_le Cardinal.mk_le_aleph0 le_rfl))
  have := countable_glk K N
  obtain ⟨c, hc, F, hF⟩ := hcover.exists_finset hΓ
  refine comparison (𝕜 := fun w : Places K => PlaceField w) (μ := μ)
    ((realEmbedding K N).comp Γ.subtype)
    (fun γ => modulus_eq_one_of_commensurable hΓ γ.2)
        (F.finite_toSet.image (realEmbedding K N)).toFinset
    hc (lt_add_one c) (fun x => ?_) ?_ (fun b => hint c b) hn
  · obtain ⟨g, hg, t, ht, h⟩ := hF x
    refine ⟨⟨g, hg⟩, _, (Set.Finite.mem_toFinset _).2 ⟨t, ht, rfl⟩, ?_⟩
    rw [← map_inv]
    exact h
  · intro t ht t' ht'
    obtain ⟨t, -, rfl⟩ := (Set.Finite.mem_toFinset _).1 ht
    obtain ⟨t', -, rfl⟩ := (Set.Finite.mem_toFinset _).1 ht'
    exact hfin.finite hΓ (c + 1) t t'

end MathlibExt.GeneralLinear
