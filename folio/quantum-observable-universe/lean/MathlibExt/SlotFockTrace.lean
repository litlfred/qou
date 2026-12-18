import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Combinatorics.Enumerative.Composition
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# The exclusion Fock trace of a slot factorises over its levels

A slot has levels `m ∈ s` with radial weights `k m` (on the Verma module, `t q^{-2m}`). Under the
exclusion statistic (selected by slot totality, mass-tower principle 5), a state is a set `S ⊆ s`
of occupied levels, weighted `∏_{m ∈ S} x k m`. Ring-first, over any commutative ring:

* `fockTrace_eq_prod`: the exclusion Fock trace `Σ_{S ⊆ s} ∏_{m ∈ S} x k m` equals the joint factor
  `∏_{m ∈ s} (1 + x k m)`.
* `fockTrace_union`: it is multiplicative over every splitting of the levels into disjoint sets.
* `cost_union`: any cost that turns products into sums (the logarithm, forced by the
  formal-group lemma of principle 2) is additive over every splitting of the levels. So the
  "levels are independent" clause of N18 is a theorem once the slot cost is a function of the
  exclusion Fock trace.
* `det_one_add_prodMap`: basis-free form: for a radial operator split as `K₁ ⊕ K₂` (its weight
  spaces), `det(1 + x(K₁ ⊕ K₂)) = det(1 + xK₁) · det(1 + xK₂)`.

N63 lead (power counting `D = 4`): the graded ranks of `Vac(V) ⊗ Vac(V̄)` at rank two are the
convolution of `k + 1` with itself, `Σ_{i+j=k} (i+1)(j+1) = C(k+3, 3)` (`conv_succ_eq_choose`),
a cubic, i.e. Gelfand–Kirillov dimension four (quantum Minkowski space as the tensor square of
the spinor plane).
-/

namespace SlotFockTrace

open Finset

variable {R : Type*} [CommRing R] {ι : Type*}

/-- The exclusion Fock trace: sum over occupied sets. -/
def fockTrace (x : R) (k : ι → R) (s : Finset ι) : R :=
  ∑ S ∈ s.powerset, ∏ m ∈ S, x * k m

/-- **The Fock trace is the joint factor `∏ (1 + x k_m)`.** -/
theorem fockTrace_eq_prod (x : R) (k : ι → R) (s : Finset ι) :
    fockTrace x k s = ∏ m ∈ s, (1 + x * k m) := by
  rw [fockTrace, prod_one_add]

/-- **Multiplicative over any splitting of the levels.** -/
theorem fockTrace_union [DecidableEq ι] (x : R) (k : ι → R) {s t : Finset ι} (h : Disjoint s t) :
    fockTrace x k (s ∪ t) = fockTrace x k s * fockTrace x k t := by
  simp only [fockTrace_eq_prod, prod_union h]

/-- **Extensivity over levels.** A cost that turns products into sums is additive over every
splitting of the levels. -/
theorem cost_union [DecidableEq ι] {A : Type*} [AddCommMonoid A] (F : R → A)
    (hF : ∀ a b, F (a * b) = F a + F b) (x : R) (k : ι → R) {s t : Finset ι}
    (h : Disjoint s t) :
    F (fockTrace x k (s ∪ t)) = F (fockTrace x k s) + F (fockTrace x k t) := by
  rw [fockTrace_union x k h, hF]

/-- Hence additive over the single levels. -/
theorem cost_eq_sum [DecidableEq ι] {A : Type*} [AddCommMonoid A] (F : R → A) (hF1 : F 1 = 0)
    (hF : ∀ a b, F (a * b) = F a + F b) (x : R) (k : ι → R) (s : Finset ι) :
    F (fockTrace x k s) = ∑ m ∈ s, F (1 + x * k m) := by
  rw [fockTrace_eq_prod]
  induction s using Finset.induction_on with
  | empty => simp [hF1]
  | insert a s ha ih => rw [prod_insert ha, hF, ih, sum_insert ha]

/-- **Basis-free form.** `det (1 + x(K₁ ⊕ K₂)) = det(1 + xK₁) · det(1 + xK₂)`. -/
theorem det_one_add_prodMap {M N : Type*} [AddCommGroup M] [Module R M] [Module.Free R M]
    [Module.Finite R M] [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N]
    (x : R) (K₁ : M →ₗ[R] M) (K₂ : N →ₗ[R] N) :
    LinearMap.det (1 + x • K₁.prodMap K₂)
      = LinearMap.det (1 + x • K₁) * LinearMap.det (1 + x • K₂) := by
  have : (1 + x • K₁.prodMap K₂) = (1 + x • K₁).prodMap (1 + x • K₂) := by
    apply LinearMap.ext; rintro ⟨a, b⟩; simp
  rw [this, LinearMap.det_prodMap]

theorem sum_antidiagonal_snd_succ (k : ℕ) :
    ∑ p ∈ antidiagonal k, (p.2 + 1) = (k + 2).choose 2 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Finset.Nat.sum_antidiagonal_succ]
    simp only [ih]
    rw [show k + 1 + 2 = (k + 2) + 1 by ring, Nat.choose_succ_succ' (k + 2) 1, Nat.choose_one_right]

/-- **N63 lead.** `Σ_{i+j=k} (i+1)(j+1) = C(k+3, 3)`: the tensor square of the rank-two vacuum
algebra has cubic graded ranks, Gelfand–Kirillov dimension four. -/
theorem conv_succ_eq_choose (k : ℕ) :
    ∑ p ∈ antidiagonal k, (p.1 + 1) * (p.2 + 1) = (k + 3).choose 3 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Finset.Nat.sum_antidiagonal_succ]
    have h : ∑ p ∈ antidiagonal k, (p.1 + 1 + 1) * (p.2 + 1)
        = ∑ p ∈ antidiagonal k, (p.1 + 1) * (p.2 + 1) + ∑ p ∈ antidiagonal k, (p.2 + 1) := by
      rw [← Finset.sum_add_distrib]; refine Finset.sum_congr rfl (fun p _ => by ring)
    rw [h, ih, sum_antidiagonal_snd_succ, Nat.choose_succ_succ' (k + 3) 2,
      Nat.choose_succ_succ' (k + 2) 1, Nat.choose_one_right]
    ring

end SlotFockTrace
