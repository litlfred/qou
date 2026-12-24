import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.FieldTheory.IntermediateField.Algebraic
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

/-!
# Roots of unity outside a cyclotomic field

Let `R` be an integral domain of characteristic `0` and `E` its field of fractions. If `ζ ∈ E` is a
primitive `N`-th root of unity and `m > 2` is prime to `N`, no primitive `m`-th root of unity lies
in `ℚ(ζ)` (`not_mem_adjoin`): otherwise `ℚ(ζ)` would
contain a primitive `Nm`-th root of unity, of degree `φ(N) φ(m) > φ(N)` over `ℚ`. The degrees come
from the irreducibility of the cyclotomic polynomials over `ℚ`.

The ring is a domain because the statement is about the field `ℚ(ζ)` inside its fraction field; every
field of characteristic `0` is the fraction field of itself, so nothing is lost.
-/

set_option autoImplicit false

namespace CyclotomicDegree

open IntermediateField Module Polynomial

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

local notation "E" => FractionRing R

/-- A root of unity is integral over `ℚ` (a root of `X^N - 1`). -/
theorem isIntegral_rat {N : ℕ} (hN : 0 < N) {ζ : E} (hζ : IsPrimitiveRoot ζ N) : IsIntegral ℚ ζ :=
  ⟨X ^ N - C 1, monic_X_pow_sub_C 1 hN.ne', by simp [hζ.pow_eq_one]⟩

theorem finrank_adjoin {N : ℕ} (hN : 0 < N) {ζ : E} (hζ : IsPrimitiveRoot ζ N) :
    finrank ℚ ℚ⟮ζ⟯ = N.totient := by
  have hint : IsIntegral ℚ ζ := isIntegral_rat hN hζ
  rw [adjoin.finrank hint, ← cyclotomic_eq_minpoly_rat hζ hN, natDegree_cyclotomic]

/-- **No `m`-th roots of unity in `ℚ(ζ_N)`** for `m > 2` prime to `N`. -/
theorem not_mem_adjoin {N m : ℕ} (hN : 0 < N) (hm : 2 < m) (hcop : N.Coprime m) {ζ η : E}
    (hζ : IsPrimitiveRoot ζ N) (hη : IsPrimitiveRoot η m) : η ∉ ℚ⟮ζ⟯ := by
  intro hmem
  have hζη : IsPrimitiveRoot (ζ * η) (N * m) := by
    have h := (Commute.all ζ η).orderOf_mul_eq_mul_orderOf_of_coprime
      (by rw [← hζ.eq_orderOf, ← hη.eq_orderOf]; exact hcop)
    rw [← hζ.eq_orderOf, ← hη.eq_orderOf] at h
    rw [← h]
    exact IsPrimitiveRoot.orderOf _
  have hNm : 0 < N * m := Nat.mul_pos hN (by omega)
  have hle : ℚ⟮ζ * η⟯ ≤ ℚ⟮ζ⟯ :=
    adjoin_simple_le_iff.2 (mul_mem (mem_adjoin_simple_self ℚ ζ) hmem)
  haveI : FiniteDimensional ℚ ℚ⟮ζ⟯ := adjoin.finiteDimensional (isIntegral_rat hN hζ)
  have h3 := finrank_le_of_le_right hle
  rw [finrank_adjoin hN hζ, finrank_adjoin hNm hζη, Nat.totient_mul hcop] at h3
  have h4 : 0 < N.totient := Nat.totient_pos.2 hN
  have h5 : 2 ≤ m.totient := by
    obtain ⟨k, hk⟩ := Nat.totient_even hm
    have := Nat.totient_pos.2 (show 0 < m by omega)
    omega
  nlinarith

end CyclotomicDegree
