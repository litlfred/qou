import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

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

section Domain
variable {R : Type*} [CommRing R] [IsDomain R]

/-- With `q ≠ q⁻¹` and `q^{2r} = 1`: `[r]_q = 0`. -/
theorem qint_root (u v : R) (huv : u * v = 1) (hne : u ≠ v) (r : ℕ) (hr : u ^ (2 * r) = 1) :
    qint u v r = 0 := by
  have h := qnum_root u v huv r hr
  rw [qnum_eq] at h
  exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hne)

theorem qint_sq_add (u v : R) (huv : u * v = 1) (hne : u ≠ v) (r : ℕ) (hr : u ^ (2 * r) = 1)
    (k : ℕ) : qint u v (k + r) ^ 2 = qint u v k ^ 2 := by
  have h := qnum_add u v huv r hr k
  rw [qnum_eq, qnum_eq] at h
  have h2 : (u - v) ^ 2 * (qint u v (k + r) ^ 2 - qint u v k ^ 2) = 0 := by
    linear_combination ((u - v) * qint u v (k + r) + u ^ r * ((u - v) * qint u v k)) * h
      + ((u - v) * qint u v k) ^ 2 * hr
  have := (mul_eq_zero.mp h2).resolve_left (pow_ne_zero 2 (sub_ne_zero.mpr hne))
  exact sub_eq_zero.mp this

/-- **Truncation of the spectral tower.** At `q^{2r} = 1` with `q² ≠ 1`, every value
`[k]_q²` already occurs among `[0]_q², …, [r-1]_q²`, and `[r]_q = 0`. -/
theorem q_laplacian_spectral_tower (u v : R) (huv : u * v = 1) (hne : u ≠ v) (r : ℕ)
    (hr0 : 0 < r) (hr : u ^ (2 * r) = 1) (k : ℕ) :
    ∃ j < r, qint u v k ^ 2 = qint u v j ^ 2 := by
  refine ⟨k % r, Nat.mod_lt _ hr0, ?_⟩
  conv_lhs => rw [← Nat.mod_add_div k r]
  induction k / r with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ, ← add_assoc, qint_sq_add u v huv hne r hr, ih]
end Domain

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

end QOU.QLaplacianSpectralTower
