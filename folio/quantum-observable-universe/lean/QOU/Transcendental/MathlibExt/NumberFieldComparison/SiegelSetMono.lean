import Mathlib.RingTheory.Algebraic.Cardinality
import MathlibExt.CommensurableReduction
import QOU.Transcendental.MathlibExt.ArithmeticGroups

/-!
# The comparison theorem for groups commensurable with `GL_N` of a ring of integers, step 1 of 4: `siegelSet_mono`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldComparison`.

Archimedean step: T3 `GeneralLinear.siegelSet_mono`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory HermitianSquares SmoothForms UnitModulus SquareIntegrableForms
  GramCoordinates EquivariantDecomposition NumberField
open scoped ENNReal

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

/-- The embedding of `GL_N(K)` in the product of the groups at the archimedean places. -/
noncomputable def realEmbedding : GLK K (Fin N) →* (PlacePoints K (Fin N))ˣ :=
  toRealPoints (placeEmbedding K)

/-- The Siegel set of the elements `g` for which the frame `g⁻¹ e_j` is reduced. -/
def siegelSet (c : ℝ) : Set (PlacePoints K (Fin N))ˣ :=
  {g | IsSiegel (place (fun w : Places K => PlaceField w) N) c
    (pt g : Herm (PlacePoints K (Fin N)))}

/-- Finitely many translates of a Siegel set by elements of `GL_N(K)` meet each orbit. -/
def SiegelCover : Prop := ∃ (c : ℝ) (F : Finset (GLK K (Fin N))),
  ∀ x : (PlacePoints K (Fin N))ˣ, ∃ g ∈ integerGroup K (Fin N), ∃ t ∈ F,
    realEmbedding K N t⁻¹ * (realEmbedding K N g⁻¹ * x) ∈ siegelSet K N c

/-- The finiteness property of Siegel sets. -/
def SiegelFinite : Prop := ∀ (c : ℝ) (a b : GLK K (Fin N)),
  {g | g ∈ integerGroup K (Fin N) ∧ ∃ x ∈ siegelSet K N c,
    realEmbedding K N a * (realEmbedding K N g * (realEmbedding K N b * x)) ∈
      siegelSet K N c}.Finite

/-- The integral of the `m`-th power of the weight over the part of a Siegel set with bounded
determinant is finite. -/
def SiegelIntegrable [MeasurableSpace (PlacePoints K (Fin N))]
    (l : Measure (PlacePoints K (Fin N))ˣ) (m : ℕ) : Prop := ∀ c b : ℝ,
  ∫⁻ g in {g | g ∈ siegelSet K N c ∧ modulus ℝ g ∈ Icc b⁻¹ b},
    ENNReal.ofReal (weight g ^ m) ∂l < ⊤

variable {K N}

theorem siegelSet_mono {c c' : ℝ} (h : c ≤ c') : siegelSet K N c ⊆ siegelSet K N c' :=
  fun _ hg j => (hg j).trans h

end MathlibExt.GeneralLinear
