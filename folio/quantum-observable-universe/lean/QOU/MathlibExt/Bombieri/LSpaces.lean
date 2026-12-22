import QOU.MathlibExt.Bombieri.FrobSum
import Mathlib.FieldTheory.Finite.Basic

/-!
# Bombieri, step 6: auxiliary facts on `L(D)`

Products, powers, `L(D) = 0` in negative degree, `l(D) = deg D + c` in large degree, residue
fields of degree one over a finite field, and a bound on the degree of a divisor from its
values.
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

theorem mul_mem_L {A B : Divisor R₁ R₂} {x y : F} (hx : x ∈ L k F A) (hy : y ∈ L k F B) :
    x * y ∈ L k F (A + B) := by
  refine ⟨?_, ?_⟩
  · change x * y ∈ chartIdeal (K := F) (A.1 + B.1)
    rw [chartIdeal_add]; exact FractionalIdeal.mul_mem_mul hx.1 hy.1
  · change x * y ∈ chartIdeal (K := F) (A.2 + B.2)
    rw [chartIdeal_add]; exact FractionalIdeal.mul_mem_mul hx.2 hy.2

theorem one_mem_L_zero' : (1 : F) ∈ L k F (0 : Divisor R₁ R₂) := by
  refine ⟨?_, ?_⟩
  · change (1 : F) ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₁ →₀ ℤ)
    rw [chartIdeal_zero']; exact (FractionalIdeal.mem_one_iff _).2 ⟨1, map_one _⟩
  · change (1 : F) ∈ chartIdeal (K := F) (0 : HeightOneSpectrum R₂ →₀ ℤ)
    rw [chartIdeal_zero']; exact (FractionalIdeal.mem_one_iff _).2 ⟨1, map_one _⟩

theorem pow_mem_L {A : Divisor R₁ R₂} {x : F} (hx : x ∈ L k F A) (n : ℕ) :
    x ^ n ∈ L k F (n • A) := by
  induction n with
  | zero => simpa using one_mem_L_zero' (k := k) (R₁ := R₁) (R₂ := R₂)
  | succ n ih => rw [pow_succ, succ_nsmul]; exact mul_mem_L ih hx

theorem ord_one (v : HeightOneSpectrum R₁) : ord F v (1 : F) = 0 := by
  simp [ord, FractionalIdeal.spanSingleton_one, FractionalIdeal.count_one]

theorem nonneg_of_one_mem {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] {E : HeightOneSpectrum R →₀ ℤ} (h : (1 : F) ∈ chartIdeal (K := F) E) :
    0 ≤ E := by
  intro v
  have := (mem_chartIdeal_iff_ord one_ne_zero).1 h v
  simp only [ord, FractionalIdeal.spanSingleton_one, FractionalIdeal.count_one] at this
  simp only [Finsupp.coe_zero, Pi.zero_apply]; omega

variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem L_eq_bot_of_deg_neg (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    {E : Divisor R₁ R₂} (hE : deg k E < 0) : L k F E = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  rw [Submodule.mem_bot]
  by_contra hx0
  have hinv : x⁻¹ ≠ 0 := inv_ne_zero hx0
  have h1 : (1 : F) ∈ L k F (E + pdiv R₁ R₂ x⁻¹) := by
    rw [L_pdiv E hinv]
    exact ⟨x, hx, by simp [mulEquiv', inv_mul_cancel₀ hx0]⟩
  have h0 : 0 ≤ E + pdiv R₁ R₂ x⁻¹ := ⟨nonneg_of_one_mem h1.1, nonneg_of_one_mem h1.2⟩
  have hd := deg_nonneg (k := k) h0
  rw [deg_add, deg_pdiv_of c hinv 0 (hχ 0) (hχ _)] at hd
  omega

theorem finrank_L_eq_of_deg (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P : HeightOneSpectrum R₁)
    {D : Divisor R₁ R₂} (hD : -2 * c < deg k D) :
    (Module.finrank k (L k F D) : ℤ) = deg k D + c := by
  obtain ⟨W, h1, h2, -⟩ := riemannRoch_of c hχ hL0 P
  have := h1 D
  have hdeg : deg k (W - D) < 0 := by
    have e := deg_add (k := k) (W - D) D
    rw [sub_add_cancel] at e; omega
  rw [L_eq_bot_of_deg_neg c hχ hdeg, finrank_bot] at this
  simpa using this

/-- At a place of degree one over a finite field with `Q` elements, `y ^ Q = y`. -/
theorem residue_pow_card {R : Type*} [CommRing R] [Algebra k R] [Fintype k]
    (v : HeightOneSpectrum R) [FiniteDimensional k (R ⧸ v.asIdeal)] (hv : primeDeg k v = 1)
    (y : R ⧸ v.asIdeal) : y ^ Fintype.card k = y := by
  haveI : Nontrivial (R ⧸ v.asIdeal) := Ideal.Quotient.nontrivial v.isPrime.ne_top
  have hinj : Function.Injective (Algebra.linearMap k (R ⧸ v.asIdeal)) :=
    (algebraMap k (R ⧸ v.asIdeal)).injective
  have hsurj : Function.Surjective (Algebra.linearMap k (R ⧸ v.asIdeal)) := by
    rw [← LinearMap.range_eq_top]
    apply Submodule.eq_top_of_finrank_eq
    rw [LinearMap.finrank_range_of_inj hinj, Module.finrank_self]
    exact hv.symm
  obtain ⟨a, rfl⟩ := hsurj y
  simp [← map_pow, FiniteField.pow_card]

end RiemannRoch
