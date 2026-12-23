import QOU.MathlibExt.RiemannRoch.WeilDifferential

/-!
# Riemann–Roch: the Weil differentials form a line over `F`

If `ω₁ ≠ 0` and `ω₂` are Weil differentials, then `ω₂ = x • ω₁` for some `x ∈ F`. Otherwise
`(x₁, x₂) ↦ x₁ • ω₁ + x₂ • ω₂` embeds `L(A₁ + B) × L(A₂ + B)` into `Ω(-B)`, and for
`B = m P` with `m` large Riemann's theorem makes the left side too big.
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

/-- The pair map `(x₁, x₂) ↦ x₁ • ω₁ + x₂ • ω₂` into `Ω(-B)`. -/
noncomputable def pairMap (A₁ A₂ B : Divisor R₁ R₂) {ω₁ ω₂ : Module.Dual k F}
    (h₁ : ω₁ ∈ Ω k F A₁) (h₂ : ω₂ ∈ Ω k F A₂) :
    (L k F (A₁ + B) × L k F (A₂ + B)) →ₗ[k] Ω k F (-B) where
  toFun p := ⟨mulDual p.1.1 ω₁ + mulDual p.2.1 ω₂, by
    refine Submodule.add_mem _ ?_ ?_
    · have := mulDual_mem_Ω p.1.2 h₁; rwa [sub_add_cancel_left] at this
    · have := mulDual_mem_Ω p.2.2 h₂; rwa [sub_add_cancel_left] at this⟩
  map_add' p q := by
    ext1; simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, mulDual_add]; abel
  map_smul' a p := by
    ext1; simp only [Prod.smul_fst, Prod.smul_snd, SetLike.val_smul, mulDual_smul,
      RingHom.id_apply, smul_add]

theorem pairMap_injective (A₁ A₂ B : Divisor R₁ R₂) {ω₁ ω₂ : Module.Dual k F}
    (h₁ : ω₁ ∈ Ω k F A₁) (h₂ : ω₂ ∈ Ω k F A₂) (hω₁ : ω₁ ≠ 0)
    (hne : ∀ x : F, mulDual x ω₁ ≠ ω₂) : Function.Injective (pairMap A₁ A₂ B h₁ h₂) := by
  refine (injective_iff_map_eq_zero _).2 ?_
  rintro ⟨⟨x₁, hx₁⟩, ⟨x₂, hx₂⟩⟩ hp
  have h : mulDual x₁ ω₁ + mulDual x₂ ω₂ = 0 := congrArg Subtype.val hp
  have hx₂0 : x₂ = 0 := by
    by_contra hx₂0
    apply hne (-(x₁ * x₂⁻¹))
    have e : mulDual x₂⁻¹ (mulDual x₂ ω₂) = ω₂ := by
      rw [mulDual_mulDual, mul_inv_cancel₀ hx₂0, mulDual_one]
    rw [← e, eq_neg_of_add_eq_zero_right h, map_neg, mulDual_mulDual]
    ext z; simp [mulDual_apply, neg_mul]
  subst hx₂0
  have : mulDual x₁ ω₁ = 0 := by simpa [show mulDual (0 : F) ω₂ = 0 by ext; simp [mulDual_apply]]
    using h
  have hx₁0 := mulDual_eq_zero hω₁ this
  subst hx₁0
  rfl

theorem deg_single₁' (P : HeightOneSpectrum R₁) (n : ℤ) :
    deg k ((Finsupp.single P n, 0) : Divisor R₁ R₂) = n * primeDeg k P := by
  simp [deg]

theorem deg_neg (D : Divisor R₁ R₂) : deg k (-D) = -deg k D := by
  have := deg_add (k := k) D (-D)
  rw [add_neg_cancel, show deg k (0 : Divisor R₁ R₂) = 0 by simp [deg]] at this
  omega

/-- **The Weil differentials form a line over `F`.** -/
theorem exists_mulDual_eq (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    {A₁ A₂ : Divisor R₁ R₂} {ω₁ ω₂ : Module.Dual k F} (h₁ : ω₁ ∈ Ω k F A₁)
    (h₂ : ω₂ ∈ Ω k F A₂) (hω₁ : ω₁ ≠ 0) : ∃ x : F, mulDual x ω₁ = ω₂ := by
  by_contra hne
  push_neg at hne
  set m : ℕ := (-3 * c - deg k A₁ - deg k A₂).toNat + 1 with hm
  set B : Divisor R₁ R₂ := (Finsupp.single P (m : ℤ), 0) with hB
  obtain ⟨_, _, e₁⟩ := hχ (A₁ + B)
  obtain ⟨_, _, e₂⟩ := hχ (A₂ + B)
  obtain ⟨_, _, e₃⟩ := hχ (-B)
  haveI : FiniteDimensional k (Ω k F (-B)) := by
    rw [Ω]
    exact LinearEquiv.finiteDimensional (Submodule.dualQuotEquivDualAnnihilator _)
  have hinj := pairMap_injective A₁ A₂ B h₁ h₂ hω₁ hne
  have hle := LinearMap.finrank_le_finrank_of_injective hinj
  rw [Module.finrank_prod, finrank_Ω] at hle
  have hnegB : -B = (Finsupp.single P (-(m : ℤ)), 0) := by
    rw [hB, Prod.neg_mk, Finsupp.single_neg, neg_zero]
  have hL : Module.finrank k (L k F (-B)) = 0 := by
    rw [hnegB, L_neg_eq_bot hL0 P (by omega)]; exact finrank_bot k F
  rw [hL] at e₃
  rw [deg_add] at e₁ e₂
  rw [deg_neg] at e₃
  have hdegB : deg k B = (m : ℤ) * primeDeg k P := deg_single₁' P m
  have hP := one_le_primeDeg k P
  have hmB : (m : ℤ) ≤ deg k B := by
    rw [hdegB]; nlinarith
  have hm' : (-3 * c - deg k A₁ - deg k A₂) < m := by
    rw [hm]; push_cast; omega
  omega

end RiemannRoch
