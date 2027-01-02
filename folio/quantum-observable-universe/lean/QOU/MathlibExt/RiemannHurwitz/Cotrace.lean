import QOU.MathlibExt.RiemannHurwitz.TraceDual
import QOU.MathlibExt.RiemannRoch.CanonicalDivisor

/-!
# The cotrace of a Weil differential

Let `E / F` be a finite separable extension, `F` with the two charts `R₁, R₂` of the Riemann–Roch
framework and `E` with their integral closures `S₁, S₂`. For a Weil differential `ω` of `F`,
`ω ∘ Tr_{E/F}` is a Weil differential of `E` (`cotrace`). If `W` is the divisor of `ω`, the divisor
of its cotrace is `conorm W + 𝔇`, `𝔇` the divisor of the different (`cotrace_mem_Ω_iff`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain FractionalIdeal IsLocalization
open scoped nonZeroDivisors

namespace RiemannRoch

section fractional

variable {A K L B : Type*} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B]
  [Algebra A B] [NoZeroSMulDivisors A B] [Field K] [Field L] [Algebra A K] [IsFractionRing A K]
  [Algebra B L] [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L]
  [IsScalarTower A K L] [FiniteDimensional K L] [Algebra.IsSeparable K L] [IsIntegralClosure B A L]

variable (A K) in
/-- The traces of a fractional ideal of `B`, as an `A`-submodule of `K`. -/
noncomputable def traceImage (J : FractionalIdeal B⁰ L) : Submodule A K :=
  ((J : Submodule B L).restrictScalars A).map ((Algebra.trace K L).restrictScalars A)

theorem isFractional_traceImage (J : FractionalIdeal B⁰ L) : IsFractional A⁰ (traceImage A K J) := by
  obtain ⟨b, hb, hJ⟩ := J.isFractional
  have hb0 : algebraMap B L b ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective B L)).2 (nonZeroDivisors.ne_zero hb)
  have hz : IsAlgebraic A (algebraMap B L b)⁻¹ :=
    (IsFractionRing.isAlgebraic_iff A K L).2 (Algebra.IsAlgebraic.isAlgebraic _)
  obtain ⟨a, ha, hint⟩ := hz.exists_integral_multiple
  obtain ⟨c, hc⟩ := (IsIntegralClosure.isIntegral_iff (A := B)).1 hint
  refine ⟨a, mem_nonZeroDivisors_of_ne_zero ha, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨d, hd⟩ := hJ y hy
  have hay : a • y = algebraMap B L (c * d) := by
    rw [map_mul, hc, hd, Algebra.smul_def b y, smul_mul_assoc, ← mul_assoc, inv_mul_cancel₀ hb0,
      one_mul]
  have htr : IsIntegral A (Algebra.trace K L (a • y)) := by
    rw [hay]
    exact Algebra.isIntegral_trace (IsIntegralClosure.isIntegral A L (c * d)).algebraMap
  obtain ⟨t, ht⟩ := IsIntegrallyClosed.isIntegral_iff.1 htr
  refine ⟨t, ?_⟩
  rw [ht]
  change _ = a • Algebra.trace K L y
  rw [← LinearMap.map_smul_of_tower]

end fractional

section framework

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra F E] [IsScalarTower k F E]
  [FiniteDimensional F E] [Algebra.IsSeparable F E]
variable {S₁ : Type*} [CommRing S₁] [IsDedekindDomain S₁] [Algebra S₁ E] [IsFractionRing S₁ E]
  [Algebra k S₁] [IsScalarTower k S₁ E] [Algebra R₁ S₁] [Algebra R₁ E] [IsScalarTower R₁ S₁ E]
  [IsScalarTower R₁ F E] [NoZeroSMulDivisors R₁ S₁] [IsIntegralClosure S₁ R₁ E]
variable {S₂ : Type*} [CommRing S₂] [IsDedekindDomain S₂] [Algebra S₂ E] [IsFractionRing S₂ E]
  [Algebra k S₂] [IsScalarTower k S₂ E] [Algebra R₂ S₂] [Algebra R₂ E] [IsScalarTower R₂ S₂ E]
  [IsScalarTower R₂ F E] [NoZeroSMulDivisors R₂ S₂] [IsIntegralClosure S₂ R₂ E]

variable (F E) in
/-- The cotrace `ω ↦ ω ∘ Tr_{E/F}` of a Weil differential. -/
noncomputable def cotrace (ω : Module.Dual k F) : Module.Dual k E :=
  ω ∘ₗ (Algebra.trace F E).restrictScalars k

theorem cotrace_apply (ω : Module.Dual k F) (y : E) : cotrace F E ω y = ω (Algebra.trace F E y) :=
  rfl

/-- The conorm of a divisor on both charts. -/
noncomputable def conormDiv (D : Divisor R₁ R₂) : Divisor S₁ S₂ :=
  (conorm D.1, conorm D.2)

variable (R₁ R₂ S₁ S₂) in
/-- The divisor of the different on both charts. -/
noncomputable def diffDiv : Divisor S₁ S₂ :=
  (divOfIdeal (differentIdeal R₁ S₁), divOfIdeal (differentIdeal R₂ S₂))

theorem diffDiv_nonneg : 0 ≤ diffDiv R₁ R₂ S₁ S₂ :=
  ⟨divOfIdeal_nonneg _, divOfIdeal_nonneg _⟩

variable (R₁ F E S₁) in
include F E in
theorem finite₁ : Module.Finite R₁ S₁ := IsIntegralClosure.finite (A := R₁) (K := F) (L := E) (C := S₁)

variable (R₂ F E S₂) in
include F E in
theorem finite₂ : Module.Finite R₂ S₂ := IsIntegralClosure.finite (A := R₂) (K := F) (L := E) (C := S₂)

theorem trace_mem_U₁_iff (D : Divisor R₁ R₂) (D' : Divisor S₁ S₂) :
    (∀ y ∈ U₁ k E D', Algebra.trace F E y ∈ U₁ k F D) ↔
      D'.1 ≤ (conormDiv D + diffDiv R₁ R₂ S₁ S₂).1 := by
  haveI : Module.Finite R₁ S₁ := IsIntegralClosure.finite (A := R₁) (K := F) (L := E) (C := S₁)
  exact trace_chartIdeal_iff D.1 D'.1

theorem trace_mem_U₂_iff (D : Divisor R₁ R₂) (D' : Divisor S₁ S₂) :
    (∀ y ∈ U₂ k E D', Algebra.trace F E y ∈ U₂ k F D) ↔
      D'.2 ≤ (conormDiv D + diffDiv R₁ R₂ S₁ S₂).2 := by
  haveI : Module.Finite R₂ S₂ := IsIntegralClosure.finite (A := R₂) (K := F) (L := E) (C := S₂)
  exact trace_chartIdeal_iff D.2 D'.2

/-- The cotrace of `ω ∈ Ω(D)` lies in `Ω(conorm D + 𝔇)`. -/
theorem cotrace_mem_Ω {D : Divisor R₁ R₂} {ω : Module.Dual k F} (h : ω ∈ Ω k F D) :
    cotrace F E ω ∈ Ω k E (conormDiv D + diffDiv R₁ R₂ S₁ S₂) := by
  rw [mem_Ω_iff] at h ⊢
  exact ⟨fun y hy => h.1 _ ((trace_mem_U₁_iff D _).2 le_rfl y hy),
    fun y hy => h.2 _ ((trace_mem_U₂_iff D _).2 le_rfl y hy)⟩

variable (E) in
/-- The ideal `Tr(I(D')) + I(W)` of one chart. -/
noncomputable def traceSup {R S : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] [CommRing S] [IsDedekindDomain S] [Algebra S E] [IsFractionRing S E]
    [Algebra R S] [Algebra R E] [IsScalarTower R S E] [IsScalarTower R F E] [NoZeroSMulDivisors R S]
    [IsIntegralClosure S R E] (D' : HeightOneSpectrum S →₀ ℤ) (W : HeightOneSpectrum R →₀ ℤ) :
    FractionalIdeal R⁰ F :=
  ⟨traceImage R F (chartIdeal (K := E) D'), isFractional_traceImage _⟩ + chartIdeal W

theorem traceSup_ne_zero {R S : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] [CommRing S] [IsDedekindDomain S] [Algebra S E] [IsFractionRing S E]
    [Algebra R S] [Algebra R E] [IsScalarTower R S E] [IsScalarTower R F E] [NoZeroSMulDivisors R S]
    [IsIntegralClosure S R E] (D' : HeightOneSpectrum S →₀ ℤ) (W : HeightOneSpectrum R →₀ ℤ) :
    traceSup (F := F) E D' W ≠ 0 := fun h => by
  have h2 : chartIdeal (K := F) W ≤ traceSup E D' W := fun x hx => by
    show x ∈ ((⟨traceImage R F (chartIdeal (K := E) D'), isFractional_traceImage _⟩ + chartIdeal W :
      FractionalIdeal R⁰ F) : Submodule R F)
    exact (coe_add (⟨traceImage R F (chartIdeal (K := E) D'), isFractional_traceImage _⟩ :
      FractionalIdeal R⁰ F) (chartIdeal W)).ge (Submodule.mem_sup_right hx)
  rw [h] at h2
  exact chartIdeal_ne_zero W (le_antisymm h2 (FractionalIdeal.zero_le _))

theorem mem_traceSup {R S : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] [CommRing S] [IsDedekindDomain S] [Algebra S E] [IsFractionRing S E]
    [Algebra R S] [Algebra R E] [IsScalarTower R S E] [IsScalarTower R F E] [NoZeroSMulDivisors R S]
    [IsIntegralClosure S R E] {D' : HeightOneSpectrum S →₀ ℤ} {W : HeightOneSpectrum R →₀ ℤ}
    {x : F} (hx : x ∈ traceSup (F := F) E D' W) :
    ∃ y ∈ chartIdeal (K := E) D', ∃ w ∈ chartIdeal (K := F) W, x = Algebra.trace F E y + w := by
  have hx' := (coe_add (⟨traceImage R F (chartIdeal (K := E) D'), isFractional_traceImage _⟩ :
    FractionalIdeal R⁰ F) (chartIdeal W)).le hx
  obtain ⟨t, ht, w, hw, rfl⟩ := Submodule.mem_sup.1 hx'
  obtain ⟨y, hy, rfl⟩ := ht
  exact ⟨y, hy, w, hw, rfl⟩

/-- **The divisor of the cotrace.** If `W` is the divisor of `ω ≠ 0`, the cotrace of `ω` lies in
`Ω(D')` exactly when `D' ≤ conorm W + 𝔇`. -/
theorem cotrace_mem_Ω_iff {W : Divisor R₁ R₂} {ω : Module.Dual k F}
    (hW : ∀ D, ω ∈ Ω k F D ↔ D ≤ W) (D' : Divisor S₁ S₂) :
    cotrace F E ω ∈ Ω k E D' ↔ D' ≤ conormDiv W + diffDiv R₁ R₂ S₁ S₂ := by
  refine ⟨fun h => ?_, fun h => Ω_anti h (cotrace_mem_Ω ((hW W).2 le_rfl))⟩
  rw [mem_Ω_iff] at h
  obtain ⟨D₁, hD₁⟩ := exists_chartIdeal_eq (traceSup_ne_zero (F := F) (E := E) D'.1 W.1)
  obtain ⟨D₂, hD₂⟩ := exists_chartIdeal_eq (traceSup_ne_zero (F := F) (E := E) D'.2 W.2)
  have hωW := (mem_Ω_iff.1 ((hW W).2 le_rfl))
  have hω : ω ∈ Ω k F ((D₁, D₂) : Divisor R₁ R₂) := by
    rw [mem_Ω_iff]
    constructor
    · intro x hx
      obtain ⟨y, hy, w, hw, rfl⟩ := mem_traceSup (hD₁ ▸ hx : x ∈ traceSup (F := F) E D'.1 W.1)
      rw [map_add, ← cotrace_apply, h.1 y hy, hωW.1 w hw, add_zero]
    · intro x hx
      obtain ⟨y, hy, w, hw, rfl⟩ := mem_traceSup (hD₂ ▸ hx : x ∈ traceSup (F := F) E D'.2 W.2)
      rw [map_add, ← cotrace_apply, h.2 y hy, hωW.2 w hw, add_zero]
  have hle := (hW _).1 hω
  have h1 : chartIdeal (K := F) D₁ ≤ chartIdeal W.1 := chartIdeal_le_iff.2 hle.1
  have h2 : chartIdeal (K := F) D₂ ≤ chartIdeal W.2 := chartIdeal_le_iff.2 hle.2
  refine ⟨(trace_mem_U₁_iff (k := k) (E := E) W D').1 fun y hy => h1 ?_,
    (trace_mem_U₂_iff (k := k) (E := E) W D').1 fun y hy => h2 ?_⟩
  · rw [hD₁]
    show _ ∈ ((⟨traceImage R₁ F (chartIdeal (K := E) D'.1), isFractional_traceImage _⟩ +
      chartIdeal W.1 : FractionalIdeal R₁⁰ F) : Submodule R₁ F)
    exact (coe_add (⟨traceImage R₁ F (chartIdeal (K := E) D'.1), isFractional_traceImage _⟩ :
      FractionalIdeal R₁⁰ F) (chartIdeal W.1)).ge (Submodule.mem_sup_left ⟨y, hy, rfl⟩)
  · rw [hD₂]
    show _ ∈ ((⟨traceImage R₂ F (chartIdeal (K := E) D'.2), isFractional_traceImage _⟩ +
      chartIdeal W.2 : FractionalIdeal R₂⁰ F) : Submodule R₂ F)
    exact (coe_add (⟨traceImage R₂ F (chartIdeal (K := E) D'.2), isFractional_traceImage _⟩ :
      FractionalIdeal R₂⁰ F) (chartIdeal W.2)).ge (Submodule.mem_sup_left ⟨y, hy, rfl⟩)

/-- The cotrace of a nonzero differential is nonzero. -/
theorem cotrace_ne_zero {ω : Module.Dual k F} (hω : ω ≠ 0) : cotrace F E ω ≠ 0 := by
  intro h
  apply hω
  ext f
  obtain ⟨y, rfl⟩ := Algebra.trace_surjective F E f
  rw [← cotrace_apply, h, LinearMap.zero_apply, LinearMap.zero_apply]

end framework

end RiemannRoch
