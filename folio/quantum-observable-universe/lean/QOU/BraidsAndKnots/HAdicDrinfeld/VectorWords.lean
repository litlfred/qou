import QOU.BraidsAndKnots.HAdicDrinfeld.WeightWords
import QOU.BraidsAndKnots.HAdicDrinfeld.HalfUnit
import BraidKnotOctonion.BMWVectorType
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
