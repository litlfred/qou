import Mathlib.Algebra.Polynomial.HasseDeriv
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The divided-power half of the heat-kernel coefficient `1/(4π)`

Bean `qou-l4t2`. The leading Minakshisundaram–Pleijel coefficient on a surface is
`a₀ = t / M(t) = 1/(4π)`, where `M(t) = ∫_{ℝ²} exp(−|z|²/(4t)) dz = 4πt` is the mass of the
flat Gaussian. That integral is proved over `ℝ` in the `Transcendental` companion
`QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian` (`gaussMass_eq`). This file is
the other half: everything in the heat-kernel computation **except** that one normalisation is
divided-power arithmetic over `ℤ`. There is no `ℝ`, no `π`, no integral and no limit here.

## Results

* **Heat flow is the divided-power exponential.** On polynomials in one variable the heat
  semigroup is `e^{tΔ} P = Σ_j γ_j(tΔ) P` with `Δ = D²` and the divided powers
  `γ_j(tΔ) = t^j m_j · H_{2j}` (`heatFlow`), over any commutative ring. Over a `ℚ`-algebra this
  is `Σ_j (t^j / j!) · D^{2j} P`; the file states it in the `j!`-multiplied form
  `j! · γ_j(tΔ) = (tΔ)^j` (`factorial_smul_heatTerm`), so no factorial is inverted (owner,
  2026-12-03). The sum is finite: every truncation past `deg P / 2` gives the same polynomial
  (`heatFlowTrunc_eq`).
* **Integrality.** `D^{n} P = n! • H_n P` with the Hasse derivative `H_n`, so for `P ∈ ℤ[X]`
  every coefficient of `D^{n} P` is divisible by `n!` (`factorial_dvd_coeff_iterate_derivative`),
  and `D^{2j} P = j! • (m_j • H_{2j} P)` with the integer `m_j = (2j)!/j!`
  (`iterate_derivative_two_mul`). Hence `(tΔ)^j = j! · t^j · m_j · H_{2j}`: the divided power
  `γ_j(tΔ)` is defined over `ℤ` (`factorial_smul_heatTerm`, `heatFlow_eq_intHeatFlow`), and the heat flow
  of an integer polynomial lies in `ℤ[t][X]` (`heatFlow_map_int`).
* **Gaussian moments.** `momentRatio` is the solution of the moment recursion
  `m₀ = 1`, `m_{j+1} = 2(2j+1)·m_j`, and `m_j · j! = (2j)!` (`momentRatio_mul_factorial`),
  `m_j = (2j)!/j! = descFactorial (2j) j` (`momentRatio_eq_descFactorial`),
  `m_j = 2^j · (2j−1)‼` (`momentRatio_eq_doubleFactorial`).
* **The heat flow computes the moments.** `(e^{tΔ} x^{2j})(0) = m_j · t^j` and
  `(e^{tΔ} x^{2j+1})(0) = 0` (`heatFlow_X_pow_even_eval_zero`, `_odd_eval_zero`).

In one dimension the Gaussian moments satisfy
`∫ x^{2j+2} e^{−x²/4t} dx = 2(2j+1)t · ∫ x^{2j} e^{−x²/4t} dx` (integration by parts), so
`∫ x^{2j} e^{−x²/4t} dx = m_j · t^j · ∫ e^{−x²/4t} dx`. Only the recursion and its closed form
are proved here; the integral form, and the value of the mass, belong to `Transcendental/`.

So `π` enters `a₀ = 1/(4π)` only through the single normalisation `M(t) = 4πt` of the
Gaussian mass. The semigroup expansion and all its moments are divided powers over `ℤ`.
No measured value enters this file.

-- Ref: [minakshisundaram-pleijel1949] S. Minakshisundaram, Å. Pleijel, Canad. J. Math. 1 (1949), 242–256.
-- Ref: [berline-getzler-vergne1992] N. Berline, E. Getzler, M. Vergne, Heat Kernels and Dirac Operators, Springer (1992), Ch. 2.
-- Ref: [hasse1936] H. Hasse, Theorie der höheren Differentiale in einem algebraischen Funktionenkörper, J. Reine Angew. Math. 175 (1936), 50–54.
-/

set_option autoImplicit false

namespace QOU.Core.HeatKernelDividedPower

open Nat Polynomial Finset

/-! ### Gaussian moment ratios -/

/-- The Gaussian moment ratio `m_j`, from the moment recursion `m₀ = 1`,
`m_{j+1} = 2(2j+1)·m_j`. In one dimension `∫ x^{2j} e^{−x²/4t} = m_j t^j ∫ e^{−x²/4t}`. -/
def momentRatio : ℕ → ℕ
  | 0 => 1
  | j + 1 => 2 * (2 * j + 1) * momentRatio j

@[simp] theorem momentRatio_zero : momentRatio 0 = 1 := rfl

theorem momentRatio_succ (j : ℕ) : momentRatio (j + 1) = 2 * (2 * j + 1) * momentRatio j := rfl

/-- **Closed form.** `m_j · j! = (2j)!`. -/
theorem momentRatio_mul_factorial (j : ℕ) : momentRatio j * j ! = (2 * j)! := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have h2 : 2 * (j + 1) = (2 * j + 1) + 1 := by ring
    rw [momentRatio_succ, h2, factorial_succ (2 * j + 1), factorial_succ (2 * j), ← ih,
      factorial_succ j]
    ring

/-- `m_j = (2j)!/j!`, as the descending factorial `(2j)(2j−1)⋯(j+1)`. -/
theorem momentRatio_eq_descFactorial (j : ℕ) : momentRatio j = (2 * j).descFactorial j := by
  have h := factorial_mul_descFactorial (n := 2 * j) (k := j) (by omega)
  have h' : 2 * j - j = j := by omega
  rw [h', ← momentRatio_mul_factorial, mul_comm] at h
  exact (Nat.eq_of_mul_eq_mul_right (factorial_pos j) h).symm

/-- `m_j = 2^j · (2j−1)‼`. -/
theorem momentRatio_eq_doubleFactorial (j : ℕ) : momentRatio j = 2 ^ j * (2 * j - 1)‼ := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [momentRatio_succ, ih]
    rcases j with _ | j
    · rfl
    · have h1 : 2 * (j + 1 + 1) - 1 = (2 * (j + 1) - 1) + 2 := by omega
      have h2 : 2 * (j + 1) - 1 + 2 = 2 * (j + 1) + 1 := by omega
      rw [h1, doubleFactorial_add_two, h2]
      ring

/-! ### Divided powers of the derivative -/

section Semiring

variable {S : Type*} [Semiring S]

/-- `D^{n} P = n! • H_n P` with the Hasse derivative `H_n`. -/
theorem iterate_derivative_eq_factorial_smul (P : S[X]) (n : ℕ) :
    derivative^[n] P = n ! • hasseDeriv n P := by
  rw [← factorial_smul_hasseDeriv]
  rfl

/-- **Divided power of the Laplacian.** `D^{2j} P = j! • (m_j • H_{2j} P)`, so
`(D²)^j / j! = m_j · H_{2j}` is integral. -/
theorem iterate_derivative_two_mul (P : S[X]) (j : ℕ) :
    derivative^[2 * j] P = j ! • (momentRatio j • hasseDeriv (2 * j) P) := by
  rw [iterate_derivative_eq_factorial_smul, smul_smul, ← momentRatio_mul_factorial, mul_comm]

/-- The Hasse derivative commutes with change of coefficients. -/
theorem map_hasseDeriv {S' : Type*} [Semiring S'] (f : S →+* S') (P : S[X]) (k : ℕ) :
    (hasseDeriv k P).map f = hasseDeriv k (P.map f) := by
  ext n
  simp [coeff_map, hasseDeriv_coeff]

end Semiring

/-- Over `ℤ`, every coefficient of `D^{n} P` is divisible by `n!`. -/
theorem factorial_dvd_coeff_iterate_derivative (P : ℤ[X]) (n m : ℕ) :
    (n ! : ℤ) ∣ (derivative^[n] P).coeff m := by
  rw [coeff_iterate_derivative, nsmul_eq_mul]
  exact Dvd.dvd.mul_right (Int.natCast_dvd_natCast.mpr (factorial_dvd_descFactorial _ _)) _

/-- Over `ℤ`, every coefficient of `D^{2j} P` is divisible by `(2j)!`. -/
theorem factorial_dvd_coeff_iterate_derivative_two_mul (P : ℤ[X]) (j m : ℕ) :
    ((2 * j)! : ℤ) ∣ (derivative^[2 * j] P).coeff m :=
  factorial_dvd_coeff_iterate_derivative P (2 * j) m

/-- Over `ℤ`, every coefficient of `D^{2j} P` is divisible by `j!·j!`, since
`(j!)² ∣ (2j)!` (the central binomial coefficient is an integer). -/
theorem factorial_sq_dvd_coeff_iterate_derivative_two_mul (P : ℤ[X]) (j m : ℕ) :
    ((j ! * j ! : ℕ) : ℤ) ∣ (derivative^[2 * j] P).coeff m := by
  refine Dvd.dvd.trans (Int.natCast_dvd_natCast.mpr ?_)
    (factorial_dvd_coeff_iterate_derivative_two_mul P j m)
  have h := factorial_mul_factorial_dvd_factorial_add j j
  rwa [← two_mul] at h

/-- Over `ℤ`, every coefficient of `D^{2j} P` is divisible by `j!`. -/
theorem factorial_dvd_coeff_iterate_derivative_two_mul' (P : ℤ[X]) (j m : ℕ) :
    (j ! : ℤ) ∣ (derivative^[2 * j] P).coeff m :=
  Dvd.dvd.trans (Int.natCast_dvd_natCast.mpr (dvd_mul_right _ _))
    (factorial_sq_dvd_coeff_iterate_derivative_two_mul P j m)

/-! ### The heat flow -/

section Heat

variable {R : Type*} [CommRing R]

/-- The truncated heat flow `Σ_{j < N} γ_j(tΔ) P = Σ_{j < N} t^j m_j · H_{2j} P`
(`Δ = D²` in one variable): the divided-power exponential of `tΔ`, with no division. Over a
`ℚ`-algebra, `γ_j(tΔ) = (tΔ)^j / j!` (`factorial_smul_heatTerm`). -/
noncomputable def heatFlowTrunc (N : ℕ) (t : R) (P : R[X]) : R[X] :=
  ∑ j ∈ range N, C (t ^ j * (momentRatio j : R)) * hasseDeriv (2 * j) P

/-- The heat flow `e^{tΔ} P = Σ_j γ_j(tΔ) P`, summed up to `j = deg P`. -/
noncomputable def heatFlow (t : R) (P : R[X]) : R[X] :=
  heatFlowTrunc (P.natDegree + 1) t P

theorem heatFlowTrunc_mono (t : R) (P : R[X]) {N M : ℕ} (hNM : N ≤ M)
    (hN : P.natDegree < 2 * N) : heatFlowTrunc N t P = heatFlowTrunc M t P := by
  unfold heatFlowTrunc
  refine sum_subset (range_subset_range.mpr hNM) fun j _ hj => ?_
  have hj' : N ≤ j := by simpa using hj
  rw [hasseDeriv_eq_zero_of_lt_natDegree P (2 * j) (by omega), mul_zero]

/-- **Termination.** Every truncation past `deg P / 2` is the heat flow. -/
theorem heatFlowTrunc_eq (t : R) (P : R[X]) (N : ℕ) (hN : P.natDegree < 2 * N) :
    heatFlowTrunc N t P = heatFlow t P := by
  unfold heatFlow
  rw [heatFlowTrunc_mono t P (le_max_left N (P.natDegree + 1)) hN,
    ← heatFlowTrunc_mono t P (le_max_right N (P.natDegree + 1)) (by omega)]

/-- **The divided-power term.** `j! · γ_j(tΔ) P = (tΔ)^j P`, i.e.
`j! • (t^j m_j · H_{2j} P) = t^j · D^{2j} P`: the `j!`-multiplied form of
`(t^j/j!) · D^{2j} = t^j m_j · H_{2j}`, over any commutative ring. -/
theorem factorial_smul_heatTerm (t : R) (P : R[X]) (j : ℕ) :
    j ! • (C (t ^ j * (momentRatio j : R)) * hasseDeriv (2 * j) P) =
      C (t ^ j) * derivative^[2 * j] P := by
  rw [iterate_derivative_two_mul, nsmul_eq_mul, nsmul_eq_mul, nsmul_eq_mul,
    ← map_natCast (C : R →+* R[X]), ← map_natCast (C : R →+* R[X])]
  simp only [← mul_assoc, ← C_mul]
  congr 2
  ring

/-- The heat flow written over `ℤ`: `Σ_j C(t^j m_j) · H_{2j} P`. Defined over any
commutative semiring, with no division. -/
noncomputable def intHeatFlow {S : Type*} [CommSemiring S] (t : S) (P : S[X]) : S[X] :=
  ∑ j ∈ range (P.natDegree + 1), C (t ^ j * (momentRatio j : S)) * hasseDeriv (2 * j) P

/-- **Heat flow is the divided-power exponential.** `e^{tΔ}` is the division-free
`Σ_j t^j γ_j(Δ)` with `γ_j(Δ) = m_j · H_{2j}` (and `j! · γ_j(tΔ) = (tΔ)^j`,
`factorial_smul_heatTerm`). -/
theorem heatFlow_eq_intHeatFlow (t : R) (P : R[X]) : heatFlow t P = intHeatFlow t P := rfl

/-- **Integrality.** The heat flow of an integer polynomial is `Σ_j t^j · Q_j` with
`Q_j = m_j · H_{2j} P ∈ ℤ[X]`: `e^{tΔ}` maps `ℤ[X]` into `ℤ[t][X]`. -/
theorem heatFlow_map_int (t : R) (P : ℤ[X]) :
    heatFlow t (P.map (Int.castRingHom R)) =
      ∑ j ∈ range (P.natDegree + 1),
        C (t ^ j) * (C (momentRatio j : ℤ) * hasseDeriv (2 * j) P).map (Int.castRingHom R) := by
  rw [← heatFlowTrunc_eq t _ (P.natDegree + 1)
    (by have := natDegree_map_le (f := Int.castRingHom R) (p := P); omega)]
  unfold heatFlowTrunc
  refine sum_congr rfl fun j _ => ?_
  rw [Polynomial.map_mul, map_C, map_hasseDeriv, C_mul, mul_assoc]
  simp

/-- **Even moments.** `(e^{tΔ} x^{2j})(0) = m_j · t^j = ((2j)!/j!) · t^j`. -/
theorem heatFlow_X_pow_even_eval_zero (t : R) (j : ℕ) :
    (heatFlow t ((X : R[X]) ^ (2 * j))).eval 0 = (momentRatio j : R) * t ^ j := by
  rw [← heatFlowTrunc_eq t _ (j + 1)
    (by have := natDegree_X_pow_le (R := R) (2 * j); omega)]
  unfold heatFlowTrunc
  rw [← coeff_zero_eq_eval_zero, finset_sum_coeff, sum_eq_single j]
  · rw [coeff_C_mul, hasseDeriv_coeff, coeff_X_pow, if_pos (by ring)]
    simp [mul_comm]
  · intro i _ hij
    rw [coeff_C_mul, hasseDeriv_coeff, coeff_X_pow, if_neg (by omega)]
    simp
  · intro h; exact absurd (self_mem_range_succ j) h

/-- **Odd moments vanish.** `(e^{tΔ} x^{2j+1})(0) = 0`. -/
theorem heatFlow_X_pow_odd_eval_zero (t : R) (j : ℕ) :
    (heatFlow t ((X : R[X]) ^ (2 * j + 1))).eval 0 = 0 := by
  rw [heatFlow_eq_intHeatFlow, intHeatFlow, ← coeff_zero_eq_eval_zero, finset_sum_coeff]
  refine sum_eq_zero fun i _ => ?_
  rw [coeff_C_mul, hasseDeriv_coeff, coeff_X_pow, if_neg (by omega)]
  simp

end Heat

end QOU.Core.HeatKernelDividedPower
