/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators

/-!
# Characters on a product of commuting split subalgebras

Let `A₀, …, A_{k-1}` be `R`-algebras spanned by matrix units in blocks (`UnitSystem`; a Wedderburn
split `A i ≃ Π λ, M_{n λ}(R)` gives one), let `φ i : A i →ₐ[R] B` be algebra maps whose images commute with each other, and let
`τ : B →ₗ[R] R` satisfy `τ (x y) = τ (y x)`. Then on products `φ₀(a₀) ⋯ φ_{k-1}(a_{k-1})` the
function `τ` is a combination of products of block characters:

`τ (∏ φ i (a i)) = ∑_λ (∏ χ_{λ i} (a i)) · τ (∏ φ i (e i (λ i)))`,

where `λ` runs over the choices of one block for each factor and `e i μ` is a diagonal matrix unit
of block `μ` and `χ_μ` is the trace of block `μ` (`trace_prod_commuting`). The reason is that `e_{kl} = e_{kb} e_{bl}`, so moving
`e_{kb}` around the trace turns `τ(φ(e_{kl}) z)` into `δ_{kl} τ(φ(e_{bb}) z)` whenever `z` commutes
with the image of `φ`.

The coefficients are values of `τ` on idempotents (`isIdempotentElem_prod_commuting`), so they are
multiplicities when `τ` is the character of a representation. Everything is over a commutative ring.
-/

namespace Module.SplitRestriction

open Finset

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]

/-- Matrix units `u i k l` of an algebra, in blocks indexed by `ι`, with the coordinates of every
element: `a = ∑ i, ∑ k, ∑ l, coord a i l k • u i l k`. -/
structure UnitSystem (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (ι : Type*) [Fintype ι]
    (n : ι → Type*) [∀ i, Fintype (n i)] where
  /-- The matrix unit `(k, l)` of block `i`. -/
  u : ∀ i, n i → n i → A
  /-- The entry `(l, k)` of block `i` of an element. -/
  coord : A → ∀ i, n i → n i → R
  mul_same : ∀ i k l m, u i k l * u i l m = u i k m
  mul_ne : ∀ i k l l' m, l ≠ l' → u i k l * u i l' m = 0
  expand : ∀ a, a = ∑ i, ∑ k, ∑ l, coord a i l k • u i l k

section One

variable {A : Type*} [Ring A] [Algebra R A] {ι : Type*} [Fintype ι]
  {n : ι → Type*} [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
  (W : UnitSystem R A ι n) (φ : A →ₐ[R] B) (τ : B →ₗ[R] R)

/-- The character of block `i`: the trace of that block. -/
def UnitSystem.char (a : A) (i : ι) : R := ∑ k, W.coord a i k k

/-- A trace sees only the diagonal matrix units, and those of one block all alike. -/
theorem trace_unit_mul (hτ : ∀ x y, τ (x * y) = τ (y * x)) (z : B)
    (hz : ∀ a, Commute (φ a) z) (i : ι) (k l b : n i) :
    τ (φ (W.u i k l) * z) = if k = l then τ (φ (W.u i b b) * z) else 0 := by
  have h : τ (φ (W.u i k l) * z) = τ (φ (W.u i b l * W.u i k b) * z) := by
    rw [← W.mul_same i k b l, map_mul φ, mul_assoc, hτ, mul_assoc,
      ← (hz _).eq, ← mul_assoc, ← map_mul φ]
  rw [h]
  split_ifs with hkl
  · subst hkl; rw [W.mul_same]
  · rw [W.mul_ne i b l k b (Ne.symm hkl), map_zero, zero_mul, map_zero]

/-- One factor: `τ (φ(a) z) = ∑_λ χ_λ(a) · τ (φ(e_λ) z)`. -/
theorem trace_mul_of_commute (hτ : ∀ x y, τ (x * y) = τ (y * x)) (z : B)
    (hz : ∀ a, Commute (φ a) z) (b : ∀ i, n i) (a : A) :
    τ (φ a * z) = ∑ i, W.char a i * τ (φ (W.u i (b i) (b i)) * z) := by
  conv_lhs => rw [W.expand a]
  simp only [map_sum, map_smul, sum_mul, smul_mul_assoc, smul_eq_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [UnitSystem.char, sum_mul]
  refine sum_congr rfl fun k _ => ?_
  rw [sum_eq_single k]
  · rw [trace_unit_mul W φ τ hτ z hz i k k (b i), if_pos rfl]
  · intro l _ hl
    rw [trace_unit_mul W φ τ hτ z hz i l k (b i), if_neg hl, mul_zero]
  · exact fun h => absurd (mem_univ k) h

end One

section Many

/-- The product `φ₀(a₀) φ₁(a₁) ⋯ φ_{k-1}(a_{k-1})`. -/
def prodMap {k : ℕ} {A : Fin k → Type*} [∀ i, Ring (A i)] [∀ i, Algebra R (A i)]
    (φ : ∀ i, A i →ₐ[R] B) (a : ∀ i, A i) : B :=
  (List.ofFn fun i => φ i (a i)).prod

theorem prodMap_succ {k : ℕ} {A : Fin (k + 1) → Type*} [∀ i, Ring (A i)] [∀ i, Algebra R (A i)]
    (φ : ∀ i, A i →ₐ[R] B) (a : ∀ i, A i) :
    prodMap φ a = φ 0 (a 0) * prodMap (fun i : Fin k => φ i.succ) (fun i => a i.succ) := by
  rw [prodMap, List.ofFn_succ, List.prod_cons]; rfl

theorem commute_prodMap {k : ℕ} {A : Fin k → Type*} [∀ i, Ring (A i)] [∀ i, Algebra R (A i)]
    (φ : ∀ i, A i →ₐ[R] B) (a : ∀ i, A i) (y : B) (h : ∀ i, Commute y (φ i (a i))) :
    Commute y (prodMap φ a) :=
  Commute.list_prod_right _ _ fun x hx => by
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact h i

/-- `prodMap φ` is multiplicative when the images commute with each other. -/
theorem prodMap_mul {k : ℕ} {A : Fin k → Type*} [∀ i, Ring (A i)] [∀ i, Algebra R (A i)]
    (φ : ∀ i, A i →ₐ[R] B) (hφ : ∀ i j, i ≠ j → ∀ x y, Commute (φ i x) (φ j y))
    (a a' : ∀ i, A i) : prodMap φ a * prodMap φ a' = prodMap φ fun i => a i * a' i := by
  induction k with
  | zero => simp [prodMap]
  | succ k ih =>
    rw [prodMap_succ, prodMap_succ, prodMap_succ, ← ih (fun i => φ i.succ)
      (fun i j hij => hφ _ _ fun h => hij (Fin.succ_injective _ h)), map_mul]
    have hc : Commute (φ 0 (a' 0)) (prodMap (fun i : Fin k => φ i.succ) fun i => a i.succ) :=
      commute_prodMap _ _ _ fun i => hφ _ _ (Fin.succ_ne_zero i).symm _ _
    rw [mul_assoc, ← mul_assoc _ (φ 0 (a' 0)), ← hc.eq]
    simp only [mul_assoc]

/-- A product of commuting idempotents is idempotent. -/
theorem isIdempotentElem_prod_commuting {k : ℕ} {A : Fin k → Type*} [∀ i, Ring (A i)]
    [∀ i, Algebra R (A i)] (φ : ∀ i, A i →ₐ[R] B)
    (hφ : ∀ i j, i ≠ j → ∀ x y, Commute (φ i x) (φ j y)) (e : ∀ i, A i)
    (he : ∀ i, e i * e i = e i) : prodMap φ e * prodMap φ e = prodMap φ e := by
  rw [prodMap_mul φ hφ]; exact congrArg _ (funext he)

/-- **A trace on a product of commuting split algebras** is a combination of products of block
characters, with coefficients its values on products of diagonal matrix units. -/
theorem trace_prod_commuting (τ : B →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) {k : ℕ}
    {A : Fin k → Type*} [∀ i, Ring (A i)] [∀ i, Algebra R (A i)]
    {ι : Fin k → Type*} [∀ i, Fintype (ι i)]
    {n : ∀ i, ι i → Type*} [∀ i l, Fintype (n i l)] [∀ i l, DecidableEq (n i l)]
    (W : ∀ i, UnitSystem R (A i) (ι i) (n i)) (φ : ∀ i, A i →ₐ[R] B)
    (hφ : ∀ i j, i ≠ j → ∀ x y, Commute (φ i x) (φ j y)) (b : ∀ i l, n i l) (a : ∀ i, A i)
    (y : B) (hy : ∀ i x, Commute (φ i x) y) :
    τ (y * prodMap φ a) = ∑ l : (∀ i, ι i), (∏ i, (W i).char (a i) (l i))
      * τ (y * prodMap φ fun i => (W i).u (l i) (b i (l i)) (b i (l i))) := by
  induction k generalizing y with
  | zero => simp [prodMap]
  | succ k ih =>
    have hs : ∀ i : Fin k, (0 : Fin (k + 1)) ≠ i.succ := fun i => (Fin.succ_ne_zero i).symm
    rw [prodMap_succ, ← mul_assoc, ← (hy 0 (a 0)).eq, mul_assoc,
      trace_mul_of_commute (W 0) (φ 0) τ hτ _ (fun x => (hy 0 x).mul_right
        (commute_prodMap _ _ _ fun i => hφ _ _ (hs i) _ _)) (b 0),
      ← (Fin.consEquiv ι).sum_comp, Fintype.sum_prod_type]
    refine sum_congr rfl fun l₀ _ => ?_
    rw [← mul_assoc, ih (fun i => W i.succ) (fun i => φ i.succ)
      (fun i j hij => hφ _ _ fun h => hij (Fin.succ_injective _ h)) (fun i => b i.succ)
      (fun i => a i.succ) _ (fun i x => (hφ _ _ (hs i).symm _ _).mul_right (hy _ x)),
      mul_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [Fin.prod_univ_succ, prodMap_succ, ← mul_assoc y, ← mul_assoc, (hy 0 _).eq]
    rfl

end Many

end Module.SplitRestriction
