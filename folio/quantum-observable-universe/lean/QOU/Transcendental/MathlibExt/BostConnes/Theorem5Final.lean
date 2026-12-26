import QOU.Transcendental.MathlibExt.BostConnes.TypeOne
import QOU.Transcendental.MathlibExt.BostConnes.Factor
import QOU.Transcendental.MathlibExt.BostConnes.GNSUnique

/-!
# Bost–Connes, Theorem 5

The theorem for the C*-dynamical system (`bostConnesThm5_cstar`), and the type of the factors for `β > 1`
(`bostConnesThm5_typeOne`). For `β ≤ 1` the KMS state generates a factor (`bostConnesThm5_factor`); its type is `III_1`
(`TypeThree.bostConnesThm5_typeThree` in `TypeThree/Theorem5.lean`).

The C*-algebra here is the universal one, the completion of the Hecke algebra in all of its states. Bost and
Connes take the reduced one, the closure of the convolution operators on `ℓ²(Γ₀\Γ)`. The two agree
(`bostConnes_reduced` in `Reduced.lean`).

The limits of the extreme states as `β → ∞`, with values of the rational
Hecke algebra in the cyclotomic field, are in `ZeroTemperature.lean`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env

theorem existsUnique_and {A : Sort*} {S T : A → Prop} (h : ∃! a, S a) (h' : ∃ a, S a ∧ T a) : ∃! a, S a ∧ T a :=
  h'.elim fun a ha => ⟨a, ha, fun _ hb => h.unique hb.1 ha.1⟩

/-- The C*-algebra of the Hecke algebra. -/
noncomputable abbrev CHecke : StarSubalgebra ℂ (Hil HeckeQ →L[ℂ] Hil HeckeQ) := Env heckeBasis.isBdd

/-- **Bost–Connes, Theorem 5**, for the C*-dynamical system `(CHecke, σ)`. There is exactly one time evolution
`σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`. For `0 < β ≤ 1` there is exactly one KMS_β state. For
`β > 1` the extreme KMS_β states are indexed by the embeddings `ρ : ℚ^cycl → ℂ`, with
`φ_ρ(e(γ)) = ζ(β)⁻¹ Σ_n n^{-β} ρ(ζ_γ)^n`, and each `g ∈ Gal(ℚ^cycl/ℚ)` gives exactly one `*`-endomorphism `α`
of the Hecke algebra that fixes the `μ_n` and moves `e(γ)` as `g` moves `ζ_γ`; it has exactly one extension `α'` to the
C*-algebra, which commutes with `σ`, and `φ_ρ ∘ α' = φ_{ρ∘g}`. -/
theorem bostConnesThm5_cstar :
    (∃! σ, IsEvolution heckeBasis.isBdd muH eH σ) ∧
    ∀ σ, IsEvolution heckeBasis.isBdd muH eH σ →
      (∀ β : ℝ, 0 < β → β ≤ 1 → ∃! φ : CHecke →L[ℂ] ℂ, φ ∈ kmsStatesCStar σ β) ∧
      ∀ β : ℝ, 1 < β → ∃ E : (Qcyc →ₐ[ℚ] ℂ) ≃ (kmsStatesCStar σ β).extremePoints ℝ,
        (∀ ρ γ, (E ρ : CHecke →L[ℂ] ℂ) (ι heckeBasis.isBdd (eH γ)) =
          (riemannZeta β)⁻¹ * ∑' n : ℕ, ((((n + 1 : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) * ρ (zeta γ) ^ (n + 1)) ∧
        ∀ g : Qcyc ≃ₐ[ℚ] Qcyc, ∃! α : HeckeQ →⋆ₐ[ℚ] HeckeQ, IsSymmetry g α ∧
          ∃! α' : CHecke →⋆ₐ[ℂ] CHecke, (∀ x, α' (ι heckeBasis.isBdd x) = ι heckeBasis.isBdd (α x)) ∧
            (∀ t x, α' (σ t x) = σ t (α' x)) ∧
            ∀ ρ x, (E ρ : CHecke →L[ℂ] ℂ) (α' x) = (E (ρ.comp (g : Qcyc →ₐ[ℚ] Qcyc)) : CHecke →L[ℂ] ℂ) x := by
  refine And.intro (existsUnique_evolution _ heckeBasis bostConnesProp18_heckeQ) fun σ hσ => And.intro
    (fun β h0 h1 => existsUnique_kmsCStar hσ heckeBasis h0 (bostConnesThm5.1 β h0 h1)) fun β hβ => ?_
  refine Exists.elim (bostConnesThm5.2 β hβ) fun E hE => ?_
  refine (exists_index hσ heckeBasis (one_pos.trans hβ) E).imp fun E' h3 => And.intro
    (fun ρ γ => (h3 ρ _).trans (hE.1 ρ γ)) fun g => ?_
  refine existsUnique_and (existsUnique_symmetry g) ((hE.2 g).exists.imp fun α hα => And.intro hα.1 ?_)
  exact existsUnique_lift_symmetry hσ heckeBasis hα.1.1
    (fun γ => (exists_perm g γ).imp fun δ h => hα.1.2 γ δ h)
    fun ρ x => (h3 ρ _).trans ((DFunLike.congr_fun (hα.2 ρ) x).trans (h3 _ x).symm)

/-- **Bost–Connes, Theorem 5, the factors for `β > 1`.** An extreme KMS_β state `φ` is `x ↦ ⟨ω, π(x) ω⟩` for a
representation `π` on `ℓ²(ℕ*; ℓ²(ℕ*))` with cyclic unit vector `ω`. Such a representation is unique up to a unitary
(`exists_unitary_of_cyclic`), so `π` is the GNS representation of `φ`. The von Neumann algebra `π(A)''` is the image of
`B(ℓ²(ℕ*))` under the injective `*`-homomorphism `ample` (`ample_injective`) that lets an operator act on every
summand. Since `ℓ²(ℕ*)` has infinite dimension (`not_finiteDimensional_fock`), this is a factor of type `I_∞`. The factor
for `β ≤ 1` is `bostConnesThm5_factor`. -/
theorem bostConnesThm5_typeOne {σ : ℝ → CHecke →⋆ₐ[ℂ] CHecke} (hσ : IsEvolution heckeBasis.isBdd muH eH σ) {β : ℝ}
    (hβ : 1 < β) {φ : CHecke →L[ℂ] ℂ} (hφ : φ ∈ (kmsStatesCStar σ β).extremePoints ℝ) :
    ∃ (π : CHecke →⋆ₐ[ℂ] (Mult ℕ+ Fock →L[ℂ] Mult ℕ+ Fock)) (ω : Mult ℕ+ Fock), ‖ω‖ = 1 ∧
      (∀ x, φ x = inner ℂ ω (π x ω)) ∧ Dense (Set.range fun x => π x ω) ∧
      (Set.range π).centralizer.centralizer = Set.range (ample ℕ+ Fock) :=
  typeOne_of_extreme heckeBasis bostConnesProp18_heckeQ hσ hβ hφ

/-- **Bost–Connes, Theorem 5, the factor for `β ≤ 1`.** The KMS_β state `φ` has a cyclic representation `(π, ω)`, and
for every such representation the von Neumann algebra `π(A)''` is a factor: its centre consists of the scalars.
(`K` ranges over the Hilbert spaces in `Type`; every cyclic representation is unitarily equivalent to one of them.) The
type is `III_1` (`TypeThree.bostConnesThm5_typeThree`). -/
theorem bostConnesThm5_factor {σ : ℝ → CHecke →⋆ₐ[ℂ] CHecke} (hσ : IsEvolution heckeBasis.isBdd muH eH σ) {β : ℝ}
    (h0 : 0 < β) (h1 : β ≤ 1) {φ : CHecke →L[ℂ] ℂ} (hφ : φ ∈ kmsStatesCStar σ β) :
    (∃ (K : Submodule ℂ (Hil HeckeQ)) (_ : CompleteSpace K) (π : CHecke →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K),
      (∀ x, φ x = inner ℂ ω (π x ω)) ∧ Dense (Set.range fun x => π x ω)) ∧
    ∀ {K : Type} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
      (π : CHecke →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K), (∀ x, φ x = inner ℂ ω (π x ω)) →
      Dense (Set.range fun x => π x ω) →
      (Set.range π).centralizer.centralizer ∩ (Set.range π).centralizer = Set.range fun c : ℂ => c • 1 :=
  And.intro (exists_gns hφ.1 hφ.2.1) fun _ _ hω hd => centre_of_unique hσ heckeBasis h0 hφ
    (fun _ hψ => (existsUnique_kmsCStar hσ heckeBasis h0 (bostConnesThm5.1 β h0 h1)).unique hψ hφ) hω hd

end BostConnes
