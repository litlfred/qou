import QOU.MathlibExt.WeilLowerBound.Transport

/-!
# The twisted count is at most `q + (2g + 1) q₀`

Bombieri's twisted bound (`bombieri_twisted`) applied with `τ = σ` for a `k`-automorphism `σ`
of `F` that preserves both charts: the places at which `σ` acts as the `q`-th power map,
counted with their degrees, number at most `q + (2g + 1) q₀`, `q = q₀²`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] [Fintype k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

omit [Fintype k] in
/-- A ring automorphism of a chart induced by a `k`-automorphism of `F` is `k`-linear. -/
theorem chart_map_algebraMap {R : Type*} [CommRing R] [Algebra R F] [IsFractionRing R F]
    [Algebra k R] [IsScalarTower k R F] (σ : F ≃ₐ[k] F) (φ : R ≃+* R)
    (hφ : ∀ r, algebraMap R F (φ r) = σ (algebraMap R F r)) (c : k) :
    φ (algebraMap k R c) = algebraMap k R c := by
  apply IsFractionRing.injective R F
  rw [hφ, ← IsScalarTower.algebraMap_apply, AlgEquiv.commutes, IsScalarTower.algebraMap_apply k R F]

omit [Fintype k] in
theorem primeDeg_pushPlace' {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] [Algebra k R] [IsScalarTower k R F] (σ : F ≃ₐ[k] F) (φ : R ≃+* R)
    (hφ : ∀ r, algebraMap R F (φ r) = σ (algebraMap R F r)) (v : HeightOneSpectrum R) :
    primeDeg k (pushPlace φ v) = primeDeg k v :=
  primeDeg_pushPlace k φ (chart_map_algebraMap σ φ hφ) v

omit [Fintype k] [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)] in
/-- `σ` carries `L(j P)` into `L(j σ(P))`. -/
theorem map_mem_L_pt (σ : F ≃ₐ[k] F) (φ₁ : R₁ ≃+* R₁) (φ₂ : R₂ ≃+* R₂)
    (hφ₁ : ∀ r, algebraMap R₁ F (φ₁ r) = σ (algebraMap R₁ F r))
    (hφ₂ : ∀ r, algebraMap R₂ F (φ₂ r) = σ (algebraMap R₂ F r))
    (P : HeightOneSpectrum R₁) (j : ℕ) {y : F} (hy : y ∈ L k F (pt R₂ P j)) :
    σ y ∈ L k F (pt R₂ (pushPlace φ₁ P) j) := by
  obtain ⟨h1, h2⟩ := hy
  refine ⟨?_, ?_⟩
  · exact map_mem_chartIdeal_single σ.toRingEquiv φ₁ hφ₁ P j h1
  · change σ y ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ)
    change y ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ) at h2
    rw [chartIdeal_zero'] at h2 ⊢
    exact map_mem_one σ.toRingEquiv φ₂ hφ₂ h2

/-- **The twisted count.** Let `σ` be a `k`-automorphism of `F` preserving both charts, and
`S₁`, `S₂` finite sets of places at which `σ` acts as the `q₀²`-th power map. Then their
degrees add up to at most `q₀² + (2g + 1) q₀`. -/
theorem twisted_count_le [DecidableEq (HeightOneSpectrum R₁)]
    [DecidableEq (HeightOneSpectrum R₂)] (g : ℕ)
    (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) (σ : F ≃ₐ[k] F)
    (φ₁ : R₁ ≃+* R₁) (φ₂ : R₂ ≃+* R₂)
    (hφ₁ : ∀ r, algebraMap R₁ F (φ₁ r) = σ (algebraMap R₁ F r))
    (hφ₂ : ∀ r, algebraMap R₂ F (φ₂ r) = σ (algebraMap R₂ F r))
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂))
    (hS₁ : ∀ v ∈ S₁, ∀ z : R₁, φ₁ z - z ^ (q₀ ^ 2) ∈ v.asIdeal)
    (hS₂ : ∀ w ∈ S₂, ∀ z : R₂, φ₂ z - z ^ (q₀ ^ 2) ∈ w.asIdeal) :
    (∑ v ∈ S₁, (primeDeg k v : ℤ)) + (∑ w ∈ S₂, (primeDeg k w : ℤ)) ≤
      q₀ ^ 2 + (2 * g + 1) * q₀ := by
  set n : ℕ := q₀ + 2 * g
  have hB'deg : deg k (pt R₂ (pushPlace φ₁ P₀) (n : ℤ)) = (n : ℕ) := by
    rw [deg_pt _ ((primeDeg_pushPlace' σ φ₁ hφ₁ P₀).trans hP₀)]
  have key := bombieri_twisted g hχ hL0 P₀ hP₀ q₀ hq₀ hfrob σ.toLinearMap
    (pt R₂ (pushPlace φ₁ P₀) (n : ℤ)) hB'deg
    (fun y hy => map_mem_L_pt σ φ₁ φ₂ hφ₁ hφ₂ P₀ n hy) (S₁.erase P₀) S₂
    (Finset.notMem_erase P₀ S₁)
    (fun v hv y hy h0 => by
      have hvP : v ≠ P₀ := Finset.ne_of_mem_erase hv
      exact one_le_ord_frob σ.toRingEquiv φ₁ hφ₁ v (hS₁ v (Finset.mem_of_mem_erase hv))
        (E := Finsupp.single P₀ (n : ℤ)) (Finsupp.single_nonneg.2 (by positivity))
        (Finsupp.single_eq_of_ne hvP) hy.1 h0)
    (fun w hw y hy h0 => by
      have h2 : y ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ) := hy.2
      exact one_le_ord_frob σ.toRingEquiv φ₂ hφ₂ w (hS₂ w hw) le_rfl rfl h2 h0)
  have hsum : (∑ v ∈ S₁, (primeDeg k v : ℤ)) ≤ (∑ v ∈ S₁.erase P₀, (primeDeg k v : ℤ)) + 1 := by
    by_cases hP : P₀ ∈ S₁
    · rw [← Finset.sum_erase_add _ _ hP, hP₀]; push_cast; rfl
    · rw [Finset.erase_eq_of_notMem hP]; omega
  linarith

end RiemannRoch
