import QOU.Transcendental.MathlibExt.CasimirDecomposition.IsInvariantSmoothed

/-!
# Exact and coexact forms with values in an orthogonal representation, step 13 of 14: `exact_subset_closure`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.exact_subset_closure`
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

variable (l b n a) in
/-- The differentials of the smoothings of smooth forms. -/
def smoothedExact (hπc : ∀ v, Continuous fun g => π g v) :
    Set (Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)) :=
  {F | ∃ (φ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π) (w : Weight U), IsInvariant a φ ∧
    ∀ x, F.1 x = formD (smoothed l hπc w φ) fun i => b (x i)}

/-- The differentials of smooth forms are limits of differentials of smoothings. -/
theorem exact_subset_closure [l.IsMulRightInvariant]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    {ι : Type*} {r : Filter ι} [r.NeBot] (w : ι → Weight U) (hw : ∀ {h : Aˣ → H}, Continuous h →
      Tendsto (fun i => ∫ g : Aˣ, (w i).f g • h g ∂l) r (𝓝 (h 1))) :
    (exact π b n a : Set _) ⊆ closure (smoothedExact b n a l hπc) := by
  rintro F ⟨φ, hφ, hF⟩
  let G (i : ι) := ofInvariant b _ (isInvariant_formD ha (isInvariant_smoothed (l := l) hπc (w i)
      hφ))
  refine mem_closure_of_tendsto (f := G) (b := r) ?_
    (Eventually.of_forall fun i => ⟨φ, w i, hφ, fun _ => rfl⟩)
  refine tendsto_subtype_rng.2 ((PiLp.continuous_toLp 2 _).continuousAt.tendsto.comp
    (tendsto_pi_nhds.2 fun x => ?_))
  change Tendsto (fun i => (formD (smoothed l hπc (w i) φ) (fun j => b (x j)) : H)) r (𝓝 (F.1 x))
  rw [hF, formD_apply, AddSubmonoidClass.coe_finset_sum]
  simp only [formD_apply, AddSubmonoidClass.coe_finset_sum]
  refine tendsto_finset_sum _ fun j _ => ?_
  exact (tendsto_lieHom_smoothing hπ hπc w hw (b (x j) : A) _).const_smul ((-1 : ℤ) ^ (j : ℕ))

end MathlibExt.CasimirDecomposition
