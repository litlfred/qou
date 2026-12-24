import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.FluidDynamics.q_ns_lagrange_square — polynomial calculus along a closed chain, and a square

Bean `qou-q3dc` (q-NS Part A). The linear-algebra step of the triple-product positivity
(`q_ns_triple_product_positivity`). Nothing here mentions `q`.

## Setting

`M` is a `K`-module with an endomorphism `L` and a functional `φ`. A finite family
`w : Fin N → M` is a **closed chain** for a matrix `T` modulo a submodule `Y` when

* `L (w j) − Σ_i T i j • w i ∈ Y` for every `j` (`L` acts on the chain through `T`, up to `Y`),
* `L Y ⊆ Y` and `φ Y = 0` (what leaks out of the chain never comes back to `φ`).

## Results

* `aeval_chain_sub_mem`: then `g(L) (Σ_j v_j w_j) − Σ_i (g(T) v)_i w_i ∈ Y` for every polynomial
  `g`.
* `phi_aeval_chain`: if moreover `φ (w i) = c` at one index `i₀` and `0` elsewhere, then
  `φ (g(L) w_{i₀}) = c · g(T)_{i₀ i₀}`.
* `diag_sq_nonneg`: over an ordered commutative ring, if `T` is symmetric for a positive weight `ω`
  (`ω_i T_ij = ω_j T_ji`), then `(g(T)²)_{i₀ i₀} ≥ 0` for every polynomial `g`.
  Indeed `ω_{i₀} (g(T)²)_{i₀ i₀} = Σ_j ω_j g(T)_{j i₀}² ≥ 0`.
* `tri`, `triWeight`, `tri_symm`, `triWeight_pos`: a tridiagonal matrix whose off-diagonal
  products `T_{j+1,j} T_{j,j+1}` are positive is symmetric for an explicit positive weight.

Applied with `g = ℓ_k`, the Lagrange polynomial of one eigenvalue, the square `ℓ_k²` isolates one
linearisation coefficient, and `diag_sq_nonneg` gives its sign.

Everything is finite linear algebra. No empirical value. Sorry-free.
-/

namespace QOU.FluidDynamics.LagrangeSquare

open Polynomial Matrix Finset

section Calculus

variable {K : Type*} [CommRing K] {M : Type*} [AddCommGroup M] [Module K M]
variable {N : ℕ} (L : M →ₗ[K] M) (Y : Submodule K M) (w : Fin N → M) (T : Matrix (Fin N) (Fin N) K)

/-- `ψ v = Σ_j v_j • w_j`. -/
def psi (v : Fin N → K) : M := ∑ j, v j • w j

theorem psi_add (v v' : Fin N → K) : psi w (v + v') = psi w v + psi w v' := by
  simp [psi, add_smul, sum_add_distrib]

theorem psi_smul (a : K) (v : Fin N → K) : psi w (a • v) = a • psi w v := by
  simp [psi, smul_sum, smul_smul]

variable {L Y w T}

theorem pow_mem (hY : ∀ y ∈ Y, L y ∈ Y) (n : ℕ) {y : M} (hy : y ∈ Y) : (L ^ n) y ∈ Y := by
  induction n with
  | zero => simpa using hy
  | succ n ih => rw [pow_succ', Module.End.mul_apply]; exact hY _ ih

theorem aeval_mem_of_mem (hY : ∀ y ∈ Y, L y ∈ Y) (g : K[X]) {y : M} (hy : y ∈ Y) :
    aeval L g y ∈ Y := by
  induction g using Polynomial.induction_on' with
  | add f g hf hg => rw [map_add, LinearMap.add_apply]; exact Y.add_mem hf hg
  | monomial n a =>
    rw [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply]
    exact Y.smul_mem a (pow_mem hY n hy)

variable (hY : ∀ y ∈ Y, L y ∈ Y) (hT : ∀ j, L (w j) - ∑ i, T i j • w i ∈ Y)
include hY hT

omit hY in
theorem step_mem (v : Fin N → K) : L (psi w v) - psi w (T *ᵥ v) ∈ Y := by
  have e : L (psi w v) - psi w (T *ᵥ v) = ∑ j, v j • (L (w j) - ∑ i, T i j • w i) := by
    simp only [psi, map_sum, map_smul, mulVec, dotProduct, smul_sub, sum_sub_distrib,
      smul_sum, smul_smul, sum_smul]
    rw [sum_comm]
    congr 1
    refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
    rw [mul_comm]
  rw [e]
  exact Y.sum_mem fun j _ => Y.smul_mem _ (hT j)

theorem pow_chain_sub_mem (n : ℕ) (v : Fin N → K) :
    (L ^ n) (psi w v) - psi w ((T ^ n) *ᵥ v) ∈ Y := by
  induction n generalizing v with
  | zero => simp
  | succ n ih =>
    have h1 := step_mem hT v
    have h2 := ih (T *ᵥ v)
    have h3 := pow_mem hY n h1
    rw [map_sub] at h3
    rw [pow_succ, Module.End.mul_apply, pow_succ, ← mulVec_mulVec]
    have : (L ^ n) (L (psi w v)) - psi w ((T ^ n) *ᵥ (T *ᵥ v)) =
        ((L ^ n) (L (psi w v)) - (L ^ n) (psi w (T *ᵥ v))) +
          ((L ^ n) (psi w (T *ᵥ v)) - psi w ((T ^ n) *ᵥ (T *ᵥ v))) := by abel
    rw [this]
    exact Y.add_mem h3 h2

/-- **Polynomial calculus along a closed chain.**
`g(L) (Σ_j v_j w_j) − Σ_i (g(T) v)_i w_i ∈ Y`. -/
theorem aeval_chain_sub_mem (g : K[X]) (v : Fin N → K) :
    aeval L g (psi w v) - psi w (aeval T g *ᵥ v) ∈ Y := by
  induction g using Polynomial.induction_on' with
  | add f g hf hg =>
    rw [map_add, map_add, LinearMap.add_apply, add_mulVec, psi_add]
    have : aeval L f (psi w v) + aeval L g (psi w v) -
        (psi w (aeval T f *ᵥ v) + psi w (aeval T g *ᵥ v)) =
        (aeval L f (psi w v) - psi w (aeval T f *ᵥ v)) +
          (aeval L g (psi w v) - psi w (aeval T g *ᵥ v)) := by abel
    rw [this]; exact Y.add_mem hf hg
  | monomial n a =>
    rw [aeval_monomial, aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, smul_mulVec, psi_smul,
      ← smul_sub]
    exact Y.smul_mem a (pow_chain_sub_mem hY hT n v)

/-- **The functional along the chain.** If `φ` kills `Y` and reads `c` at `w_{i₀}` and `0` at
the other `w_i`, then `φ (g(L) w_{i₀}) = c · g(T)_{i₀ i₀}`. -/
theorem phi_aeval_chain (φ : M →ₗ[K] K) (hφY : ∀ y ∈ Y, φ y = 0) (i₀ : Fin N) (c : K)
    (hφw : ∀ i, φ (w i) = if i = i₀ then c else 0) (g : K[X]) :
    φ (aeval L g (w i₀)) = c * aeval T g i₀ i₀ := by
  have hw : w i₀ = psi w (Pi.single i₀ (1 : K)) := by
    simp [psi, Pi.single_apply, ite_smul]
  have h := hφY _ (aeval_chain_sub_mem hY hT g (Pi.single i₀ (1 : K)))
  rw [map_sub, sub_eq_zero, ← hw] at h
  rw [h]
  simp only [psi, map_sum, map_smul, hφw, smul_eq_mul, mul_ite, mul_zero, sum_ite_eq',
    mem_univ, if_true]
  rw [mulVec_single_one]
  simp [mul_comm]

end Calculus

/-! ## Symmetry for a positive weight gives a square -/

section Square

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {N : ℕ}
variable {T : Matrix (Fin N) (Fin N) K} (ω : Fin N → K)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem diagonal_mul_pow (hs : diagonal ω * T = Tᵀ * diagonal ω) (n : ℕ) :
    diagonal ω * T ^ n = (T ^ n)ᵀ * diagonal ω := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, mul_assoc, hs, ← mul_assoc, ← transpose_mul, ← pow_succ',
      pow_succ]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem diagonal_mul_aeval (hs : diagonal ω * T = Tᵀ * diagonal ω) (g : K[X]) :
    diagonal ω * aeval T g = (aeval T g)ᵀ * diagonal ω := by
  induction g using Polynomial.induction_on' with
  | add f g hf hg => rw [map_add, mul_add, hf, hg, transpose_add, add_mul]
  | monomial n a =>
    rw [aeval_monomial, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, mul_smul_comm,
      diagonal_mul_pow ω hs, transpose_smul, smul_mul_assoc]

/-- **The square.** If `ω > 0` and `ω_i T_ij = ω_j T_ji`, then `(g(T)²)_{i₀ i₀} ≥ 0`. -/
theorem diag_sq_nonneg (hω : ∀ i, 0 < ω i) (hs : ∀ i j, ω i * T i j = ω j * T j i)
    (g : K[X]) (i₀ : Fin N) : 0 ≤ (aeval T g * aeval T g) i₀ i₀ := by
  have hs' : diagonal ω * T = Tᵀ * diagonal ω := by
    ext i j; simp [diagonal_mul, mul_diagonal, hs i j, mul_comm]
  set G := aeval T g
  have hG : ∀ i j, ω i * G i j = ω j * G j i := by
    intro i j
    have := congrFun (congrFun (diagonal_mul_aeval ω hs' g) i) j
    simpa [diagonal_mul, mul_diagonal, mul_comm] using this
  have key : ω i₀ * (G * G) i₀ i₀ = ∑ j, ω j * (G j i₀ * G j i₀) := by
    rw [mul_apply, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [← mul_assoc, hG]; ring
  have h0 : 0 ≤ ω i₀ * (G * G) i₀ i₀ := by
    rw [key]
    exact sum_nonneg fun j _ => mul_nonneg (hω j).le (mul_self_nonneg _)
  exact (mul_nonneg_iff_of_pos_left (hω i₀)).mp h0

end Square

/-! ## Tridiagonal matrices -/

section Tri

variable {K : Type*} [CommRing K] (N : ℕ) (d U W : ℕ → K)

/-- The tridiagonal matrix with column `j` equal to `d_j e_j + U_j e_{j+1} + W_j e_{j−1}`. -/
def tri : Matrix (Fin N) (Fin N) K := fun i j =>
  if (i : ℕ) = j then d j else if (i : ℕ) = j + 1 then U j else if (i : ℕ) + 1 = j then W j else 0

/-- The weight `ω_{k+1} = ω_k W_{k+1} / U_k`, `ω_0 = 1`. -/
noncomputable def triWeight : ℕ → K
  | 0 => 1
  | k + 1 => triWeight k * W (k + 1) * Ring.inverse (U k)

variable {N U W}

theorem tri_symm (hU : ∀ k, k + 1 < N → IsUnit (U k)) (i j : Fin N) :
    triWeight U W i * tri N d U W i j = triWeight U W j * tri N d U W j i := by
  unfold tri
  rcases i with ⟨i, hi⟩
  rcases j with ⟨j, hj⟩
  simp only
  by_cases h1 : i = j
  · subst h1; simp
  by_cases h2 : i = j + 1
  · subst h2
    have a1 : ¬ (j = j + 1) := by omega
    have a2 : ¬ (j = j + 1 + 1) := by omega
    simp only [h1, a1, a2, if_true, if_false, triWeight]
    linear_combination (triWeight U W j * W (j + 1)) * Ring.inverse_mul_cancel _ (hU j hi)
  by_cases h3 : i + 1 = j
  · subst h3
    have a1 : ¬ (i + 1 = i) := by omega
    simp only [h1, h2, a1, if_true, if_false, triWeight]
    linear_combination (-(triWeight U W i * W (i + 1))) * Ring.inverse_mul_cancel _ (hU i hj)
  · have h1' : j ≠ i := fun h => h1 h.symm
    have h2' : j ≠ i + 1 := fun h => h3 h.symm
    have h3' : j + 1 ≠ i := fun h => h2 h.symm
    simp [h1, h2, h3, h1', h2', h3']

theorem triWeight_pos [LinearOrder K] [IsStrictOrderedRing K]
    (h : ∀ k, k + 1 < N → 0 < U k * W (k + 1)) (hU : ∀ k, k + 1 < N → IsUnit (U k)) (k : ℕ)
    (hk : k < N) : 0 < triWeight U W k := by
  induction k with
  | zero => simp [triWeight]
  | succ k ih =>
    have hUW := h k hk
    have e1 : U k * Ring.inverse (U k) = 1 := Ring.mul_inverse_cancel _ (hU k hk)
    have hi : Ring.inverse (U k) ≠ 0 := fun h0 => by
      rw [h0, mul_zero] at e1; exact zero_ne_one e1
    have e : triWeight U W (k + 1) =
        triWeight U W k * (U k * W (k + 1)) * (Ring.inverse (U k) * Ring.inverse (U k)) := by
      simp only [triWeight]
      linear_combination (-(triWeight U W k * W (k + 1) * Ring.inverse (U k))) * e1
    rw [e]
    exact mul_pos (mul_pos (ih (by omega)) hUW) (mul_self_pos.mpr hi)

end Tri


end QOU.FluidDynamics.LagrangeSquare
