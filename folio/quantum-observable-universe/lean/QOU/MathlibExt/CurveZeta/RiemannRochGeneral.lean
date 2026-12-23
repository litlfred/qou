import QOU.MathlibExt.RiemannRoch.Main

/-!
# Riemann–Roch without a hypothesis on the constant field

`R16` assumes that `k` is algebraically closed in `F`. Here that hypothesis is dropped: for
every finite separable extension `F` of `k(x)` there is a divisor `W` with
`l(D) - l(W - D) = deg D + l(0) - h¹(0)` for every `D`. The constant field enters only through
`l(0) = dim L(0)`, its degree over `k`. The proofs of `R13`–`R15` go through once the vanishing
of `L(-mP)` is taken from `deg (f) = 0` instead of from `L(0) = k`.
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

theorem one_mem_L_zero' : (1 : F) ∈ L k F (0 : Divisor R₁ R₂) := by
  constructor
  · change (1 : F) ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₁ →₀ ℤ)
    simp only [chartIdeal, Finsupp.prod_zero_index]
    exact FractionalIdeal.one_mem_one _
  · change (1 : F) ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ)
    simp only [chartIdeal, Finsupp.prod_zero_index]
    exact FractionalIdeal.one_mem_one _

theorem le_sub_of_add_le' {D A W : Divisor R₁ R₂} (h : D + A ≤ W) : A ≤ W - D := by
  refine ⟨fun v => ?_, fun v => ?_⟩
  · have := h.1 v
    simp only [Prod.fst_add, Prod.fst_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
      Pi.sub_apply] at this ⊢
    omega
  · have := h.2 v
    simp only [Prod.snd_add, Prod.snd_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
      Pi.sub_apply] at this ⊢
    omega

/-- `x ∈ L(D)` says that `D + (x)` is effective. -/
theorem mem_L_iff {D : Divisor R₁ R₂} {x : F} (hx : x ≠ 0) :
    x ∈ L k F D ↔ pdiv R₁ R₂ x ≤ D :=
  ⟨fun h => ⟨(mem_chartIdeal_iff hx).1 h.1, (mem_chartIdeal_iff hx).1 h.2⟩,
    fun h => ⟨(mem_chartIdeal_iff hx).2 h.1, (mem_chartIdeal_iff hx).2 h.2⟩⟩

theorem mem_L_pdiv' {x : F} (hx : x ≠ 0) : x ∈ L k F (pdiv R₁ R₂ x) :=
  (mem_L_iff hx).2 le_rfl

variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem deg_mono {D D' : Divisor R₁ R₂} (h : D ≤ D') : deg k D ≤ deg k D' := by
  have h0 : (0 : Divisor R₁ R₂) ≤ D' - D :=
    ⟨fun v => sub_nonneg.2 (h.1 v), fun v => sub_nonneg.2 (h.2 v)⟩
  have h1 := deg_nonneg (k := k) h0
  have e := deg_add (k := k) (D' - D) D
  rw [sub_add_cancel] at e
  omega

/-- Principal divisors have degree zero, from the Euler characteristic. -/
theorem deg_pdiv' (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D) {f : F} (hf : f ≠ 0) :
    deg k (pdiv R₁ R₂ f) = 0 :=
  deg_pdiv_of c hf 0 (hχ _) (hχ _)

/-- A divisor of negative degree has no nonzero sections. -/
theorem L_eq_bot_of_deg_neg (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    {D : Divisor R₁ R₂} (hD : deg k D < 0) : L k F D = ⊥ := by
  rw [eq_bot_iff]
  intro f hf
  by_contra h0
  have := deg_mono (k := k) ((mem_L_iff h0).1 hf)
  rw [deg_pdiv' c hχ h0] at this
  omega

/-- The Weil differentials form a line over `F` (no hypothesis on constants). -/
theorem exists_mulDual_eq' (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁)
    {A₁ A₂ : Divisor R₁ R₂} {ω₁ ω₂ : Module.Dual k F} (h₁ : ω₁ ∈ Ω k F A₁)
    (h₂ : ω₂ ∈ Ω k F A₂) (hω₁ : ω₁ ≠ 0) : ∃ x : F, mulDual x ω₁ = ω₂ := by
  by_contra hne
  push_neg at hne
  set m : ℕ := (-3 * c - deg k A₁ - deg k A₂).toNat + 1 with hm
  set B : Divisor R₁ R₂ := (Finsupp.single P (m : ℤ), 0) with hB
  have hdegB : deg k B = (m : ℤ) * primeDeg k P := deg_single₁' P m
  have hP := one_le_primeDeg k P
  have hmB : (m : ℤ) ≤ deg k B := by rw [hdegB]; nlinarith
  obtain ⟨_, _, e₁⟩ := hχ (A₁ + B)
  obtain ⟨_, _, e₂⟩ := hχ (A₂ + B)
  obtain ⟨_, _, e₃⟩ := hχ (-B)
  haveI := finiteDimensional_Ω (k := k) (F := F) (-B)
  have hle := LinearMap.finrank_le_finrank_of_injective
    (pairMap_injective A₁ A₂ B h₁ h₂ hω₁ hne)
  rw [Module.finrank_prod, finrank_Ω] at hle
  rw [L_eq_bot_of_deg_neg c hχ (by rw [deg_neg]; omega), finrank_bot] at e₃
  rw [deg_add] at e₁ e₂
  rw [deg_neg] at e₃
  have hm' : (-3 * c - deg k A₁ - deg k A₂) < m := by rw [hm]; push_cast; omega
  omega

theorem exists_ne_zero_Ω' (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁) :
    ∃ (A : Divisor R₁ R₂) (ω : Module.Dual k F), ω ∈ Ω k F A ∧ ω ≠ 0 := by
  set m : ℕ := c.toNat + 1 with hm
  set A : Divisor R₁ R₂ := (Finsupp.single P (-(m : ℤ)), 0)
  have hdeg : deg k A = -(m : ℤ) * primeDeg k P := deg_single₁' P _
  have hP := one_le_primeDeg k P
  have hmA : deg k A ≤ -m := by rw [hdeg]; nlinarith
  obtain ⟨_, _, e⟩ := hχ A
  haveI := finiteDimensional_Ω (k := k) (F := F) A
  rw [L_eq_bot_of_deg_neg c hχ (by omega), finrank_bot] at e
  have hpos : 0 < Module.finrank k (Ω k F A) := by rw [finrank_Ω]; omega
  obtain ⟨ω, hω, hω0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (Submodule.one_le_finrank_iff.1 hpos)
  exact ⟨A, ω, hω, hω0⟩

theorem toΩ_bijective' (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁) {W : Divisor R₁ R₂} {ω : Module.Dual k F} (hω : ω ≠ 0)
    (hW : ∀ D : Divisor R₁ R₂, ω ∈ Ω k F D ↔ D ≤ W) (D : Divisor R₁ R₂) :
    Function.Bijective (toΩ ((hW W).2 le_rfl) D) := by
  refine ⟨(injective_iff_map_eq_zero _).2 fun x hx =>
    Subtype.ext (mulDual_eq_zero hω (congrArg Subtype.val hx)), fun ω' => ?_⟩
  by_cases h0 : (ω' : Module.Dual k F) = 0
  · exact ⟨0, Subtype.ext (by rw [map_zero]; exact h0.symm)⟩
  obtain ⟨x, hx⟩ := exists_mulDual_eq' c hχ P ((hW W).2 le_rfl) ω'.2 hω
  have hx0 : x ≠ 0 := by
    rintro rfl; apply h0; rw [← hx]; ext; simp [mulDual_apply]
  have hle := (hW _).1 (mem_Ω_add_pdiv hx0 (hx ▸ ω'.2))
  exact ⟨⟨x, L_mono (le_sub_of_add_le' hle) (mem_L_pdiv' hx0)⟩, Subtype.ext hx⟩

/-- **Riemann–Roch from the Euler characteristic**, with no hypothesis on `L(0)`. -/
theorem riemannRoch_of' (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁) :
    ∃ W : Divisor R₁ R₂, ∀ D : Divisor R₁ R₂,
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) = deg k D + c := by
  obtain ⟨A, ω, hA, hω⟩ := exists_ne_zero_Ω' c hχ P
  obtain ⟨W, hW⟩ := exists_canonical c hχ hA hω
  refine ⟨W, fun D => ?_⟩
  obtain ⟨_, _, e⟩ := hχ D
  rw [(LinearEquiv.ofBijective _ (toΩ_bijective' c hχ P hω hW D)).finrank_eq, finrank_Ω]
  exact e

end RiemannRoch
