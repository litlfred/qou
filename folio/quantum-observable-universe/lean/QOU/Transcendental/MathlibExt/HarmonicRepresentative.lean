import QOU.Transcendental.MathlibExt.HarmonicRepresentative.ExistsOfMemClosure
import QOU.Transcendental.MathlibExt.PositiveFormBasis

/-!
# The harmonic part of a closed square-integrable form

Let `A` be isomorphic to the algebra with involution `∏ End(V i)`, for finite-dimensional inner
product spaces `V i` over `ℝ` or `ℂ`, let `Λ` be a subgroup of `Aˣ` and `ν` an invariant finite
measure on `Aˣ/Λ`.  Let `η` be a closed form on the cone of the elements `g g*` that is invariant
under `Λ` and square-integrable modulo `Λ`, of a degree in the range of Matsushima's vanishing
theorem.  Then there is a form `τ` that is invariant under the connected component of `Aˣ` and under
`Λ`, such that `η - τ` is the limit, in the mean on the compact subsets of the cone, of
differentials of `Λ`-invariant forms.

* `SquareIntegrableForms.exists_form_of_smoothedExact`: the differentials of smoothed forms are
  classes of differentials of smooth forms on the cone.
* `SquareIntegrableForms.exists_harmonic`: the harmonic part.

Archimedean step: T3 `SquareIntegrableForms.exists_harmonic`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  LieCohomology EquivariantForms EquivariantDecomposition CasimirDecomposition StarDecomposition
  PositiveTrace
open scoped Topology ContDiff ENNReal NNReal InnerProductSpace

-- Lean v4.35 port: `LieRing.ofAssociativeRing` is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [IsFiniteMeasureOnCompacts l]
  {β : Type*} [Fintype β] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)}

variable {ι : Type*} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type*}
  [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

/-- **The harmonic part of a closed square-integrable form.** -/
theorem exists_harmonic [ν.IsOpenPosMeasure] (hν : ν ≠ 0) (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hn : ∀ i, 4 * (n + 1) < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i))
    {η : smoothForms E (cone A) (n + 1)} (hη : d η = 0) (h : IsSquareIntegrable Λ ν η) :
    ∃ τ : smoothForms E (cone A) (n + 1),
      (∀ c ∈ Λ, ∀ (g : Aˣ) v, translate τ.1 v (c * g) = translate τ.1 v g) ∧
      (∀ g ∈ connectedComponent (1 : Aˣ), ∀ (k : Aˣ) v,
        translate τ.1 v (g * k) = translate τ.1 v k) ∧
      ∃ φ : ℕ → smoothForms E (cone A) n,
        (∀ i, ∀ c ∈ Λ, ∀ (g : Aˣ) v, translate (φ i).1 v (c * g) = translate (φ i).1 v g) ∧
        ∀ (m : Measure (Herm A)) [m.IsAddHaarMeasure] (C : Set (Herm A)), IsCompact C → C ⊆ cone A →
          Tendsto (fun i => ∫⁻ x in C, ‖(d (φ i) - (η - τ)).1 x‖ₑ ∂m) atTop (𝓝 0) := by
  let K : LieSubalgebra ℝ A :=
    { carrier := {x | star x = -x}
      add_mem' := fun {x y} hx hy => by
        change star (x + y) = _
        rw [star_add, hx, hy, neg_add]
      zero_mem' := by
        change star (0 : A) = _
        rw [star_zero, neg_zero]
      smul_mem' := fun c x hx => by
        change star (c • x) = _
        rw [star_smul, star_trivial, hx, smul_neg]
      lie_mem' := fun {x y} hx hy => by
        change star ⁅x, y⁆ = _
        rw [LieRing.of_associative_ring_bracket, star_sub, star_mul, star_mul, hx, hy, neg_mul_neg,
          neg_mul_neg, neg_sub] }
  have hK (x) : x ∈ K ↔ star x = -x := Iff.rfl
  let σ : LinearMap.BilinForm ℝ A :=
    traceForm (placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e)
  have hτ := (PlacesDecomposition.isPositiveTrace e).1
  obtain ⟨-, b, -, hb⟩ := PositiveFormBasis.exists_basis (V := selfAdjoint.submodule ℝ A)
    (B := σ.compl₁₂ (Submodule.subtype _) (Submodule.subtype _))
    (fun x z => hτ.mul_comm x.1 z.1) fun x hx => by
      have h₁ := hτ.pos x fun h₀ => hx (Subtype.ext h₀)
      rwa [show star x.1 = x.1 from x.2] at h₁
  obtain ⟨-, y, -, hy⟩ := PositiveFormBasis.exists_basis
    (B := -σ.compl₁₂ K.toSubmodule.subtype K.toSubmodule.subtype)
    (fun x z => congrArg Neg.neg (hτ.mul_comm x.1 z.1)) fun x hx => by
      have h₁ := hτ.pos x fun h₀ => hx (Subtype.ext h₀)
      rw [show star x.1 = -x.1 from x.2, mul_neg, map_neg] at h₁
      exact h₁
  have hC := isCasimirFamily hτ.mul_comm hK (P := selfAdjoint.submodule ℝ A) (fun _ => Iff.rfl)
    hb hy
  obtain ⟨hπc, hπ⟩ := continuous_orthogonal_quotient (ν := ν) (E := E)
  let μ : Measure A := Measure.addHaar
  let l := HaarUnits.haar μ
  have : l.IsOpenPosMeasure := HaarUnits.isOpenPosMeasure_haar
  have : l.IsMulRightInvariant := HaarUnits.isMulRightInvariant_haar fun g =>
    congrArg abs (TraceDeterminant.det_mulRight (bijective
      (PlacesDecomposition.isPositiveTrace e).1) _)
  let ξ : Forms (rep Aˣ E ν 2) b (n + 1) fun k : unitaryUnits A =>
      (act k : selfAdjoint.submodule ℝ A →ₗ[ℝ] selfAdjoint.submodule ℝ A) :=
    ofForm h.toForm fun k v => by
      have hk : ((k : Aˣ) : A) * star ((k : Aˣ) : A) = 1 := by rw [k.2, Units.mul_inv]
      refine Eq.trans (congrArg h.toForm (funext fun j => ?_)) (h.toForm_comp k hk v)
      exact act_eq_sandwich k (v j)
  have hξ (F) (hF : F ∈ coexact (rep Aˣ E ν 2) b (n + 1) act) : ⟪ξ, F⟫_ℝ = 0 := by
    obtain ⟨ψ, -, hψ⟩ := hF
    refine (PiLp.inner_apply _ _).trans (Eq.trans (Finset.sum_congr rfl fun x _ => ?_)
      (h.sum_inner_formDelta hη (fun i => b i) ψ))
    change ⟪ξ.1 x, F.1 x⟫_ℝ = _
    rw [hψ]
    rfl
  obtain ⟨F, hF, θ, hθ, hsum⟩ := PlacesDecomposition.exists_add_eq (μ := μ) e hK hn hπ hπc hC hξ
  exact exists_of_mem_closure (l := l) hν hπc h hF hθ fun x =>
    congrFun (congrArg (fun z => WithLp.ofLp (Subtype.val z)) hsum) x

end MathlibExt.SquareIntegrableForms
