/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The square of the Hodge star on the quantum exterior algebra (bean qou-zavw)

`R` is a commutative ring and `q` a unit. A form on `n` generators is a function `α` from the
subsets of `Fin n` to `R`: `α I` is the coefficient of the monomial `x_I`. In the quantum exterior
algebra, moving `x_j` to the left of `x_i` for `j < i` costs a factor `-q`, so the wedge of `x_I`
with the complementary monomial `x_{Iᶜ}` is `(-q) ^ inv I Iᶜ` times the volume form, where
`inv I J` counts the pairs `(i, j) ∈ I × J` with `j < i`. At `q = 1` this is the exterior algebra.

* `inv_add_inv`: for disjoint `I` and `J`, `inv I J + inv J I = |I| |J|`.
* `top`: the wedge pairing of two forms into the top degree.
* `pairing_nondegenerate`: if `top α γ = 0` for every `α`, then `γ = 0`.
* `star`: for a diagonal metric `g`, the Hodge star with `top α (star β) = metric α β`;
  `star_spec` proves this identity and `star_unique` that it determines `star`.
* `star_star`: `star (star β) I = g I * g Iᶜ * ((-q)⁻¹) ^ (|I| |Iᶜ|) * β I`;
  `star_star_classical`: at `q = 1` with the unit metric this is `(-1) ^ (|I| |Iᶜ|)`.

So on `k`-forms with the unit metric, `⋆² = (-q)^{-k(n-k)}`: the classical sign `(-1)^{k(n-k)}`
times `q^{-k(n-k)}`. It is the identity exactly when `g I * g Iᶜ = (-q) ^ (k (n-k))` for every
`I` of size `k` (`star_star_eq_self_iff`). On the 2-forms of four generators, with the unit metric,
`⋆² = q⁻⁴` (`star_star_two_four`).

Over a commutative ring, with no division other than by the unit `-q`. No measured value appears.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.QuantumHodgeSquare

open Finset

variable {n : ℕ}

/-! ### Inversions -/

/-- The number of pairs `(i, j) ∈ I × J` with `j < i`. -/
def inv (I J : Finset (Fin n)) : ℕ := ((I ×ˢ J).filter fun p => p.2 < p.1).card

/-- **Inversions add up to the product of the sizes.** -/
theorem inv_add_inv {I J : Finset (Fin n)} (h : Disjoint I J) : inv I J + inv J I = #I * #J := by
  have hswap : inv J I = ((I ×ˢ J).filter fun p => ¬ p.2 < p.1).card := by
    unfold inv
    refine Finset.card_bij' (fun p _ => (p.2, p.1)) (fun p _ => (p.2, p.1)) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [mem_filter, mem_product] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, not_lt.mpr hp.2.le⟩
    · intro p hp
      simp only [mem_filter, mem_product] at hp ⊢
      refine ⟨⟨hp.1.2, hp.1.1⟩, ?_⟩
      have hne : p.1 ≠ p.2 := fun e => Finset.disjoint_left.mp h hp.1.1 (e ▸ hp.1.2)
      exact lt_of_le_of_ne (not_lt.mp hp.2) hne
    · intro p _; rfl
    · intro p _; rfl
  rw [hswap]; unfold inv; rw [filter_card_add_filter_neg_card_eq_card, card_product]

/-! ### The pairing into the top degree -/

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The wedge pairing into the top degree, in units of the volume form. -/
def top (α γ : Finset (Fin n) → R) : R := ∑ I, α I * γ Iᶜ * (((-q) ^ inv I Iᶜ : Rˣ) : R)

/-- **The wedge pairing is non-degenerate.** -/
theorem pairing_nondegenerate {γ : Finset (Fin n) → R} (h : ∀ α, top q α γ = 0) : γ = 0 := by
  funext J
  have hJ := h (fun I => if I = Jᶜ then (((-q) ^ inv Jᶜ J : Rˣ)⁻¹ : Rˣ) else 0)
  simp only [top, ite_mul, zero_mul, sum_ite_eq', mem_univ, if_true, compl_compl] at hJ
  have hu : ((((-q) ^ inv Jᶜ J : Rˣ)⁻¹ : Rˣ) : R) * (((-q) ^ inv Jᶜ J : Rˣ) : R) = 1 :=
    Units.inv_mul _
  show γ J = 0
  linear_combination hJ - γ J * hu

/-! ### The Hodge star of a diagonal metric -/

/-- The diagonal metric `⟨α, β⟩ = Σ g I α I β I`. -/
def metric (g : Finset (Fin n) → R) (α β : Finset (Fin n) → R) : R := ∑ I, g I * α I * β I

/-- **The Hodge star** of the diagonal metric `g`. -/
def star (g : Finset (Fin n) → R) (β : Finset (Fin n) → R) (J : Finset (Fin n)) : R :=
  g Jᶜ * ((((-q) ^ inv Jᶜ J : Rˣ)⁻¹ : Rˣ) : R) * β Jᶜ

/-- `α ∧ ⋆β = ⟨α, β⟩ vol`. -/
theorem star_spec (g α β : Finset (Fin n) → R) : top q α (star q g β) = metric g α β := by
  unfold top metric star
  refine sum_congr rfl fun I _ => ?_
  rw [compl_compl]
  have hu : ((((-q) ^ inv I Iᶜ : Rˣ)⁻¹ : Rˣ) : R) * (((-q) ^ inv I Iᶜ : Rˣ) : R) = 1 :=
    Units.inv_mul _
  linear_combination (g I * α I * β I) * hu

/-- **The defining identity determines the star.** -/
theorem star_unique (g : Finset (Fin n) → R) {S : (Finset (Fin n) → R) → Finset (Fin n) → R}
    (hS : ∀ α β, top q α (S β) = metric g α β) (β : Finset (Fin n) → R) : S β = star q g β := by
  have h : ∀ α, top q α (fun J => S β J - star q g β J) = 0 := fun α => by
    have e : top q α (fun J => S β J - star q g β J) = top q α (S β) - top q α (star q g β) := by
      simp only [top, ← sum_sub_distrib]; refine sum_congr rfl fun I _ => ?_; ring
    rw [e, hS, star_spec, sub_self]
  funext J
  exact sub_eq_zero.mp (congrFun (pairing_nondegenerate q h) J)

/-- **The square of the Hodge star.** -/
theorem star_star (g β : Finset (Fin n) → R) (I : Finset (Fin n)) :
    star q g (star q g β) I = g I * g Iᶜ * ((((-q)⁻¹ ^ (#I * #Iᶜ) : Rˣ) : R)) * β I := by
  unfold star
  rw [compl_compl, ← inv_add_inv (disjoint_compl_right (a := I))]
  have e : (((-q) ^ inv Iᶜ I : Rˣ)⁻¹ : Rˣ) * (((-q) ^ inv I Iᶜ : Rˣ)⁻¹ : Rˣ)
      = (-q)⁻¹ ^ (inv I Iᶜ + inv Iᶜ I) := by
    rw [← inv_pow, ← inv_pow, ← pow_add, add_comm]
  have e' := congrArg (fun u : Rˣ => (u : R)) e
  simp only [Units.val_mul] at e'
  rw [← e']
  ring

/-- `⋆²` is the identity on `β` exactly when `g I g Iᶜ = (-q)^{|I| |Iᶜ|}` wherever `β I ≠ 0`. -/
theorem star_star_eq_self_iff (g : Finset (Fin n) → R) (I : Finset (Fin n)) :
    (∀ β, star q g (star q g β) I = β I) ↔ g I * g Iᶜ = (((-q) ^ (#I * #Iᶜ) : Rˣ) : R) := by
  have hu : ((((-q)⁻¹ ^ (#I * #Iᶜ) : Rˣ) : R)) * (((-q) ^ (#I * #Iᶜ) : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, inv_pow, inv_mul_cancel, Units.val_one]
  constructor
  · intro h
    have h1 := h (fun _ => 1)
    rw [star_star, mul_one] at h1
    calc g I * g Iᶜ = g I * g Iᶜ * (((((-q)⁻¹ ^ (#I * #Iᶜ) : Rˣ) : R))
          * (((-q) ^ (#I * #Iᶜ) : Rˣ) : R)) := by rw [hu, mul_one]
      _ = _ := by rw [← mul_assoc, h1, one_mul]
  · intro h β
    rw [star_star, h, mul_comm (((-q) ^ (#I * #Iᶜ) : Rˣ) : R), hu, one_mul]

/-- With the unit metric, on 2-forms of four generators, `⋆² = q⁻⁴`. -/
theorem star_star_two_four (β : Finset (Fin 4) → R) {I : Finset (Fin 4)} (hI : #I = 2) :
    star q (fun _ => 1) (star q (fun _ => 1) β) I = (((q⁻¹ ^ 4 : Rˣ)) : R) * β I := by
  rw [star_star, card_compl, Fintype.card_fin, hI]
  have : ((-q)⁻¹ ^ (2 * (4 - 2)) : Rˣ) = q⁻¹ ^ 4 := by
    rw [show 2 * (4 - 2) = 4 from rfl, inv_pow, inv_pow, neg_pow, show (-1 : Rˣ) ^ 4 = 1 by
      rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, neg_one_sq, one_pow], one_mul]
  rw [this, one_mul, one_mul]

/-- **The classical value.** At `q = 1` with the unit metric, `⋆² = (-1)^{|I| |Iᶜ|}`. -/
theorem star_star_classical (β : Finset (Fin n) → R) (I : Finset (Fin n)) :
    star (1 : Rˣ) (fun _ => 1) (star (1 : Rˣ) (fun _ => 1) β) I = (-1) ^ (#I * #Iᶜ) * β I := by
  rw [star_star, one_mul, one_mul, inv_neg, inv_one, Units.val_pow_eq_pow_val, Units.val_neg,
    Units.val_one]

end QOU.QuantumGroup.QuantumHodgeSquare
