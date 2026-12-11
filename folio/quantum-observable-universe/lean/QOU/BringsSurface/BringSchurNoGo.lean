import Mathlib.RepresentationTheory.FDRep
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic

/-!
# Bring's curve: the `S₅` Schur no-go for invariant forms, and the spectator-invariant triplet subspace

Owner card answer, 2026-12-01 (owner-rulings #10757), verbatim: *"Palatini identity,B3 parity + traces,Bring
Schur no-go,Photon closure"*. This file is item (3), stated algebraically. It makes no physics claim.

## What is proved (no `sorry`, no axiom)

* `schur_end_finrank_one`: Schur's lemma from Mathlib (`FDRep.finrank_hom_simple_simple`). Over an algebraically
  closed field the `G`-endomorphisms of an irreducible finite-dimensional representation form a
  one-dimensional space.
* `perm_invariant_matrix`: a `5 × 5` matrix `M` with `M (σ i) (σ j) = M i j` for every `σ ∈ S₅` is
  `a·I + b·J`, where `J` is the all-ones matrix.
* `invariant_form_on_H0` (bilinear) and `invariant_hermitian_form_on_H0` (sesquilinear, over `ℂ`): restricted
  to `H₀ = {x : Σ x = 0}`, the standard irreducible representation of `S₅`, every `S₅`-invariant form is
  `a · ⟨x, y⟩`, a scalar multiple of the standard one. This is the no-go: `H₀` carries no second
  invariant form. Any form on `H₀` extends to `ℂ⁵` through the invariant projection, so the matrix
  statement covers all forms on `H₀`. The proof is elementary and needs no irreducibility input.
* Triplet (`I = {0,1,2}`, spectators `3, 4`, swap `(3 4)`):
  - `swap_invariant_decomp`: every `x ∈ H₀` with `x 3 = x 4` is uniquely `u + c • s⁺`, with `u ∈ H₀`
    supported on `I` and `s⁺ = (2,2,2,−3,−3)`. The invariant subspace is (sum-zero on `I`, 2-dim) ⊕ `⟨s⁺⟩`,
    which is 3-dimensional.
  - `swap_anti_invariant`: every `x` with `x (swap i) = −x i` (char ≠ 2) is `x 3 • s⁻`,
    `s⁻ = (0,0,0,1,−1)`. The anti-invariant subspace is 1-dimensional.

Not formalised: the general statement "every invariant Hermitian form on ANY irreducible representation is a
scalar". It follows from `schur_end_finrank_one` once the form is turned into an equivariant map to the
conjugate dual, which needs the conjugate-dual `FDRep` (not in Mathlib in this form). For `S₅` on `H₀` it is
proved directly above.
-/

set_option autoImplicit false

universe u

namespace QOU.BringsSurface.BringSchurNoGo

open Finset

/-! ## Schur's lemma (Mathlib) -/

/-- Schur, from Mathlib: `End_G(V)` is one-dimensional for irreducible `V` over an algebraically closed
field. -/
theorem schur_end_finrank_one {k G : Type u} [Field k] [IsAlgClosed k] [Monoid G] (V : FDRep k G)
    [CategoryTheory.Simple V] : Module.finrank k (V ⟶ V) = 1 := by
  classical
  rw [FDRep.finrank_hom_simple_simple]
  simp only [if_pos (⟨CategoryTheory.Iso.refl V⟩ : Nonempty (V ≅ V))]

/-! ## `S₅`-invariant `5 × 5` matrices are `a I + b J` -/

section Invariant

variable {K : Type*} [CommRing K]

/-- For `i ≠ j` some permutation sends `0 ↦ i` and `1 ↦ j`. -/
lemma exists_perm_01 (i j : Fin 5) (hij : i ≠ j) :
    ∃ σ : Equiv.Perm (Fin 5), σ 0 = i ∧ σ 1 = j := by
  set τ := Equiv.swap (0 : Fin 5) i
  set j' := τ j
  have hj' : j' ≠ 0 := by
    intro h
    have : j = τ 0 := by rw [← h, Equiv.swap_apply_self]
    rw [Equiv.swap_apply_left] at this
    exact hij this.symm
  refine ⟨τ * Equiv.swap 1 j', ?_, ?_⟩
  · simp only [Equiv.Perm.mul_apply]
    rw [Equiv.swap_apply_of_ne_of_ne (by decide) hj'.symm, Equiv.swap_apply_left]
  · simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_left, j']
    exact Equiv.swap_apply_self _ _ _

/-- **Invariant matrices.** `M (σ i) (σ j) = M i j` for all `σ` forces `M = a I + b J`. -/
theorem perm_invariant_matrix (M : Matrix (Fin 5) (Fin 5) K)
    (hM : ∀ (σ : Equiv.Perm (Fin 5)) (i j : Fin 5), M (σ i) (σ j) = M i j) :
    ∀ i j, M i j = (if i = j then M 0 0 - M 0 1 else 0) + M 0 1 := by
  intro i j
  by_cases hij : i = j
  · subst hij
    have := hM (Equiv.swap 0 i) 0 0
    rw [Equiv.swap_apply_left] at this
    rw [if_pos rfl, this]; ring
  · obtain ⟨σ, h0, h1⟩ := exists_perm_01 i j hij
    have := hM σ 0 1
    rw [h0, h1] at this
    rw [if_neg hij, this]; ring

/-- The form of `a I + b J` on `u` with `Σ u = 0` is `a Σ uᵢ yᵢ`. -/
lemma aIbJ_form (a b : K) (u y : Fin 5 → K) (hu : ∑ i, u i = 0) :
    ∑ i, ∑ j, u i * ((if i = j then a else 0) + b) * y j = a * ∑ i, u i * y i := by
  simp only [Fin.sum_univ_five] at hu ⊢
  simp only [Fin.isValue, Fin.reduceEq, ↓reduceIte, mul_zero, zero_add, add_zero]
  linear_combination (b * (y 0 + y 1 + y 2 + y 3 + y 4)) * hu

/-- **No-go on `H₀` (bilinear).** For an `S₅`-invariant matrix `M` and `u, y` with `Σ u = 0`:
`uᵀ M y = a · Σ uᵢ yᵢ`, `a = M₀₀ − M₀₁`. -/
theorem invariant_form_on_H0 (M : Matrix (Fin 5) (Fin 5) K)
    (hM : ∀ (σ : Equiv.Perm (Fin 5)) (i j : Fin 5), M (σ i) (σ j) = M i j)
    (u y : Fin 5 → K) (hu : ∑ i, u i = 0) :
    ∑ i, ∑ j, u i * M i j * y j = (M 0 0 - M 0 1) * ∑ i, u i * y i := by
  have hM' := perm_invariant_matrix M hM
  have e : ∑ i, ∑ j, u i * M i j * y j =
      ∑ i, ∑ j, u i * ((if i = j then M 0 0 - M 0 1 else 0) + M 0 1) * y j := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [hM' i j]
  rw [e, aIbJ_form _ _ u y hu]

end Invariant

/-- **No-go on `H₀` (Hermitian).** Over `ℂ`, for `x ∈ H₀`: `Σ x̄ᵢ Mᵢⱼ yⱼ = a · Σ x̄ᵢ yᵢ`. -/
theorem invariant_hermitian_form_on_H0 (M : Matrix (Fin 5) (Fin 5) ℂ)
    (hM : ∀ (σ : Equiv.Perm (Fin 5)) (i j : Fin 5), M (σ i) (σ j) = M i j)
    (x y : Fin 5 → ℂ) (hx : ∑ i, x i = 0) :
    ∑ i, ∑ j, star (x i) * M i j * y j = (M 0 0 - M 0 1) * ∑ i, star (x i) * y i := by
  apply invariant_form_on_H0 M hM
  rw [← star_sum, hx, star_zero]

/-! ## The spectator-invariant triplet subspace -/

section Triplet

variable {K : Type*} [CommRing K]

/-- `s⁺ = (2, 2, 2, −3, −3)`. -/
def sPlus : Fin 5 → K := ![2, 2, 2, -3, -3]

/-- `s⁻ = (0, 0, 0, 1, −1)`. -/
def sMinus : Fin 5 → K := ![0, 0, 0, 1, -1]

/-- **Swap-invariant part of `H₀`.** If `Σ x = 0` and `x 3 = x 4`, then `x = u + c • s⁺` with
`c = −x 3 / 3` and `u` sum-zero, supported on `I = {0,1,2}`. Over a commutative ring with `3` a
unit (over a field: `3 ≠ 0`), `c = −x 3 · Ring.inverse 3`. -/
theorem swap_invariant_decomp (h3 : IsUnit (3 : K)) (x : Fin 5 → K) (hx : ∑ i, x i = 0)
    (h34 : x 3 = x 4) :
    ∃ (c : K) (u : Fin 5 → K), u 3 = 0 ∧ u 4 = 0 ∧ ∑ i, u i = 0 ∧ x = u + c • sPlus := by
  have e := Ring.mul_inverse_cancel _ h3
  refine ⟨-x 3 * Ring.inverse 3, x - (-x 3 * Ring.inverse 3) • sPlus, ?_, ?_, ?_, by abel⟩
  · simp [sPlus]; linear_combination -x 3 * e
  · simp [sPlus, h34]; linear_combination -x 4 * e
  · simp only [Fin.sum_univ_five] at hx ⊢
    simp [sPlus]
    linear_combination hx

/-- Uniqueness of the coefficient: `u + c • s⁺ = u' + c' • s⁺` with `u, u'` vanishing at `3` gives
`c = c'`. -/
theorem swap_invariant_unique (h3 : IsUnit (3 : K)) (u u' : Fin 5 → K) (c c' : K) (hu : u 3 = 0)
    (hu' : u' 3 = 0) (h : u + c • sPlus = u' + c' • sPlus) : c = c' := by
  have := congrFun h 3
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, sPlus, hu, hu'] at this
  have e := Ring.mul_inverse_cancel _ h3
  have h' : c * 3 = c' * 3 := by
    simp at this
    linear_combination this
  linear_combination Ring.inverse (3 : K) * h' - (c - c') * e

/-- Conversely, `u + c • s⁺` with `u` sum-zero on `I` lies in `H₀` and is swap-invariant. -/
theorem swap_invariant_of_decomp (u : Fin 5 → K) (c : K) (hu3 : u 3 = 0) (hu4 : u 4 = 0)
    (hu : ∑ i, u i = 0) :
    ∑ i, (u + c • (sPlus : Fin 5 → K)) i = 0 ∧
      (u + c • (sPlus : Fin 5 → K)) 3 = (u + c • (sPlus : Fin 5 → K)) 4 := by
  simp only [Fin.sum_univ_five] at hu
  refine ⟨?_, ?_⟩
  · simp only [Fin.sum_univ_five, Pi.add_apply, Pi.smul_apply, smul_eq_mul, sPlus]
    simp
    linear_combination hu
  · simp [sPlus, hu3, hu4]

/-- **Anti-invariant part.** If `x (swap 3 4 i) = −x i` for all `i` (`2` a unit), then `x = x 3 • s⁻`. -/
theorem swap_anti_invariant (h2 : IsUnit (2 : K)) (x : Fin 5 → K)
    (hx : ∀ i, x (Equiv.swap (3 : Fin 5) 4 i) = -x i) : x = x 3 • sMinus := by
  have fixed : ∀ i : Fin 5, i ≠ 3 → i ≠ 4 → x i = 0 := by
    intro i h3' h4'
    have := hx i
    rw [Equiv.swap_apply_of_ne_of_ne h3' h4'] at this
    have : (2 : K) * x i = 0 := by linear_combination this
    exact (h2.mul_right_eq_zero).mp this
  have h4 := hx 3
  rw [Equiv.swap_apply_left] at h4
  funext i
  fin_cases i
  · simp [sMinus, fixed 0 (by decide) (by decide)]
  · simp [sMinus, fixed 1 (by decide) (by decide)]
  · simp [sMinus, fixed 2 (by decide) (by decide)]
  · simp [sMinus]
  · simp [sMinus, h4]

end Triplet

end QOU.BringsSurface.BringSchurNoGo
