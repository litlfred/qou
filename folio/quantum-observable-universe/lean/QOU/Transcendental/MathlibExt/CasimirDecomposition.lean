import QOU.Transcendental.MathlibExt.CasimirDecomposition.ExactSubsetClosure

/-!
# Exact and coexact forms with values in an orthogonal representation

Let `A` be a real Banach algebra of finite dimension with a symmetric decomposition `A = K ⊕ P` as a
Lie algebra, `U` a subgroup of `Aˣ` whose Lie algebra contains `K`, and `π` a strongly continuous
orthogonal representation of `Aˣ` in a real Hilbert space `H`.  Let `B` be a symmetric bilinear form
on `A`, invariant under conjugation, for which `P` has an orthonormal basis, `K` the negative of
one, and `K` and `P` are orthogonal.  Suppose that a vanishing theorem holds: the values of a smooth
`U`-equivariant form of degree `n + 1` on `P` that is annihilated by the Casimir operator are
annihilated by `A`.  Then each `U`-equivariant form of degree `n + 1` that is orthogonal to all
codifferentials of smooth forms is the sum of a limit of differentials of smooth forms and a form
whose values are fixed by the connected component of `Aˣ`.

* `CasimirDecomposition.exact`, `CasimirDecomposition.coexact`: the two spaces of forms.
* `CasimirDecomposition.exact_subset_closure`: the forms `φ` in the differentials can be replaced by
  their smoothings.
* `CasimirDecomposition.exists_add_eq`: the decomposition.

Archimedean step: T3 `CasimirDecomposition.exists_add_eq`
-/

namespace MathlibExt.CasimirDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable {P : Submodule ℝ A} [Fintype β] {b : Module.Basis β ℝ P} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → P ≃ₗ[ℝ] P}

variable {K : LieSubalgebra ℝ A} {B : LinearMap.BilinForm ℝ A} {α : Type*} [Fintype α] {y : α → A}

variable [FiniteDimensional ℝ A]

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [CompleteSpace H]
  [IsFiniteMeasureOnCompacts l] [l.IsMulLeftInvariant]

/-- **Forms that are orthogonal to the codifferentials** are, up to limits of differentials of
smoothed forms, forms whose values are fixed by the connected component of the group. -/
theorem exists_add_eq [l.IsMulRightInvariant] [l.IsInvInvariant]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    (hC : IsCasimirFamily B K P y fun i => (b i : A)) (hKP : IsCompl K.toSubmodule P)
    (hB₀ : ∀ x ∈ K, ∀ z ∈ P, B x z = 0) (hB : ∀ (k : Aˣ) x z, B (conj k x) (conj k z) = B x z)
    (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    (hK : ∀ x ∈ K, ∃ k : ℝ → U, k 0 = 1 ∧ HasDerivAt (fun t => ((k t : Aˣ) : A)) x 0 ∧
      HasDerivAt (fun t => (↑(k t : Aˣ)⁻¹ : A)) (-x) 0)
    (hvan : ∀ θ : P [⋀^Fin (n + 1)]→ₗ[ℝ] smoothVectors π, IsEquivariant K θ →
      (∀ v, casimir (smoothVectors π) (R := ℝ) y (fun i => (b i : A)) (θ v) = 0) →
        ∀ (x : A) v, ⁅x, θ v⁆ = 0)
    {ι : Type*} {r : Filter ι} [r.NeBot] (w : ι → Weight U) (hw : ∀ {h : Aˣ → H}, Continuous h →
      Tendsto (fun i => ∫ g : Aˣ, (w i).f g • h g ∂l) r (𝓝 (h 1)))
    {ξ : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)}
    (hξ : ∀ F ∈ coexact π b (n + 1) a, ⟪ξ, F⟫_ℝ = 0) :
    ∃ F ∈ closure (smoothedExact b n a l hπc), ∃ θ : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P),
      (∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x) ∧ F + θ = ξ := by
  have ht := map_tensor hC hKP hB₀ hB
  have hw' (v : H) : Tendsto (fun i => smoothing π l (w i).f v) r (𝓝 v) := by
    have h := hw (hπc v)
    rwa [show π 1 v = v by rw [map_one]; rfl] at h
  suffices h : ∃ F ∈ (exact π b n a).topologicalClosure,
      ∃ θ : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P),
        (∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x) ∧ F + θ = ξ by
    obtain ⟨F, hF, h⟩ := h
    exact ⟨F, closure_minimal (exact_subset_closure hπ hπc ha w hw) isClosed_closure hF, h⟩
  refine EquivariantDecomposition.exists_add_eq (l := l) hπ hπc ht ?_ w hw'
    (casimirForm_mem hC hB ha hK ht) (fun F hF G hG => inner_exact_coexact hπ hC hKP ha hK hF hG)
    (fun F hF x z => ?_) hξ
  · rw [tensor, map_sub, map_sum, map_sum]
    rfl
  · have h := hvan (formOf F) (isEquivariant ha hK (formOf_isInvariant F)) (fun v => ?_) z
      fun i => b (x i)
    · rwa [formOf_basis] at h
    · have h₁ : ((casimir (smoothVectors π) (R := ℝ) y fun i => (b i : A)).compMultilinearMap
          (formOf F).toMultilinearMap) = 0 := by
        refine Module.Basis.ext_multilinear (fun _ => b) fun x => ?_
        change casimir (smoothVectors π) (R := ℝ) y (fun i => (b i : A)) (formOf F _) = 0
        rw [formOf_basis, ← quad_tensor]
        refine Subtype.ext ?_
        rw [← casimirForm_apply (tensor b y) ht F x, hF]
        rfl
      exact DFunLike.congr_fun h₁ v

end MathlibExt.CasimirDecomposition
