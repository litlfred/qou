import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate

/-!
# Galois conjugation acts on the level-`k` `S`-kernel by signed permutations

Literature: Coste–Gannon, *Remarks on Galois symmetry in rational conformal field theories*,
Phys. Lett. B 323 (1994) 316–321; Ng–Schauenburg, *Congruence subgroups and generalized
Frobenius–Schur indicators*, Comm. Math. Phys. 300 (2010) 1–46; Dong–Lin–Ng, *Congruence property
in conformal field theory*, Algebra Number Theory 9 (2015) 2121–2166. In any modular category the
`S`-matrix has entries in a cyclotomic field and each Galois automorphism permutes the columns up
to sign. This file proves it for the Temperley–Lieb quotient at a primitive `2ℓ`-th root `ζ`,
`ℓ = k + 2`, on the unnormalised kernel `S̃(a,b) = ζ^{ab} − ζ^{−ab}` of
`TLRootOfUnitySMatrixNondegenerate`.

* `tildeS_pow`: the Galois conjugate `ζ ↦ ζ^c` of column `b` is column `c·b`.
* `tildeS_mod`: columns depend only on `b mod 2ℓ`.
* `galois_signed_column`: for `c` coprime to `2ℓ` and a simple weight `1 ≤ b ≤ ℓ − 1`, there is
  a simple weight `1 ≤ b' ≤ ℓ − 1` and a sign `ε = ±1` with `S̃_{ζ^c}(a, b) = ε·S̃_ζ(a, b')` for
  every `a`. So `ζ ↦ ζ^c` sends simples to simples, with a sign.

Everything is algebra over a commutative domain; roots of unity are algebraic, and nothing here
uses `exp`. No empirical input.
-/

namespace QOU.HeckeTemperleyLieb.TLRootOfUnity

variable {R : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
theorem tildeS_pow (ζ : Rˣ) (c a b : ℕ) : tildeS (ζ ^ c) a b = tildeS ζ a (c * b) := by
  unfold tildeS
  rw [← zpow_natCast ζ c, ← zpow_mul, ← zpow_mul]
  push_cast
  ring_nf

omit [IsDomain R] in
theorem tildeS_mod {ζ : Rˣ} {N : ℕ} (hζ : IsPrimitiveRoot ζ N) (a b : ℕ) :
    tildeS ζ a b = tildeS ζ a (b % N) := by
  have hN : ζ ^ ((a : ℤ) * N) = 1 := (hζ.zpow_eq_one_iff_dvd _).mpr (dvd_mul_left _ _)
  have hb : (b : ℤ) = (b % N : ℕ) + N * (b / N : ℕ) := by
    have := Nat.mod_add_div b N; exact_mod_cast this.symm
  unfold tildeS
  have e1 : (a : ℤ) * b = (a : ℤ) * (b % N : ℕ) + ((a : ℤ) * N) * (b / N : ℕ) := by
    rw [hb]; ring
  have e2 : -((a : ℤ) * b) = -((a : ℤ) * (b % N : ℕ)) + ((a : ℤ) * N) * (-((b / N : ℕ) : ℤ)) := by
    rw [e1]; ring
  rw [e2, e1, zpow_add, zpow_add, zpow_mul (ζ) ((a : ℤ) * N), zpow_mul (ζ) ((a : ℤ) * N), hN,
    one_zpow, one_zpow, mul_one, mul_one]

omit [IsDomain R] in
/-- **Galois action by signed permutations.** -/
theorem galois_signed_column {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (hζ : IsPrimitiveRoot ζ (2 * ℓ))
    {c : ℕ} (hc : Nat.Coprime c (2 * ℓ)) {b : ℕ} (hb1 : 1 ≤ b) (hb2 : b < ℓ) :
    ∃ b' : ℕ, 1 ≤ b' ∧ b' < ℓ ∧ ∃ ε : R, (ε = 1 ∨ ε = -1) ∧
      ∀ a : ℕ, tildeS (ζ ^ c) a b = ε * tildeS ζ a b' := by
  set r := c * b % (2 * ℓ) with hr
  have hrlt : r < 2 * ℓ := Nat.mod_lt _ (by omega)
  -- `r ∉ {0, ℓ}`: otherwise `ℓ ∣ c·b`, so `ℓ ∣ b`.
  have hnot : ¬ ℓ ∣ c * b := by
    intro h
    have hcl : Nat.Coprime c ℓ := Nat.Coprime.coprime_mul_left_right hc
    have := (Nat.Coprime.dvd_of_dvd_mul_left (Nat.Coprime.symm hcl) h)
    exact absurd (Nat.le_of_dvd (by omega) this) (by omega)
  have hr0 : r ≠ 0 := by
    intro h0; apply hnot
    have : 2 * ℓ ∣ c * b := Nat.dvd_of_mod_eq_zero (by rw [← hr]; exact h0)
    exact Dvd.dvd.trans (dvd_mul_left ℓ 2) this
  have hrl : r ≠ ℓ := by
    intro hl; apply hnot
    have hd := Nat.div_add_mod (c * b) (2 * ℓ)
    rw [← hr, hl] at hd
    exact ⟨2 * (c * b / (2 * ℓ)) + 1, by
      rw [mul_add, mul_one, ← mul_assoc, mul_comm ℓ 2]; exact hd.symm⟩
  by_cases hlt : r < ℓ
  · refine ⟨r, by omega, hlt, 1, Or.inl rfl, fun a => ?_⟩
    rw [one_mul, tildeS_pow, tildeS_mod hζ]
  · refine ⟨2 * ℓ - r, by omega, by omega, -1, Or.inr rfl, fun a => ?_⟩
    rw [tildeS_pow, tildeS_mod hζ, tildeS_reflect hζ a r hrlt.le]
    ring

end QOU.HeckeTemperleyLieb.TLRootOfUnity
