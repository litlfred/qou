import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjOfContinuous
import BraidKnotOctonion.WordContent

/-!
# An intertwiner on the words of one content

If the KZ monodromy keeps the content of the words, its restriction to the words of content `μ` is conjugate to the
restriction of Jimbo's representation, for `q` not a root of unity.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_onContent`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.JMProjector
open Complex Set

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m : ℕ}

/-- **An intertwiner on the words of one content.** -/
theorem exists_onContent {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d m : ℕ) (μ : Fin d → ℕ)
    (hk : ∀ (x : ℂ) (β : BraidGroup m), ((kzBraidRep permRepN x c β : (MatN d m)ˣ) : MatN d m) ∈ contentAlg ℂ d m) :
    ∃ U : (Module.End ℂ (WSpace ℂ d m μ))ˣ, ∀ j : Fin m,
      (U : Module.End ℂ (WSpace ℂ d m μ)) * (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
          onContent μ ⟨_, hk κ (σ j)⟩) = onContent μ ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ * U := by
  have hgen : ∀ (q qi : ℂ) (f : Hecke ℂ q qi m →ₐ[ℂ] MatN d m),
      (∀ j, f (Hecke.σ ℂ q qi m j) ∈ contentAlg ℂ d m) → ∀ h, f h ∈ contentAlg ℂ d m := fun q qi f hf h => by
    have h1 : (Algebra.adjoin ℂ (Set.range (Hecke.σ ℂ q qi m))).map f ≤ contentAlg ℂ d m := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
      exact hf j
    rw [HeckeInclusion.adjoin_range_σ_eq_top] at h1
    exact h1 ⟨h, trivial, rfl⟩
  have h1 : ∀ x h, kzHeckeN (d := d) m c x h ∈ contentAlg ℂ d m := fun x => hgen _ _ _ fun j => by
    rw [kzHeckeN_σ]; exact Subalgebra.smul_mem _ (hk x _) _
  have h2 : ∀ x h, jimboRepN (d := d) (qC x) (qC_ne_zero x) m h ∈ contentAlg ℂ d m := fun x => hgen _ _ _ fun j => by
    rw [jimboRepN_σ]; exact strandBraid_mem_contentAlg _ _ j
  have hentry : ∀ a b : Fin (m + 1) → Fin d, Continuous fun X : MatN d m => X a b := fun a b =>
    LinearMap.continuous_of_finiteDimensional
      ({ toFun := fun X => X a b, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } : MatN d m →ₗ[ℂ] ℂ)
  obtain ⟨U, hU⟩ := exists_conj_of_continuous
    (fun x => (onContent μ).comp ((kzHeckeN (d := d) m c x).codRestrict (contentAlg ℂ d m) (h1 x)))
    (fun x => (onContent μ).comp ((jimboRepN (d := d) (qC x) (qC_ne_zero x) m).codRestrict (contentAlg ℂ d m) (h2 x)))
    (fun j a b => by
      simp only [AlgHom.comp_apply, onContent_entry]
      exact (hentry a b).comp (continuous_kzHeckeN_σ c j))
    (fun j a b => by
      simp only [AlgHom.comp_apply, onContent_entry]
      exact (hentry a b).comp (continuous_jimboRepN_σ j))
    (fun j => congrArg (onContent μ) (Subtype.ext (kzHeckeN_zero_σ c j))) hκ
  refine ⟨U, fun j => ?_⟩
  have h := hU (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j)
  have e1 : (kzHeckeN (d := d) m c κ).codRestrict (contentAlg ℂ d m) (h1 κ) (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) =
      Complex.exp (2 * κ * (Real.pi * Complex.I) * c) • ⟨_, hk κ (σ j)⟩ :=
    Subtype.ext (kzHeckeN_σ c κ j)
  have e2 : (jimboRepN (d := d) (qC κ) (qC_ne_zero κ) m).codRestrict (contentAlg ℂ d m) (h2 κ)
      (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j) = ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ :=
    Subtype.ext (jimboRepN_σ _ _ _ _)
  rwa [AlgHom.comp_apply, AlgHom.comp_apply, e1, e2, map_smul] at h

end KZHolonomy.Cabling
