/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.CompositionIdeal
import HeckeTemperleyLieb.AistonMorton.Separation

/-!
# The Young symmetrisers of the Hecke algebra (Aiston-Morton, Theorem 4.7)

Let `K` be a commutative ring in which `q` is invertible, `H` the Hecke algebra on `n + 1` strings with
`T² = (q - 1) T + q`, and `lam` a Young diagram with `n + 1` cells. Put

* `rowSum`: the symmetriser `∑ T_w` over the permutations that preserve the rows of `lam`;
* `colSum`: the antisymmetriser `∑ (-q⁻¹)^{ℓ(w)} T_w` over the permutations that preserve the rows of the
  transpose of `lam`;
* `eLam = rowSum lam * T_w * colSum lam * T_w⁻¹`, `w` the permutation that sends a cell to its transpose.

* `rowSum_mul_colSum`: `rowSum lam * a * colSum mu = 0` for all `a` unless `lam` is dominated by `mu`.
* `sandwich_eq_smul` (Lemma 4.6): `rowSum lam * a * colSum lam` is a multiple of
  `rowSum lam * T_w * colSum lam`.
* `aiston_morton_theorem_4_7`: `eLam lam * eLam mu = 0` for `lam ≠ mu`, and `eLam lam` is a
  quasi-idempotent.

**Base ring (§7c).** Every commutative ring with `q` invertible; the source takes rational functions.

## References

* A. K. Aiston, H. R. Morton, *Idempotents of Hecke algebras of type A*, J. Knot Theory Ramifications 7
  (1998), Lemma 4.6, Theorem 4.7.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.Hecke.TwBasis Equiv Finset
open QOU.Hecke.IwahoriHecke (σ)

variable (K : Type*) [CommRing K] (q : K) [Invertible q] {n : ℕ} {lam mu : YoungDiagram}

theorem nOf_transpose (h : Specht.nOf lam = n + 1) : Specht.nOf lam.transpose = n + 1 := by
  rw [← h]
  exact Finset.card_map _

theorem isPair : IsPair K q n 1 (-⅟q) q (-1) where
  right i := by
    rw [one_smul, add_mul, one_mul, QOU.Hecke.IwahoriHecke.σ_quadratic]
    module
  left i := by
    rw [mul_add, mul_one, mul_smul_comm, QOU.Hecke.IwahoriHecke.σ_quadratic]
    have h1 : ⅟q * q = 1 := invOf_mul_self q
    linear_combination (norm := module) (-h1) • σ K q n i - h1 • (1 : QOU.Hecke.IwahoriHecke K q n)
  mul i := by
    rw [one_smul, add_mul, one_mul, mul_add, mul_one, mul_smul_comm, QOU.Hecke.IwahoriHecke.σ_quadratic]
    have h1 : ⅟q * q = 1 := invOf_mul_self q
    linear_combination (norm := module) (-h1) • σ K q n i - h1 • (1 : QOU.Hecke.IwahoriHecke K q n)

/-- The symmetriser of the rows of `lam`. -/
noncomputable def rowSum (h : Specht.nOf lam = n + 1) : QOU.Hecke.IwahoriHecke K q n :=
  youngSum K q 1 (rowF h)

/-- The antisymmetriser of the columns of `lam`, numbered along the columns. -/
noncomputable def colSum (h : Specht.nOf lam = n + 1) : QOU.Hecke.IwahoriHecke K q n :=
  youngSum K q (-⅟q) (rowF (nOf_transpose h))

/-- The permutation that sends the number of a cell along the rows to its number along the columns. -/
noncomputable def piLam (h : Specht.nOf lam = n + 1) : Perm (Fin (n + 1)) :=
  transPerm h (nOf_transpose h) (YoungDiagram.transpose_transpose lam)

variable {K q}

omit [Invertible q] in
/-- A linear statement about `a * h * b` follows from the basis `T_w`. -/
theorem sandwich_induction {P : QOU.Hecke.IwahoriHecke K q n → Prop} (h0 : P 0)
    (hadd : ∀ a b, P a → P b → P (a + b)) (hsmul : ∀ (c : K) a, P a → P (c • a))
    (hT : ∀ w, P (Tw K q n w)) (a : QOU.Hecke.IwahoriHecke K q n) : P a := by
  rw [← (basisTwOfField K q n).sum_repr a]
  refine Finset.sum_induction _ P hadd h0 fun w _ => hsmul _ _ ?_
  rw [coe_basisTwOfField]
  exact hT w

theorem sandwich_zero_of {f g : Fin (n + 1) → ℕ} (hf : Monotone f) (hg : Monotone g)
    (hs : ∀ w, ¬ Separates f g w) (a : QOU.Hecke.IwahoriHecke K q n) :
    youngSum K q 1 f * a * youngSum K q (-⅟q) g = 0 := by
  induction a using sandwich_induction with
  | h0 => rw [mul_zero, zero_mul]
  | hadd a b ha hb => rw [mul_add, add_mul, ha, hb, add_zero]
  | hsmul c a ha => rw [mul_smul_comm, smul_mul_assoc, ha, smul_zero]
  | hT w => exact sandwich_eq_zero (isPair K q) hf hg (hs w)

theorem rowSum_mul_colSum (h : Specht.nOf lam = n + 1) (hm : Specht.nOf mu = n + 1)
    (hd : ¬ ∀ r, rowPrefix lam r ≤ rowPrefix mu r) (a : QOU.Hecke.IwahoriHecke K q n) :
    rowSum K q h * a * colSum K q hm = 0 := by
  refine sandwich_zero_of (rowF_mono h) (rowF_mono _) (fun w hs => hd fun r => ?_) a
  have := rowPrefix_le h (nOf_transpose hm) hs r
  rwa [YoungDiagram.transpose_transpose] at this

/-- **Aiston-Morton, Lemma 4.6.** -/
theorem sandwich_eq_smul (h : Specht.nOf lam = n + 1) (a : QOU.Hecke.IwahoriHecke K q n) :
    ∃ c : K, rowSum K q h * a * colSum K q h
      = c • (rowSum K q h * Tw K q n (piLam h) * colSum K q h) := by
  induction a using sandwich_induction with
  | h0 => exact ⟨0, by rw [mul_zero, zero_mul, zero_smul]⟩
  | hadd a b ha hb =>
    obtain ⟨c, hc⟩ := ha
    obtain ⟨d, hd⟩ := hb
    exact ⟨c + d, by rw [mul_add, add_mul, hc, hd, add_smul]⟩
  | hsmul x a ha =>
    obtain ⟨c, hc⟩ := ha
    exact ⟨x * c, by rw [mul_smul_comm, smul_mul_assoc, hc, smul_smul]⟩
  | hT w =>
    by_cases hs : Separates (rowF h) (rowF (nOf_transpose h)) w
    · obtain ⟨v, hr, hv, c, hc⟩ :=
        sandwich_reduce (isPair K q) (rowF h) (rowF (nOf_transpose h)) w
      rw [eq_transPerm h (nOf_transpose h) (YoungDiagram.transpose_transpose lam) (hv.mp hs) hr] at hc
      exact ⟨c, hc⟩
    · exact ⟨0, by
        rw [zero_smul]
        exact sandwich_eq_zero (isPair K q) (rowF_mono h) (rowF_mono _) hs⟩

theorem colSum_mul_rowSum (h : Specht.nOf lam = n + 1) (hm : Specht.nOf mu = n + 1)
    (hd : ¬ ∀ r, rowPrefix mu r ≤ rowPrefix lam r) (a : QOU.Hecke.IwahoriHecke K q n) :
    colSum K q h * a * rowSum K q hm = 0 := by
  have h1 := rowSum_mul_colSum hm h hd (HeckeStarRing.hstar K q n a)
  have h2 := congrArg (HeckeStarRing.hstar K q n) h1
  rwa [HeckeStarRing.hstar_mul, HeckeStarRing.hstar_mul, HeckeStarRing.hstar_hstar, rowSum, colSum,
    hstar_youngSum, hstar_youngSum, HeckeStarRing.hstar_zero, ← mul_assoc] at h2

variable (K q)

/-- The element `e_λ` of Aiston and Morton. -/
noncomputable def eLam (h : Specht.nOf lam = n + 1) : QOU.Hecke.IwahoriHecke K q n :=
  rowSum K q h * Tw K q n (piLam h) * colSum K q h * Ring.inverse (Tw K q n (piLam h))

/-- **Aiston-Morton, Theorem 4.7.** The elements `e_λ` of distinct Young diagrams with `n + 1` cells are
orthogonal, and every `e_λ` is a quasi-idempotent.

Cited result: hecidem#theorem:4.7 -/
theorem aiston_morton_theorem_4_7 (h : Specht.nOf lam = n + 1) (hm : Specht.nOf mu = n + 1) :
    (lam ≠ mu → eLam K q h * eLam K q hm = 0) ∧ ∃ α : K, eLam K q h * eLam K q h = α • eLam K q h := by
  constructor
  · intro hne
    by_cases hd : ∀ r, rowPrefix mu r ≤ rowPrefix lam r
    · have hd' : ¬ ∀ r, rowPrefix lam r ≤ rowPrefix mu r := fun h1 =>
        hne (eq_of_rowPrefix fun r => le_antisymm (h1 r) (hd r))
      have h1 := rowSum_mul_colSum h hm hd' (Tw K q n (piLam h) * colSum K q h
        * Ring.inverse (Tw K q n (piLam h)) * (rowSum K q hm * Tw K q n (piLam hm)))
      calc eLam K q h * eLam K q hm = (rowSum K q h * (Tw K q n (piLam h) * colSum K q h
          * Ring.inverse (Tw K q n (piLam h)) * (rowSum K q hm * Tw K q n (piLam hm))) * colSum K q hm)
          * Ring.inverse (Tw K q n (piLam hm)) := by simp only [eLam, mul_assoc]
        _ = 0 := by rw [h1, zero_mul]
    · have h1 := colSum_mul_rowSum h hm hd (Ring.inverse (Tw K q n (piLam h)))
      calc eLam K q h * eLam K q hm = rowSum K q h * Tw K q n (piLam h)
          * (colSum K q h * Ring.inverse (Tw K q n (piLam h)) * rowSum K q hm)
          * (Tw K q n (piLam hm) * colSum K q hm * Ring.inverse (Tw K q n (piLam hm))) := by
            simp only [eLam, mul_assoc]
        _ = 0 := by rw [h1, mul_zero, zero_mul]
  · obtain ⟨α, hα⟩ := sandwich_eq_smul h (Tw K q n (piLam h) * colSum K q h
        * Ring.inverse (Tw K q n (piLam h)) * (rowSum K q h * Tw K q n (piLam h)))
    refine ⟨α, ?_⟩
    calc eLam K q h * eLam K q h = (rowSum K q h * (Tw K q n (piLam h) * colSum K q h
        * Ring.inverse (Tw K q n (piLam h)) * (rowSum K q h * Tw K q n (piLam h))) * colSum K q h)
        * Ring.inverse (Tw K q n (piLam h)) := by simp only [eLam, mul_assoc]
      _ = α • eLam K q h := by rw [hα, smul_mul_assoc, eLam]

end QOU.BraidKnot.AistonMorton
