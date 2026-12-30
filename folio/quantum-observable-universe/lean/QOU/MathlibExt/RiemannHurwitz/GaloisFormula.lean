import QOU.MathlibExt.RiemannHurwitz.Formula
import QOU.MathlibExt.RiemannHurwitz.Galois

/-!
# The Riemann–Hurwitz formula for a tame Galois extension

For `E / F` Galois with charts the integral closures of those of `F`, `k` perfect and every
ramification index nonzero in `k`, write `e_v` for the common ramification index over a prime `v`
of `F`. Then (`riemannHurwitz_galois`)

  `-2 c_E = [E : F] (-2 c_F + Σ_v (1 - 1/e_v) deg v)`,

the sum over any finite sets of primes of the two charts containing those under the ramified
primes. With `c = 1 - g`: `(2 g_E - 2) / [E : F] = 2 g_F - 2 + Σ_v (1 - 1/e_v) deg v`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Ideal

namespace RiemannRoch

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

variable [∀ v : HeightOneSpectrum S₁, FiniteDimensional k (S₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum S₂, FiniteDimensional k (S₂ ⧸ v.asIdeal)]

variable [PerfectField k] [Module.Finite R₁ S₁] [Module.Finite R₂ S₂]

/-- The degree of the different on one chart, in a tame Galois extension. -/
theorem deg₁_divOfIdeal_differentIdeal_galois {R S : Type*} [CommRing R] [IsDedekindDomain R]
    [Algebra R F] [IsFractionRing R F] [Algebra k R] [IsScalarTower k R F] [CommRing S]
    [IsDedekindDomain S] [Algebra S E] [IsFractionRing S E] [Algebra k S] [IsScalarTower k S E]
    [Algebra R S] [Algebra R E] [IsScalarTower R S E] [IsScalarTower R F E]
    [NoZeroSMulDivisors R S] [IsIntegralClosure S R E] [IsScalarTower k R S]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum S, FiniteDimensional k (S ⧸ v.asIdeal)] [IsGalois F E]
    [Module.Finite R S]
    (htame : ∀ P : HeightOneSpectrum S,
      ((ramificationIdx' (below R P).asIdeal P.asIdeal : ℕ) : k) ≠ 0)
    (T : Finset (HeightOneSpectrum R))
    (hT : ∀ P : HeightOneSpectrum S, below R P ∉ T →
      ramificationIdx' (below R P).asIdeal P.asIdeal = 1) :
    (deg₁ k (divOfIdeal (differentIdeal R S)) : ℚ) =
      Module.finrank F E * ∑ v ∈ T, (1 - 1 / (ramificationIdxIn v.asIdeal S : ℚ)) * primeDeg k v := by
  rw [divOfIdeal_differentIdeal_eq F E htame T hT, deg₁_finset_sum, Int.cast_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  have h := ramificationIdxIn_mul_deg₁_reducedLift (k := k) (B := S) F E v
  have he : (ramificationIdxIn v.asIdeal S : ℚ) ≠ 0 := by
    haveI := v.isMaximal
    letI := IsIntegralClosure.MulSemiringAction R F E S
    haveI : IsGaloisGroup Gal(E/F) R S := IsGaloisGroup.of_isFractionRing _ _ _ F E
    exact_mod_cast ramificationIdxIn_ne_zero (B := S) (p := v.asIdeal) Gal(E/F)
  have hq : (ramificationIdxIn v.asIdeal S : ℚ) * (deg₁ k (reducedLift (B := S) v) : ℚ) =
      Module.finrank F E * primeDeg k v := by exact_mod_cast h
  rw [deg₁_zsmul, show (Module.finrank F E : ℚ) *
      ((1 - 1 / (ramificationIdxIn v.asIdeal S : ℚ)) * primeDeg k v) =
      (1 - 1 / (ramificationIdxIn v.asIdeal S : ℚ)) * (Module.finrank F E * primeDeg k v) by ring,
    ← hq]
  push_cast
  rw [one_sub_div he, div_mul_eq_mul_div, eq_div_iff he]
  ring

/-- **The Riemann–Hurwitz formula for a tame Galois extension.** -/
theorem riemannHurwitz_galois [IsGalois F E] (cF : ℤ) (hχF : ∀ D : Divisor R₁ R₂, EulerChar k F cF D)
    (hL0F : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    (cE : ℤ) (hχE : ∀ D : Divisor S₁ S₂, EulerChar k E cE D)
    (hL0E : L k E (0 : Divisor S₁ S₂) = Submodule.span k {1}) (Q : HeightOneSpectrum S₁)
    (htame₁ : ∀ P : HeightOneSpectrum S₁,
      ((ramificationIdx' (below R₁ P).asIdeal P.asIdeal : ℕ) : k) ≠ 0)
    (htame₂ : ∀ P : HeightOneSpectrum S₂,
      ((ramificationIdx' (below R₂ P).asIdeal P.asIdeal : ℕ) : k) ≠ 0)
    (T₁ : Finset (HeightOneSpectrum R₁))
    (hT₁ : ∀ P : HeightOneSpectrum S₁, below R₁ P ∉ T₁ →
      ramificationIdx' (below R₁ P).asIdeal P.asIdeal = 1)
    (T₂ : Finset (HeightOneSpectrum R₂))
    (hT₂ : ∀ P : HeightOneSpectrum S₂, below R₂ P ∉ T₂ →
      ramificationIdx' (below R₂ P).asIdeal P.asIdeal = 1) :
    (-2 * cE : ℚ) = Module.finrank F E * (-2 * cF +
      ∑ v ∈ T₁, (1 - 1 / (ramificationIdxIn v.asIdeal S₁ : ℚ)) * primeDeg k v +
      ∑ v ∈ T₂, (1 - 1 / (ramificationIdxIn v.asIdeal S₂ : ℚ)) * primeDeg k v) := by
  have h := riemannHurwitz (S₁ := S₁) (S₂ := S₂) (E := E) cF hχF hL0F P cE hχE hL0E Q
  have h1 := deg₁_divOfIdeal_differentIdeal_galois (k := k) (F := F) (E := E) htame₁ T₁ hT₁
  have h2 := deg₁_divOfIdeal_differentIdeal_galois (k := k) (F := F) (E := E) htame₂ T₂ hT₂
  have hd : deg k (diffDiv R₁ R₂ S₁ S₂) =
      deg₁ k (divOfIdeal (differentIdeal R₁ S₁)) + deg₁ k (divOfIdeal (differentIdeal R₂ S₂)) := rfl
  rw [hd] at h
  have hq : (-2 * cE : ℚ) = Module.finrank F E * (-2 * cF) +
      ((deg₁ k (divOfIdeal (differentIdeal R₁ S₁)) : ℤ) : ℚ) +
      ((deg₁ k (divOfIdeal (differentIdeal R₂ S₂)) : ℤ) : ℚ) := by
    rw [show (-2 * cE : ℚ) = ((-2 * cE : ℤ) : ℚ) by push_cast; ring, h]
    push_cast
    ring
  rw [hq, h1, h2]
  ring

end framework

end RiemannRoch
