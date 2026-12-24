import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.Algebra.Polynomial.Monic

/-!
# Backing for `prop:prolonged-periods-fixed-depth`

`V` is a finitely generated free module of rank `d` over a commutative ring `R`, `M` an
endomorphism of `V` (the jet-prolongation operator), `v₀ ∈ V` and `φ : V → R` linear,
and `a_D⁽ⁿ⁾ = φ(Mⁿ v₀)`.

* `exists_fixed_depth` — **Cayley–Hamilton.** The characteristic polynomial of `M`
  is monic of degree `d = rank V` and annihilates `M` (`LinearMap.aeval_self_charpoly`),
  so `M^d = Σ_{j<d} c_j M^j` with `c_j = −(coefficient j of χ_M)`. The relation is
  derived from finite rank, not assumed.
* `operator_recurrence` — multiplying by `Mⁿ`: `M^{n+d} = Σ_{j<d} c_j M^{n+j}` for every
  `n`, with the same `c`.
* `prolonged_periods_fixed_depth` — applying `φ(· v₀)`: the periods satisfy
  `a_D^{(n+d)} = Σ_{j<d} c_j a_D^{(n+j)}`, an `n`-independent depth-`d` recurrence.

Base ring: generic `[CommRing R]` with `[Nontrivial R]` (so that the rank is defined);
no ordering, no division.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/prolonged-periods-fixed-depth.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth

open Polynomial Module

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V]

/-- The depth-`d` kernel read off the characteristic polynomial: `c_j = −coeff_j χ_M`. -/
noncomputable def kernel [Module.Free R V] [Module.Finite R V] (M : Module.End R V) :
    Fin (finrank R V) → R :=
  fun j => -(M.charpoly.coeff j)

/-- **Cayley–Hamilton in recurrence form.** On a finite free module of rank `d`,
`M^d = Σ_{j<d} c_j M^j` with `c = kernel M`. -/
theorem exists_fixed_depth [Nontrivial R] [Module.Free R V] [Module.Finite R V]
    (M : Module.End R V) :
    M ^ finrank R V = ∑ j : Fin (finrank R V), kernel M j • M ^ (j : ℕ) := by
  have hCH := LinearMap.aeval_self_charpoly M
  have hdeg : M.charpoly.natDegree = finrank R V := LinearMap.charpoly_natDegree M
  rw [(LinearMap.charpoly_monic M).as_sum, hdeg] at hCH
  simp only [map_add, map_sum, map_mul, map_pow, aeval_X, aeval_C,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] at hCH
  rw [← Fin.sum_univ_eq_sum_range (fun i => M.charpoly.coeff i • M ^ i)] at hCH
  simp only [kernel, neg_smul, Finset.sum_neg_distrib]
  exact eq_neg_of_add_eq_zero_left hCH

/-- **Operator recurrence**: from `M^d = Σ c_j M^j`, `M^{n+d} = Σ c_j M^{n+j}` for every `n`. -/
theorem operator_recurrence (M : Module.End R V) (d : ℕ) (c : Fin d → R)
    (hCH : M ^ d = ∑ j : Fin d, c j • M ^ (j : ℕ)) (n : ℕ) :
    M ^ (n + d) = ∑ j : Fin d, c j • M ^ (n + (j : ℕ)) := by
  rw [pow_add, hCH, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mul_smul_comm, ← pow_add]

/-- **`prop:prolonged-periods-fixed-depth`.** On a finite free module of rank `d`, the
prolonged periods `a_D⁽ⁿ⁾ = φ(Mⁿ v₀)` satisfy the depth-`d` linear recurrence
`a_D^{(n+d)} = Σ_{j<d} c_j a_D^{(n+j)}` with an `n`-independent kernel `c`, the negated
lower coefficients of the characteristic polynomial of `M`. -/
theorem prolonged_periods_fixed_depth [Nontrivial R] [Module.Free R V] [Module.Finite R V]
    (M : Module.End R V) (φ : V →ₗ[R] R) (v₀ : V) (n : ℕ) :
    φ ((M ^ (n + finrank R V)) v₀)
      = ∑ j : Fin (finrank R V), kernel M j * φ ((M ^ (n + (j : ℕ))) v₀) := by
  rw [operator_recurrence M _ (kernel M) (exists_fixed_depth M) n]
  simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    smul_eq_mul]

end QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth
