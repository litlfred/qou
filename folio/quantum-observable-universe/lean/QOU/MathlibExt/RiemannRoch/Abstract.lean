import QOU.MathlibExt.RiemannRoch.CanonicalDivisor

/-!
# The Riemann–Roch theorem (abstract form)

Given Riemann's theorem `l(D) - h¹(D) = deg D + c` for every divisor, `L(0) = k`, and a place
`P`, there is a divisor `W` with `l(D) - l(W - D) = deg D + c` for every `D`, and
`deg W = -2c`, `l(W) = 1 - c`.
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

/-- Some divisor carries a nonzero Weil differential. -/
theorem exists_ne_zero_Ω (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁) :
    ∃ (A : Divisor R₁ R₂) (ω : Module.Dual k F), ω ∈ Ω k F A ∧ ω ≠ 0 := by
  set m : ℕ := (c.toNat) + 1 with hm
  set A : Divisor R₁ R₂ := (Finsupp.single P (-(m : ℤ)), 0)
  obtain ⟨_, _, e⟩ := hχ A
  haveI := finiteDimensional_Ω (k := k) (F := F) A
  rw [L_neg_eq_bot hL0 P (by omega), finrank_bot, deg_single₁'] at e
  have hP := one_le_primeDeg k P
  have hpos : 0 < Module.finrank k (Ω k F A) := by
    rw [finrank_Ω]
    have : (m : ℤ) ≤ m * primeDeg k P := by nlinarith
    have hn : (-(m : ℤ)) * primeDeg k P = -(m * primeDeg k P) := neg_mul _ _
    have hc : c < m := by rw [hm]; push_cast; omega
    omega
  obtain ⟨ω, hω, hω0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (Submodule.one_le_finrank_iff.1 hpos)
  exact ⟨A, ω, hω, hω0⟩

theorem one_mem_L_zero (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) :
    (1 : F) ∈ L k F (0 : Divisor R₁ R₂) := by
  rw [hL0]; exact Submodule.mem_span_singleton_self 1

theorem mem_L_pdiv (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) {x : F}
    (hx : x ≠ 0) : x ∈ L k F (pdiv R₁ R₂ x) := by
  have := L_pdiv (k := k) (0 : Divisor R₁ R₂) hx
  rw [zero_add] at this
  rw [this]
  exact ⟨1, one_mem_L_zero hL0, by simp [mulEquiv']⟩

theorem mem_Ω_add_pdiv {D : Divisor R₁ R₂} {x : F} (hx : x ≠ 0) {ω : Module.Dual k F}
    (h : mulDual x ω ∈ Ω k F D) : ω ∈ Ω k F (D + pdiv R₁ R₂ x) := by
  rw [mem_Ω_iff] at h ⊢
  rw [U₁_pdiv D hx, U₂_pdiv D hx]
  refine ⟨?_, ?_⟩ <;> rintro _ ⟨z, hz, rfl⟩
  · exact h.1 z hz
  · exact h.2 z hz

/-- The map `x ↦ x ω` from `L(W - D)` into `Ω(D)`. -/
noncomputable def toΩ {W : Divisor R₁ R₂} {ω : Module.Dual k F} (hW : ω ∈ Ω k F W)
    (D : Divisor R₁ R₂) : L k F (W - D) →ₗ[k] Ω k F D where
  toFun x := ⟨mulDual x.1 ω, by simpa using mulDual_mem_Ω x.2 hW⟩
  map_add' x y := by ext1; simp [mulDual_add]
  map_smul' a x := by ext1; simp [mulDual_smul]

theorem toΩ_bijective (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    {W : Divisor R₁ R₂} {ω : Module.Dual k F} (hω : ω ≠ 0)
    (hW : ∀ D : Divisor R₁ R₂, ω ∈ Ω k F D ↔ D ≤ W) (D : Divisor R₁ R₂) :
    Function.Bijective (toΩ ((hW W).2 le_rfl) D) := by
  refine ⟨(injective_iff_map_eq_zero _).2 fun x hx => ?_, fun ω' => ?_⟩
  · exact Subtype.ext (mulDual_eq_zero hω (congrArg Subtype.val hx))
  by_cases h0 : (ω' : Module.Dual k F) = 0
  · exact ⟨0, Subtype.ext (by rw [map_zero]; exact h0.symm)⟩
  obtain ⟨x, hx⟩ := exists_mulDual_eq c hχ hL0 P ((hW W).2 le_rfl) ω'.2 hω
  have hx0 : x ≠ 0 := by
    rintro rfl; apply h0; rw [← hx]; ext; simp [mulDual_apply]
  have hle := (hW _).1 (mem_Ω_add_pdiv hx0 (hx ▸ ω'.2))
  have hxL : x ∈ L k F (W - D) := by
    refine L_mono ?_ (mem_L_pdiv hL0 hx0)
    constructor <;> intro v
    · have := hle.1 v
      simp only [Prod.fst_add, Prod.fst_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
        Pi.sub_apply] at this ⊢
      omega
    · have := hle.2 v
      simp only [Prod.snd_add, Prod.snd_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
        Pi.sub_apply] at this ⊢
      omega
  exact ⟨⟨x, hxL⟩, Subtype.ext hx⟩

/-- **The Riemann–Roch theorem**, from Riemann's theorem and `L(0) = k`. -/
theorem riemannRoch_of (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁) :
    ∃ W : Divisor R₁ R₂, (∀ D : Divisor R₁ R₂,
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) = deg k D + c) ∧
      deg k W = -2 * c ∧ (Module.finrank k (L k F W) : ℤ) = 1 - c := by
  obtain ⟨A, ω, hA, hω⟩ := exists_ne_zero_Ω c hχ hL0 P
  obtain ⟨W, hW⟩ := exists_canonical c hχ hA hω
  have key : ∀ D : Divisor R₁ R₂,
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) = deg k D + c := by
    intro D
    obtain ⟨_, _, e⟩ := hχ D
    rw [(LinearEquiv.ofBijective _ (toΩ_bijective c hχ hL0 P hω hW D)).finrank_eq,
      finrank_Ω]
    exact e
  have hl0 : Module.finrank k (L k F (0 : Divisor R₁ R₂)) = 1 := by
    rw [hL0, finrank_span_singleton one_ne_zero]
  have e0 := key 0
  have eW := key W
  rw [sub_zero, hl0] at e0
  rw [sub_self, hl0] at eW
  have : deg k (0 : Divisor R₁ R₂) = 0 := by simp [deg]
  refine ⟨W, key, by omega, by omega⟩

end RiemannRoch
