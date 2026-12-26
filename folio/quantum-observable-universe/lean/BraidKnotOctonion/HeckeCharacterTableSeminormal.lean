import BraidKnotOctonion.HeckeCharacterTableQuantumIntegers
import BraidKnotOctonion.HeckeCharacterRing
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# The character table of the seminormal characters, over a commutative ring

Let `R` be a commutative ring, `q · qi = 1`, every `1 − q^m` with `m ≠ 0` a unit
(`GenericUnits q`), and suppose the blocks are separated: for `λ ≠ λ'` some difference of content
power sums `contentPowSumR q λ k − contentPowSumR q λ' k` is a unit (`hsep`). Then the block product
`heckeProductEndOf` is an isomorphism `H_{m+1}(q) ≃ ∏_λ End(V_λ)` (`heckeSplitOf`), and its block
characters are the seminormal characters `heckeCharOf` (`blockChar_heckeSplitOf`). The results of
`CharTableRing` for a split Hecke algebra then apply to them:

* `isUnit_heckeCharTableOf`: the table `A_{μλ} = χ_λ(w_μ)` is invertible over `R`;
* `heckeCharTableOf_existsUnique`: `Σ_λ χ_λ(w_μ) y_λ = b_μ` has exactly one solution for every `b`;
* `trace_existsUnique_heckeCharOf`: every trace on `H_{m+1}(q)` is a unique combination of the `χ_λ`.

The hypotheses are exactly `q · qi = 1`, `GenericUnits q` and `hsep`; the table is not invertible
without them (at `n = 2` its determinant is `−(1 + q)`, which is `−2` over `ℤ` at `q = 1`). Over a
field of characteristic `0` with `q ≠ 0` not a root of unity all three hold
(`contentPowSum_separates`), and these are the statements of `HeckeCharacterTableInvertible`.

LaTeX label: `prop:jones-markov-weights-unique`
-/

namespace QOU.SchurWeyl.CharTableRing

open Finset
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {R : Type*} [CommRing R]

/-- The seminormal splitting `H_{m+1}(q) ≃ ∏_λ End(V_λ)`, when the blocks are separated. -/
noncomputable def heckeSplitOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    Hecke R q qi m ≃ₐ[R] ∀ lam : Nat.Partition (m + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R) :=
  AlgEquiv.ofBijective (heckeProductEndOf q qi hqi hq2 m)
    (heckeProductEndOf_bijective q qi hqi hq2 m hsep)

/-- The block characters of the seminormal splitting are the seminormal characters. -/
theorem blockChar_heckeSplitOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k))
    (lam : Nat.Partition (m + 1)) :
    blockChar (heckeSplitOf q qi hqi hq2 m hsep) lam = heckeCharOf q qi hqi hq2 m lam :=
  LinearMap.ext fun _ => rfl

/-- **The table of the seminormal characters is invertible over `R`**, when the blocks are
separated. -/
theorem isUnit_heckeCharTableOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    IsUnit (charTable (heckeSplitOf q qi hqi hq2 m hsep)) :=
  isUnit_charTable _ hqi

/-- **The table system has exactly one solution**, for every right-hand side. -/
theorem heckeCharTableOf_existsUnique (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k))
    (b : Nat.Partition (m + 1) → R) :
    ∃! y : Nat.Partition (m + 1) → R, ∀ mu,
      ∑ lam, heckeCharOf q qi hqi hq2 m lam (cycleWord q qi m mu) * y lam = b mu := by
  simpa only [blockChar_heckeSplitOf] using
    charTable_existsUnique (heckeSplitOf q qi hqi hq2 m hsep) hqi b

/-- **Every trace is a unique combination of the seminormal characters**, when the blocks are
separated. -/
theorem trace_existsUnique_heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k))
    (t : Hecke R q qi m →ₗ[R] R) (hcyc : ∀ x y, t (x * y) = t (y * x)) :
    ∃! y : Nat.Partition (m + 1) → R, ∀ x, t x = ∑ lam, y lam * heckeCharOf q qi hqi hq2 m lam x := by
  have key := trace_eq_sum_iff (heckeSplitOf q qi hqi hq2 m hsep) hqi t hcyc
  simp only [blockChar_heckeSplitOf] at key
  simpa only [key] using heckeCharTableOf_existsUnique q qi hqi hq2 m hsep _

end QOU.SchurWeyl.CharTableRing
