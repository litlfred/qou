/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.

# In the `5 = W ⊕ V` of `SL₅`, `Λ³W` and `Λ²V` are the hypercharge line, not the unit

Weights of `SL₅` are written five times over, as integer vectors with coordinate sum `0`: the
weight `εᵢ - (1/5)∑εⱼ` becomes `5eᵢ - (1,1,1,1,1)`. On such vectors the invariant form, times `25`,
is the dot product. `V` takes the slots `0, 1` and `W` the slots `2, 3, 4` (the slot assignment
of N34).

* `Λ³W` has weight `wW = (-3,-3,2,2,2)` and `Λ²V` has weight `wV = (3,3,-2,-2,-2) = -wW`.
  So `Λ²V ⊗ Λ³W` has weight `0` (`Λ⁵ ≅ 𝟙`), but neither factor does.
* The line `L = Λ²V` is not transparent: it pairs with the weight of `V`'s slot `0` to `15`, and
  with itself to `30`, so its double braiding with `V` and its twist are non-trivial powers of `q`
  at generic `q`. It cannot be identified with `𝟙`.

So restricting the `5` of `SL₅` does not give a `V` with `Λ²V ≅ 𝟙` and a `W` with `Λ³W ≅ 𝟙` in
one braided category: the two volume forms are the two ends of one hypercharge line.
-/
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.NormNum

set_option autoImplicit false

namespace QOU.PreTranscription.T2HyperchargeLineFromLevi

/-- A weight of `SL₅`, scaled by `5`. -/
abbrev Wt5 := Fin 5 → ℤ

/-- The invariant form, scaled by `25`, on scaled weights. -/
def pair (a b : Wt5) : ℤ := ∑ i, a i * b i

/-- The scaled weight `5eᵢ - (1,1,1,1,1)` of the `i`-th slot of `5`. -/
def slot (i : Fin 5) : Wt5 := fun j => if j = i then 4 else -1

/-- The weight of `Λ²V`, `V` on slots `0, 1`. -/
def wV : Wt5 := slot 0 + slot 1

/-- The weight of `Λ³W`, `W` on slots `2, 3, 4`. -/
def wW : Wt5 := slot 2 + slot 3 + slot 4

lemma wV_eq : wV = ![3, 3, -2, -2, -2] := by
  funext j; fin_cases j <;> rfl

lemma wW_eq : wW = ![-3, -3, 2, 2, 2] := by
  funext j; fin_cases j <;> rfl

/-- `Λ⁵(W ⊕ V)` has weight `0`. -/
theorem top_weight_zero : wV + wW = 0 := by
  rw [wV_eq, wW_eq]; funext j; fin_cases j <;> rfl

/-- `Λ³W` is not of weight `0`. -/
theorem wW_ne_zero : wW ≠ 0 := by
  rw [wW_eq]; intro h; have := congrFun h 0; simp at this

/-- `Λ²V` is not of weight `0`. -/
theorem wV_ne_zero : wV ≠ 0 := by
  rw [wV_eq]; intro h; have := congrFun h 0; simp at this

/-- The hypercharge line pairs non-trivially with a weight of `V` (double braiding `q^{2·15/25}`). -/
theorem pair_wV_slot0 : pair wV (slot 0) = 15 := by
  rw [wV_eq]; simp [pair, slot, Fin.sum_univ_five]

/-- The hypercharge line has non-zero self-pairing (its twist is not `1`). -/
theorem pair_wV_self : pair wV wV = 30 := by
  rw [wV_eq]; simp [pair, Fin.sum_univ_five]

/-- **No twist of a non-trivial `U_q(sl₂)` simple is `1` at generic `q`.**  The squared twist of
spin `n/2` is `q^{n(n+2)}`; for `n ≥ 1` the exponent is at least `3`, so it is not `1` under the
genericity hypothesis of a quantum observable universe.  With Fröhlich–Fuchs–Runkel–Schweigert,
Prop. 2.25(i) (a commutative symmetric Frobenius algebra has trivial twist), every connected such
algebra in the aether's category is the unit, so condensation produces no new object. -/
theorem twist_sq_ne_one {R : Type*} [CommRing R] (q : R)
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) (n : ℕ) (hn : 1 ≤ n) :
    q ^ (n * (n + 2)) ≠ 1 :=
  hgeneric _ (by nlinarith)

end QOU.PreTranscription.T2HyperchargeLineFromLevi
