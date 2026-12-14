import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N24: the sign of the vacuum form is an order statement, not a gauge

The scored tower term is `T_s = s · Σ_k w_k (f(x_k) − f(1))` with `s = ±1` (named choice N24;
the subtraction of `f(1)` is already derived from N18, `NamedChoiceReductions.unknot_mass_zero`).
On the averaged chart `x_k ∈ (0, 1]` and `f` is increasing, so each bracket `f(x_k) − f(1)` is
`≤ 0`. Write `g_k := f(x_k) − f(1)`. This file uses only `w_k ≥ 0` and `g_k ≤ 0`.

* `tower_nonpos` / `tower_nonneg`: `s = +1` gives `T ≤ 0 = T(vacuum)`, `s = −1` gives `T ≥ 0`.
* `sign_iff_vacuum_top`: if some `k` has `w_k > 0` and `g_k < 0` (a word whose chart is not the
  vacuum's), then `s = +1` iff the word's tower term lies strictly below the vacuum's. So N24 is
  the order statement *"linking lowers the tower term: the vacuum is its maximum"*.
* `sign_not_gauge`: no positive rescaling (a change of energy unit, `c > 0`) carries `T_{+}` to
  `T_{−}` unless `T_{+} = 0`. So the bit is not a choice of unit or normalisation.

Over a strictly ordered commutative ring; no measured value; no `sorry`, no axiom.
-/

namespace QOU.MassTheory.VacuumFormSign

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*}

/-- The tower term with sign `s`. -/
def tower (s : K) (S : Finset ι) (w g : ι → K) : K := s * ∑ k ∈ S, w k * g k

theorem sum_nonpos_of (S : Finset ι) (w g : ι → K) (hw : ∀ k ∈ S, 0 ≤ w k)
    (hg : ∀ k ∈ S, g k ≤ 0) : ∑ k ∈ S, w k * g k ≤ 0 :=
  Finset.sum_nonpos fun k hk => mul_nonpos_of_nonneg_of_nonpos (hw k hk) (hg k hk)

theorem sum_neg_of (S : Finset ι) (w g : ι → K) (hw : ∀ k ∈ S, 0 ≤ w k)
    (hg : ∀ k ∈ S, g k ≤ 0) (j : ι) (hj : j ∈ S) (hwj : 0 < w j) (hgj : g j < 0) :
    ∑ k ∈ S, w k * g k < 0 :=
  Finset.sum_neg' (fun k hk => mul_nonpos_of_nonneg_of_nonpos (hw k hk) (hg k hk))
    ⟨j, hj, mul_neg_of_pos_of_neg hwj hgj⟩

theorem tower_nonpos (S : Finset ι) (w g : ι → K) (hw : ∀ k ∈ S, 0 ≤ w k)
    (hg : ∀ k ∈ S, g k ≤ 0) : tower 1 S w g ≤ 0 := by
  unfold tower; rw [one_mul]; exact sum_nonpos_of S w g hw hg

theorem tower_nonneg (S : Finset ι) (w g : ι → K) (hw : ∀ k ∈ S, 0 ≤ w k)
    (hg : ∀ k ∈ S, g k ≤ 0) : 0 ≤ tower (-1) S w g := by
  unfold tower; have := sum_nonpos_of S w g hw hg; linarith

/-- For `s ∈ {1, −1}` and a non-vacuum word, `s = 1` iff the tower term is below the vacuum's `0`. -/
theorem sign_iff_vacuum_top (s : K) (hs : s = 1 ∨ s = -1) (S : Finset ι) (w g : ι → K)
    (hw : ∀ k ∈ S, 0 ≤ w k) (hg : ∀ k ∈ S, g k ≤ 0)
    (j : ι) (hj : j ∈ S) (hwj : 0 < w j) (hgj : g j < 0) :
    s = 1 ↔ tower s S w g < 0 := by
  have hneg := sum_neg_of S w g hw hg j hj hwj hgj
  unfold tower
  rcases hs with rfl | rfl
  · simp only [true_iff, one_mul]; exact hneg
  · constructor
    · intro h; exfalso
      have : (-1 : K) < 1 := by linarith
      exact absurd h (ne_of_lt this)
    · intro h; exfalso; linarith

/-- No change of positive unit carries the `+` form to the `−` form unless the term vanishes. -/
theorem sign_not_gauge (S : Finset ι) (w g : ι → K) (c : K) (hc : 0 < c)
    (h : c * tower 1 S w g = tower (-1) S w g) : tower 1 S w g = 0 := by
  unfold tower at h ⊢
  set A := ∑ k ∈ S, w k * g k
  have h' : (c + 1) * A = 0 := by linear_combination h
  have hc1 : c + 1 ≠ 0 := by linarith
  rw [one_mul]
  exact (mul_eq_zero.mp h').resolve_left hc1

end QOU.MassTheory.VacuumFormSign
