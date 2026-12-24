import QOU.MathlibExt.RiemannRoch.Riemann

/-!
# Riemann–Roch: principal divisors

The divisor of a nonzero fractional ideal records its exponents; for `f ≠ 0` the divisor of
`f` is the pair of divisors of the principal ideals `f R₁` and `f R₂`. Multiplication by `f`
carries `L(D)` and `H¹(D)` isomorphically onto `L(D - (f))` and `H¹(D - (f))`; comparing Euler
characteristics shows that principal divisors have degree zero.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section divOf

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

/-- The divisor `-ord(I)` of a fractional ideal: `chartIdeal (divOf I) = I`. -/
noncomputable def divOf (I : FractionalIdeal R⁰ K) : HeightOneSpectrum R →₀ ℤ :=
  Finsupp.ofSupportFinite (fun v => -FractionalIdeal.count K v I) (by
    have := FractionalIdeal.finite_factors (K := K) I
    rw [Filter.eventually_cofinite] at this
    refine this.subset fun v hv => ?_
    simp only [Function.mem_support, ne_eq, neg_eq_zero] at hv
    exact hv)

theorem divOf_apply (I : FractionalIdeal R⁰ K) (v : HeightOneSpectrum R) :
    divOf I v = -FractionalIdeal.count K v I := rfl

theorem chartIdeal_divOf {I : FractionalIdeal R⁰ K} (hI : I ≠ 0) :
    chartIdeal (K := K) (divOf I) = I := by
  conv_rhs => rw [← FractionalIdeal.finprod_heightOneSpectrum_factorization' K hI]
  unfold chartIdeal Finsupp.prod
  rw [finprod_eq_prod_of_mulSupport_subset]
  · refine Finset.prod_congr rfl fun v _ => ?_
    rw [divOf_apply]; simp only [neg_neg]
  · intro v hv
    rw [Function.mem_mulSupport] at hv
    rw [Finset.mem_coe, Finsupp.mem_support_iff, divOf_apply, neg_ne_zero]
    intro h; rw [h, zpow_zero] at hv; exact hv rfl

end divOf

section principal

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

theorem chartIdeal_add_divOf (E : HeightOneSpectrum R →₀ ℤ) {f : K} (hf : f ≠ 0) :
    chartIdeal (K := K) (E + divOf (FractionalIdeal.spanSingleton R⁰ f)) =
      FractionalIdeal.spanSingleton R⁰ f * chartIdeal E := by
  rw [chartIdeal_add, chartIdeal_divOf (by simpa [FractionalIdeal.spanSingleton_eq_zero_iff]),
    mul_comm]

theorem mem_chartIdeal_add_divOf (E : HeightOneSpectrum R →₀ ℤ) {f : K} (hf : f ≠ 0) (x : K) :
    x ∈ chartIdeal (K := K) (E + divOf (FractionalIdeal.spanSingleton R⁰ f)) ↔
      f⁻¹ * x ∈ chartIdeal (K := K) E := by
  rw [chartIdeal_add_divOf E hf, FractionalIdeal.mem_singleton_mul]
  constructor
  · rintro ⟨z, hz, rfl⟩
    rwa [← mul_assoc, inv_mul_cancel₀ hf, one_mul]
  · intro h
    exact ⟨_, h, by rw [← mul_assoc, mul_inv_cancel₀ hf, one_mul]⟩

end principal

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]

variable (R₁ R₂) in
/-- The divisor of poles of `f`, `-(f)`: adding it to `D` lets `f · L(D)` in. -/
noncomputable def pdiv (f : F) : Divisor R₁ R₂ :=
  (divOf (FractionalIdeal.spanSingleton R₁⁰ f), divOf (FractionalIdeal.spanSingleton R₂⁰ f))

/-- Multiplication by `f ≠ 0`, as a `k`-linear automorphism of `F`. -/
noncomputable def mulEquiv' {f : F} (hf : f ≠ 0) : F ≃ₗ[k] F where
  toFun x := f * x
  invFun x := f⁻¹ * x
  map_add' x y := mul_add f x y
  map_smul' c x := by simp [Algebra.smul_def]; ring
  left_inv x := by simp [← mul_assoc, inv_mul_cancel₀ hf]
  right_inv x := by simp [← mul_assoc, mul_inv_cancel₀ hf]

theorem U₁_pdiv (D : Divisor R₁ R₂) {f : F} (hf : f ≠ 0) :
    U₁ k F (D + pdiv R₁ R₂ f) = (U₁ k F D).map (mulEquiv' (k := k) hf : F →ₗ[k] F) := by
  ext x
  simp only [U₁, pdiv, Prod.fst_add, Submodule.restrictScalars_mem, FractionalIdeal.mem_coe,
    mem_chartIdeal_add_divOf _ hf, Submodule.mem_map]
  constructor
  · intro h; exact ⟨_, h, by simp [mulEquiv', ← mul_assoc, mul_inv_cancel₀ hf]⟩
  · rintro ⟨y, hy, rfl⟩
    simpa [mulEquiv', ← mul_assoc, inv_mul_cancel₀ hf] using hy

theorem U₂_pdiv (D : Divisor R₁ R₂) {f : F} (hf : f ≠ 0) :
    U₂ k F (D + pdiv R₁ R₂ f) = (U₂ k F D).map (mulEquiv' (k := k) hf : F →ₗ[k] F) := by
  ext x
  simp only [U₂, pdiv, Prod.snd_add, Submodule.restrictScalars_mem, FractionalIdeal.mem_coe,
    mem_chartIdeal_add_divOf _ hf, Submodule.mem_map]
  constructor
  · intro h; exact ⟨_, h, by simp [mulEquiv', ← mul_assoc, mul_inv_cancel₀ hf]⟩
  · rintro ⟨y, hy, rfl⟩
    simpa [mulEquiv', ← mul_assoc, inv_mul_cancel₀ hf] using hy

theorem L_pdiv (D : Divisor R₁ R₂) {f : F} (hf : f ≠ 0) :
    L k F (D + pdiv R₁ R₂ f) = (L k F D).map (mulEquiv' (k := k) hf : F →ₗ[k] F) := by
  rw [L, L, U₁_pdiv D hf, U₂_pdiv D hf]
  exact (Submodule.map_inf _ (mulEquiv' (k := k) hf).injective).symm

theorem finrank_L_pdiv (D : Divisor R₁ R₂) {f : F} (hf : f ≠ 0) :
    Module.finrank k (L k F (D + pdiv R₁ R₂ f)) = Module.finrank k (L k F D) := by
  rw [L_pdiv D hf]
  exact ((mulEquiv' (k := k) hf).submoduleMap (L k F D)).finrank_eq.symm

/-- `H¹(D) ≅ H¹(D + (poles of f))`, by multiplication by `f`. -/
noncomputable def H1Equiv (D : Divisor R₁ R₂) {f : F} (hf : f ≠ 0) :
    H1 k F D ≃ₗ[k] H1 k F (D + pdiv R₁ R₂ f) :=
  Submodule.Quotient.equiv _ _ (mulEquiv' hf) (by
    rw [U₁_pdiv D hf, U₂_pdiv D hf, Submodule.map_sup]; rfl)

theorem deg_pdiv_of [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)] (c : ℤ) {f : F} (hf : f ≠ 0) (D : Divisor R₁ R₂)
    (h : EulerChar k F c D) (h' : EulerChar k F c (D + pdiv R₁ R₂ f)) :
    deg k (pdiv R₁ R₂ f) = 0 := by
  obtain ⟨_, _, e⟩ := h
  obtain ⟨_, _, e'⟩ := h'
  rw [finrank_L_pdiv D hf, ← (H1Equiv D hf).finrank_eq, e, deg_add] at e'
  omega

end RiemannRoch

namespace RiemannRoch

open Polynomial

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Principal divisors have degree zero.** -/
theorem deg_pdiv {f : F} (hf : f ≠ 0) : deg k (pdiv (chart₁ k F) (chart₂ k F) f) = 0 :=
  deg_pdiv_of _ hf 0 (riemann k F 0) (riemann k F _)

end RiemannRoch
