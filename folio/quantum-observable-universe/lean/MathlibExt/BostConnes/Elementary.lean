import Mathlib.Data.ZMod.Coprime
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.PrimeFin
import Mathlib.NumberTheory.SmoothNumbers
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import MathlibExt.BostConnes.PeriodicFunctions
import Mathlib.Data.ZMod.Units

/-!
# Elementary facts used in the Bost–Connes and type `III₁` proofs

Integer arithmetic (`exists_coprime_factors`, `isUnit_iff_forall_primeFactors`,
`eq_of_mul_eq_mul_rough`), periodic functions over any commutative ring (`PerR.dil_cop_eq_zero`,
`PerR.exists_pos_class`), and eigenvectors of an algebra endomorphism (`eigen_mul`, `eigen_corner`,
`corner_idem`). None of them uses a limit, a norm or the real numbers.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

theorem exists_coprime_factors {b c : ℕ} (hb : 0 < b) (hc : 0 < c) :
    ∃ g b' c' : ℕ, 0 < g ∧ 0 < b' ∧ 0 < c' ∧ b = g * b' ∧ c = g * c' ∧ Nat.Coprime b' c' := by
  obtain ⟨b', c', h, h1, h2⟩ := Nat.exists_coprime b c
  refine ⟨Nat.gcd b c, b', c', Nat.gcd_pos_of_pos_left _ hb, ?_, ?_, by rw [mul_comm]; exact h1,
    by rw [mul_comm]; exact h2, h⟩
  · exact Nat.pos_of_ne_zero (by rintro rfl; omega)
  · exact Nat.pos_of_ne_zero (by rintro rfl; omega)

/-- An integer is a unit modulo `N` if no prime factor of `N` divides it. -/
theorem isUnit_iff_forall_primeFactors {N : ℕ} (hN : 0 < N) (x : ℤ) :
    IsUnit (x : ZMod N) ↔ ∀ p ∈ N.primeFactors, ¬ (p : ℤ) ∣ x := by
  have h1 : IsUnit (x : ZMod N) ↔ Nat.Coprime N x.natAbs := by
    rw [ZMod.coe_int_isUnit_iff_isCoprime, Int.isCoprime_iff_gcd_eq_one, Int.gcd_def,
      Int.natAbs_natCast]
  rw [h1, ← not_iff_not, Nat.Prime.not_coprime_iff_dvd]
  push_neg
  refine exists_congr fun p => ?_
  rw [Nat.mem_primeFactors, Int.natCast_dvd]
  exact ⟨fun h => ⟨⟨h.1, h.2.1, hN.ne'⟩, h.2.2⟩, fun h => ⟨h.1.1, h.1.2.1, h.2⟩⟩

/-- The numbers `n y`, with `n < N` positive and `y` free of primes below `N`, determine `n`. -/
theorem eq_of_mul_eq_mul_rough {N n n' : ℕ} (hn : 0 < n) (hn' : 0 < n') (hN : n < N) (hN' : n' < N)
    {y y' : ℤ} (hy : ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y) (hy' : ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y')
    (h : (n : ℤ) * y = n' * y') : n = n' := by
  have key : ∀ {a b : ℕ} {u v : ℤ}, 0 < a → a < N → (∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ v) →
      (a : ℤ) * u = b * v → a ∣ b := by
    intro a b u v ha haN hv huv
    have h1 : a ∣ b * v.natAbs := by
      have := congrArg Int.natAbs huv
      rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at this
      exact ⟨_, this.symm⟩
    refine Nat.Coprime.dvd_of_dvd_mul_right (Nat.coprime_of_dvd fun p hp hpa hpv => ?_) h1
    exact hv p (Nat.mem_primesBelow.2 ⟨(Nat.le_of_dvd ha hpa).trans_lt haN, hp⟩) (Int.natCast_dvd.2 hpv)
  exact Nat.dvd_antisymm (key hn hN hy' h) (key hn' hN' hy h.symm)

namespace PerR

variable {R : Type*} [CommRing R]

/-- For `1 < m < N` some prime below `N` divides `m x`. -/
theorem dil_cop_eq_zero {m N : ℕ} (hm : m ≠ 1) (hm0 : 0 < m) (hN : m < N) :
    dil R m (cop R N.primesBelow) = 0 := by
  obtain ⟨p, hp, hpm⟩ := Nat.exists_prime_and_dvd hm
  ext x
  rw [dil_apply, cop_apply fun q hq => Nat.prime_of_mem_primesBelow hq, if_neg, zero_apply]
  intro H
  exact H p (Nat.mem_primesBelow.2 ⟨(Nat.le_of_dvd hm0 hpm).trans_lt hN, hp⟩)
    ((Int.natCast_dvd_natCast.2 hpm).mul_right x)

/-- Every value of a periodic function on a residue class is taken at a positive number of the class. -/
theorem exists_pos_class (h : PerR R) {N : ℕ} (hN : 0 < N) (z : ℤ) :
    ∃ k : ℕ+, (N : ℤ) ∣ ((k : ℕ) : ℤ) - z ∧ h (k : ℕ) = h z := by
  obtain ⟨M, hM, H⟩ := h.2
  have hNM : (1 : ℤ) ≤ (N : ℤ) * M := by exact_mod_cast Nat.mul_pos hN hM
  have h1 : (0 : ℤ) < z + ((|z| + 1) * N) * M := by
    have h2 : (|z| + 1) * 1 ≤ (|z| + 1) * ((N : ℤ) * M) := mul_le_mul_of_nonneg_left hNM (by positivity)
    linarith [neg_abs_le z]
  refine ⟨⟨(z + ((|z| + 1) * N) * M).toNat, by omega⟩, ?_, ?_⟩
  · show (N : ℤ) ∣ (((z + ((|z| + 1) * N) * M).toNat : ℕ) : ℤ) - z
    rw [Int.toNat_of_nonneg h1.le]
    exact ⟨(|z| + 1) * M, by ring⟩
  · show h (((z + ((|z| + 1) * N) * M).toNat : ℕ) : ℤ) = h z
    rw [Int.toNat_of_nonneg h1.le]
    exact H.int_mul _ z

end PerR

section eigen

variable {S A F : Type*} [CommSemiring S] [Semiring A] [Algebra S A] [FunLike F A A]
  [AlgHomClass F S A A] {f : F} {x y : A} {c d : S}

theorem eigen_mul (hx : f x = c • x) (hy : f y = d • y) : f (x * y) = (c * d) • (x * y) := by
  rw [map_mul, hx, hy, smul_mul_smul_comm]

/-- An eigenvector between fixed elements. -/
theorem eigen_corner {E Q : A} (hE : f E = E) (hQ : f Q = Q) (hx : f x = c • x) :
    f (E * (x * Q) * E) = c • (E * (x * Q) * E) := by
  rw [map_mul, map_mul, map_mul, hE, hQ, hx, smul_mul_assoc, mul_smul_comm, smul_mul_assoc]

end eigen

theorem corner_idem {A : Type*} [Semigroup A] {E : A} (h : E * E = E) (x : A) :
    E * (E * x * E) * E = E * x * E := by
  rw [mul_assoc E x E, ← mul_assoc E E, h, mul_assoc, mul_assoc x, h]

end BostConnes
