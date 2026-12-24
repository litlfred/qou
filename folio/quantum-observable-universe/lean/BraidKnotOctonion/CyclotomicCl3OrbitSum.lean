import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-!
# General Cyclotomic Depth-3 Orbit Sum at Every `N`

Algebraic formalisation of `prop:cyclotomic-cl3-orbit-sum-general` over any
integral domain `K` in which `2` and `N` are units, equipped with a primitive `N`-th
root of unity `ζ`. Reciprocals are `Ring.inverse`, so in a field they are the usual ones.
The orthogonality of characters fails with zero divisors: in `ℤ/8` the element `3` has
order `2`, but `1 + 3 = 4 ≠ 0`.

Under the cyclotomic representation of angles, the angle `2πk/N` corresponds to
`ζ^k` and its cosine to the algebraic Chebyshev character

    algCos(z) = (z + z⁻¹) / 2.

This module proves:
1. **`orbit_sum_at_five` / `orbit_sum_at_five_add_eq_zero`**: the `N = 5`
   Bring-surface evaluation `cl3OrbitSumPredicted 5 zeta3 = -(24 / 25) * zeta3`.
2. **`sum_cos_roots`**: exact roots-of-unity character orthogonality
   `∑_{k = 0}^{N - 1} algCos(ζ^{km}) = N` if `N ∣ m` and `0` otherwise.
3. **`cl3_orbit_partial_sum` / `cl3_orbit_sum`**: for every `N ≥ 1`, primitive
   `N`-th root `ζ : K`, and truncation horizon `M : ℕ`, summing the truncated
   depth-3 cyclotomic series `cl3Trunc(ζ^k, N·M)` across nontrivial `N`-th roots
   `1 ≤ k < N` yields

       ∑_{k=1}^{N-1} cl3Trunc(ζ^k, N·M)
         = (1 / N²) · zeta3Trunc(M) - zeta3Trunc(N·M),

   so after adding the finite-horizon tail increment
   `zeta3Trunc(N·M) - zeta3Trunc(M)` one obtains the exact closed form
   `cl3OrbitSumPredicted N (zeta3Trunc M) = -((N² - 1) / N²) · zeta3Trunc(M)`.

The archimedean `tsum` / `Real.cos` specialisation lives in
`QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal`.

-- Ref: [bloch2000] Bloch, Higher regulators, K-theory and zeta functions of elliptic curves, CRM 11 (2000)
-- Ref: [zagier1986] Zagier, Hyperbolic manifolds and special values of Dedekind zeta-functions, Invent. Math. 83 (1986)
-/

namespace QOU.BraidKnot.CyclotomicCl3OrbitSum

/-- Predicted closed-form multiplier `-((N² - 1) / N²) · zeta3` for the depth-3
cyclotomic orbit sum over any commutative ring `K`. -/
noncomputable def cl3OrbitSumPredicted {K : Type*} [CommRing K] (N : ℕ) (zeta3 : K) : K :=
  -(((N : K) ^ 2 - 1) * Ring.inverse ((N : K) ^ 2)) * zeta3

/-- Algebraic cosine `(z + z⁻¹) / 2` on units/roots of unity in `K`. -/
noncomputable def algCos {K : Type*} [CommRing K] (z : K) : K :=
  (z + Ring.inverse z) * Ring.inverse 2

/-- Truncated depth-3 harmonic sum `∑_{m = 1}^M 1 / m³` in `K`. -/
noncomputable def zeta3Trunc {K : Type*} [CommRing K] (M : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 M, Ring.inverse ((m : K) ^ 3)

/-- Truncated depth-3 cyclotomic cosine series `∑_{m = 1}^M algCos(z^m) / m³`. -/
noncomputable def cl3Trunc {K : Type*} [CommRing K] (z : K) (M : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 M, algCos (z ^ m) * Ring.inverse ((m : K) ^ 3)

/-- **The `N = 5` closed form** (the Bring / `ζ₅` row of
`prop:cyclotomic-cl3-orbit-sum-general`): `cl3OrbitSumPredicted 5 zeta3 = -(24/25) · zeta3`. -/
theorem orbit_sum_at_five {K : Type*} [CommRing K] (zeta3 : K) :
    cl3OrbitSumPredicted 5 zeta3 = -(24 * Ring.inverse 25) * zeta3 := by
  unfold cl3OrbitSumPredicted
  norm_num

/-- Adding `(24 / 25) · zeta3` to the predicted orbit sum at `N = 5` cancels to zero. -/
theorem orbit_sum_at_five_add_eq_zero {K : Type*} [CommRing K] (zeta3 : K) :
    cl3OrbitSumPredicted 5 zeta3 + (24 * Ring.inverse 25) * zeta3 = 0 := by
  rw [orbit_sum_at_five zeta3]
  ring

/-- Power-sum orthogonality over a primitive `N`-th root of unity `ζ : K`. -/
theorem sum_pow_roots {K : Type*} [CommRing K] [IsDomain K] {N : ℕ} (_hN : 1 ≤ N) {ζ : K}
    (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.range N, (ζ ^ m) ^ k = if N ∣ m then (N : K) else 0 := by
  by_cases hd : N ∣ m
  · obtain ⟨j, rfl⟩ := hd
    have hz1 : ζ ^ (N * j) = 1 := by
      rw [pow_mul, hζ.pow_eq_one, one_pow]
    simp [hz1]
  · have hz1 : ζ ^ m ≠ 1 := fun h => hd (hζ.dvd_of_pow_eq_one m h)
    have hzN : (ζ ^ m) ^ N = 1 := by
      rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
    rw [if_neg hd]
    refine (mul_eq_zero.mp ?_).resolve_right (sub_ne_zero.mpr hz1)
    rw [geom_sum_mul, hzN, sub_self]

/-- **Algebraic cosine character sum over `N`-th roots of unity**:
`∑_{k = 0}^{N - 1} algCos(ζ^{km}) = N` when `N ∣ m` and `0` otherwise. -/
theorem sum_cos_roots {K : Type*} [CommRing K] [IsDomain K] {N : ℕ} (hN : 1 ≤ N)
    (h2 : IsUnit (2 : K)) {ζ : K} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.range N, algCos (ζ ^ (k * m)) = if N ∣ m then (N : K) else 0 := by
  have hu : IsUnit ζ := hζ.isUnit (by omega)
  have hu1 : ζ * Ring.inverse ζ = 1 := Ring.mul_inverse_cancel _ hu
  have hζinv : IsPrimitiveRoot (Ring.inverse ζ) N := by
    obtain ⟨u, rfl⟩ := hu
    rw [Ring.inverse_unit]
    exact IsPrimitiveRoot.coe_units_iff.mpr (IsPrimitiveRoot.coe_units_iff.mp hζ).inv
  have hterm : ∀ k : ℕ, algCos (ζ ^ (k * m)) =
      ((ζ ^ m) ^ k + ((Ring.inverse ζ) ^ m) ^ k) * Ring.inverse 2 := by
    intro k
    rw [algCos, mul_comm k m, ← Ring.inverse_pow, pow_mul, pow_mul]
  simp_rw [hterm, ← Finset.sum_mul, Finset.sum_add_distrib]
  rw [sum_pow_roots hN hζ m, sum_pow_roots hN hζinv m, ← mul_two, mul_assoc,
    Ring.mul_inverse_cancel _ h2, mul_one]

/-- Non-trivial orbit character sum over `1 ≤ k < N`. -/
theorem sum_cos_roots_Ico {K : Type*} [CommRing K] [IsDomain K] {N : ℕ} (hN : 1 ≤ N)
    (h2 : IsUnit (2 : K)) {ζ : K} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ico 1 N, algCos (ζ ^ (k * m)) = (if N ∣ m then (N : K) else 0) - 1 := by
  have h := sum_cos_roots hN h2 hζ m
  rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega)] at h
  have h0 : algCos (ζ ^ (0 * m)) = 1 := by
    rw [zero_mul, pow_zero, algCos, Ring.inverse_one, one_add_one_eq_two]
    exact Ring.mul_inverse_cancel _ h2
  rw [h0] at h
  linear_combination h

/-- Exact finite-horizon sublattice summation of multiples of `N` inside `1 .. N·M`. -/
theorem sum_multiples_inv_cube {K : Type*} [CommRing K]
    (N M : ℕ) (hN : 1 ≤ N) :
    ∑ m ∈ Finset.Icc 1 (N * M), (if N ∣ m then Ring.inverse ((m : K) ^ 3) else 0)
      = zeta3Trunc M * Ring.inverse ((N : K) ^ 3) := by
  unfold zeta3Trunc
  rw [← Finset.sum_filter]
  symm
  rw [Finset.sum_mul]
  refine Finset.sum_nbij (fun j => N * j) ?_ ?_ ?_ ?_
  · intro j hj
    rw [Finset.mem_Icc] at hj
    rw [Finset.mem_filter, Finset.mem_Icc]
    refine ⟨⟨?_, Nat.mul_le_mul_left N hj.2⟩, dvd_mul_right N j⟩
    exact le_trans hj.1 (Nat.le_mul_of_pos_left j (by omega))
  · intro a _ b _ hab
    exact Nat.eq_of_mul_eq_mul_left (by omega) hab
  · intro m hm
    rw [Finset.mem_coe, Finset.mem_filter, Finset.mem_Icc] at hm
    rcases hm with ⟨⟨hm1, hmNM⟩, j, rfl⟩
    refine ⟨j, Finset.mem_coe.mpr (Finset.mem_Icc.mpr ⟨?_, ?_⟩), rfl⟩
    · by_contra hj0
      push_neg at hj0
      have hjz : j = 0 := by omega
      subst hjz
      omega
    · exact Nat.le_of_mul_le_mul_left hmNM (by omega)
  · intro j _
    rw [Nat.cast_mul, mul_pow, Ring.mul_inverse_rev]

/-- **Exact finite-horizon `Cl₃` orbit identity**: for every `N ≥ 1`, primitive
`N`-th root `ζ : K`, and horizon `M : ℕ`,
`∑_{k=1}^{N-1} cl3Trunc(ζ^k, N·M) = zeta3Trunc(M) / N² - zeta3Trunc(N·M)`. -/
theorem cl3_orbit_partial_sum {K : Type*} [CommRing K] [IsDomain K]
    (h2 : IsUnit (2 : K)) (N M : ℕ) (hN : 1 ≤ N) (hNu : IsUnit (N : K)) {ζ : K} (hζ : IsPrimitiveRoot ζ N) :
    ∑ k ∈ Finset.Ico 1 N, cl3Trunc (ζ ^ k) (N * M)
      = zeta3Trunc M * Ring.inverse ((N : K) ^ 2) - zeta3Trunc (N * M) := by
  unfold cl3Trunc
  rw [Finset.sum_comm]
  have hinner : ∀ m : ℕ,
      ∑ k ∈ Finset.Ico 1 N, algCos ((ζ ^ k) ^ m) * Ring.inverse ((m : K) ^ 3)
        = (N : K) * (if N ∣ m then Ring.inverse ((m : K) ^ 3) else 0) - Ring.inverse ((m : K) ^ 3) := by
    intro m
    simp_rw [← pow_mul]
    rw [← Finset.sum_mul, sum_cos_roots_Ico hN h2 hζ m]
    split_ifs <;> ring
  simp_rw [hinner, Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [sum_multiples_inv_cube N M hN]
  unfold zeta3Trunc
  have e : (N : K) * Ring.inverse ((N : K) ^ 3) = Ring.inverse ((N : K) ^ 2) := by
    rw [pow_succ (N : K) 2, Ring.mul_inverse_rev, ← mul_assoc, Ring.mul_inverse_cancel _ hNu,
      one_mul]
  linear_combination (∑ m ∈ Finset.Icc 1 M, Ring.inverse ((m : K) ^ 3)) * e

/-- **Theorem B (`prop:cyclotomic-cl3-orbit-sum-general`) — cyclotomic orbit sum
at every `N ≥ 1` and horizon `M`.**

For every characteristic-zero field `K`, integer `N ≥ 1`, primitive `N`-th root
of unity `ζ : K`, and truncation horizon `M : ℕ`, the nontrivial cyclotomic
orbit sum plus the `[M, N·M]` harmonic tail increment equals the exact closed
form `cl3OrbitSumPredicted N (zeta3Trunc M) = -((N² - 1) / N²) · zeta3Trunc(M)`. -/
theorem cl3_orbit_sum {K : Type*} [CommRing K] [IsDomain K]
    (h2 : IsUnit (2 : K)) (N M : ℕ) (hN : 1 ≤ N) (hNu : IsUnit (N : K)) {ζ : K} (hζ : IsPrimitiveRoot ζ N) :
    (∑ k ∈ Finset.Ico 1 N, cl3Trunc (ζ ^ k) (N * M))
        + (zeta3Trunc (N * M) - zeta3Trunc M)
      = cl3OrbitSumPredicted N (zeta3Trunc M) := by
  rw [cl3_orbit_partial_sum h2 N M hN hNu hζ]
  unfold cl3OrbitSumPredicted
  linear_combination (zeta3Trunc M : K) * Ring.mul_inverse_cancel _ (hNu.pow 2)

end QOU.BraidKnot.CyclotomicCl3OrbitSum
