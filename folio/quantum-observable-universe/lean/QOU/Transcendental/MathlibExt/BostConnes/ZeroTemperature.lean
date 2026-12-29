import QOU.Transcendental.MathlibExt.BostConnes.Theorem5
import Mathlib.Analysis.Normed.Group.Tannery

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The extreme KMS states at zero temperature

As `β → ∞` the extreme KMS_β state `φ_{β,ρ}` of an embedding `ρ : ℚ^cycl → ℂ` converges on every element of the
Hecke algebra to `ρ (θ x)`, where `θ : HeckeQ → ℚ^cycl` is the `ℚ`-linear map `arith` with `θ (e γ) = ζ_γ`
(`tendsto_embState`). So these limits `φ_ρ^∞` take their values on the rational Hecke algebra in the cyclotomic
field, and the Galois group acts on them through the values: `θ (α_g x) = g (θ x)` (`arith_symmetry`). That every
KMS_∞ state, a weak limit of KMS_β states, is a mixture of these is not shown here.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per Filter Topology

/-- The rational values at zero temperature. -/
noncomputable def arith : HeckeQ →ₗ[ℚ] Qcyc :=
  heckeBasis.basis.constr ℚ fun i => if i.1.1.1 = i.1.1.2 then zeta i.2 else 0

theorem arith_basis (i : RedIdx) :
    arith (heckeBasis.basis i) = if i.1.1.1 = i.1.1.2 then zeta i.2 else 0 := Module.Basis.constr_basis _ _ _ _

theorem zeta_pow_eq_one (γ : QmodZ) : ∃ N, 0 < N ∧ zeta γ ^ N = 1 := by
  obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
  exact ⟨N, hN, by rw [zeta_nsmul, ← pow_mul, mul_comm, pow_mul, (isPrimitiveRoot_zeta hN).pow_eq_one, one_pow]⟩

theorem norm_embedding_zeta (ρ : Qcyc →ₐ[ℚ] ℂ) (γ : QmodZ) : ‖ρ (zeta γ)‖ = 1 := by
  obtain ⟨N, hN, h⟩ := zeta_pow_eq_one γ
  exact Complex.norm_eq_one_of_pow_eq_one (n := N) (by rw [← map_pow, h, map_one]) hN.ne'

/-- `Σ_{n ≥ 1} n^{-β} z^n → z` as `β → ∞`, for `|z| = 1`. -/
theorem tendsto_dirichlet {z : ℂ} (hz : ‖z‖ = 1) :
    Tendsto (fun β : ℝ => ∑' n : ℕ, (pw β n : ℂ) * z ^ n) atTop (𝓝 z) := by
  have h1 : (∑' n : ℕ, if n = 1 then z else 0) = z := tsum_ite_eq 1 _
  nth_rw 2 [← h1]
  refine tendsto_tsum_of_dominated_convergence (summable_pw (β := 2) one_lt_two) (fun n => ?_)
    (eventually_atTop.2 ⟨2, fun β hβ n => ?_⟩)
  · rcases Nat.lt_trichotomy n 1 with h | rfl | h
    · obtain rfl : n = 0 := by omega
      simp
    · simp
    · rw [if_neg h.ne']
      have h2 : Tendsto (fun β : ℝ => (n : ℝ) ^ (-β)) atTop (𝓝 0) :=
        (tendsto_rpow_atBot_of_base_gt_one _ (by exact_mod_cast h)).comp tendsto_neg_atTop_atBot
      have h3 : Tendsto (fun β : ℝ => ((pw β n : ℝ) : ℂ) * z ^ n) atTop (𝓝 (((0 : ℝ) : ℂ) * z ^ n)) := by
        refine Tendsto.mul_const _ ((Complex.continuous_ofReal.tendsto 0).comp (h2.congr fun β => ?_))
        exact (pw_apply (by omega)).symm
      rwa [Complex.ofReal_zero, zero_mul] at h3
  · rw [norm_mul, norm_pow, hz, one_pow, mul_one, Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _)]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · rw [pw_apply hn, pw_apply hn]
      exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hn) (by linarith)

theorem tendsto_partition : Tendsto (fun β : ℝ => (partition β : ℂ)) atTop (𝓝 1) := by
  refine (tendsto_dirichlet (z := 1) (by simp)).congr fun β => ?_
  rw [partition, Complex.ofReal_tsum]
  exact tsum_congr fun n => by rw [one_pow, mul_one]

/-- **Zero temperature**: `φ_{β,ρ} (x) → ρ (θ x)` as `β → ∞`, for every `x` in the Hecke algebra. In particular the
limit states map the rational Hecke algebra into `ρ (ℚ^cycl)`. -/
theorem tendsto_embState (ρ : Qcyc →ₐ[ℚ] ℂ) (x : HeckeQ) :
    Tendsto (fun β : Set.Ioi (1 : ℝ) => embState β.2 ρ x) atTop (𝓝 (ρ (arith x))) := by
  have hc : Tendsto (fun β : Set.Ioi (1 : ℝ) => (β : ℝ)) atTop atTop := tendsto_comp_val_Ioi_atTop.2 tendsto_id
  induction heckeBasis.basis.mem_span x using Submodule.span_induction with
  | zero => simp only [map_zero]; exact tendsto_const_nhds
  | add x y _ _ hx hy => simp only [map_add]; exact hx.add hy
  | smul q x _ hx =>
    have h1 : ∀ (L : HeckeQ →ₗ[ℚ] ℂ), L (q • x) = (q : ℂ) * L x := fun L => by
      rw [map_smul]; exact Rat.smul_def q _
    simp only [h1, map_smul]
    have h2 : ρ (q • arith x) = (q : ℂ) * ρ (arith x) := by
      rw [map_rat_smul]; exact Rat.smul_def q _
    rw [h2]; exact hx.const_mul _
  | mem _ h0 =>
    obtain ⟨i, rfl⟩ := h0
    have h1 : ∀ β : Set.Ioi (1 : ℝ), embState β.2 ρ (heckeBasis.basis i) =
        if i.1.1.1 = i.1.1.2 then
          (partition β : ℂ)⁻¹ * ∑' n : ℕ, (pw β n : ℂ) * ρ (zeta i.2) ^ n else 0 := fun β => by
      rw [embState, toHecke, Module.Basis.constr_basis, gibbsPt_wave]
    simp only [h1, arith_basis]
    split_ifs with h
    · have h2 := (tendsto_partition.inv₀ one_ne_zero).mul (tendsto_dirichlet (norm_embedding_zeta ρ i.2))
      rw [inv_one, one_mul] at h2
      exact h2.comp hc
    · rw [map_zero]; exact tendsto_const_nhds

/-- **The Galois action at zero temperature**: `θ (α_g x) = g (θ x)`. -/
theorem arith_symmetry {g : Qcyc ≃ₐ[ℚ] Qcyc} {α : HeckeQ →⋆ₐ[ℚ] HeckeQ} (hα : IsSymmetry g α) (x : HeckeQ) :
    arith (α x) = g (arith x) := by
  induction heckeBasis.basis.mem_span x using Submodule.span_induction with
  | zero => simp only [map_zero]
  | add x y _ _ hx hy => simp only [map_add, hx, hy]
  | smul q x _ hx => rw [map_smul, map_smul, map_smul, hx, map_rat_smul]
  | mem _ h0 =>
    obtain ⟨i, rfl⟩ := h0
    obtain ⟨δ, hδ⟩ := exists_perm g i.2
    have h1 : α (heckeBasis.basis i) = heckeBasis.basis (i.1, δ) := by
      rw [heckeBasis.basis_apply, heckeBasis.basis_apply, redMon, redMon, mon, mon, map_mul, map_mul, map_star,
        hα.1 _ i.1.2.1, hα.1 _ i.1.2.2.1, hα.2 _ δ hδ]
    rw [h1, arith_basis, arith_basis]
    split_ifs
    · exact hδ
    · rw [map_zero]

end BostConnes
