import QOU.MathlibExt.RiemannRoch.DivisorOrder

/-!
# Riemann–Roch: Weil differentials

A Weil differential is a `k`-linear form `ω : F → k` that vanishes on `I₁(A) + I₂(A)` for some
divisor `A`; those for a fixed `A` form `Ω(A)`, the dual of `H¹(A)`. `F` acts by
`(x • ω)(y) = ω (x y)`, and `x ∈ L(E)`, `ω ∈ Ω(A)` give `x • ω ∈ Ω(A - E)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]

variable (k F) in
/-- The Weil differentials vanishing on `I₁(A) + I₂(A)`. -/
noncomputable def Ω (A : Divisor R₁ R₂) : Submodule k (Module.Dual k F) :=
  (U₁ k F A ⊔ U₂ k F A).dualAnnihilator

/-- `(x • ω)(y) = ω (x y)`. -/
noncomputable def mulDual (x : F) : Module.Dual k F →ₗ[k] Module.Dual k F where
  toFun ω := ω ∘ₗ (LinearMap.mulLeft k x)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem mulDual_apply (x : F) (ω : Module.Dual k F) (y : F) : mulDual x ω y = ω (x * y) := rfl

theorem Ω_anti {A A' : Divisor R₁ R₂} (h : A' ≤ A) : Ω k F A ≤ Ω k F A' := by
  refine Submodule.dualAnnihilator_anti (sup_le_sup ?_ ?_)
  · intro x hx; exact chartIdeal_le_iff.2 h.1 hx
  · intro x hx; exact chartIdeal_le_iff.2 h.2 hx

theorem mem_Ω_iff {A : Divisor R₁ R₂} {ω : Module.Dual k F} :
    ω ∈ Ω k F A ↔ (∀ y ∈ U₁ k F A, ω y = 0) ∧ ∀ y ∈ U₂ k F A, ω y = 0 := by
  rw [Ω, Submodule.mem_dualAnnihilator]
  constructor
  · intro h; exact ⟨fun y hy => h y (Submodule.mem_sup_left hy),
      fun y hy => h y (Submodule.mem_sup_right hy)⟩
  · rintro ⟨h1, h2⟩ y hy
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hy
    rw [map_add, h1 a ha, h2 b hb, add_zero]

theorem mulDual_mem_Ω {E A : Divisor R₁ R₂} {x : F} (hx : x ∈ L k F E) {ω : Module.Dual k F}
    (hω : ω ∈ Ω k F A) : mulDual x ω ∈ Ω k F (A - E) := by
  rw [mem_Ω_iff] at hω ⊢
  refine ⟨fun y hy => hω.1 _ ?_, fun y hy => hω.2 _ ?_⟩
  · have : chartIdeal (K := F) E.1 * chartIdeal (A - E).1 = chartIdeal A.1 := by
      rw [← chartIdeal_add]; congr 1; simp
    change x * y ∈ chartIdeal (K := F) A.1
    rw [← this]; exact FractionalIdeal.mul_mem_mul hx.1 hy
  · have : chartIdeal (K := F) E.2 * chartIdeal (A - E).2 = chartIdeal A.2 := by
      rw [← chartIdeal_add]; congr 1; simp
    change x * y ∈ chartIdeal (K := F) A.2
    rw [← this]; exact FractionalIdeal.mul_mem_mul hx.2 hy

theorem mulDual_eq_zero {x : F} {ω : Module.Dual k F} (hω : ω ≠ 0) (h : mulDual x ω = 0) :
    x = 0 := by
  by_contra hx
  apply hω
  ext y
  have := LinearMap.congr_fun h (x⁻¹ * y)
  rwa [mulDual_apply, ← mul_assoc, mul_inv_cancel₀ hx, one_mul] at this

theorem finrank_Ω (A : Divisor R₁ R₂) [FiniteDimensional k (H1 k F A)] :
    Module.finrank k (Ω k F A) = Module.finrank k (H1 k F A) := by
  rw [Ω, ← (Submodule.dualQuotEquivDualAnnihilator _).finrank_eq, Subspace.dual_finrank_eq]

theorem mulDual_add (x y : F) (ω : Module.Dual k F) :
    mulDual (x + y) ω = mulDual x ω + mulDual y ω := by
  ext z; simp [mulDual_apply, add_mul]

theorem mulDual_smul (a : k) (x : F) (ω : Module.Dual k F) :
    mulDual (a • x) ω = a • mulDual x ω := by
  ext z
  simp only [mulDual_apply, LinearMap.smul_apply, smul_eq_mul, smul_mul_assoc, map_smul]

theorem mulDual_mulDual (a b : F) (ω : Module.Dual k F) :
    mulDual a (mulDual b ω) = mulDual (b * a) ω := by
  ext z; simp [mulDual_apply, mul_assoc]

theorem mulDual_one (ω : Module.Dual k F) : mulDual (1 : F) ω = ω := by
  ext z; simp [mulDual_apply]

theorem U₁_mono {D D' : Divisor R₁ R₂} (h : D ≤ D') : U₁ k F D ≤ U₁ k F D' :=
  fun _ hx => chartIdeal_le_iff.2 h.1 hx

theorem U₂_mono {D D' : Divisor R₁ R₂} (h : D ≤ D') : U₂ k F D ≤ U₂ k F D' :=
  fun _ hx => chartIdeal_le_iff.2 h.2 hx

theorem L_mono {D D' : Divisor R₁ R₂} (h : D ≤ D') : L k F D ≤ L k F D' :=
  inf_le_inf (U₁_mono h) (U₂_mono h)

/-- No nonzero constant vanishes at a place. -/
theorem L_neg_eq_bot (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1})
    (P : HeightOneSpectrum R₁) {m : ℕ} (hm : 1 ≤ m) :
    L k F ((Finsupp.single P (-(m : ℤ)), 0) : Divisor R₁ R₂) = ⊥ := by
  rw [eq_bot_iff]
  intro f hf
  have h0 : ((Finsupp.single P (-(m : ℤ)), 0) : Divisor R₁ R₂) ≤ 0 := by
    show ((_, _) : Divisor R₁ R₂) ≤ (0, 0)
    refine Prod.mk_le_mk.2 ⟨fun v => ?_, le_rfl⟩
    rcases eq_or_ne P v with rfl | h
    · simp only [Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply]; omega
    · simp [Finsupp.single_eq_of_ne' h]
  have hf0 := L_mono h0 hf
  rw [hL0, Submodule.mem_span_singleton] at hf0
  obtain ⟨a, rfl⟩ := hf0
  rw [Submodule.mem_bot]
  by_cases ha : a = 0
  · simp [ha]
  exfalso
  have h1 : (1 : F) ∈ U₁ k F ((Finsupp.single P (-1 : ℤ), 0) : Divisor R₁ R₂) := by
    have hle : ((Finsupp.single P (-(m : ℤ)), 0) : Divisor R₁ R₂) ≤ (Finsupp.single P (-1), 0) := by
      refine ⟨fun v => ?_, le_rfl⟩
      rcases eq_or_ne P v with rfl | h
      · simp only [Finsupp.single_eq_same]; omega
      · simp [Finsupp.single_eq_of_ne' h]
    have := U₁_mono hle hf.1
    have := (U₁ k F ((Finsupp.single P (-1 : ℤ), 0) : Divisor R₁ R₂)).smul_mem a⁻¹ this
    rwa [smul_smul, inv_mul_cancel₀ ha, one_smul] at this
  change (1 : F) ∈ chartIdeal (K := F) (Finsupp.single P (-1 : ℤ)) at h1
  rw [chartIdeal_single, neg_neg, zpow_one, FractionalIdeal.mem_coeIdeal] at h1
  obtain ⟨r, hr, hr1⟩ := h1
  rw [← (algebraMap R₁ F).map_one] at hr1
  rw [IsFractionRing.injective R₁ F hr1] at hr
  exact P.isPrime.ne_top ((Ideal.eq_top_iff_one _).2 hr)

end RiemannRoch
