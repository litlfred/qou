import QOU.BraidsAndKnots.HAdicDrinfeld.WeightWords
import BraidKnotOctonion.BMWVectorFamily
import BraidKnotOctonion.TruncatedPolynomials

/-!
# Drinfeld's braids for `so(N)` and `sp(N)` with the parameters of Jimbo's `R`-matrix

Bean `qou-kzjb`. With `s = E(c/2)`, `q = s² = E(c)`, the crossings and the corrected cups and caps of
the h-adic Drinfeld category satisfy the Birman–Murakami–Wenzl relations with the `z = q − q⁻¹` and the
`r` of Jimbo's `R`-matrix (`exists_vector_words`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`, with `c ^ M = 0`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow)
open scoped TensorProduct

universe u

attribute [local instance 10] ratEnd

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N M : ℕ} {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ) (hc : c ^ M = 0)

lemma expUnit_add (x y : k) :
    expUnit hE hΦ hc (x + y) = expUnit hE hΦ hc x * expUnit hE hΦ hc y := Units.ext <| by
  change eval (c * (x + y)) 0 E = eval (c * x) 0 E * eval (c * y) 0 E
  rw [mul_add]
  exact formal_add hΦ (multiples_wordsVanish hc) ⟨x, rfl⟩ ⟨y, rfl⟩ (Commute.all _ _)

lemma expUnit_zero : expUnit hE hΦ hc 0 = 1 := by
  have h := expUnit_add hE hΦ hc 0 0
  rw [add_zero] at h
  exact (mul_eq_left.mp h.symm)

lemma expUnit_neg (x : k) : expUnit hE hΦ hc (-x) = (expUnit hE hΦ hc x)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← expUnit_add, neg_add_cancel, expUnit_zero])

lemma expUnit_nat (n : ℕ) (x : k) : expUnit hE hΦ hc (n * x) = expUnit hE hΦ hc x ^ n := by
  induction n with
  | zero => rw [Nat.cast_zero, zero_mul, expUnit_zero, pow_zero]
  | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, expUnit_add, ih, pow_succ]

/-- `s = E(c/2)`. -/
noncomputable def halfUnit : kˣ := expUnit hE hΦ hc (algebraMap ℚ k (1 / 2))

lemma halfUnit_sq : halfUnit hE hΦ hc ^ 2 = expUnit hE hΦ hc 1 := by
  rw [halfUnit, ← expUnit_nat, Nat.cast_ofNat, ← map_ofNat (algebraMap ℚ k) 2, ← map_mul]
  norm_num

lemma halfUnit_sq_val : ((halfUnit hE hΦ hc ^ 2 : kˣ) : k) = eval c 0 E := by
  rw [halfUnit_sq]; exact congrArg (fun x => eval x 0 E) (mul_one c)

lemma halfUnit_sq_inv : (((halfUnit hE hΦ hc ^ 2)⁻¹ : kˣ) : k) = eval (-c) 0 E := by
  rw [halfUnit_sq]; exact congrArg (fun x => eval (-x) 0 E) (mul_one c)

/-- `s ≡ 1` modulo `c`. -/
lemma halfUnit_near : ∃ y, ((halfUnit hE hΦ hc : kˣ) : k) - 1 = c * y := by
  obtain ⟨y, hy⟩ := eval_sub_one_mem (K := k) (h := c) hE
    (x := c * algebraMap ℚ k (1 / 2)) ⟨_, rfl⟩
  exact ⟨y, hy⟩

theorem twist_eq (t : VecType) :
    ((t.twist N (halfUnit hE hΦ hc) : kˣ) : k) =
      algebraMap ℚ k t.sign * eval (c * algebraMap ℚ k (t.sign - N)) 0 E := by
  have h (x : k) : ((expUnit hE hΦ hc x : kˣ) : k) = eval (c * x) 0 E := rfl
  have e : expUnit hE hΦ hc 1 = expUnit hE hΦ hc 1 := rfl
  cases t
  · rw [VecType.twist, halfUnit_sq, ← expUnit_neg, ← expUnit_nat, ← expUnit_add, h, VecType.sign]
    rw [Int.cast_one, map_one, one_mul, map_sub, map_one, map_natCast]
    ring_nf
  · rw [VecType.twist, halfUnit_sq, ← expUnit_neg, ← expUnit_nat, neg_mul, ← expUnit_add,
      Units.val_neg, h, VecType.sign]
    rw [Int.cast_neg, Int.cast_one, map_neg, map_one, map_sub, map_neg, map_one, map_natCast]
    ring_nf

/-- The undeformed weights `±1`. -/
noncomputable abbrev unitWeight (k : Type*) [CommRing k] (t : VecType) (N : ℕ) : Fin N → kˣ :=
  t.weight (1 : kˣ)

/-- Drinfeld's crossing on Jimbo's tensor power. -/
noncomputable abbrev vCross (t : VecType) (N : ℕ) (c : k) (E Φ : FreeAlgebra ℚ (Fin 2)) (n : ℕ) :
    Fin (n + 1) → Module.End k (TPow k (Fin N → k) (n + 2)) :=
  crossOp (weightQ (unitWeight k t N)) t.sign c E Φ n

/-- Drinfeld's cup and cap on Jimbo's tensor power, up to a scalar. -/
noncomputable abbrev vCap (t : VecType) (N : ℕ) (c : k) (Φ : FreeAlgebra ℚ (Fin 2)) (n : ℕ) :
    Fin (n + 1) → Module.End k (TPow k (Fin N → k) (n + 2)) :=
  capOp (weightQ (unitWeight k t N)) t.sign c Φ n

/-- The scalar `a` with `e_1 Φ e_0 = a e_1 e_0` on three strands. -/
def IsMiddle (t : VecType) (N : ℕ) (c : k) (Φ : FreeAlgebra ℚ (Fin 2)) (a : k) : Prop :=
  let e := rstrand (weightQ (unitWeight k t N)) 1
  let b := rstrand (flip2 k (Fin N → k)) 1
  e 1 * eval ((c • 1) * (b 0 - (t.sign : ℚ) • e 0)) ((c • 1) * (b 1 - (t.sign : ℚ) • e 1)) Φ * e 0 =
    a • (e 1 * e 0)

/-- **Drinfeld's braids with Jimbo's parameters.** -/
theorem exists_vector_words (t : VecType) (ht : t.Valid N) (hN : N ≠ 0) :
    ∃ a a' δ : k, a * a' = 1 ∧ IsMiddle t N c Φ a ∧
      ∀ n, IsBMWRep (n + 1)
        (((halfUnit hE hΦ hc ^ 2 : kˣ) : k) - (((halfUnit hE hΦ hc ^ 2)⁻¹ : kˣ) : k))
        (t.twist N (halfUnit hE hΦ hc) : kˣ).1 ((t.twist N (halfUnit hE hΦ hc))⁻¹ : kˣ).1 δ
        (vCross t N c E Φ n) fun i => a' • vCap t N c Φ n i := by
  have hq (q : ℚ) (h : q ≠ 0) : IsUnit (algebraMap ℚ k q) := (IsUnit.mk0 q h).map _
  have hs : ((t.sign : ℤ) : k) = algebraMap ℚ k t.sign := (map_intCast (algebraMap ℚ k) _).symm
  obtain ⟨a, a', r, δ, ha, h1, hr, -, h⟩ := exists_words (k := k) (N := N) (s := t.sign)
    (d := unitWeight k t N) (by exact_mod_cast t.sign_mul_sign) t.weight_one_sq
    (fun i => (t.weight_mul_rev ht 1 i).trans hs) hE hΦ hc
    (hq _ (mul_ne_zero (by cases t <;> norm_num [VecType.sign]) (Nat.cast_ne_zero.mpr hN)))
    (by
      rw [← map_one (algebraMap ℚ k), ← map_add]
      refine hq _ ?_
      cases t
      · simp only [VecType.sign, Int.cast_one, one_mul]; positivity
      · obtain ⟨l, rfl⟩ : Even N := ht
        intro h0
        have h2 : (1 : ℤ) + -1 * (l + l : ℕ) = 0 := by exact_mod_cast h0
        push_cast at h2; omega) hN
  obtain rfl : r = t.twist N (halfUnit hE hΦ hc) := Units.ext (hr.trans (twist_eq hE hΦ hc t).symm)
  refine ⟨a, a', δ, ha, h1, fun n => ?_⟩
  rw [halfUnit_sq_val, halfUnit_sq_inv]
  exact h n

end QOU.BraidsAndKnots.HAdicDrinfeld
