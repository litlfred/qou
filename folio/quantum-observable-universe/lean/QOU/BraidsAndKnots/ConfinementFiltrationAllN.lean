import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import BraidKnotOctonion.TwoFiltrationBridge

/-!
# The confinement filtration differs from `gbDepth` at every `n ≥ 3` (work item `qou-sw8n`)

`def:confinement-level` grades the Wedderburn blocks of `H_n(q)` by the knot-operator energy
`E(λ, q) = (d_q(λ) − 1)/[n]_q!`, where `d_q(λ)` is the quantum dimension in the symmetric
convention that `def:knot-operator-energy` pins (`d_q = 1` on `(n)` and `(1^n)`).
`prop:gb-spectral-sequence` cites this filtration as its `J^•`. The audit probe
`computations/audits/confinement_filtration_vs_gbdepth_probe.py` showed that the two
groupings differ at `n = 3..7`. This file proves it for every `n ≥ 3`, at generic `q`.

* `gbDepth_row`, `gbDepth_hookTwo`: the one-row diagram `(n)` and the two-row hook
  `(n−1, 1)` both have `gbDepth = n`, so `gbDepth` puts them in one stratum.
* The quantum hook formula for `(n−1, 1)` has hook lengths `n, n−2, n−3, …, 1, 1`, so
  `d_q((n−1,1)) · [n]_q · [n−2]_q! = [n]_q!` (`hook_formula_hookTwo`), with solution
  `d_q((n−1,1)) = [n−1]_q`, while `d_q((n)) = 1`.
* `energyNumerator_ne`: the energy numerators `d_q − 1` are `0` and `q · [n−2]_q`, and the
  second is a nonzero polynomial in `ℤ[q]` for `n ≥ 3`. So `E` separates the two partitions
  that `gbDepth` puts together, and the confinement filtration does not induce the
  `gbDepth` grading at any `n ≥ 3`.

Ring-first: the `q`-integers live in any commutative ring; non-vanishing is stated in `ℤ[q]`.
-/

namespace QOU.BraidKnot.ConfinementFiltrationAllN

open Finset Polynomial

/-- The one-row diagram `(n)`. -/
def row (n : ℕ) : YoungDiagram := YoungDiagram.ofRowLens [n] (List.pairwise_singleton (· ≥ ·) n).sortedGE

/-- The two-row hook `(n−1, 1)`, for `n ≥ 2`. -/
def hookTwo (n : ℕ) (hn : 2 ≤ n) : YoungDiagram :=
  YoungDiagram.ofRowLens [n - 1, 1] (List.sortedGE_iff_pairwise.2 (by simp; omega))

lemma colLen_zero_ofRowLens {w : List ℕ} {hw : w.Pairwise (· ≥ ·)} (hpos : ∀ x ∈ w, 0 < x) :
    (YoungDiagram.ofRowLens w hw.sortedGE).colLen 0 = w.length := by
  apply le_antisymm
  · by_contra h
    push_neg at h
    have hmem : (w.length, 0) ∈ YoungDiagram.ofRowLens w hw.sortedGE := YoungDiagram.mem_iff_lt_colLen.mpr h
    obtain ⟨hl, _⟩ := YoungDiagram.mem_ofRowLens.mp hmem
    exact lt_irrefl _ hl
  · by_contra h
    push_neg at h
    have hl : (YoungDiagram.ofRowLens w hw.sortedGE).colLen 0 < w.length := h
    have hmem : ((YoungDiagram.ofRowLens w hw.sortedGE).colLen 0, 0) ∈ YoungDiagram.ofRowLens w hw.sortedGE :=
      YoungDiagram.mem_ofRowLens.mpr ⟨hl, hpos _ (List.getElem_mem hl)⟩
    exact lt_irrefl _ (YoungDiagram.mem_iff_lt_colLen.mp hmem)

lemma rowLen_zero_ofRowLens {w : List ℕ} {hw : w.Pairwise (· ≥ ·)} (h0 : 0 < w.length) :
    (YoungDiagram.ofRowLens w hw.sortedGE).rowLen 0 = w[0] :=
  YoungDiagram.rowLen_ofRowLens ⟨0, h0⟩

/-- `gbDepth (n) = n`. -/
theorem gbDepth_row (n : ℕ) (hn : 1 ≤ n) : gbDepth (row n) = n := by
  have hne : (row n).cells.Nonempty :=
    ⟨(0, 0), by
      exact (YoungDiagram.mem_ofRowLens (w := [n]) (hw := (List.pairwise_singleton (· ≥ ·) n).sortedGE) (c := (0, 0))).mpr ⟨by simp, by simp; omega⟩⟩
  rw [gbDepth_eq_corner _ hne, row, rowLen_zero_ofRowLens (hw := List.pairwise_singleton (· ≥ ·) n) (by simp),
    colLen_zero_ofRowLens (hw := List.pairwise_singleton (· ≥ ·) n) (by simp; omega)]
  simp

/-- `gbDepth (n−1, 1) = n`. -/
theorem gbDepth_hookTwo (n : ℕ) (hn : 2 ≤ n) : gbDepth (hookTwo n hn) = n := by
  have hne : (hookTwo n hn).cells.Nonempty :=
    ⟨(0, 0), by
      exact (YoungDiagram.mem_ofRowLens (w := [n - 1, 1]) (hw := List.sortedGE_iff_pairwise.2 (by simp; omega)) (c := (0, 0))).mpr ⟨by simp, by simp; omega⟩⟩
  have hw : [n - 1, 1].Pairwise (· ≥ ·) := by simp; omega
  rw [gbDepth_eq_corner _ hne, hookTwo, rowLen_zero_ofRowLens (hw := hw) (by simp),
    colLen_zero_ofRowLens (hw := hw) (by simp; omega)]
  simp; omega

variable {R : Type*} [CommRing R]

/-- The `q`-integer `[m]_q = 1 + q + ⋯ + q^{m−1}`. -/
def qint (q : R) (m : ℕ) : R := ∑ i ∈ range m, q ^ i

/-- The `q`-factorial `[m]_q! = [1]_q ⋯ [m]_q`. -/
def qfact (q : R) : ℕ → R
  | 0 => 1
  | m + 1 => qfact q m * qint q (m + 1)

/-- The quantum hook formula for `(n−1, 1)`: its hooks are `n, n−2, …, 1` along the first
row and `1` below, so `[n−1]_q` times the hook product is `[n]_q!`. -/
theorem hook_formula_hookTwo (q : R) (n : ℕ) (hn : 2 ≤ n) :
    qint q (n - 1) * (qint q n * qfact q (n - 2) * qint q 1) = qfact q n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  simp only [show k + 2 - 1 = k + 1 by omega, show k + 2 - 2 = k by omega, qfact, qint,
    sum_range_one, pow_zero, mul_one]
  ring

/-- `[m+1]_q − 1 = q · [m]_q`. -/
lemma qint_succ_sub_one (q : R) (m : ℕ) : qint q (m + 1) - 1 = q * qint q m := by
  unfold qint
  rw [sum_range_succ', pow_zero, add_sub_cancel_right, mul_sum]
  exact sum_congr rfl fun i _ => by ring

lemma qint_X_ne_zero (m : ℕ) (hm : 1 ≤ m) : qint (X : ℤ[X]) m ≠ 0 := by
  intro h
  have := congrArg (Polynomial.eval 1) h
  simp [qint, Polynomial.eval_finset_sum] at this
  omega

/-- **The energy numerators differ at every `n ≥ 3`, at generic `q`.** In `ℤ[q]`,
`d_q((n)) − 1 = 0` while `d_q((n−1,1)) − 1 = [n−1]_q − 1 = q · [n−2]_q ≠ 0`. -/
theorem energyNumerator_ne (n : ℕ) (hn : 3 ≤ n) :
    qint (X : ℤ[X]) (n - 1) - 1 ≠ (1 : ℤ[X]) - 1 ∧
      qint (X : ℤ[X]) (n - 1) - 1 = X * qint X (n - 2) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  have e : qint (X : ℤ[X]) (k + 3 - 1) - 1 = X * qint X (k + 3 - 2) := by
    rw [show k + 3 - 1 = (k + 1) + 1 by omega, qint_succ_sub_one, show k + 3 - 2 = k + 1 by omega]
  refine ⟨?_, e⟩
  rw [e, sub_self]
  exact mul_ne_zero X_ne_zero (qint_X_ne_zero _ (by omega))

end QOU.BraidKnot.ConfinementFiltrationAllN
