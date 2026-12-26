import QOU.MathlibExt.RiemannHurwitz.Cotrace
import QOU.MathlibExt.RiemannHurwitz.Conorm
import QOU.MathlibExt.RiemannRoch.Abstract

/-!
# The Riemann–Hurwitz formula

In the Riemann–Roch framework, the divisor `W` of any nonzero Weil differential has degree `-2c`
(`deg_canonical`), whichever differential is chosen. For a finite separable extension `E / F` with
charts the integral closures of those of `F`, the cotrace of a differential with divisor `W` has
divisor `conorm W + 𝔇` (`cotrace_mem_Ω_iff`), and `deg (conorm W) = [E : F] deg W`
(`deg_conormDiv`). Comparing degrees gives `-2 c_E = [E : F] (-2 c_F) + deg 𝔇`
(`riemannHurwitz`); with `c = 1 - g` this is `2 g_E - 2 = [E : F] (2 g_F - 2) + deg 𝔇`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain

namespace RiemannRoch

section canonical

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- **Every canonical divisor has degree `-2c`.** If `ω ≠ 0` and `W` is the largest divisor with
`ω ∈ Ω(W)`, then `deg W = -2c`. -/
theorem deg_canonical (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    {W : Divisor R₁ R₂} {ω : Module.Dual k F} (hω : ω ≠ 0)
    (hW : ∀ D : Divisor R₁ R₂, ω ∈ Ω k F D ↔ D ≤ W) : deg k W = -2 * c := by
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
  omega

end canonical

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
  [IsScalarTower k R₁ S₁]
variable {S₂ : Type*} [CommRing S₂] [IsDedekindDomain S₂] [Algebra S₂ E] [IsFractionRing S₂ E]
  [Algebra k S₂] [IsScalarTower k S₂ E] [Algebra R₂ S₂] [Algebra R₂ E] [IsScalarTower R₂ S₂ E]
  [IsScalarTower R₂ F E] [NoZeroSMulDivisors R₂ S₂] [IsIntegralClosure S₂ R₂ E]
  [IsScalarTower k R₂ S₂]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

variable (k E S₁ S₂) in
/-- **The degree of the conorm.** `deg (conorm D) = [E : F] deg D`. -/
theorem deg_conormDiv (D : Divisor R₁ R₂) :
    deg k (conormDiv (S₁ := S₁) (S₂ := S₂) D) = Module.finrank F E * deg k D := by
  haveI : Module.Finite R₁ S₁ := IsIntegralClosure.finite (A := R₁) (K := F) (L := E) (C := S₁)
  haveI : Module.Finite R₂ S₂ := IsIntegralClosure.finite (A := R₂) (K := F) (L := E) (C := S₂)
  have h1 := deg₁_conorm k (B := S₁) F E D.1
  have h2 := deg₁_conorm k (B := S₂) F E D.2
  simp only [deg₁] at h1 h2
  simp only [deg, conormDiv]
  rw [h1, h2, mul_add]

variable [∀ v : HeightOneSpectrum S₁, FiniteDimensional k (S₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum S₂, FiniteDimensional k (S₂ ⧸ v.asIdeal)]

/-- **The Riemann–Hurwitz formula.** For `E / F` finite separable, with Euler characteristics
`c_F`, `c_E` (so `c = 1 - g`), `-2 c_E = [E : F] (-2 c_F) + deg 𝔇`, `𝔇` the different. -/
theorem riemannHurwitz (cF : ℤ) (hχF : ∀ D : Divisor R₁ R₂, EulerChar k F cF D)
    (hL0F : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    (cE : ℤ) (hχE : ∀ D : Divisor S₁ S₂, EulerChar k E cE D)
    (hL0E : L k E (0 : Divisor S₁ S₂) = Submodule.span k {1}) (Q : HeightOneSpectrum S₁) :
    -2 * cE = Module.finrank F E * (-2 * cF) + deg k (diffDiv R₁ R₂ S₁ S₂) := by
  obtain ⟨A, ω, hA, hω⟩ := exists_ne_zero_Ω cF hχF hL0F P
  obtain ⟨W, hW⟩ := exists_canonical cF hχF hA hω
  have hWF := deg_canonical cF hχF hL0F P hω hW
  have hWE := deg_canonical cE hχE hL0E Q (cotrace_ne_zero (E := E) hω)
    (cotrace_mem_Ω_iff (E := E) (S₁ := S₁) (S₂ := S₂) hW)
  rw [deg_add, deg_conormDiv k E S₁ S₂ (F := F) (R₁ := R₁) (R₂ := R₂), hWF] at hWE
  exact hWE.symm

end framework

end RiemannRoch
