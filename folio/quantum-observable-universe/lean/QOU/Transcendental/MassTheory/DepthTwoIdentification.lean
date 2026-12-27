import MathlibExt.DepthTwoRationalK
import QOU.MathlibExt.BorelRankTheorem
import QOU.Transcendental.MassTheory.TendstoBlochD

/-!
# The depth-two identification with its archimedean limit

Archimedean step: T2 depth_two_identification_bloch_suslin
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

open Filter Topology Module TensorProduct KTheory _root_.MathlibExt _root_.MathlibExt.BlochSuslinAndGoncharovB3 SuslinTheorem QOU.Archimedean.FiveTermProof
  FigureEightTraceEvaluation

/-- **The depth-two identification.** Let `K` be the field of fractions of a domain `R` of characteristic zero that is finite over `ℤ`: a number field.

1. In every model of the weight-two polylogarithms with their coproduct, the space spanned by all dilogarithms modulo products has infinite dimension,
   so it is not isomorphic to `K₃^ind(K) ⊗ ℚ`.
2. `K₃^ind(K) ⊗ ℚ` has dimension `r₂`, the number of pairs of complex embeddings.
3. In every model with only the five-term relations, the Bloch map identifies `K₃^ind(K) ⊗ ℚ` with the combinations of dilogarithms modulo products
   that have zero cobracket.
4. There is a model with only the five-term relations.
5. For an embedding `σ` and `z ∈ K` with `|σ z| ≤ 1`, `z ≠ 1`, the imaginary part of the `q`-dilogarithm of `σ z`, corrected by a product of a logarithm and an
   argument, converges to the Bloch–Wigner function `D(σ z)` as `q → 1`. -/
theorem depth_two_identification_bloch_suslin (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K] [IsFractionRing R K]
    [DecidableEq K] :
    haveI := manyUnits_fraction R K
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A),
      ¬ Module.Finite ℚ (Submodule.span ℚ (Set.range M.liClass)) ∧
      IsEmpty (Submodule.span ℚ (Set.range M.liClass) ≃ₗ[ℚ] RationalKInd K 3)) ∧
    finrank ℚ (RationalKInd K 3) = ComplexHoms.pairCount K ∧
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products), M.OnlyFiveTerm φ →
      (∃ e : RationalKInd K 3 ≃ₗ[ℚ] M.primitive, ∀ x, (e x : A ⧸ M.products) = φ (indBloch K x)) ∧
      finrank ℚ M.primitive = ComplexHoms.pairCount K) ∧
    (∃ (A : Type) (_ : AddCommGroup A) (_ : Module ℚ A) (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products),
      M.OnlyFiveTerm φ) ∧
    ∀ (σ : K →+* ℂ) (z : K), ‖σ z‖ ≤ 1 → z ≠ 1 →
      Tendsto (fun q : ℝ => (Li2qC q (σ z)).im + Real.log ‖σ z‖ * Complex.arg (1 - σ z)) (𝓝 1) (𝓝 (blochD (σ z))) := by
  letI := ComplexHoms.field R K
  haveI := ComplexHoms.numberField R K
  haveI := manyUnits_fraction R K
  have h := borelRankTheorem_fraction R K
  obtain ⟨h5, h6⟩ := h.2 2 le_rfl
  haveI : Subsingleton (RationalK K 2) := h.1 1 le_rfl
  haveI : Module.Finite ℚ (RationalK K 3) := h5
  obtain ⟨h1, h3, h4⟩ := depth_two_identification K
  have h2 := (finrank_rationalKInd_three K).2.trans h6
  exact ⟨h1, h2, fun A _ _ M φ hM => ⟨(h3 A M φ hM).1, (h3 A M φ hM).2.trans h6⟩, h4,
    fun σ z hz hne => tendsto_im_Li2qC_add_blochD hz fun h => hne (σ.injective (h.trans σ.map_one.symm))⟩

end QOU.Transcendental.MassTheory
