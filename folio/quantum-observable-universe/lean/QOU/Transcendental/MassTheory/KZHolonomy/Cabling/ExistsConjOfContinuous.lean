import QOU.Transcendental.MassTheory.KohnoAssemblyGL

/-!
# Two continuous families of Hecke algebra representations that agree at `κ = 0`

They are conjugate at every `κ` with `q = e^{2πiκ}` not a root of unity.

*Proof.* The other `κ` are countable, so the good ones are connected, and `conj_of_isPreconnected_hecke` applies. ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_conj_of_continuous`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open Complex Set

variable {m : ℕ}

/-- **Two continuous families of representations of the Hecke algebras `H(e^{2πiκ})` that agree at `κ = 0`** are
conjugate at every `κ` with `e^{2πiκ}` not a root of unity. -/
theorem exists_conj_of_continuous {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ ρ' : ∀ x : ℂ, Hecke ℂ (qC x) (qC x)⁻¹ m →ₐ[ℂ] Module.End ℂ (ι → ℂ))
    (hρ : ∀ j a b, Continuous fun x => LinearMap.toMatrixAlgEquiv' (ρ x (Hecke.σ ℂ (qC x) (qC x)⁻¹ m j)) a b)
    (hρ' : ∀ j a b, Continuous fun x => LinearMap.toMatrixAlgEquiv' (ρ' x (Hecke.σ ℂ (qC x) (qC x)⁻¹ m j)) a b)
    (h0 : ∀ j, ρ 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j) = ρ' 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j)) {κ : ℂ}
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (Module.End ℂ (ι → ℂ))ˣ, ∀ h, (U : Module.End ℂ (ι → ℂ)) * ρ κ h = ρ' κ h * U := by
  set G : Set ℂ := {κ : ℂ | ¬ GenericParameter.NotRootOfUnity (qC κ)}
  set S : Set ℂ := {κ : ℂ | Set.InjOn (qInt2 (qC κ)) {d | d ∈ contentRange m}}
  have hGc : G.Countable := countable_rootOfUnity_couplings
  have hrank : (1 : Cardinal) < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]; norm_num
  have hGcS : Gᶜ ⊆ S := fun x hx =>
    (qInt2_injective (qC x) (qC_ne_zero x) (by simpa [G] using hx)).injOn
  have hcl : closure Gᶜ = Set.univ := (hGc.dense_compl ℂ).closure_eq
  have hS : IsPreconnected S :=
    (hGc.isPathConnected_compl_of_one_lt_rank hrank).isConnected.isPreconnected.subset_closure
      hGcS (by rw [hcl]; exact Set.subset_univ _)
  have hdense : S ⊆ closure (S ∩ {x | GenericParameter.NotRootOfUnity (qC x)}) := by
    have : Gᶜ ⊆ S ∩ {x | GenericParameter.NotRootOfUnity (qC x)} := fun x hx =>
      ⟨hGcS hx, by simpa [G] using hx⟩
    calc S ⊆ closure Gᶜ := by rw [hcl]; exact Set.subset_univ _
      _ ⊆ _ := closure_mono this
  have h0S : (0 : ℂ) ∈ S := by
    show Set.InjOn (qInt2 (qC 0)) _
    rw [qC_zero]
    exact (qInt2_one_injective (K := ℂ)).injOn
  obtain ⟨U, hU⟩ := conj_of_isPreconnected_hecke (n := m) hS continuous_qC.continuousOn
    (fun x _ => qC_ne_zero x) (fun x hx => hx) hdense
    (fun x => (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).toAlgHom.comp (ρ x))
    (fun x => (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).toAlgHom.comp (ρ' x))
    (fun j => (continuous_pi fun a => continuous_pi fun b => hρ j a b).continuousOn)
    (fun j => (continuous_pi fun a => continuous_pi fun b => hρ' j a b).continuousOn)
    (fun _ => Nonempty.some inferInstance) (x₀ := 0) h0S 1
    (fun j => by rw [Units.val_one, one_mul, mul_one, AlgHom.comp_apply, AlgHom.comp_apply, h0])
    (hGcS (by simpa [G] using hκ)) hκ
  refine ⟨Units.map (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm.toAlgHom.toMonoidHom U, fun h => ?_⟩
  refine (LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).injective ?_
  rw [map_mul, map_mul]
  have := hU h
  change LinearMap.toMatrixAlgEquiv' ((LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm _) * _ =
    _ * LinearMap.toMatrixAlgEquiv' ((LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := ι)).symm _)
  rw [AlgEquiv.apply_symm_apply]
  exact this

end KZHolonomy.Cabling
