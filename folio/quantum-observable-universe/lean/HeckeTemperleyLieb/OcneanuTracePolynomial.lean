import HeckeTemperleyLieb.OcneanuTraceAnyRing
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations

/-!
# The Ocneanu trace is a polynomial of degree `≤ m` in its Markov parameter

Bean `qou-e6db` (step 4, the Morton–Franks–Williams window), part A.

`OcneanuTraceAnyRing.tr q qi z m` is the Markov trace on `Hecke K q qi m = H_{m+1}(q)` at
parameter `z`.  The algebra does not depend on `z`; only the trace does, and it does so
polynomially: the conditional expectation is affine in `z`,

  `E_z = E_0 + z • (E_1 − E_0)`        (`condExp_affine`),

because on the coset basis it is `1` on `r_0` and `z • t_j` on `r_j`, `j ≥ 1`.  Composing,
`ptr m : Hecke K q qi m →ₗ[K] K[X]` with

  `ptr 0 = C ∘ τ₀`,   `ptr (m+1) = ptr m ∘ E_0 + X · ptr m ∘ (E_1 − E_0)`,

evaluates to the trace at every `z` (`eval_ptr`) and has degree at most `m` (`natDegree_ptr_le`).
So `tr_z(x) = Σ_{k ≤ m} c_k(x) z^k` with coefficients that do not depend on `z`
(`tr_eq_sum`).  This is the degree count behind the MFW inequalities: `m + 1` strands, at most
`m` factors of the Markov parameter.

## Base ring (§7c)

Generic `[CommRing K]`; no hypothesis on `q`, `qi` or `z`.

-- Ref: [franks-williams1987] https://doi.org/10.1090/S0002-9947-1987-0896009-2 (§2)
-/

namespace QOU.SchurWeyl.OcneanuTraceAnyRing

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke Polynomial

variable {K : Type*} [CommRing K] (q qi : K)

/-- **The conditional expectation is affine in the Markov parameter.** -/
theorem condExp_affine (z : K) (m : ℕ) :
    condExp q qi z m = condExp q qi 0 m + z • (condExp q qi 1 m - condExp q qi 0 m) := by
  refine (cosetBasis q qi (m + 1)).ext fun p => ?_
  simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply]
  rw [cosetBasis_apply, condExp_cosetFam, condExp_cosetFam, condExp_cosetFam]
  by_cases h : (p.2 : ℕ) = 0
  · simp [eVal, h]
  · simp [eVal, h, mul_smul_comm]

/-- **The trace as a polynomial in its Markov parameter.** -/
noncomputable def ptr : (m : ℕ) → Hecke K q qi m →ₗ[K] K[X]
  | 0 => (monomial 0 : K →ₗ[K] K[X]) ∘ₗ symTrace q qi 0
  | m + 1 => ptr m ∘ₗ condExp q qi 0 m
      + LinearMap.mulLeft K (X : K[X]) ∘ₗ ptr m ∘ₗ (condExp q qi 1 m - condExp q qi 0 m)

/-- `ptr` evaluates to the trace at every parameter. -/
theorem eval_ptr (z : K) : ∀ (m : ℕ) (x : Hecke K q qi m), (ptr q qi m x).eval z = tr q qi z m x
  | 0, x => by simp [ptr, tr]
  | m + 1, x => by
      simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
        LinearMap.mulLeft_apply, eval_add, eval_mul, eval_X, eval_ptr z m]
      rw [tr_succ, condExp_affine q qi z m]
      simp only [LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, smul_eq_mul]

/-- `ptr m` has degree at most `m`. -/
theorem natDegree_ptr_le : ∀ (m : ℕ) (x : Hecke K q qi m), (ptr q qi m x).natDegree ≤ m
  | 0, x => by simp [ptr]
  | m + 1, x => by
      simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
        LinearMap.mulLeft_apply]
      refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
      · exact (natDegree_ptr_le m _).trans (Nat.le_succ m)
      · refine (natDegree_mul_le).trans ?_
        have := natDegree_ptr_le m ((condExp q qi 1 m - condExp q qi 0 m) x)
        have hX : (X : K[X]).natDegree ≤ 1 := natDegree_X_le
        omega

/-- **The trace is a polynomial of degree `≤ m` in `z`, with `z`-independent coefficients.** -/
theorem tr_eq_sum (m : ℕ) (x : Hecke K q qi m) :
    ∃ c : ℕ → K, ∀ z : K, tr q qi z m x = ∑ k ∈ Finset.range (m + 1), c k * z ^ k := by
  refine ⟨fun k => (ptr q qi m x).coeff k, fun z => ?_⟩
  rw [← eval_ptr, eval_eq_sum_range' (Nat.lt_succ_of_le (natDegree_ptr_le q qi m x))]

end QOU.SchurWeyl.OcneanuTraceAnyRing
