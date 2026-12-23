import QOU.MathlibExt.RiemannRoch.DifferentialLine

/-!
# Riemann–Roch: the canonical divisor

A nonzero Weil differential `ω` has a largest divisor `W` with `ω ∈ Ω(W)`.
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
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem sum_nonneg_of {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    {E : HeightOneSpectrum R →₀ ℤ} (h : 0 ≤ E) :
    0 ≤ E.sum fun v n => n * (primeDeg k v : ℤ) :=
  Finset.sum_nonneg fun v _ => mul_nonneg (h v) (Int.natCast_nonneg _)

theorem sum_pos_of {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    {E : HeightOneSpectrum R →₀ ℤ} (h : 0 ≤ E) (hE : E ≠ 0) :
    0 < E.sum fun v n => n * (primeDeg k v : ℤ) := by
  obtain ⟨v, hv⟩ := Finsupp.ne_iff.1 hE
  have hv' : 0 < E v := lt_of_le_of_ne (h v) (Ne.symm (by simpa using hv))
  refine Finset.sum_pos' (fun w _ => mul_nonneg (h w) (Int.natCast_nonneg _))
    ⟨v, Finsupp.mem_support_iff.2 (ne_of_gt hv'), ?_⟩
  have := one_le_primeDeg k v
  exact mul_pos hv' (by exact_mod_cast this)

theorem deg_nonneg {E : Divisor R₁ R₂} (h : 0 ≤ E) : 0 ≤ deg k E :=
  add_nonneg (sum_nonneg_of h.1) (sum_nonneg_of h.2)

theorem deg_pos {E : Divisor R₁ R₂} (h : 0 ≤ E) (hE : E ≠ 0) : 0 < deg k E := by
  by_cases h1 : E.1 = 0
  · have h2 : E.2 ≠ 0 := fun h2 => hE (Prod.ext h1 h2)
    exact add_pos_of_nonneg_of_pos (sum_nonneg_of h.1) (sum_pos_of h.2 h2)
  · exact add_pos_of_pos_of_nonneg (sum_pos_of h.1 h1) (sum_nonneg_of h.2)

theorem U₁_sup (A A' : Divisor R₁ R₂) : U₁ k F (A ⊔ A') ≤ U₁ k F A ⊔ U₁ k F A' := by
  intro x hx
  change x ∈ chartIdeal (K := F) (A.1 ⊔ A'.1) at hx
  rw [chartIdeal_sup, ← FractionalIdeal.mem_coe, FractionalIdeal.coe_sup] at hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
  exact Submodule.add_mem_sup ha hb

theorem U₂_sup (A A' : Divisor R₁ R₂) : U₂ k F (A ⊔ A') ≤ U₂ k F A ⊔ U₂ k F A' := by
  intro x hx
  change x ∈ chartIdeal (K := F) (A.2 ⊔ A'.2) at hx
  rw [chartIdeal_sup, ← FractionalIdeal.mem_coe, FractionalIdeal.coe_sup] at hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
  exact Submodule.add_mem_sup ha hb

theorem mem_Ω_sup {A A' : Divisor R₁ R₂} {ω : Module.Dual k F} (h : ω ∈ Ω k F A)
    (h' : ω ∈ Ω k F A') : ω ∈ Ω k F (A ⊔ A') := by
  rw [mem_Ω_iff] at h h' ⊢
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 (U₁_sup A A' hy)
    rw [map_add, h.1 a ha, h'.1 b hb, add_zero]
  · obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 (U₂_sup A A' hy)
    rw [map_add, h.2 a ha, h'.2 b hb, add_zero]

/-- The map `x ↦ x ω` from `L(A)` into `Ω(0)`. -/
noncomputable def toΩ0 {A : Divisor R₁ R₂} {ω : Module.Dual k F} (h : ω ∈ Ω k F A) :
    L k F A →ₗ[k] Ω k F (0 : Divisor R₁ R₂) where
  toFun x := ⟨mulDual x.1 ω, by simpa using mulDual_mem_Ω x.2 h⟩
  map_add' x y := by ext1; simp [mulDual_add]
  map_smul' a x := by ext1; simp [mulDual_smul]

theorem finiteDimensional_Ω (A : Divisor R₁ R₂) [FiniteDimensional k (H1 k F A)] :
    FiniteDimensional k (Ω k F A) := by
  rw [Ω]
  exact LinearEquiv.finiteDimensional (Submodule.dualQuotEquivDualAnnihilator _)

/-- Divisors carrying a nonzero differential have bounded degree. -/
theorem deg_le_of_mem_Ω (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    {A : Divisor R₁ R₂} {ω : Module.Dual k F} (h : ω ∈ Ω k F A) (hω : ω ≠ 0) :
    deg k A ≤ Module.finrank k (H1 k F (0 : Divisor R₁ R₂)) - c := by
  obtain ⟨_, _, e⟩ := hχ A
  obtain ⟨_, _, _⟩ := hχ (0 : Divisor R₁ R₂)
  haveI := finiteDimensional_Ω (k := k) (F := F) (0 : Divisor R₁ R₂)
  have hinj : Function.Injective (toΩ0 h) := by
    refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    have : mulDual x.1 ω = 0 := congrArg Subtype.val hx
    exact Subtype.ext (mulDual_eq_zero hω this)
  have hle := LinearMap.finrank_le_finrank_of_injective hinj
  rw [finrank_Ω] at hle
  omega

/-- **The canonical divisor of a nonzero Weil differential.** -/
theorem exists_canonical (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    {A : Divisor R₁ R₂} {ω : Module.Dual k F} (h : ω ∈ Ω k F A) (hω : ω ≠ 0) :
    ∃ W : Divisor R₁ R₂, ∀ D : Divisor R₁ R₂, ω ∈ Ω k F D ↔ D ≤ W := by
  obtain ⟨d, ⟨W, hW, rfl⟩, hmax⟩ := Int.exists_greatest_of_bdd
    (P := fun z => ∃ D : Divisor R₁ R₂, ω ∈ Ω k F D ∧ deg k D = z)
    ⟨_, fun z ⟨D, hD, hz⟩ => hz ▸ deg_le_of_mem_Ω c hχ hD hω⟩ ⟨_, A, h, rfl⟩
  refine ⟨W, fun D => ⟨fun hD => ?_, fun hD => Ω_anti hD hW⟩⟩
  by_contra hne
  have hs := hmax _ ⟨_, mem_Ω_sup hW hD, rfl⟩
  have h0 : 0 ≤ W ⊔ D - W := by
    constructor <;> intro v <;> simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_sup,
      Prod.snd_sup, Prod.fst_zero, Prod.snd_zero, Finsupp.coe_sub, Finsupp.coe_zero,
      Pi.sub_apply, Pi.zero_apply, Finsupp.sup_apply] <;> omega
  have h1 : W ⊔ D - W ≠ 0 := by
    intro h1
    rw [sub_eq_zero] at h1
    exact hne (h1 ▸ le_sup_right)
  have := deg_pos (k := k) h0 h1
  have e := deg_add (k := k) (W ⊔ D - W) W
  rw [sub_add_cancel] at e
  omega

end RiemannRoch
