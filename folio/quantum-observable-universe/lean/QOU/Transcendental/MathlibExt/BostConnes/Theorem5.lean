import QOU.Transcendental.MathlibExt.BostConnes.Existence
import QOU.Transcendental.MathlibExt.BostConnes.HighTemperature
import QOU.Transcendental.MathlibExt.BostConnes.Galois
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# Bost–Connes, Theorem 5: the phase transition with spontaneous symmetry breaking

The rational Hecke algebra `HeckeQ` of `(P_ℚ⁺, P_ℤ⁺)` with the time evolution
`σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`.

* `0 < β ≤ 1`: there is exactly one KMS_β state.
* `β > 1`: the extreme KMS_β states are the `φ_ρ`, one for each embedding `ρ` of the cyclotomic field in
  `ℂ`, and `φ_ρ (e γ) = ζ(β)⁻¹ Σ_{n ≥ 1} n^(-β) ρ(ζ_γ)^n`, with `ζ(β)` the Riemann zeta function.
* The Galois group of the cyclotomic field acts on the algebra, `α_g μ_n = μ_n` and `α_g e(γ) = e(u γ)` when
  `g ζ_γ = ζ_{u γ}`, and `φ_ρ ∘ α_g = φ_{ρ ∘ g}`.

A state is a `ℂ`-linear functional on the complexified Hecke algebra, given by its restriction to `HeckeQ`
(`IsKMS`). The version for the C*-dynamical system of the paper is `bostConnesThm5_cstar` in
`Theorem5Final.lean`; its C*-algebra is the closure of the convolution operators (`bostConnes_reduced`). The factors for `β > 1`
are of type `I_∞` (`bostConnesThm5_typeOne`), and for `β ≤ 1` the KMS state generates a factor
(`bostConnesThm5_factor`), of type `III_1` (`TypeThree.bostConnesThm5_typeThree` in `TypeThree/Theorem5.lean`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per

variable {β : ℝ}

/-- The partition function is the Riemann zeta function. -/
theorem partition_eq_riemannZeta (hβ : 1 < β) : (partition β : ℂ) = riemannZeta β := by
  rw [zeta_eq_tsum_one_div_nat_cpow (by simpa using hβ), partition, Complex.ofReal_tsum]
  refine tsum_congr fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [map_zero, Nat.cast_zero, Complex.zero_cpow (by exact_mod_cast (one_pos.trans hβ).ne'), div_zero,
      Complex.ofReal_zero]
  · rw [pw_apply hn, Real.rpow_neg n.cast_nonneg, Complex.ofReal_inv, one_div,
      Complex.ofReal_cpow n.cast_nonneg, Complex.ofReal_natCast]

/-- **The values of the extreme states**: `φ_ρ (e γ) = ζ(β)⁻¹ Σ_{n ≥ 1} n^(-β) ρ(ζ_γ)^n`. -/
theorem embState_eH (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) (γ : QmodZ) :
    embState hβ ρ (eH γ) =
      (riemannZeta β)⁻¹ * ∑' n : ℕ, ((((n + 1 : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) * ρ (zeta γ) ^ (n + 1) := by
  rw [embState, toHecke_e, gibbsPt_wave, partition_eq_riemannZeta hβ]
  congr 1
  have h1 : Summable fun n : ℕ => (pw β n : ℂ) * ρ (zeta γ) ^ n := by
    refine Summable.of_norm (((summable_pw hβ)).congr fun n => ?_)
    obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
    have h3 : ρ (zeta (j • unitFrac N)) ^ N = 1 := by
      rw [← map_pow, zeta_nsmul, ← pow_mul, mul_comm, pow_mul, (isPrimitiveRoot_zeta hN).pow_eq_one,
        one_pow, map_one]
    rw [norm_mul, norm_pow, Complex.norm_eq_one_of_pow_eq_one h3 hN.ne', one_pow, mul_one,
      Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _)]
  rw [h1.tsum_eq_zero_add, map_zero, Complex.ofReal_zero, zero_mul, zero_add]
  exact tsum_congr fun n => by rw [pw_apply n.succ_pos]

theorem embState_injective (hβ : 1 < β) : Function.Injective (embState hβ) := fun ρ ρ' h =>
  gibbsPt_injective hβ (by
    have h1 := congrArg (toPer eH) h
    rwa [embState, embState, toPer_toHecke, toPer_toHecke] at h1)

/-- **Bost–Connes, Theorem 5**, for the Hecke algebra: for `0 < β ≤ 1` there is exactly one KMS_β state;
for `β > 1` the extreme KMS_β states correspond to the embeddings of the cyclotomic field in `ℂ`, with
partition function `ζ(β)`, and the Galois group acts on both sides compatibly.

Cited result: bost-connes1995#theorem:5 -/
theorem bostConnesThm5 :
    (∀ β : ℝ, 0 < β → β ≤ 1 → ∃! φ : HeckeQ →ₗ[ℚ] ℂ, IsKMS muH eH β φ) ∧
    ∀ β : ℝ, 1 < β → ∃ E : (Qcyc →ₐ[ℚ] ℂ) ≃ (kmsStates muH eH β).extremePoints ℝ,
      (∀ ρ γ, (E ρ : HeckeQ →ₗ[ℚ] ℂ) (eH γ) =
        (riemannZeta β)⁻¹ * ∑' n : ℕ, ((((n + 1 : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) * ρ (zeta γ) ^ (n + 1)) ∧
      ∀ g : Qcyc ≃ₐ[ℚ] Qcyc, ∃! α : HeckeQ →⋆ₐ[ℚ] HeckeQ, IsSymmetry g α ∧
        ∀ ρ, (E ρ : HeckeQ →ₗ[ℚ] ℂ).comp (α : HeckeQ →ₐ[ℚ] HeckeQ).toLinearMap =
          E (ρ.comp (g : Qcyc →ₐ[ℚ] Qcyc)) := by
  refine ⟨fun β h0 h1 => ?_, fun β hβ => ?_⟩
  · obtain ⟨F, hF, hs⟩ := exists_scaling_state h0
    refine ⟨toHecke heckeBasis F, isKMS_toHecke heckeBasis hF hs, fun φ hφ => ?_⟩
    rw [← toHecke_toPer heckeBasis h0 hφ, scaling_state_unique h0 h1 (isState_toPer heckeBasis hφ)
      (scales_toPer heckeBasis hφ) hF hs]
  · let E : (Qcyc →ₐ[ℚ] ℂ) ≃ (kmsStates muH eH β).extremePoints ℝ :=
      Equiv.ofBijective (fun ρ => ⟨embState hβ ρ, embState_mem hβ ρ⟩)
        ⟨fun ρ ρ' h => embState_injective hβ (congrArg Subtype.val h), fun φ => by
          have h1 : (φ : HeckeQ →ₗ[ℚ] ℂ) ∈ Set.range fun ρ => toHecke heckeBasis (gibbsPt hβ ρ) :=
            (range_toHecke_gibbsPt heckeBasis hβ).symm ▸ φ.2
          obtain ⟨ρ, h2⟩ := h1
          exact ⟨ρ, Subtype.ext h2⟩⟩
    refine ⟨E, fun ρ γ => embState_eH hβ ρ γ, fun g => ?_⟩
    obtain ⟨α, hα, h2⟩ := existsUnique_symmetry g
    exact ⟨α, ⟨hα, fun ρ => embState_comp hβ ρ hα⟩, fun α' h => h2 α' h.1⟩

end BostConnes
