import QOU.Transcendental.MathlibExt.BostConnes.Theorem5CStar

/-!
# Bost–Connes, Theorem 5

The theorem for the C*-dynamical system. The limits of the extreme states as `β → ∞`, with values of the rational
Hecke algebra in the cyclotomic field, are in `ZeroTemperature.lean`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env

/-- The C*-algebra of the Hecke algebra. -/
noncomputable abbrev CHecke : StarSubalgebra ℂ (Hil HeckeQ →L[ℂ] Hil HeckeQ) := Env heckeBasis.isBdd

/-- **Bost–Connes, Theorem 5**, for the C*-dynamical system `(CHecke, σ)`. There is exactly one time evolution
`σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`. For `0 < β ≤ 1` there is exactly one KMS_β state. For
`β > 1` the extreme KMS_β states are indexed by the embeddings `ρ : ℚ^cycl → ℂ`, with
`φ_ρ(e(γ)) = ζ(β)⁻¹ Σ_n n^{-β} ρ(ζ_γ)^n`, and each `g ∈ Gal(ℚ^cycl/ℚ)` gives exactly one `*`-endomorphism `α_g`
that fixes the `μ_n` and moves `e(γ)` as `g` moves `ζ_γ`; it commutes with `σ`, and `φ_ρ ∘ α_g = φ_{ρ∘g}`. The types of
the factors are not treated. -/
theorem bostConnesThm5_cstar :
    (∃! σ, IsEvolution heckeBasis.isBdd muH eH σ) ∧
    ∀ σ, IsEvolution heckeBasis.isBdd muH eH σ →
      (∀ β : ℝ, 0 < β → β ≤ 1 → ∃! φ : CHecke →L[ℂ] ℂ, φ ∈ kmsStatesCStar σ β) ∧
      ∀ β : ℝ, 1 < β → ∃ E : (Qcyc →ₐ[ℚ] ℂ) ≃ (kmsStatesCStar σ β).extremePoints ℝ,
        (∀ ρ γ, (E ρ : CHecke →L[ℂ] ℂ) (ι heckeBasis.isBdd (eH γ)) =
          (riemannZeta β)⁻¹ * ∑' n : ℕ, ((((n + 1 : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) * ρ (zeta γ) ^ (n + 1)) ∧
        ∀ g : Qcyc ≃ₐ[ℚ] Qcyc, ∃ α : HeckeQ →⋆ₐ[ℚ] HeckeQ, IsSymmetry g α ∧
          ∃! α' : CHecke →⋆ₐ[ℂ] CHecke, (∀ x, α' (ι heckeBasis.isBdd x) = ι heckeBasis.isBdd (α x)) ∧
            (∀ t x, α' (σ t x) = σ t (α' x)) ∧
            ∀ ρ x, (E ρ : CHecke →L[ℂ] ℂ) (α' x) = (E (ρ.comp (g : Qcyc →ₐ[ℚ] Qcyc)) : CHecke →L[ℂ] ℂ) x := by
  refine And.intro (existsUnique_evolution _ heckeBasis bostConnesProp18_heckeQ) fun σ hσ => And.intro
    (fun β h0 h1 => existsUnique_kmsCStar hσ heckeBasis h0 (bostConnesThm5.1 β h0 h1)) fun β hβ => ?_
  refine Exists.elim (bostConnesThm5.2 β hβ) fun E hE => ?_
  refine (exists_index hσ heckeBasis (one_pos.trans hβ) E).imp fun E' h3 => And.intro
    (fun ρ γ => (h3 ρ _).trans (hE.1 ρ γ)) fun g => ?_
  refine (hE.2 g).exists.imp fun α hα => And.intro hα.1 ?_
  exact existsUnique_lift_symmetry hσ heckeBasis hα.1.1
    (fun γ => (exists_perm g γ).imp fun δ h => hα.1.2 γ δ h)
    fun ρ x => (h3 ρ _).trans ((DFunLike.congr_fun (hα.2 ρ) x).trans (h3 _ x).symm)

end BostConnes
