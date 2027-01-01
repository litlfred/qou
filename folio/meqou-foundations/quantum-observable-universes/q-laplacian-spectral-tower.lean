import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

namespace QOU.QLaplacianSpectralTower

/-! Ring-first q-integer tower: `u = q`, `v = q⁻¹`, `u * v = 1`, no fractions. -/

section Tower
variable {R : Type*} [CommRing R]

/-- Numerator `q^k - q^{-k}` of the q-integer. -/
def qnum (u v : R) (k : ℕ) : R := u ^ k - v ^ k

/-- Symmetric q-integer `[k]_q = q^{k-1} + q^{k-3} + ⋯ + q^{1-k}`, by recursion. -/
def qint (u v : R) : ℕ → R
  | 0 => 0
  | k + 1 => u ^ k + v * qint u v k

/-- `q^k - q^{-k} = (q - q⁻¹)[k]_q`. -/
theorem qnum_eq (u v : R) (k : ℕ) : qnum u v k = (u - v) * qint u v k := by
  induction k with
  | zero => simp [qnum, qint]
  | succ k ih =>
    simp only [qnum, qint] at *
    linear_combination v * ih

theorem pow_inv_pow (u v : R) (huv : u * v = 1) (k : ℕ) : u ^ k * v ^ k = 1 := by
  rw [← mul_pow, huv, one_pow]

/-- At a root of unity `q^{2r} = 1`: `q^{-r} = q^r`. -/
theorem inv_pow_eq (u v : R) (huv : u * v = 1) (r : ℕ) (hr : u ^ (2 * r) = 1) :
    v ^ r = u ^ r := by
  have h1 := pow_inv_pow u v huv r
  have h2 : u ^ r * u ^ r = 1 := by rw [← pow_add, ← two_mul, hr]
  calc v ^ r = (u ^ r * u ^ r) * v ^ r := by rw [h2, one_mul]
    _ = u ^ r * (u ^ r * v ^ r) := by ring
    _ = u ^ r := by rw [h1, mul_one]

theorem qnum_root (u v : R) (huv : u * v = 1) (r : ℕ) (hr : u ^ (2 * r) = 1) :
    qnum u v r = 0 := by
  simp [qnum, inv_pow_eq u v huv r hr]

/-- Periodicity: `[k+r]` numerator is `q^r` times the `[k]` numerator. -/
theorem qnum_add (u v : R) (huv : u * v = 1) (r : ℕ) (hr : u ^ (2 * r) = 1) (k : ℕ) :
    qnum u v (k + r) = u ^ r * qnum u v k := by
  simp only [qnum, pow_add, inv_pow_eq u v huv r hr]; ring

/-- Reflection: `[r-k]` numerator is `-q^r` times the `[k]` numerator. -/
theorem qnum_reflect (u v : R) (huv : u * v = 1) (r : ℕ) (hr : u ^ (2 * r) = 1) (k : ℕ)
    (hk : k ≤ r) : qnum u v (r - k) = -(u ^ r * qnum u v k) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
  have hv := inv_pow_eq u v huv (k + m) hr
  have h1 := pow_inv_pow u v huv k
  simp only [Nat.add_sub_cancel_left, qnum]
  rw [pow_add] at hv
  rw [pow_add]
  linear_combination (-(u ^ k)) * hv + (v ^ m - u ^ m) * h1
end Tower

section Regular
variable {R : Type*} [CommRing R]

/-- With `q - q⁻¹` not a zero divisor and `q^{2r} = 1`: `[r]_q = 0`. -/
theorem qint_root (u v : R) (huv : u * v = 1) (hne : u - v ∈ nonZeroDivisors R) (r : ℕ) (hr : u ^ (2 * r) = 1) :
    qint u v r = 0 := by
  have h := qnum_root u v huv r hr
  rw [qnum_eq] at h
  exact mem_nonZeroDivisors_iff_right.1 hne _ (by rw [mul_comm, h])

theorem qint_sq_add (u v : R) (huv : u * v = 1) (hne : u - v ∈ nonZeroDivisors R) (r : ℕ) (hr : u ^ (2 * r) = 1)
    (k : ℕ) : qint u v (k + r) ^ 2 = qint u v k ^ 2 := by
  have h := qnum_add u v huv r hr k
  rw [qnum_eq, qnum_eq] at h
  have h2 : (u - v) ^ 2 * (qint u v (k + r) ^ 2 - qint u v k ^ 2) = 0 := by
    linear_combination ((u - v) * qint u v (k + r) + u ^ r * ((u - v) * qint u v k)) * h
      + ((u - v) * qint u v k) ^ 2 * hr
  have := mem_nonZeroDivisors_iff_right.1 (pow_mem hne 2) _ (by rw [mul_comm, h2])
  exact sub_eq_zero.mp this

/-- **Truncation of the spectral tower.** At `q^{2r} = 1` with `q - q⁻¹` not a zero divisor, every value
`[k]_q²` already occurs among `[0]_q², …, [r-1]_q²`. (The vanishing `[r]_q = 0` is `qint_root`.) -/
theorem q_laplacian_spectral_tower (u v : R) (huv : u * v = 1) (hne : u - v ∈ nonZeroDivisors R) (r : ℕ)
    (hr0 : 0 < r) (hr : u ^ (2 * r) = 1) (k : ℕ) :
    ∃ j < r, qint u v k ^ 2 = qint u v j ^ 2 := by
  refine ⟨k % r, Nat.mod_lt _ hr0, ?_⟩
  conv_lhs => rw [← Nat.mod_add_div k r]
  induction k / r with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ, ← add_assoc, qint_sq_add u v huv hne r hr, ih]
end Regular

section Realisation
variable {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]

/-- **Monomial realisation.** If `σ z = q z` and `τ z = q⁻¹ z`, then on `z^k`
the operator `T = σ - τ` (that is, `(q - q⁻¹) z D_q`) acts by `q^k - q^{-k}`,
so `T²`, which is `-(q - q⁻¹)² Δ_q`, acts by `(q^k - q^{-k})²`:
`Δ_q z^k = -[k]_q² z^k`. -/
theorem monomial_eigen (σ τ : S →ₐ[R] S) (u v : R) (z : S)
    (hσ : σ z = u • z) (hτ : τ z = v • z) (k : ℕ) :
    σ (z ^ k) - τ (z ^ k) = qnum u v k • z ^ k ∧
      σ (σ (z ^ k) - τ (z ^ k)) - τ (σ (z ^ k) - τ (z ^ k)) = qnum u v k ^ 2 • z ^ k := by
  have e1 : σ (z ^ k) = u ^ k • z ^ k := by rw [map_pow, hσ, smul_pow]
  have e2 : τ (z ^ k) = v ^ k • z ^ k := by rw [map_pow, hτ, smul_pow]
  have e3 : σ (z ^ k) - τ (z ^ k) = qnum u v k • z ^ k := by rw [e1, e2, qnum, sub_smul]
  refine ⟨e3, ?_⟩
  rw [e3, map_smul, map_smul, e1, e2, smul_smul, smul_smul, ← sub_smul, qnum]
  congr 1; ring
end Realisation

section Statement
variable {R : Type*} [CommRing R]

/-- If `q^{2k} - 1` is not a zero divisor, neither is the `q`-integer `[k]_q`: it divides
`q^k - q^{-k} = q^{-k}(q^{2k} - 1)`. -/
theorem qint_regular (u v : R) (huv : u * v = 1) (k : ℕ)
    (hreg : u ^ (2 * k) - 1 ∈ nonZeroDivisors R) : qint u v k ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right] at hreg ⊢
  intro x hx
  refine hreg x ?_
  have h1 := pow_inv_pow u v huv k
  have h2 := qnum_eq u v k
  rw [qnum] at h2
  have e : u ^ (2 * k) = u ^ k * u ^ k := by rw [two_mul, pow_add]
  rw [e]
  linear_combination (u ^ k * (u - v)) * hx + (x * u ^ k) * h2 + x * h1

theorem sub_inv_regular (u v : R) (huv : u * v = 1)
    (hreg : u ^ (2 * 1) - 1 ∈ nonZeroDivisors R) : u - v ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right] at hreg ⊢
  exact fun x hx => hreg x (by linear_combination u * hx + x * huv)

/-- In a domain a primitive `2r`-th root of unity satisfies the hypotheses of
`q_laplacian_spectral_tower_statement`. -/
theorem regular_of_primitive [NoZeroDivisors R] (u : R) (r : ℕ)
    (hprim : IsPrimitiveRoot u (2 * r)) :
    u ^ (2 * r) = 1 ∧ ∀ k, 0 < k → k < r → u ^ (2 * k) - 1 ∈ nonZeroDivisors R := by
  refine ⟨hprim.pow_eq_one, fun k h0 hk => ?_⟩
  have hne : u ^ (2 * k) - 1 ≠ 0 :=
    sub_ne_zero.2 (hprim.pow_ne_one_of_pos_of_lt (by omega) (by omega))
  rw [mem_nonZeroDivisors_iff_right]
  exact fun x hx => (mul_eq_zero.1 hx).resolve_right hne

/-- **Bundled statement of `prop:q-laplacian-spectral-tower`**, over any nonzero commutative ring.
With `q = u`, `q⁻¹ = v`: the operator `σ − τ` (that is `(q − q⁻¹) z D_q`) acts on `z^k` by
`q^k − q^{-k} = (q − q⁻¹)[k]_q` and its square by the square of that; and if `q^{2r} = 1`, `r ≥ 2`,
and `q^{2k} - 1` is not a zero divisor for `0 < k < r`, then `[r]_q = 0`, every `[k]_q²` equals some
`[j]_q²` with `j < r`, `[1]_q, …, [r-1]_q` are not zero divisors, and the nonzero values of the
tower are exactly `[1]_q², …, [r-1]_q²`. -/
theorem q_laplacian_spectral_tower_statement [Nontrivial R] (u v : R) (huv : u * v = 1) (r : ℕ)
    (hr2 : 2 ≤ r) (hr : u ^ (2 * r) = 1)
    (hreg : ∀ k, 0 < k → k < r → u ^ (2 * k) - 1 ∈ nonZeroDivisors R) :
    (∀ {S : Type*} [CommRing S] [Algebra R S] (σ τ : S →ₐ[R] S) (z : S),
      σ z = u • z → τ z = v • z → ∀ k : ℕ,
        σ (z ^ k) - τ (z ^ k) = ((u - v) * qint u v k) • z ^ k ∧
        σ (σ (z ^ k) - τ (z ^ k)) - τ (σ (z ^ k) - τ (z ^ k))
          = ((u - v) * qint u v k) ^ 2 • z ^ k) ∧
    qint u v r = 0 ∧
    (∀ k : ℕ, ∃ j < r, qint u v k ^ 2 = qint u v j ^ 2) ∧
    (∀ k : ℕ, 0 < k → k < r → qint u v k ∈ nonZeroDivisors R) ∧
    {x : R | ∃ k : ℕ, x = qint u v k ^ 2 ∧ x ≠ 0} =
      {x : R | ∃ j : ℕ, 0 < j ∧ j < r ∧ x = qint u v j ^ 2} := by
  have hne := sub_inv_regular u v huv (hreg 1 one_pos (by omega))
  have hr0 : 0 < r := by omega
  have hnz := fun k h0 hk => qint_regular u v huv k (hreg k h0 hk)
  refine ⟨fun σ τ z hσ hτ k => ?_, qint_root u v huv hne r hr,
    q_laplacian_spectral_tower u v huv hne r hr0 hr, hnz, ?_⟩
  · rw [← qnum_eq]
    exact monomial_eigen σ τ u v z hσ hτ k
  · ext x
    constructor
    · rintro ⟨k, rfl, hx⟩
      obtain ⟨j, hj, hkj⟩ := q_laplacian_spectral_tower u v huv hne r hr0 hr k
      refine ⟨j, Nat.pos_of_ne_zero fun hj0 => hx ?_, hj, hkj⟩
      rw [hkj, hj0]
      simp [qint]
    · rintro ⟨j, hj0, hjr, rfl⟩
      exact ⟨j, rfl, nonZeroDivisors.ne_zero (pow_mem (hnz j hj0 hjr) 2)⟩
end Statement

end QOU.QLaplacianSpectralTower
