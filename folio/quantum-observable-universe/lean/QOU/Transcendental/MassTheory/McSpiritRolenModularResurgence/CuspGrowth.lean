import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.SlashNormBounded

/-!
# Growth of a function which vanishes at the cusps

Let `|f(z)| = |cz + d|^{-k} |f(γz)|` for `γ ∈ Γ₀(N)`, and let `|cz + d|^{-k} |f(σz)|` be bounded for
large `Im z`, for every `σ ∈ SL₂(ℤ)`. Then `|f(z)| ≤ C max(1, y^{-k})`: every `z` has an image in
the fundamental domain, and `Γ₀(N)` has finite index.

Archimedean step: T2 growth_of_cusps
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

/-- **Growth**: `|f(z)| ≤ C max(1, y^{-k})`. -/
theorem growth_of_cusps {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f upperHalf) {k : ℝ} (hk : 0 ≤ k)
    {N : ℕ} (hN : N ≠ 0) (hinv : ∀ γ ∈ Gamma0 N, ∀ z : ℂ, 0 < z.im → ‖f z‖ = slashNorm f k γ z)
    (h : ∀ σ : SL2Z, ∃ A C : ℝ, ∀ z : ℂ, A ≤ z.im → 0 < z.im → slashNorm f k σ z ≤ C) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : ℂ, 0 < z.im → ‖f z‖ ≤ C * min 1 z.im ^ (-k) := by
  have : NeZero N := ⟨hN⟩
  choose C hC using fun σ => slashNorm_bounded hf k σ (h σ)
  let Q := SL2Z ⧸ CongruenceSubgroup.Gamma0 N
  have : Finite Q := Subgroup.finite_quotient_of_finiteIndex
  have hfin : (Set.range fun q : Q => C (Quotient.out q)⁻¹).Finite := Set.finite_range _
  obtain ⟨M, hM⟩ := hfin.bddAbove
  refine ⟨max M 0, le_max_right _ _, fun z hz => ?_⟩
  obtain ⟨g, hg⟩ := ModularGroup.exists_smul_mem_fd ⟨z, hz⟩
  set z' : ℍ := ⟨z, hz⟩ with hz'
  set τ : SL2Z := (Quotient.out (QuotientGroup.mk g : Q))⁻¹ with hτ
  -- `g⁻¹ = γ τ`
  set γ : SL2Z := g⁻¹ * τ⁻¹ with hγ
  have hγm : γ ∈ Gamma0 N := by
    have h1 : γ ∈ CongruenceSubgroup.Gamma0 N := by
      rw [hγ, hτ, inv_inv]
      exact QuotientGroup.eq.1 (QuotientGroup.out_eq' (QuotientGroup.mk g : Q)).symm
    rw [CongruenceSubgroup.Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd] at h1
    exact h1
  have e1 : γ * τ = g⁻¹ := by rw [hγ, inv_mul_cancel_right]
  have e2 : γ • (τ • (g • z')) = z' := by rw [← mul_smul, ← mul_smul, e1, inv_mul_cancel, one_smul]
  -- the three relations
  have hm : ∀ (σ : SL2Z) (z : ℍ), moebius σ z = ((σ • z : ℍ) : ℂ) := fun σ z =>
    (coe_specialLinearGroup_apply σ z).symm
  have a1 := hinv γ hγm (τ • (g • z') : ℍ) (τ • (g • z')).im_pos
  rw [slashNorm, hm, e2] at a1
  have a2 : slashNorm f k τ (g • z' : ℍ) = autNorm g z' ^ k * ‖f z‖ := by
    have b1 := autNorm_mul γ τ (g • z')
    rw [e1] at b1
    have b2 := autNorm_inv g z'
    have b3 : autNorm g⁻¹ (g • z' : ℍ) = (autNorm g z')⁻¹ := eq_inv_of_mul_eq_one_left b2
    rw [slashNorm, hm, a1, ← mul_assoc,
      ← Real.mul_rpow (autNorm_pos _ _).le (autNorm_pos _ _).le, mul_comm (autNorm τ _), ← b1, b3,
      Real.inv_rpow (autNorm_pos _ _).le, Real.rpow_neg (autNorm_pos _ _).le, inv_inv]
    try rfl
  have a3 : slashNorm f k τ (g • z' : ℍ) ≤ max M 0 :=
    (hC τ _ hg).trans ((hM ⟨_, rfl⟩).trans (le_max_left _ _))
  have hJ := autNorm_pos g z'
  have hm : 0 < min 1 z.im := lt_min one_pos hz
  have a4 : ‖f z‖ = autNorm g z' ^ (-k) * slashNorm f k τ (g • z' : ℍ) := by
    rw [a2, ← mul_assoc, ← Real.rpow_add hJ, neg_add_cancel, Real.rpow_zero, one_mul]
  rw [a4, mul_comm]
  have a5 : autNorm g z' ^ (-k) ≤ min 1 z.im ^ (-k) :=
    Real.rpow_le_rpow_of_nonpos hm (le_autNorm g z') (by linarith)
  exact mul_le_mul a3 a5 (Real.rpow_nonneg hJ.le _) (le_max_right _ _)

end QOU.MassTheory.McSpiritRolenModularResurgence
