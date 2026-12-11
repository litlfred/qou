import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Ideal.Operations

/-!
# QOU.Core.ReesFiltration — the Rees algebra of an ideal filtration

Option 2 of the ln-filtration thread (issue litlfred/qou#12026). A filtered object is the same
as a `𝔾ₘ`-equivariant module over `ℤ[t]` (Rees; Simpson: quasi-coherent sheaves on `[𝔸¹/𝔾ₘ]`).
This file is the algebraic core: a decreasing multiplicative ideal filtration `F : ℤ → Ideal R`
with `F n = ⊤` for `n ≤ 0`, and its Rees algebra, the subalgebra of `R[T;T⁻¹]` of Laurent
polynomials whose coefficient at `T^k` lies in `F (-k)`.

* `monomial_mem_rees`: `x T^k ∈ Rees ↔ x ∈ F (-k)`; the grading by `k` is the `𝔾ₘ`-grading.
* `T_mem_rees`: `T` lies in the Rees algebra; multiplication by `T` is the inclusion
  `F (n+1) ⊆ F n`, the filtration step.

No empirical value enters this file.
-/

namespace QOU.Core.ReesFiltration

open LaurentPolynomial

/-- A decreasing multiplicative filtration by ideals, indexed by `ℤ`, trivial in degrees `≤ 0`. -/
structure IdealFiltration (R : Type*) [CommRing R] where
  F : ℤ → Ideal R
  antitone : Antitone F
  top_of_nonpos : ∀ n, n ≤ 0 → F n = ⊤
  mul_le : ∀ a b, F a * F b ≤ F (a + b)

variable {R : Type*} [CommRing R]

/-- The monomial `x T^k` is the single-support element at `k` with coefficient `x`. -/
theorem monomial_eq_single (x : R) (k : ℤ) :
    (T k * C x : R[T;T⁻¹]) = AddMonoidAlgebra.single k x := by
  rw [mul_comm, ← single_eq_C_mul_T]

theorem monomial_apply (x : R) (k j : ℤ) :
    (T k * C x : R[T;T⁻¹]).coeff j = if j = k then x else 0 := by
  classical
  rw [monomial_eq_single, AddMonoidAlgebra.coeff_single_apply]; simp [eq_comm]

theorem algebraMap_apply' (r : R) (j : ℤ) :
    (algebraMap R R[T;T⁻¹] r).coeff j = if j = 0 then r else 0 := by
  have : algebraMap R R[T;T⁻¹] r = T 0 * C r := by rw [T_zero, one_mul]; rfl
  rw [this, monomial_apply]

/-- The Rees algebra, as a subalgebra of `R[T;T⁻¹]`. -/
def rees (𝓕 : IdealFiltration R) : Subalgebra R R[T;T⁻¹] where
  carrier := {f | ∀ k : ℤ, f.coeff k ∈ 𝓕.F (-k)}
  mul_mem' := by
    intro f g hf hg k
    classical
    rw [AddMonoidAlgebra.coeff_mul]
    refine Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => ?_
    beta_reduce
    split_ifs with h
    · have : f.coeff a * g.coeff b ∈ 𝓕.F (-a) * 𝓕.F (-b) := Ideal.mul_mem_mul (hf a) (hg b)
      have h2 : 𝓕.F (-a) * 𝓕.F (-b) ≤ 𝓕.F (-k) := by
        refine (𝓕.mul_le _ _).trans (le_of_eq ?_)
        congr 1; omega
      exact h2 this
    · exact Ideal.zero_mem _
  add_mem' := fun hf hg k => by simpa using Ideal.add_mem _ (hf k) (hg k)
  algebraMap_mem' := by
    intro r k
    rw [algebraMap_apply']
    split_ifs with hk
    · subst hk; simp [𝓕.top_of_nonpos 0 le_rfl]
    · exact Ideal.zero_mem _
  zero_mem' := fun k => by simp

theorem monomial_mem_rees (𝓕 : IdealFiltration R) (x : R) (k : ℤ) :
    (T k * C x : R[T;T⁻¹]) ∈ rees 𝓕 ↔ x ∈ 𝓕.F (-k) := by
  constructor
  · intro h
    have h' : (T k * C x : R[T;T⁻¹]).coeff k ∈ 𝓕.F (-k) := h k
    rwa [monomial_apply, if_pos rfl] at h'
  · intro hx j
    show (T k * C x : R[T;T⁻¹]).coeff j ∈ 𝓕.F (-j)
    rw [monomial_apply]
    split_ifs with hj
    · subst hj; exact hx
    · exact Ideal.zero_mem _

theorem T_mem_rees (𝓕 : IdealFiltration R) : (T 1 : R[T;T⁻¹]) ∈ rees 𝓕 := by
  have h : (T 1 : R[T;T⁻¹]) = T 1 * C (1 : R) := by simp
  rw [h, monomial_mem_rees, 𝓕.top_of_nonpos (-1) (by norm_num)]
  exact Submodule.mem_top

end QOU.Core.ReesFiltration
