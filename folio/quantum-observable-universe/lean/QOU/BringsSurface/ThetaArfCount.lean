/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Arf-invariant counts of quadratic refinements on `F₂^{2g}`

`V g = (F₂ × F₂)^g` is the orthogonal sum of `g` hyperbolic planes, with the standard symplectic
form `ω(x, y) = ∑ᵢ (xᵢ₁ yᵢ₂ + xᵢ₂ yᵢ₁)`. A quadratic refinement of `ω` is a function
`q : V g → F₂` with `q (x + y) = q x + q y + ω x y`. Its Arf invariant, in the symplectic basis
`eᵢ = (1,0)` and `fᵢ = (0,1)` of the `i`-th plane, is `Arf q = ∑ᵢ q(eᵢ) q(fᵢ)`.

* `refinementEquiv`: a refinement is determined by its `2g` values on the basis, and every choice
  of values occurs, so the refinements are in bijection with `(F₂ × F₂)^g` (`2^{2g}` of them).
* `card_arf_zero_refinements`, `card_arf_one_refinements`: exactly `2^{g-1}(2^g + 1)` refinements
  have Arf invariant `0` and `2^{g-1}(2^g - 1)` have Arf invariant `1` (stated with the factor `2`
  cleared). The proof is the product decomposition over the `g` planes: the signed count
  `∑ (-1)^{Arf}` factors as the `g`-th power of the one-plane signed count `3 - 1 = 2`.
* `bring_theta_arf_counts`: at `g = 4` (`F₂⁸`) the counts are `136` and `120`.

By Atiyah (1971) and Johnson (1980) the theta characteristics of a genus-`g` curve are the
quadratic refinements of the mod-2 intersection form on `H¹(Σ_g; F₂) ≅ F₂^{2g}`, with parity
`h⁰(K^{1/2}) mod 2` equal to the Arf invariant; that identification is cited, not formalised here.

-- Ref: [atiyah1971] Atiyah, Riemann surfaces and spin structures, Ann. Sci. ENS 4 (1971) 47-62.
-- Ref: [johnson1980] Johnson, Spin structures and quadratic forms on surfaces, J. London Math. Soc.
   (2) 22 (1980) 365-373.
-- Ref: [leitner2026] prop:complexified-cartan-modular-double-hitchin
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ThetaArfCount

open Finset

/-- The orthogonal sum of `g` hyperbolic planes over `F₂`. -/
abbrev V (g : ℕ) := Fin g → ZMod 2 × ZMod 2

/-- The standard symplectic form `ω(x, y) = ∑ᵢ (xᵢ₁ yᵢ₂ + xᵢ₂ yᵢ₁)` on `V g`. -/
def symp {g : ℕ} (x y : V g) : ZMod 2 := ∑ i, ((x i).1 * (y i).2 + (x i).2 * (y i).1)

/-- `q` is a quadratic refinement of `ω`. -/
def IsRefinement {g : ℕ} (q : V g → ZMod 2) : Prop := ∀ x y, q (x + y) = q x + q y + symp x y

/-- The basis vector `eᵢ = (1, 0)` of the `i`-th plane. -/
def e {g : ℕ} (i : Fin g) : V g := Pi.single i (1, 0)

/-- The basis vector `fᵢ = (0, 1)` of the `i`-th plane. -/
def f {g : ℕ} (i : Fin g) : V g := Pi.single i (0, 1)

/-- The values of `q` on the symplectic basis, plane by plane. -/
def basisVals {g : ℕ} (q : V g → ZMod 2) : V g := fun i => (q (e i), q (f i))

/-- The refinement with prescribed basis values `c`:
`q_c(x) = ∑ᵢ (cᵢ₁ xᵢ₁ + cᵢ₂ xᵢ₂ + xᵢ₁ xᵢ₂)`. -/
def qOf {g : ℕ} (c : V g) (x : V g) : ZMod 2 :=
  ∑ i, ((c i).1 * (x i).1 + (c i).2 * (x i).2 + (x i).1 * (x i).2)

/-- The Arf invariant of a choice of basis values: `∑ᵢ cᵢ₁ cᵢ₂`. -/
def arfC {g : ℕ} (c : V g) : ZMod 2 := ∑ i, (c i).1 * (c i).2

/-- The Arf invariant of `q` in the symplectic basis: `∑ᵢ q(eᵢ) q(fᵢ)`. -/
def arf {g : ℕ} (q : V g → ZMod 2) : ZMod 2 := arfC (basisVals q)

theorem qOf_isRefinement {g : ℕ} (c : V g) : IsRefinement (qOf c) := by
  intro x y
  simp only [qOf, symp, Pi.add_apply, Prod.fst_add, Prod.snd_add, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

theorem qOf_e {g : ℕ} (c : V g) (i : Fin g) : qOf c (e i) = (c i).1 := by
  rw [qOf, Finset.sum_eq_single i]
  · simp [e]
  · intro j _ hj; simp [e, hj]
  · simp

theorem qOf_f {g : ℕ} (c : V g) (i : Fin g) : qOf c (f i) = (c i).2 := by
  rw [qOf, Finset.sum_eq_single i]
  · simp [f]
  · intro j _ hj; simp [f, hj]
  · simp

theorem basisVals_qOf {g : ℕ} (c : V g) : basisVals (qOf c) = c := by
  funext i
  simp [basisVals, qOf_e, qOf_f]

/-- A quadratic refinement vanishes at `0`. -/
theorem IsRefinement.map_zero {g : ℕ} {q : V g → ZMod 2} (hq : IsRefinement q) : q 0 = 0 := by
  have h := hq 0 0
  simp only [add_zero, symp, Pi.zero_apply, Prod.fst_zero, Prod.snd_zero, mul_zero,
    Finset.sum_const_zero] at h
  have h2 : (q 0 + q 0 : ZMod 2) = 0 := by generalize q 0 = a; fin_cases a <;> decide
  simpa [h2] using h

/-- **A refinement is determined by its basis values.** The difference of two refinements is
additive, and an additive map on `V g` that vanishes on every `eᵢ` and `fᵢ` is zero. -/
theorem IsRefinement.eq_qOf {g : ℕ} {q : V g → ZMod 2} (hq : IsRefinement q) :
    q = qOf (basisVals q) := by
  set c := basisVals q
  have hadd : ∀ x y, (q (x + y) - qOf c (x + y)) = (q x - qOf c x) + (q y - qOf c y) := by
    intro x y; rw [hq x y, qOf_isRefinement c x y]; ring
  let d : V g →+ ZMod 2 := AddMonoidHom.mk' (fun x => q x - qOf c x) hadd
  have hd : d = 0 := by
    refine AddMonoidHom.functions_ext _ d 0 fun i p => ?_
    have hsplit : (Pi.single i p : V g) = Pi.single i (p.1, 0) + Pi.single i (0, p.2) := by
      rw [← Pi.single_add]; simp
    have he : d (e i) = 0 := by
      simp [d, AddMonoidHom.mk'_apply, qOf_e, c, basisVals]
    have hf : d (f i) = 0 := by
      simp [d, AddMonoidHom.mk'_apply, qOf_f, c, basisVals]
    rw [hsplit, _root_.map_add, AddMonoidHom.zero_apply]
    obtain ⟨a, b⟩ := p
    simp only [e, f] at he hf
    have hz : d (Pi.single i (0, 0)) = 0 := by
      rw [Prod.mk_zero_zero, Pi.single_zero]; exact _root_.map_zero d
    fin_cases a <;> fin_cases b <;> simp [he, hf, hz]
  funext x
  have := DFunLike.congr_fun hd x
  simp only [d, AddMonoidHom.mk'_apply, AddMonoidHom.zero_apply, sub_eq_zero] at this
  exact this

/-- **Refinements ↔ basis values.** The quadratic refinements of `ω` on `V g` are in bijection
with `(F₂ × F₂)^g`, by their values on the symplectic basis. -/
def refinementEquiv (g : ℕ) : {q : V g → ZMod 2 // IsRefinement q} ≃ V g where
  toFun q := basisVals q.1
  invFun c := ⟨qOf c, qOf_isRefinement c⟩
  left_inv q := Subtype.ext q.2.eq_qOf.symm
  right_inv c := basisVals_qOf c

/-- The sign character `F₂ → ℤ`, `0 ↦ 1`, `1 ↦ -1`. -/
def chi (x : ZMod 2) : ℤ := if x = 0 then 1 else -1

theorem chi_add (x y : ZMod 2) : chi (x + y) = chi x * chi y := by
  fin_cases x <;> fin_cases y <;> decide

theorem chi_sum {ι : Type*} [DecidableEq ι] (s : Finset ι) (h : ι → ZMod 2) :
    chi (∑ i ∈ s, h i) = ∏ i ∈ s, chi (h i) := by
  induction s using Finset.induction_on with
  | empty => rfl
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.prod_insert ha, chi_add, ih]

/-- **The product decomposition.** The signed count `∑_c (-1)^{Arf c}` over `(F₂ × F₂)^g` is the
`g`-th power of the one-plane signed count `∑_{(a,b)} (-1)^{ab} = 1 + 1 + 1 - 1 = 2`. -/
theorem signed_count (g : ℕ) : ∑ c : V g, chi (arfC c) = 2 ^ g := by
  have h1 : ∑ a : ZMod 2 × ZMod 2, chi (a.1 * a.2) = 2 := by
    rw [Fintype.sum_prod_type]
    change ∑ a : Fin 2, ∑ b : Fin 2, chi (a * b) = 2
    simp [Fin.sum_univ_two, chi]
  calc ∑ c : V g, chi (arfC c) = ∑ c : V g, ∏ i, chi ((c i).1 * (c i).2) := by
        simp only [arfC, chi_sum]
    _ = ∏ _i : Fin g, ∑ a : ZMod 2 × ZMod 2, chi (a.1 * a.2) :=
        (Fintype.prod_sum (fun (_ : Fin g) (a : ZMod 2 × ZMod 2) => chi (a.1 * a.2))).symm
    _ = 2 ^ g := by rw [h1, Finset.prod_const, Finset.card_univ, Fintype.card_fin]

/-- Counts of basis-value choices by Arf invariant: `N₀ + N₁ = 4^g` and `N₀ - N₁ = 2^g`. -/
theorem arfC_counts (g : ℕ) :
    ((univ.filter fun c : V g => arfC c = 0).card : ℤ) +
        (univ.filter fun c : V g => arfC c ≠ 0).card = 4 ^ g ∧
      ((univ.filter fun c : V g => arfC c = 0).card : ℤ) -
        (univ.filter fun c : V g => arfC c ≠ 0).card = 2 ^ g := by
  constructor
  · rw [← Nat.cast_add, Finset.card_filter_add_card_filter_not, Finset.card_univ,
      Fintype.card_fun, Fintype.card_prod, ZMod.card, Fintype.card_fin]
    push_cast; ring
  · rw [← signed_count g]
    simp only [chi, ← Finset.sum_filter_add_sum_filter_not univ (fun c : V g => arfC c = 0)]
    rw [Finset.sum_congr rfl (fun c hc => if_pos (Finset.mem_filter.1 hc).2),
      Finset.sum_congr rfl (fun c hc => if_neg (Finset.mem_filter.1 hc).2)]
    simp [sub_eq_add_neg]

theorem card_arfC_zero (g : ℕ) :
    2 * (univ.filter fun c : V g => arfC c = 0).card = 2 ^ g * (2 ^ g + 1) := by
  obtain ⟨h1, h2⟩ := arfC_counts g
  have : (2 * (univ.filter fun c : V g => arfC c = 0).card : ℤ) = 2 ^ g * (2 ^ g + 1) := by
    rw [show (4 : ℤ) ^ g = 2 ^ g * 2 ^ g by rw [← mul_pow]; norm_num] at h1
    linear_combination h1 + h2
  exact_mod_cast this

theorem card_arfC_one (g : ℕ) :
    2 * (univ.filter fun c : V g => arfC c = 1).card + 2 ^ g = 2 ^ g * 2 ^ g := by
  obtain ⟨h1, h2⟩ := arfC_counts g
  have hne : (univ.filter fun c : V g => arfC c = 1) = univ.filter fun c : V g => arfC c ≠ 0 := by
    refine Finset.filter_congr fun c _ => ?_
    generalize arfC c = a
    fin_cases a <;> simp
  rw [hne]
  have : (2 * (univ.filter fun c : V g => arfC c ≠ 0).card + 2 ^ g : ℤ) = 2 ^ g * 2 ^ g := by
    rw [show (4 : ℤ) ^ g = 2 ^ g * 2 ^ g by rw [← mul_pow]; norm_num] at h1
    linear_combination h1 - h2
  exact_mod_cast this

/-- Transport a count along `refinementEquiv`. -/
theorem card_refinements_arf (g : ℕ) (a : ZMod 2) :
    Nat.card {q : V g → ZMod 2 // IsRefinement q ∧ arf q = a} =
      (univ.filter fun c : V g => arfC c = a).card := by
  have eqv : {q : V g → ZMod 2 // IsRefinement q ∧ arf q = a} ≃ {c : V g // arfC c = a} :=
    { toFun := fun q => ⟨basisVals q.1, q.2.2⟩
      invFun := fun c => ⟨qOf c.1, qOf_isRefinement c.1, by
        show arfC (basisVals (qOf c.1)) = a; rw [basisVals_qOf]; exact c.2⟩
      left_inv := fun q => Subtype.ext (q.2.1.eq_qOf.symm)
      right_inv := fun c => Subtype.ext (basisVals_qOf c.1) }
  rw [Nat.card_congr eqv, Nat.card_eq_fintype_card, Fintype.card_subtype]

/-- **Arf-invariant counts of quadratic refinements on `F₂^{2g}`.** Exactly `2^{g-1}(2^g + 1)`
refinements of the standard symplectic form have Arf invariant `0`, and `2^{g-1}(2^g - 1)` have
Arf invariant `1` (written with the factor `2` cleared, valid for every `g ≥ 0`). -/
theorem card_arf_refinements (g : ℕ) :
    2 * Nat.card {q : V g → ZMod 2 // IsRefinement q ∧ arf q = 0} = 2 ^ g * (2 ^ g + 1) ∧
      2 * Nat.card {q : V g → ZMod 2 // IsRefinement q ∧ arf q = 1} + 2 ^ g = 2 ^ g * 2 ^ g := by
  rw [card_refinements_arf, card_refinements_arf]
  exact ⟨card_arfC_zero g, card_arfC_one g⟩

/-- **The closed form for `g ≥ 1`.** `2^{g-1}(2^g + 1)` refinements have Arf invariant `0` and
`2^{g-1}(2^g - 1)` have Arf invariant `1`. -/
theorem card_arf_refinements_closed (g : ℕ) (hg : 1 ≤ g) :
    Nat.card {q : V g → ZMod 2 // IsRefinement q ∧ arf q = 0} = 2 ^ (g - 1) * (2 ^ g + 1) ∧
      Nat.card {q : V g → ZMod 2 // IsRefinement q ∧ arf q = 1} = 2 ^ (g - 1) * (2 ^ g - 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, g = k + 1 := ⟨g - 1, by omega⟩
  obtain ⟨h0, h1⟩ := card_arf_refinements (k + 1)
  simp only [Nat.add_sub_cancel, pow_succ] at h0 h1 ⊢
  set A := 2 ^ k
  set N0 := Nat.card {q : V (k + 1) → ZMod 2 // IsRefinement q ∧ arf q = 0}
  set N1 := Nat.card {q : V (k + 1) → ZMod 2 // IsRefinement q ∧ arf q = 1}
  have hA : 1 ≤ A := Nat.one_le_two_pow
  constructor
  · have : 2 * N0 = 2 * (A * (A * 2 + 1)) := by rw [h0]; ring
    omega
  · obtain ⟨B, hB⟩ : ∃ B, A * 2 = B + 1 := ⟨A * 2 - 1, by omega⟩
    rw [hB, Nat.add_sub_cancel]
    have : 2 * N1 = 2 * (A * B) := by
      have e : 2 * N1 + A * 2 = A * 2 * (A * 2) := h1
      rw [hB] at e
      have e2 : 2 * N1 + (B + 1) = (B + 1) * B + (B + 1) := by rw [e]; ring
      have e3 : 2 * N1 = (B + 1) * B := by omega
      rw [e3, ← hB]; ring
    omega

/-- **Bring's surface, `g = 4`.** On `F₂⁸`, `136` refinements have Arf invariant `0` and `120` have
Arf invariant `1`; together the `256 = 2⁸` refinements. -/
theorem bring_theta_arf_counts :
    Nat.card {q : V 4 → ZMod 2 // IsRefinement q ∧ arf q = 0} = 136 ∧
      Nat.card {q : V 4 → ZMod 2 // IsRefinement q ∧ arf q = 1} = 120 ∧
      Nat.card {q : V 4 → ZMod 2 // IsRefinement q} = 256 := by
  obtain ⟨h0, h1⟩ := card_arf_refinements 4
  refine ⟨by omega, by omega, ?_⟩
  rw [Nat.card_congr (refinementEquiv 4), Nat.card_eq_fintype_card]
  simp [Fintype.card_prod, ZMod.card]

end QOU.BringsSurface.ThetaArfCount
