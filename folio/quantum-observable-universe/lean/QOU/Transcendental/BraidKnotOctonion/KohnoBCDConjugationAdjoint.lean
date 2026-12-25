import BraidKnotOctonion.KohnoBCDDualBasis
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDConjugation

/-!
# Conjugacy of deformations of a self-adjoint representation

The dual bases that `eventually_conj_of_analytic` needs at the base point exist when the image is
closed under adjoints on a finite-dimensional inner product space (`exists_dual_basis`).

Archimedean step: T2 eventually_conj_of_adjoint
-/

namespace QOU.KohnoBCD.Intertwiner

open Filter Topology

variable {𝕜 F E : Type*} [RCLike 𝕜] [Ring F] [Algebra 𝕜 F] [NormedAddCommGroup E]
  [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] [CompleteSpace E]

/-- **Conjugacy of analytic deformations of a self-adjoint representation.** Let `θ_κ` and `ρ_κ` be
analytic families of representations of a finitely generated algebra on a finite-dimensional inner
product space, equal at `κ₀`, where the image `S` is closed under adjoints. If `θ_κ(F) ⊆ S` and
`ker θ_κ ⊆ ker ρ_κ` along a filter that tends to `κ₀`, then `θ_κ` and `ρ_κ` are conjugate for all
`κ` near `κ₀`, by an operator that is analytic at `κ₀`. -/
theorem eventually_conj_of_adjoint {l : Filter 𝕜} [l.NeBot] {κ₀ : 𝕜} (hl : l ≤ 𝓝[≠] κ₀)
    {θ ρ : 𝕜 → F →ₐ[𝕜] E →L[𝕜] E} (hθ : ∀ x, AnalyticAt 𝕜 (fun κ => θ κ x) κ₀)
    (hρ : ∀ x, AnalyticAt 𝕜 (fun κ => ρ κ x) κ₀) (h0 : ρ κ₀ = θ κ₀)
    (hadj : ∀ x, ∃ y, θ κ₀ y = ContinuousLinearMap.adjoint (θ κ₀ x))
    (hmem : ∀ᶠ κ in l, ∀ x, θ κ x ∈ LinearMap.range (θ κ₀).toLinearMap)
    (hker : ∀ᶠ κ in l, ∀ x, θ κ x = 0 → ρ κ x = 0) {s : Set F} (hs : s.Finite)
    (hgen : Algebra.adjoin 𝕜 s = ⊤) :
    ∃ U : 𝕜 → E →L[𝕜] E, AnalyticAt 𝕜 U κ₀ ∧
      ∀ᶠ κ in 𝓝 κ₀, IsUnit (U κ) ∧ ∀ x, ρ κ x * U κ = U κ * θ κ x := by
  let c : (E →L[𝕜] E) →ₐ[𝕜] (E →ₗ[𝕜] E) :=
    AlgHom.ofLinearMap (ContinuousLinearMap.coeLM 𝕜) rfl fun _ _ => rfl
  have hc : Function.Injective c := ContinuousLinearMap.coe_injective
  have hca (x : E →L[𝕜] E) : c (ContinuousLinearMap.adjoint x) = LinearMap.adjoint (c x) :=
    LinearMap.ext fun v => ext_inner_right 𝕜 fun w => by
      rw [LinearMap.adjoint_inner_left]
      exact ContinuousLinearMap.adjoint_inner_left x w v
  obtain ⟨d, u, hu, horth, hrep, -, hU⟩ := exists_dual_basis (c.comp (θ κ₀)).range (by
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := hadj x
    exact ⟨y, (congrArg c hy).trans (hca _)⟩)
  choose w hw using hu
  choose w' hw' using fun i => hadj (w i)
  have e (i) : c (θ κ₀ (w i)) = u i := hw i
  have e' (i) : c (θ κ₀ (w' i)) = LinearMap.adjoint (u i) := by rw [hw', hca, e]
  refine eventually_conj_of_analytic (w := w) (w' := w')
    (τ := tr 𝕜 E ∘ₗ c.toLinearMap) hl hθ hρ h0 (fun i j => ?_) (fun x => ?_) ?_
    hmem hker hs hgen
  · rw [← horth, ← e', ← e j, map_mul]; exact congrArg (tr 𝕜 E) (map_mul c _ _)
  · refine (Submodule.mem_span_range_iff_exists_fun 𝕜).mpr
      ⟨fun k => tr 𝕜 E (LinearMap.adjoint (u k) * c (θ κ₀ x)), hc ?_⟩
    have h1 := hrep (c (θ κ₀ x)) ⟨x, rfl⟩
    simp only [map_sum, map_smul, e]
    exact h1.symm
  · have h1 : c (∑ i, θ κ₀ (w i) * θ κ₀ (w' i)) = ∑ i, u i * LinearMap.adjoint (u i) := by
      simp only [map_sum, map_mul, e, e']
    rw [← h1] at hU
    have unit {x : E →L[𝕜] E} (hx : IsUnit (c x)) : IsUnit x := by
      obtain ⟨V, hV⟩ := hx
      refine ⟨⟨x, LinearMap.toContinuousLinearMap (V⁻¹ : (E →ₗ[𝕜] E)ˣ).1, hc ?_, hc ?_⟩, rfl⟩
      · rw [map_mul, ← hV, map_one]; exact V.mul_inv
      · rw [map_mul, ← hV, map_one]; exact V.inv_mul
    exact unit hU

end QOU.KohnoBCD.Intertwiner
