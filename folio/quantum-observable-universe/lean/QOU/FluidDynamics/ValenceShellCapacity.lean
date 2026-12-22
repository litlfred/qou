import QOU.FluidDynamics.ReebPressureFusionGraph
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# q-valence shell capacity

Issue #13867. Generic commutative ring, `q * qi = 1`, no measured value.
`shellCap q qi n = 2 * Σ_{l<n} [2l+1]_q`, the q-form of the shell capacity `2 n²`.

* `qint_three`: `[3]_q = 3 + P (P + 4)` with `P = q + qi - 2` (Reeb pressure).
* `shellCap_two`: `shellCap 2 = 8 + 2 P (P + 4)` — the n = 2 deviation seen numerically.
* `qint_one_point`: at `q = qi = 1`, `[m] = m`; hence `shellCap_classical`: capacity `2 n²` at `q = 1`.

Scope (a). No claim about period lengths or the bond-length period factor.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ValenceShellCapacity

open QOU.FluidDynamics.ReebPressureFusionGraph
open scoped BigOperators

variable {R : Type*} [CommRing R]

def shellCap (q qi : R) (n : ℕ) : R := 2 * ∑ l ∈ Finset.range n, qint q qi (2 * l + 1)

theorem qint_three (q qi : R) :
    qint q qi 3 = 3 + (q + qi - 2) * (q + qi - 2 + 4) := by
  simp only [qint]
  ring

theorem shellCap_two (q qi : R) :
    shellCap q qi 2 = 8 + 2 * ((q + qi - 2) * (q + qi - 2 + 4)) := by
  unfold shellCap
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  have h3 := qint_three q qi
  have h1 : qint q qi (2 * 0 + 1) = 1 := by simp [qint]
  have h3' : qint q qi (2 * 1 + 1) = qint q qi 3 := rfl
  rw [h1, h3', h3]
  ring

theorem qint_one_point (m : ℕ) : qint (1 : R) 1 m = m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    match m, ih with
    | 0, _ => simp [qint]
    | 1, _ => simp [qint]
    | (k + 2), ih =>
      have a := ih (k + 1) (by omega)
      have b := ih k (by omega)
      simp only [qint]
      rw [a, b]; push_cast; ring

theorem shellCap_classical (n : ℕ) : shellCap (1 : R) 1 n = 2 * (n : R) * n := by
  unfold shellCap
  simp only [qint_one_point]
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    push_cast; ring

end QOU.FluidDynamics.ValenceShellCapacity
