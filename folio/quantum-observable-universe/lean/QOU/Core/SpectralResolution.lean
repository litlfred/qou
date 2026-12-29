import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.SpectralResolution — the finite resolution of the identity, over a commutative ring

The commutative-ring form of `QOU.Core.LagrangeSpectralWeight`. Let `A` be an algebra over a
commutative ring `R`, `s ∈ A`, and `v : ι → R` finitely many nodes whose differences `v i − v j` are
units, with `∏ (s − v i) = 0`. Put `P i = ∏_{j ≠ i} (s − v j) / (v i − v j)`.

* `aeval_eq_sum`: `f(s) = Σ f(v i) P i` for every polynomial `f`;
* `sum_proj`: `Σ P i = 1`, the resolution of the identity;
* `proj_mul_proj`: `P i P j = 0` for `i ≠ j` and `P i ² = P i`;
* `pairing_eq_sum`: if `A` acts on a group of states with a bilinear pairing `B` for which `s` is
  self-adjoint, then `B x (f(s) x) = Σ f(v i) B (P i x) (P i x)`: the finite sum over states, with no
  error term.

The units are needed: over `ℤ` with `s = v` ranging over the two nodes `0, 2` in `ℤ × ℤ`, the
element `s = (0, 2)` satisfies `s (s − 2) = 0`, but its projectors `(1, 0)` and `(0, 1)` are not
polynomials in `s`. No pairing has to be perfect here, and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.SpectralResolution

open Polynomial Finset

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `∏_{j ≠ i} (v i − v j)`. -/
def denom (v : ι → R) (i : ι) : R := ∏ j ∈ univ.erase i, (v i - v j)

/-- The Lagrange polynomial of the node `i`. -/
noncomputable def basis (v : ι → R) (i : ι) : R[X] :=
  C (Ring.inverse (denom v i)) * ∏ j ∈ univ.erase i, (X - C (v j))

variable {v : ι → R}

theorem isUnit_denom (hv : Pairwise fun i j => IsUnit (v i - v j)) (i : ι) :
    IsUnit (denom v i) :=
  (Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one
    fun _ hj => hv (Finset.ne_of_mem_erase hj).symm)

theorem eval_basis_self (hv : Pairwise fun i j => IsUnit (v i - v j)) (i : ι) :
    (basis v i).eval (v i) = 1 := by
  simp only [basis, eval_mul, eval_C, eval_prod, eval_sub, eval_X]
  exact Ring.inverse_mul_cancel _ (isUnit_denom hv i)

theorem eval_basis_ne {i j : ι} (h : j ≠ i) : (basis v i).eval (v j) = 0 := by
  simp only [basis, eval_mul, eval_C, eval_prod, eval_sub, eval_X]
  rw [Finset.prod_eq_zero (Finset.mem_erase.2 ⟨h, mem_univ j⟩) (sub_self _), mul_zero]

omit [DecidableEq ι] in
/-- A polynomial that vanishes at all nodes is divisible by the node polynomial. -/
theorem nodal_dvd (hv : Pairwise fun i j => IsUnit (v i - v j)) {f : R[X]}
    (hf : ∀ i, f.eval (v i) = 0) : (∏ i, (X - C (v i))) ∣ f :=
  Fintype.prod_dvd_of_coprime
    (fun _ _ hij => Polynomial.isCoprime_X_sub_C_of_isUnit_sub (hv hij))
    fun i => Polynomial.dvd_iff_isRoot.2 (hf i)

section Algebra

variable {A : Type*} [Ring A] [Algebra R A] {s : A}

/-- The spectral projector of the node `i`. -/
noncomputable def proj (v : ι → R) (s : A) (i : ι) : A := aeval s (basis v i)

/-- **Functional calculus**: `f(s) = Σ f(v i) P i`. -/
theorem aeval_eq_sum (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0) (f : R[X]) :
    aeval s f = ∑ i, f.eval (v i) • proj v s i := by
  have h : ∀ i, (f - ∑ j, C (f.eval (v j)) * basis v j).eval (v i) = 0 := by
    intro i
    rw [eval_sub, eval_finset_sum, Finset.sum_eq_single i]
    · rw [eval_mul, eval_C, eval_basis_self hv, mul_one, sub_self]
    · intro j _ hj; rw [eval_mul, eval_basis_ne hj.symm, mul_zero]
    · intro h; exact absurd (mem_univ i) h
  obtain ⟨g, hg⟩ := nodal_dvd hv h
  have h2 := congrArg (aeval s) hg
  rw [map_mul, hs, zero_mul, map_sub, sub_eq_zero, map_sum] at h2
  rw [h2]
  exact sum_congr rfl fun i _ => by rw [map_mul, aeval_C, Algebra.smul_def, proj]

/-- **The resolution of the identity** at a finite level. -/
theorem sum_proj (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0) : ∑ i, proj v s i = 1 := by
  have := aeval_eq_sum hv hs 1
  simpa using this.symm

theorem proj_mul_aeval (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0) (f : R[X]) (i : ι) :
    aeval s f * proj v s i = f.eval (v i) • proj v s i := by
  rw [proj, ← map_mul, aeval_eq_sum hv hs, Finset.sum_eq_single i]
  · rw [eval_mul, eval_basis_self hv, mul_one, proj]
  · intro j _ hj; rw [eval_mul, eval_basis_ne hj, mul_zero, zero_smul]
  · intro h; exact absurd (mem_univ i) h

theorem proj_mul_proj (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0) (i j : ι) :
    proj v s i * proj v s j = if i = j then proj v s j else 0 := by
  have := proj_mul_aeval hv hs (basis v i) j
  rw [show aeval s (basis v i) = proj v s i from rfl] at this
  rw [this]
  split_ifs with h
  · subst h; rw [eval_basis_self hv, one_smul]
  · rw [eval_basis_ne (Ne.symm h), zero_smul]

/-- `P i` is the eigenprojector: `s P i = v i P i`. -/
theorem mul_proj (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0) (i : ι) : s * proj v s i = v i • proj v s i := by
  simpa using proj_mul_aeval hv hs X i

end Algebra

section Pairing

/-! `A` acts on a group `M` of states by `ρ`, and `B` is a pairing on `M` that is `R`-bilinear for that
action. -/

variable {A : Type*} [Ring A] [Algebra R A] {s : A} {M : Type*} [AddCommGroup M]
  {ρ : A →+* AddMonoid.End M} {B : M →+ M →+ R}

/-- Polynomials in a self-adjoint element are self-adjoint. -/
theorem adjoint_aeval (hl : ∀ r x y, B (ρ (algebraMap R A r) x) y = r * B x y)
    (hr : ∀ r x y, B x (ρ (algebraMap R A r) y) = r * B x y)
    (h : ∀ x y, B (ρ s x) y = B x (ρ s y)) (f : R[X]) (x y : M) :
    B (ρ (aeval s f) x) y = B x (ρ (aeval s f) y) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg =>
    have e : ∀ z, ρ (aeval s (f + g)) z = ρ (aeval s f) z + ρ (aeval s g) z := by
      intro z; rw [map_add, map_add]; rfl
    rw [e, e, map_add, map_add, AddMonoidHom.add_apply, hf, hg]
  | monomial n r =>
    have hp : ∀ x y, B (ρ (s ^ n) x) y = B x (ρ (s ^ n) y) := by
      induction n with
      | zero => intro x y; simp
      | succ n ih =>
        intro x y
        have e1 : ρ (s ^ (n + 1)) x = ρ (s ^ n) (ρ s x) := by rw [pow_succ, map_mul]; rfl
        have e2 : ρ (s ^ (n + 1)) y = ρ s (ρ (s ^ n) y) := by rw [pow_succ', map_mul]; rfl
        rw [e1, e2, ih, h]
    have e : ∀ z, ρ (aeval s (monomial n r)) z = ρ (algebraMap R A r) (ρ (s ^ n) z) := by
      intro z; rw [aeval_monomial, map_mul]; rfl
    rw [e, e, hl, hr, hp]

/-- **The exact finite sum over states**: `B x (f(s) x) = Σ f(v i) B (P i x) (P i x)`. -/
theorem pairing_eq_sum (hv : Pairwise fun i j => IsUnit (v i - v j))
    (hs : aeval s (∏ i, (X - C (v i))) = 0)
    (hl : ∀ r x y, B (ρ (algebraMap R A r) x) y = r * B x y)
    (hr : ∀ r x y, B x (ρ (algebraMap R A r) y) = r * B x y)
    (h : ∀ x y, B (ρ s x) y = B x (ρ s y)) (f : R[X]) (x : M) :
    B x (ρ (aeval s f) x) = ∑ i, f.eval (v i) * B (ρ (proj v s i) x) (ρ (proj v s i) x) := by
  have e : ρ (aeval s f) x = ∑ i, ρ (algebraMap R A (f.eval (v i))) (ρ (proj v s i) x) := by
    rw [aeval_eq_sum hv hs f, map_sum]
    erw [AddMonoidHom.finset_sum_apply]
    exact sum_congr rfl fun i _ => by rw [Algebra.smul_def, map_mul]; rfl
  rw [e, map_sum]
  refine sum_congr rfl fun i _ => ?_
  have h1 : ρ (proj v s i) (ρ (proj v s i) x) = ρ (proj v s i) x := by
    have := proj_mul_proj hv hs i i
    rw [if_pos rfl] at this
    conv_rhs => rw [← this, map_mul]
    rfl
  have h2 := adjoint_aeval hl hr h (basis v i) x (ρ (proj v s i) x)
  rw [show aeval s (basis v i) = proj v s i from rfl, h1] at h2
  rw [hr, h2]

end Pairing

end QOU.Core.SpectralResolution
