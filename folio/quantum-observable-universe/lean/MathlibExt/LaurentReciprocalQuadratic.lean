import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.LocalProperties.IntegrallyClosed
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Tactic.LinearCombination

/-!
# Reciprocal quadratics over a Laurent polynomial ring

Let `S = k[T;T⁻¹]` over a factorial domain `k`, and let `c ∈ S` not be of the form `a Tⁿ + b T⁻ⁿ`.
Then `X² - c X + 1` has no root in the fraction field of `S` (`reciprocal_anisotropic`): a root is
integral, so it lies in `S`, and it is a unit because the product of the two roots is `1`; the units
of `S` are the monomials.

It follows that `(L - 1)(L + L⁻¹ - c)` divides `q ∈ S[L;L⁻¹]` when `q` vanishes at `L = 1` and at a root
of the quadratic in an algebraic closure (`exists_root_test`).
-/

open Polynomial LaurentPolynomial

namespace LaurentPolynomial

variable {k : Type*} [CommRing k] [IsDomain k]

/-- The units of `k[T;T⁻¹]` over a domain are the monomials `a Tⁿ` with `a` a unit. -/
theorem eq_monomial_of_mul_eq_one {r s : k[T;T⁻¹]} (h : r * s = 1) :
    ∃ (a b : k) (n : ℤ), r = C a * T n ∧ s = C b * T (-n) := by
  obtain ⟨m, p, hp⟩ := exists_T_pow r
  obtain ⟨m', p', hp'⟩ := exists_T_pow s
  have h1 : p * p' = X ^ (m + m') := toLaurent_injective <| by
    rw [map_mul, hp, hp', toLaurent_X_pow, Nat.cast_add, T_add]
    linear_combination T (m : ℤ) * T (m' : ℤ) * h
  obtain ⟨i, -, u, hu⟩ := (dvd_prime_pow prime_X _).1 (Dvd.intro _ h1)
  obtain ⟨a, -, ha⟩ := Polynomial.isUnit_iff.1 u⁻¹.isUnit
  have h2 : p = Polynomial.C a * X ^ i := by
    rw [ha, ← hu, mul_comm p, ← mul_assoc, Units.inv_mul, one_mul]
  have hr : r = C a * T ((i : ℤ) - m) := by
    rw [sub_eq_add_neg, T_add, ← mul_assoc, ← toLaurent_C_mul_X_pow, ← h2, hp, mul_assoc, ← T_add,
      add_neg_cancel, T_zero, mul_one]
  obtain ⟨b, hb⟩ : IsUnit a := Polynomial.isUnit_C.1 (ha ▸ u⁻¹.isUnit)
  refine ⟨a, (b⁻¹ : kˣ), (i : ℤ) - m, hr, ?_⟩
  have h3 : (C ((b⁻¹ : kˣ) : k) * T (-((i : ℤ) - m)) : k[T;T⁻¹]) * r = 1 := by
    rw [hr, mul_mul_mul_comm, ← map_mul, ← T_add, neg_add_cancel, T_zero, ← hb, Units.inv_mul,
      map_one, one_mul]
  linear_combination (C ((b⁻¹ : kˣ) : k) * T (-((i : ℤ) - m)) : k[T;T⁻¹]) * h - s * h3

variable [UniqueFactorizationMonoid k]

instance : IsIntegrallyClosed k[T;T⁻¹] :=
  isIntegrallyClosed_of_isLocalization _ (Submonoid.powers (X : k[X]))
    (powers_le_nonZeroDivisors_of_noZeroDivisors X_ne_zero)

/-- **The form `x² - c x y + y²` is anisotropic** over `k[T;T⁻¹]` when `c` is not a sum
`a Tⁿ + b T⁻ⁿ`. -/
theorem reciprocal_anisotropic {c : k[T;T⁻¹]} (hc : ∀ (a b : k) (n : ℤ), c ≠ C a * T n + C b * T (-n))
    {x y : k[T;T⁻¹]} (h : x ^ 2 - c * x * y + y ^ 2 = 0) : x = 0 ∧ y = 0 := by
  have hy : y = 0 := by
    by_contra hy
    let K := FractionRing k[T;T⁻¹]
    let ι := algebraMap k[T;T⁻¹] K
    have hι : Function.Injective ι := IsFractionRing.injective _ _
    have hy' : ι y ≠ 0 := fun h0 => hy (hι (h0.trans (map_zero ι).symm))
    have h1 : (ι x / ι y) ^ 2 - ι c * (ι x / ι y) + 1 = 0 := by
      have := congrArg ι h
      simp only [map_add, map_sub, map_mul, map_pow, map_zero] at this
      rw [div_pow, mul_div_assoc', div_sub_div _ _ (pow_ne_zero 2 hy') hy', div_add_one
        (mul_ne_zero (pow_ne_zero 2 hy') hy'), div_eq_zero_iff]
      exact Or.inl (by linear_combination ι y * this)
    have h0 : IsIntegral k[T;T⁻¹] (ι x / ι y) := ⟨X ^ 2 - Polynomial.C c * X + 1, by monicity!, by
      simpa [Polynomial.eval₂_sub, Polynomial.eval₂_add] using h1⟩
    obtain ⟨r, hr⟩ := IsIntegrallyClosed.isIntegral_iff.1 h0
    have h2 : r * (c - r) = 1 := hι <| by
      change ι r = _ at hr
      rw [map_mul, map_sub, map_one, hr]
      linear_combination -h1
    obtain ⟨a, b, n, h3, h4⟩ := eq_monomial_of_mul_eq_one h2
    exact hc a b n (by rw [← h3, ← h4]; ring)
  subst hy
  exact ⟨by simpa using h, rfl⟩

/-- **A root test.** There are a field `F` over `S = k[T;T⁻¹]` and a unit `z` of `F` such that
`(L - 1)(L + L⁻¹ - c)` divides `q ∈ S[L;L⁻¹]` exactly when `q(1) = 0` and `q(z) = 0`,
and `z` is a root of `L + L⁻¹ - c`. -/
-- Lean v4.35 port: defeq checks through the new `LaurentPolynomial` structure are slower.
set_option maxHeartbeats 1000000 in
theorem exists_root_test {c : k[T;T⁻¹]} (hc : ∀ (a b : k) (n : ℤ), c ≠ C a * T n + C b * T (-n)) :
    ∃ z : (AlgebraicClosure (FractionRing k[T;T⁻¹]))ˣ,
      eval₂ (algebraMap _ _) z (T 1 + T (-1) - C c) = 0 ∧ ∀ q : (k[T;T⁻¹])[T;T⁻¹],
      ((T 1 - 1) * (T 1 + T (-1) - C c)) ∣ q ↔
        eval₂ (RingHom.id _) 1 q = 0 ∧ eval₂ (algebraMap _ _) z q = 0 := by
  let F := AlgebraicClosure (FractionRing k[T;T⁻¹])
  let ι : k[T;T⁻¹] →+* F := algebraMap _ _
  have hι : Function.Injective ι := by
    have : ι = (algebraMap (FractionRing k[T;T⁻¹]) F).comp (algebraMap _ _) :=
      IsScalarTower.algebraMap_eq _ _ _
    rw [this]
    exact (algebraMap (FractionRing k[T;T⁻¹]) F).injective.comp (IsFractionRing.injective _ _)
  obtain ⟨z, hz⟩ : ∃ z : F, z ^ 2 - ι c * z + 1 = 0 := by
    obtain ⟨z, hz⟩ := IsAlgClosed.exists_root (X ^ 2 - Polynomial.C (ι c) * X + 1 : F[X]) (by
      rw [show (X ^ 2 - Polynomial.C (ι c) * X + 1 : F[X]).degree = 2 by compute_degree!]
      exact two_ne_zero)
    exact ⟨z, by simpa [IsRoot.def] using hz⟩
  let u : Fˣ := ⟨z, ι c - z, by linear_combination -hz, by linear_combination -hz⟩
  have hu : ((u⁻¹ : Fˣ) : F) = ι c - z := rfl
  have hlin (α β : k[T;T⁻¹]) (h : ι α * z + ι β = 0) : α = 0 ∧ β = 0 := by
    have h1 : α ^ 2 - c * α * (-β) + (-β) ^ 2 = 0 := hι <| by
      simp only [map_add, map_sub, map_mul, map_pow, map_neg, map_zero]
      linear_combination ι α ^ 2 * hz + (ι β - ι α * z + ι c * ι α) * h
    obtain ⟨h2, h3⟩ := reciprocal_anisotropic hc h1
    exact ⟨h2, neg_eq_zero.1 h3⟩
  have e1 (n : ℤ) : eval₂ (RingHom.id k[T;T⁻¹]) 1 (T n) = 1 := by simp
  have ez : eval₂ ι u (T 1 + T (-1) - C c) = 0 := by
    rw [map_sub, map_add, eval₂_T, eval₂_T, eval₂_C, zpow_one, zpow_neg_one, hu]
    show z + (ι c - z) - ι c = 0
    ring
  refine ⟨u, ez, fun q => ⟨?_, fun ⟨h1, h2⟩ => ?_⟩⟩
  · rintro ⟨w, rfl⟩
    exact ⟨by rw [map_mul, map_mul, map_sub, e1, map_one, sub_self, zero_mul, zero_mul],
      by rw [map_mul, map_mul]; erw [ez]; rw [mul_zero, zero_mul]⟩
  -- divide by `L + L⁻¹ - c`
  obtain ⟨w, hw⟩ : (T 1 + T (-1) - C c) ∣ q := by
    obtain ⟨m, p, hp⟩ := exists_T_pow q
    let P : k[T;T⁻¹][X] := X ^ 2 - Polynomial.C c * X + 1
    have hP : P.Monic := by simp only [P]; monicity!
    have hd : P.degree = 2 := by simp only [P]; compute_degree!
    have hPl : toLaurent P = T 1 * (T 1 + T (-1) - C c) := by
      have h1 : (T 1 * T (-1) : (k[T;T⁻¹])[T;T⁻¹]) = 1 := by rw [← T_add]; simp
      simp only [P, map_add, map_sub, map_mul, map_pow, toLaurent_X, toLaurent_C, map_one]
      linear_combination -h1
    have hr : (p %ₘ P).degree < 2 := hd ▸ degree_modByMonic_lt p hP
    have hr' : p %ₘ P = Polynomial.C ((p %ₘ P).coeff 1) * X + Polynomial.C ((p %ₘ P).coeff 0) :=
      eq_X_add_C_of_degree_le_one (Order.le_of_lt_succ hr)
    have h3 := congrArg (eval₂ ι u) hp
    rw [map_mul] at h3
    erw [h2] at h3
    rw [zero_mul, ← modByMonic_add_div p hP, map_add, map_mul, map_add, map_mul, hPl, map_mul, ez,
      mul_zero, zero_mul, add_zero, eval₂_toLaurent, hr', Polynomial.eval₂_add,
      Polynomial.eval₂_mul, Polynomial.eval₂_C, Polynomial.eval₂_C, Polynomial.eval₂_X] at h3
    obtain ⟨h4, h5⟩ := hlin _ _ h3
    rw [h4, h5, Polynomial.C_0, zero_mul, add_zero] at hr'
    have h6 := modByMonic_add_div p hP
    rw [hr', zero_add] at h6
    refine ⟨T 1 * toLaurent (p /ₘ P) * T (-m), ?_⟩
    have h7 : q = toLaurent p * T (-m) := by
      rw [hp, mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one]
    rw [h7]
    nth_rw 1 [← h6]
    rw [map_mul, hPl]
    ring
  -- and the quotient by `L - 1`
  have h3 : (2 : k[T;T⁻¹]) - c ≠ 0 := fun h0 => by
    exact one_ne_zero (reciprocal_anisotropic hc (x := 1) (y := 1) (by linear_combination h0)).1
  have h4 : eval₂ (RingHom.id k[T;T⁻¹]) 1 w = 0 := by
    rw [hw, map_mul, map_sub, map_add, e1, e1, eval₂_C, RingHom.id_apply, one_add_one_eq_two] at h1
    exact (mul_eq_zero.1 h1).resolve_left h3
  have h5 (w : (k[T;T⁻¹])[T;T⁻¹]) :
      (T 1 - 1) ∣ w - C (eval₂ (RingHom.id k[T;T⁻¹]) 1 w) := by
    induction w using LaurentPolynomial.induction_on' with
    | add p q hp hq =>
      rw [map_add, map_add, add_sub_add_comm]
      exact dvd_add hp hq
    | C_mul_T n a =>
      rw [map_mul, e1, mul_one, eval₂_C, RingHom.id_apply, ← mul_sub_one]
      refine Dvd.dvd.mul_left ?_ _
      induction n using Int.induction_on with
      | zero => simp
      | succ n ih =>
        rw [T_add]
        exact (dvd_add (ih.mul_right (T 1)) dvd_rfl).trans (dvd_of_eq (by ring))
      | pred n ih =>
        rw [T_sub]
        have h1 : (T 1 * T (-1) : (k[T;T⁻¹])[T;T⁻¹]) = 1 := by rw [← T_add]; simp
        refine (dvd_sub (ih.mul_right (T (-1))) (Dvd.intro (T (-1)) rfl)).trans
          (dvd_of_eq ?_)
        linear_combination -h1
  obtain ⟨w', hw'⟩ := h5 w
  rw [h4, map_zero, sub_zero] at hw'
  exact ⟨w', by rw [hw, hw']; ring⟩

end LaurentPolynomial
