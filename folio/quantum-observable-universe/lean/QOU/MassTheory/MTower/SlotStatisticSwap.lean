import QOU.MassTheory.Backing.MtowerVermaOrigin

/-!
# The slot statistic is the sign of `q`

The slot is `h Σ_{m ≥ 0} ℓ(x K_m)` with `h = q − q⁻¹` and `K_m = q^{-(2m+1)}`. For the
exclusion factor `ℓ(y) = ln(1 + y)` and the bosonic factor `ℓ(y) = −ln(1 − y)` the coefficient
of `xⁿ`, multiplied by `n`, is `s^{n+1} · h · S_n` with `s = −1` and `s = +1` respectively,
where `S_n = Σ_m t^{n(2m+1)}`, `t = q⁻¹` (`levelSeries n`). Written this way no division occurs.

Replacing `q` by `−q` sends `t ↦ −t` and `h ↦ −h`. Every exponent `n(2m+1)` has the parity
of `n`, so `S_n ↦ (−1)ⁿ S_n` (`levelSeries_rescale_neg_one`). Hence the exclusion coefficient
at `−q` equals the bosonic coefficient at `q`, term by term (`exclusion_neg_eq_bosonic`):
the two statistics are one slot read at the two square roots of `q²`. Equivalently, the bosonic
slot is the exclusion slot on the ladder `−q^{-(2m+1)}` of the type `−1` Verma module.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-verma-origin.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.SlotStatisticSwap

open PowerSeries QOU.MassTheory.Backing.MtowerVermaOrigin

variable {R : Type*} [CommRing R]

/-- **Level sums are parity-homogeneous**: `S_n(−t) = (−1)ⁿ S_n(t)`. -/
theorem levelSeries_rescale_neg_one (n : ℕ) :
    rescale (-1 : R) (levelSeries (R := R) n) = (-1 : R) ^ n • levelSeries (R := R) n := by
  ext k
  rw [coeff_rescale, levelSeries, coeff_mk, map_smul, coeff_mk, smul_eq_mul]
  split_ifs with hk
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp at hk; simp [hk]
    · have hdiv := Nat.div_add_mod k (2 * n)
      rw [hk] at hdiv
      rw [← hdiv, pow_add, pow_mul, pow_mul, neg_one_sq, one_pow]; ring
  · simp

/-- **The statistic swap.** Let `φ : R⟦t⟧ →+* A` read `t` at `q⁻¹` (its use is only through
`φ`), so that `φ ∘ rescale (−1)` reads `t` at `(−q)⁻¹`. Then `n` times the `xⁿ`-coefficient of
the exclusion slot at `−q`, namely `(−1)^{n+1} · h(−q) · S_n(−t)`, equals that of the bosonic
slot at `q`, namely `1^{n+1} · h(q) · S_n(t)`. -/
theorem exclusion_neg_eq_bosonic {A : Type*} [CommRing A] (q : Aˣ)
    (φ : PowerSeries R →+* A) (n : ℕ) :
    (-1 : A) ^ (n + 1) * (((-q : Aˣ) : A) - ↑(-q)⁻¹) *
        φ (rescale (-1 : R) (levelSeries n)) =
      (1 : A) ^ (n + 1) * ((q : A) - ↑q⁻¹) * φ (levelSeries n) := by
  have hφ : φ ((-1 : R) ^ n • levelSeries (R := R) n) = (-1 : A) ^ n * φ (levelSeries n) := by
    rw [Algebra.smul_def, map_mul]; simp
  rw [levelSeries_rescale_neg_one, hφ]
  simp only [Units.val_neg, inv_neg, one_pow, one_mul]
  have h2 : ((-1 : A) ^ n) * ((-1 : A) ^ n) = 1 := by
    rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  linear_combination ((q : A) - ↑q⁻¹) * φ (levelSeries n) * h2

end QOU.MassTheory.MTower.SlotStatisticSwap
