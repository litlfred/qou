import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
import MathlibExt.RangeEqIco

/-!
# General Cyclotomic Depth-3 Orbit Sum at Every `N`

Algebraic formalisation of `prop:cyclotomic-cl3-orbit-sum-general` over any
characteristic-zero field `K` equipped with a primitive `N`-th root of unity `ζ`.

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
cyclotomic orbit sum over any field `K`. -/
def cl3OrbitSumPredicted {K : Type*} [Field K] (N : ℕ) (zeta3 : K) : K :=
  -(((N : K) ^ 2 - 1) / (N : K) ^ 2) * zeta3

/-- Algebraic cosine `(z + z⁻¹) / 2` on units/roots of unity in `K`. -/
def algCos {K : Type*} [Field K] (z : K) : K :=
  (z + z⁻¹) / 2

/-- Truncated depth-3 harmonic sum `∑_{m = 1}^M 1 / m³` in `K`. -/
def zeta3Trunc {K : Type*} [Field K] (M : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 M, 1 / (m : K) ^ 3

/-- Truncated depth-3 cyclotomic cosine series `∑_{m = 1}^M algCos(z^m) / m³`. -/
def cl3Trunc {K : Type*} [Field K] (z : K) (M : ℕ) : K :=
  ∑ m ∈ Finset.Icc 1 M, algCos (z ^ m) / (m : K) ^ 3

/-- **The `N = 5` closed form** (the Bring / `ζ₅` row of
`prop:cyclotomic-cl3-orbit-sum-general`): `cl3OrbitSumPredicted 5 zeta3 = -(24/25) · zeta3`. -/
theorem orbit_sum_at_five {K : Type*} [Field K] [CharZero K] (zeta3 : K) :
    cl3OrbitSumPredicted 5 zeta3 = -(24 / 25) * zeta3 := by
  unfold cl3OrbitSumPredicted
  field_simp
  ring

/-- Adding `(24 / 25) · zeta3` to the predicted orbit sum at `N = 5` cancels to zero. -/
theorem orbit_sum_at_five_add_eq_zero {K : Type*} [Field K] [CharZero K] (zeta3 : K) :
    cl3OrbitSumPredicted 5 zeta3 + (24 / 25) * zeta3 = 0 := by
  rw [orbit_sum_at_five zeta3]
  ring

/-- Power-sum orthogonality over a primitive `N`-th root of unity `ζ : K`. -/
theorem sum_pow_roots {K : Type*} [Field K] {N : ℕ} (_hN : 1 ≤ N) {ζ : K}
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
    rw [geom_sum_eq hz1, hzN]
    simp [hd]

/-- **Algebraic cosine character sum over `N`-th roots of unity**:
`∑_{k = 0}^{N - 1} algCos(ζ^{km}) = N` when `N ∣ m` and `0` otherwise. -/
theorem sum_cos_roots {K : Type*} [Field K] [CharZero K] {N : ℕ} (hN : 1 ≤ N)
    {ζ : K} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.range N, algCos (ζ ^ (k * m)) = if N ∣ m then (N : K) else 0 := by
  have hζinv : IsPrimitiveRoot ζ⁻¹ N := hζ.inv
  have hterm : ∀ k : ℕ, algCos (ζ ^ (k * m)) = ((ζ ^ m) ^ k + ((ζ⁻¹) ^ m) ^ k) / 2 := by
    intro k
    unfold algCos
    rw [mul_comm k m, pow_mul, inv_pow, inv_pow]
  simp_rw [hterm, add_div, Finset.sum_add_distrib, ← Finset.sum_div]
  rw [sum_pow_roots hN hζ m, sum_pow_roots hN hζinv m]
  split_ifs <;> ring

/-- Non-trivial orbit character sum over `1 ≤ k < N`. -/
theorem sum_cos_roots_Ico {K : Type*} [Field K] [CharZero K] {N : ℕ} (hN : 1 ≤ N)
    {ζ : K} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ k ∈ Finset.Ico 1 N, algCos (ζ ^ (k * m)) = (if N ∣ m then (N : K) else 0) - 1 := by
  have h := sum_cos_roots hN hζ m
  rw [Finset.range_eq_Ico_fun, Finset.sum_eq_sum_Ico_succ_bot (by omega)] at h
  have h0 : algCos (ζ ^ (0 * m)) = 1 := by
    unfold algCos
    simp
  rw [h0] at h
  linear_combination h

/-- Exact finite-horizon sublattice summation of multiples of `N` inside `1 .. N·M`. -/
theorem sum_multiples_inv_cube {K : Type*} [Field K] [CharZero K]
    (N M : ℕ) (hN : 1 ≤ N) :
    ∑ m ∈ Finset.Icc 1 (N * M), (if N ∣ m then 1 / (m : K) ^ 3 else 0)
      = zeta3Trunc M / (N : K) ^ 3 := by
  unfold zeta3Trunc
  rw [← Finset.sum_filter]
  have hN0 : (N : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  symm
  rw [Finset.sum_div]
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
    push_cast
    field_simp

/-- **Exact finite-horizon `Cl₃` orbit identity**: for every `N ≥ 1`, primitive
`N`-th root `ζ : K`, and horizon `M : ℕ`,
`∑_{k=1}^{N-1} cl3Trunc(ζ^k, N·M) = zeta3Trunc(M) / N² - zeta3Trunc(N·M)`. -/
theorem cl3_orbit_partial_sum {K : Type*} [Field K] [CharZero K]
    (N M : ℕ) (hN : 1 ≤ N) {ζ : K} (hζ : IsPrimitiveRoot ζ N) :
    ∑ k ∈ Finset.Ico 1 N, cl3Trunc (ζ ^ k) (N * M)
      = zeta3Trunc M / (N : K) ^ 2 - zeta3Trunc (N * M) := by
  unfold cl3Trunc
  rw [Finset.sum_comm]
  have hinner : ∀ m : ℕ,
      ∑ k ∈ Finset.Ico 1 N, algCos ((ζ ^ k) ^ m) / (m : K) ^ 3
        = (N : K) * (if N ∣ m then 1 / (m : K) ^ 3 else 0) - 1 / (m : K) ^ 3 := by
    intro m
    simp_rw [← pow_mul]
    rw [← Finset.sum_div, sum_cos_roots_Ico hN hζ m]
    split_ifs <;> ring
  simp_rw [hinner, Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [sum_multiples_inv_cube N M hN]
  unfold zeta3Trunc
  have hN0 : (N : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  field_simp

/-- **Theorem B (`prop:cyclotomic-cl3-orbit-sum-general`) — cyclotomic orbit sum
at every `N ≥ 1` and horizon `M`.**

For every characteristic-zero field `K`, integer `N ≥ 1`, primitive `N`-th root
of unity `ζ : K`, and truncation horizon `M : ℕ`, the nontrivial cyclotomic
orbit sum plus the `[M, N·M]` harmonic tail increment equals the exact closed
form `cl3OrbitSumPredicted N (zeta3Trunc M) = -((N² - 1) / N²) · zeta3Trunc(M)`. -/
theorem cl3_orbit_sum {K : Type*} [Field K] [CharZero K]
    (N M : ℕ) (hN : 1 ≤ N) {ζ : K} (hζ : IsPrimitiveRoot ζ N) :
    (∑ k ∈ Finset.Ico 1 N, cl3Trunc (ζ ^ k) (N * M))
        + (zeta3Trunc (N * M) - zeta3Trunc M)
      = cl3OrbitSumPredicted N (zeta3Trunc M) := by
  rw [cl3_orbit_partial_sum N M hN hζ]
  unfold cl3OrbitSumPredicted
  have hN0 : (N : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  field_simp
  ring

end QOU.BraidKnot.CyclotomicCl3OrbitSum
