import BraidKnotOctonion.MurphyRestrictedOrders
import BraidKnotOctonion.MurphySimpleAnyRing

/-!
# The simple modules of the Hecke algebra: every item in one statement

`simple_modules_every_item` states all items of `thm:hecke-simple-modules-restricted`: the bilinear
form of the cell module `S^λ` and its radical, the two statements on its values, the classification
over a field, and the classification over any commutative ring.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, Theorem 6.3 and Theorem 7.6
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyRestricted

open HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
open QOU.BraidKnot.MurphySimple QOU.BraidKnot.MurphyGram QOU.BraidKnot.RowWords
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphySandwich QOU.BraidKnot.MurphyWords
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul)
open QOU.BraidKnot.MurphySpanning (hstar_xComp)
open QOU.Hecke QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke

variable {R : Type*} [CommRing R] (q : R) (n : ℕ) [Invertible q]

/-- **The form on `S^λ` on the elements `a x_λ`, `b x_λ`.** -/
theorem gram_sandwich (p : Nat.Partition (n + 1)) (a b : IwahoriHecke R q n)
    (x y : cellModule R q p) (hx : x.1 = Submodule.Quotient.mk (a * xl R q p))
    (hy : y.1 = Submodule.Quotient.mk (b * xl R q p)) :
    xl R q p * (hstar R q n a * b) * xl R q p - gram R q p x y • xl R q p ∈ idealAboveL R q p := by
  have h : gram R q p x y = kappa R q p (xl R q p * (hstar R q n a * b) * xl R q p) := by
    rw [gram_apply R q p x y hx hy, hstar_mul, hstar_xComp]
    simp only [mul_assoc]
  rw [h]
  exact sandwich R q p (hstar R q n a * b)

/-- **`thm:hecke-simple-modules-restricted`, every item.** -/
theorem simple_modules_every_item :
    -- the form and its radical
    (∀ (p : Nat.Partition (n + 1)),
      (∀ (a b : IwahoriHecke R q n) (x y : cellModule R q p),
        x.1 = Submodule.Quotient.mk (a * xl R q p) → y.1 = Submodule.Quotient.mk (b * xl R q p) →
        xl R q p * (hstar R q n a * b) * xl R q p - gram R q p x y • xl R q p ∈ idealAboveL R q p) ∧
      ∀ x : cellModule R q p, x ∈ radical R q p ↔ ∀ y, gram R q p x y = 0) ∧
    -- item 1
    (∀ (p : Nat.Partition (n + 1)) (j m : ℕ), 1 ≤ m →
      m ≤ (rows p).getD j 0 - (rows p).getD (j + 1) 0 → qn q m = 0 →
      ∀ x y : cellModule R q p, gram R q p x y = 0) ∧
    -- item 2
    (∀ p : Nat.Partition (n + 1),
      (∀ j m, 1 ≤ m → m ≤ (rows p).getD j 0 - (rows p).getD (j + 1) 0 → IsUnit (qn q m)) →
      ∃ x y : cellModule R q p, IsUnit (gram R q p x y)) ∧
    -- item 3
    (IsField R →
      (∀ p : Nat.Partition (n + 1), Restricted q p →
        IsSimpleModule (IwahoriHecke R q n) (simpleHead R q p)) ∧
      (∀ p r : Nat.Partition (n + 1), Restricted q p → Restricted q r →
        Nonempty (simpleHead R q p ≃ₗ[IwahoriHecke R q n] simpleHead R q r) → p = r) ∧
      (∀ (L : Type*) [AddCommGroup L] [Module (IwahoriHecke R q n) L],
        IsSimpleModule (IwahoriHecke R q n) L →
        ∃ p : Nat.Partition (n + 1), Restricted q p ∧
          Nonempty (simpleHead R q p ≃ₗ[IwahoriHecke R q n] L))) ∧
    -- item 4
    ((∀ (𝔪 : Ideal R) [𝔪.IsMaximal] (p : Nat.Partition (n + 1)),
        Restricted (Ideal.Quotient.mk 𝔪 q) p →
        Nontrivial (simpleAt q 𝔪 p) ∧ ∀ x y : simpleAt q 𝔪 p, x ≠ 0 →
          ∃ a : IwahoriHecke R q n, reduce q n 𝔪 a • x = y) ∧
      (∀ (𝔪 𝔪' : Ideal R) [𝔪.IsMaximal] [𝔪'.IsMaximal] (p r : Nat.Partition (n + 1)),
        Restricted (Ideal.Quotient.mk 𝔪 q) p → Restricted (Ideal.Quotient.mk 𝔪' q) r →
        (∃ e : simpleAt q 𝔪 p ≃+ simpleAt q 𝔪' r, ∀ (a : IwahoriHecke R q n) x,
          e (reduce q n 𝔪 a • x) = reduce q n 𝔪' a • e x) → 𝔪 = 𝔪' ∧ p = r) ∧
      (∀ (L : Type*) [AddCommGroup L] [Module (IwahoriHecke R q n) L],
        IsSimpleModule (IwahoriHecke R q n) L →
        ∃ (𝔪 : Ideal R) (_ : 𝔪.IsMaximal) (p : Nat.Partition (n + 1)),
          Restricted (Ideal.Quotient.mk 𝔪 q) p ∧
          ∃ e : simpleAt q 𝔪 p ≃+ L, ∀ (a : IwahoriHecke R q n) x,
            e (reduce q n 𝔪 a • x) = a • e x)) ∧
    -- the restricted partitions
    (∀ (p : Nat.Partition (n + 1)) (e : ℕ), 1 ≤ e → qn q e = 0 →
      (∀ m, 1 ≤ m → m < e → qn q m ≠ 0) →
      (Restricted q p ↔ ∀ j, (rows p).getD j 0 - (rows p).getD (j + 1) 0 < e)) ∧
    (∀ p : Nat.Partition (n + 1), (∀ m, 1 ≤ m → qn q m ≠ 0) → Restricted q p) ∧
    -- the least `m` with `[m] = 0` over a domain, for `q ≠ 1` and for `q = 1`
    (∀ [IsDomain R], q ≠ 1 → ∀ e, 1 ≤ e →
      ((qn q e = 0 ∧ ∀ m, 1 ≤ m → m < e → qn q m ≠ 0) ↔ orderOf q = e)) ∧
    (∀ (e : ℕ) [CharP R e], 0 < e → qn (1 : R) e = 0 ∧ ∀ m, 1 ≤ m → m < e → qn (1 : R) m ≠ 0) ∧
    -- the partitions of `4`, and the restricted ones for `e = 2`
    Fintype.card (Nat.Partition 4) = 5 ∧
    ∀ [Nontrivial R], qn q 2 = 0 → ∀ p : Nat.Partition 4,
      Restricted (n := 3) q p ↔ p.parts = {2, 1, 1} ∨ p.parts = {1, 1, 1, 1} :=
  ⟨fun p => ⟨fun a b x y hx hy => gram_sandwich q n p a b x y hx hy, fun _ => Iff.rfl⟩,
    fun p _ _ h1 h2 h0 x y => gram_eq_zero p h1 h2 h0 x y,
    fun p h => exists_isUnit_gram p h,
    fun hK => simple_classification hK,
    simple_classification_anyRing,
    fun p _ he h0 hmin => restricted_iff p he h0 hmin,
    fun p h => restricted_of_forall p h, fun h1 e he => least_order h1 e he, fun e _ he => least_char e he,
    card_partition_four, fun h2 p => restricted_four h2 p⟩

end QOU.BraidKnot.MurphyRestricted
