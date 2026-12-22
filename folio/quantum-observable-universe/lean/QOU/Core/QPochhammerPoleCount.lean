import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Set.Card
import Mathlib.Tactic

/-!
# The pole side of the pole-to-tetrahedron matching has exactly `n` points

Clause (1) of `conj:algebraic-geometric-dilog-equivalence` matches the roots of
the denominator `(x; q)_n = ∏_{k<n} (1 - x qᵏ)` with the `n` ideal tetrahedra
of a triangulation. A bijection needs the algebraic side to have exactly `n`
elements. The file `algebraic-geometric-dilog-equivalence.lean` proves only that
each `q^{-k}` is a root (`denomPolyLocal_roots_explicit`); it proves neither
that these are all the roots nor that they are distinct (bean `qou-mfdq`).

This module closes that count, over any integral domain, with `q` a unit:

* `qDenom_eq_zero_iff` — `x` is a root iff `x qᵏ = 1` for some `k < n`
  (integral domain; no inverse appears);
* `pole_eq_of_root_pair` — two indices giving the same root differ by a power
  `q^d = 1`;
* `qDenom_roots_ncard` — the root set has exactly `n` elements whenever `q`
  has no root-of-unity order below `n` (`q^d ≠ 1` for `0 < d < n`);
* `qDenom_roots_ncard_lt_of_root_of_unity` — and fewer than `n` when `q^d = 1`
  for some `0 < d < n`, so the count fails exactly at those roots of unity.

So the algebraic half of the matching is a set of exactly `n` points, for every
`q` that is not a root of unity of order `< n` (in particular every real
`q > 1`, which is a unit with no root-of-unity power). The geometric half, that a triangulation with `n` tetrahedra exists
and that the roots seed its shapes, stays the open conjecture.
-/

namespace QOU.Core.QPochhammerPoleCount

open Finset

variable {K : Type*}

/-- The `q`-Pochhammer denominator `(x; q)_n = ∏_{k<n} (1 - x qᵏ)`. -/
def qDenom [CommRing K] (q x : K) (n : ℕ) : K :=
  ∏ k ∈ range n, (1 - x * q ^ k)

/-- Roots of the denominator, ring-first: `x` is a root iff `x qᵏ = 1` for some
    `k < n`. -/
theorem qDenom_eq_zero_iff [CommRing K] [IsDomain K] (q x : K) (n : ℕ) :
    qDenom q x n = 0 ↔ ∃ k < n, x * q ^ k = 1 := by
  unfold qDenom
  rw [prod_eq_zero_iff]
  constructor
  · rintro ⟨k, hk, h⟩
    exact ⟨k, mem_range.mp hk, (sub_eq_zero.mp h).symm⟩
  · rintro ⟨k, hk, h⟩
    exact ⟨k, mem_range.mpr hk, by rw [h, sub_self]⟩

/-- Two indices `j ≤ k` hitting the same root force `q^(k-j) = 1`. -/
theorem pole_eq_of_root_pair [CommRing K] [IsDomain K] (q x : K) {j k : ℕ}
    (hjk : j ≤ k) (hj : x * q ^ j = 1) (hk : x * q ^ k = 1) :
    q ^ (k - j) = 1 := by
  have hx : x * q ^ j ≠ 0 := by rw [hj]; exact one_ne_zero
  have : x * q ^ j * q ^ (k - j) = x * q ^ j * 1 := by
    rw [mul_assoc, ← pow_add, Nat.add_sub_cancel' hjk, hk, hj, mul_one]
  exact mul_left_cancel₀ hx this

variable [CommRing K] [IsDomain K]

/-- With `q` a unit, the explicit poles `k ↦ (qᵏ)⁻¹` (inverse taken in `Kˣ`),
    `k < n`, are all the roots. -/
theorem qDenom_root_iff_pole (q : Kˣ) (x : K) (n : ℕ) :
    qDenom (q : K) x n = 0 ↔ ∃ k < n, x = ((q ^ k)⁻¹ : Kˣ) := by
  rw [qDenom_eq_zero_iff]
  refine exists_congr fun k => and_congr_right fun _ => ?_
  rw [← Units.val_pow_eq_pow_val]
  constructor
  · intro h
    calc x = x * ((q ^ k : Kˣ) : K) * ((q ^ k)⁻¹ : Kˣ) := by
          rw [mul_assoc, Units.mul_inv, mul_one]
      _ = ((q ^ k)⁻¹ : Kˣ) := by rw [h, one_mul]
  · intro h
    rw [h, Units.inv_mul]

/-- No small root of unity: distinct indices below `n` give distinct poles. -/
theorem pole_injOn (q : Kˣ) (n : ℕ)
    (hq1 : ∀ d, 0 < d → d < n → (q : K) ^ d ≠ 1) :
    Set.InjOn (fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) (Set.Iio n) := by
  intro j hj k hk h
  simp only [Set.mem_Iio] at hj hk
  have hu : (q ^ j)⁻¹ = (q ^ k)⁻¹ := Units.ext h
  have hjk : q ^ j = q ^ k := inv_injective hu
  have hj1 : (((q ^ k)⁻¹ : Kˣ) : K) * (q : K) ^ j = 1 := by
    rw [← Units.val_pow_eq_pow_val, hjk, Units.inv_mul]
  have hk1 : (((q ^ k)⁻¹ : Kˣ) : K) * (q : K) ^ k = 1 := by
    rw [← Units.val_pow_eq_pow_val, Units.inv_mul]
  rcases le_total j k with hle | hle
  · by_contra hne
    exact hq1 (k - j) (by omega) (by omega)
      (pole_eq_of_root_pair (q : K) _ hle hj1 hk1)
  · by_contra hne
    exact hq1 (j - k) (by omega) (by omega)
      (pole_eq_of_root_pair (q : K) _ hle hk1 hj1)

theorem qDenom_roots_eq_image (q : Kˣ) (n : ℕ) :
    {x : K | qDenom (q : K) x n = 0} =
      (fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) '' Set.Iio n := by
  ext x
  simp only [Set.mem_setOf_eq, Set.mem_image, Set.mem_Iio,
    qDenom_root_iff_pole q x n]
  exact ⟨fun ⟨k, hk, h⟩ => ⟨k, hk, h.symm⟩, fun ⟨k, hk, h⟩ => ⟨k, hk, h.symm⟩⟩

/-- **The pole count.** If `q` is a unit and `q^d ≠ 1` for `0 < d < n`, the
    denominator `(x; q)_n` has exactly `n` roots. -/
theorem qDenom_roots_ncard (q : Kˣ) (n : ℕ)
    (hq1 : ∀ d, 0 < d → d < n → (q : K) ^ d ≠ 1) :
    {x : K | qDenom (q : K) x n = 0}.ncard = n := by
  rw [qDenom_roots_eq_image, Set.ncard_image_of_injOn (pole_injOn q n hq1),
    Set.ncard_eq_toFinset_card', Set.toFinset_Iio, Nat.card_Iio]

/-- **The count fails at small roots of unity.** If `q^d = 1` for some
    `0 < d < n`, the denominator has fewer than `n` roots. -/
theorem qDenom_roots_ncard_lt_of_root_of_unity (q : Kˣ) (n d : ℕ)
    (hd0 : 0 < d) (hdn : d < n) (hqd : q ^ d = 1) :
    {x : K | qDenom (q : K) x n = 0}.ncard < n := by
  have hsub : (fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) '' Set.Iio n ⊆
      (fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) '' (Set.Iio n \ {d}) := by
    rintro _ ⟨k, hk, rfl⟩
    by_cases hkd : k = d
    · refine ⟨0, ⟨Set.mem_Iio.mpr (by omega), by simp; omega⟩, ?_⟩
      simp [hkd, hqd]
    · exact ⟨k, ⟨hk, hkd⟩, rfl⟩
  rw [qDenom_roots_eq_image]
  calc ((fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) '' Set.Iio n).ncard
      ≤ ((fun k : ℕ => (((q ^ k)⁻¹ : Kˣ) : K)) '' (Set.Iio n \ {d})).ncard :=
        Set.ncard_le_ncard hsub (((Set.finite_Iio n).diff).image _)
    _ ≤ (Set.Iio n \ {d}).ncard := Set.ncard_image_le ((Set.finite_Iio n).diff)
    _ < n := by
        rw [Set.ncard_diff_singleton_of_mem (Set.mem_Iio.mpr hdn),
          Set.ncard_eq_toFinset_card', Set.toFinset_Iio, Nat.card_Iio]
        omega

end QOU.Core.QPochhammerPoleCount
