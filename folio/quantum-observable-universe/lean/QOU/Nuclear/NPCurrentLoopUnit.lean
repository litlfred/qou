import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The weak-current loop is a unit change, not a new strong count

Thread "Derive n–p flavour ranks and EM term" (beans `qou-tcl1`, `qou-1j51`), Dec 5 2026.
Audit: `docs/audits/2026-12-05-np-current-loop-is-a-unit-change.md`.
Probe: `computations/probes/np_current_loop_unit/` (exact sympy; preregistered).

On a nucleon weight space `W` (`dim W = 3`) the weak-current loop `J = Δ(E)Δ(F)` commutes with
`V³`, has weight `w = [2]²` on the q-symmetric line and `1` on the `(2,1)` block, so
`tr J = w + 2` and `tr (J V³) = w + (t − 1)` with `t = tr V³` (`λ + λ⁻¹ = t − 1` on the block).
Everything below is stated for abstract scalars `w`, `t` in a field, so it uses no measured value.

* `loop_unnormalised_eq_unit_times_state`: the unnormalised per-state loop reading equals
  `(tr J / 3)` times the unital loop state. So it is the unital reading with its unit rescaled by
  `tr J / dim W`, not a new count.
* `loop_state_le_one`, `loop_state_ge_block`: the unital loop state lies in `[(t−1)/2, 1]`, the
  window of the sector no-go (#11717), exactly when `t ≤ 3`.
* `loop_classical_ratio`: at `q = 1` (`w = 4`, `t = 3`) the unnormalised reading is twice the
  per-state C1 value; that factor 2 is `tr J / 3 = 2`, the non-unitality.
-/

namespace QOU.Nuclear.NPCurrentLoopUnit

variable {R : Type*}

section Field
variable [Field R]

/-- Unnormalised per-state loop value `tr(J V³)/3`. -/
def loopUnnorm (w t : R) : R := (w + (t - 1)) / 3

/-- Unital loop state `tr(J V³)/tr J`. -/
def loopState (w t : R) : R := (w + (t - 1)) / (w + 2)

/-- Value of the unnormalised reading on `1_W`: `tr J / 3`. -/
def loopOnOne (w : R) : R := (w + 2) / 3

theorem loop_unnormalised_eq_unit_times_state (w t : R) (hw : w + 2 ≠ 0) :
    loopUnnorm w t = loopOnOne w * loopState w t := by
  unfold loopUnnorm loopOnOne loopState
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (-3⁻¹*(w + t - 1)) * (mul_inv_cancel₀ hw)

/-- The unnormalised reading is unital only if `tr J = 3`, i.e. `w = 1`. -/
theorem loopOnOne_eq_one_iff (w : R) (h3 : (3 : R) ≠ 0) : loopOnOne w = 1 ↔ w = 1 := by
  unfold loopOnOne
  constructor
  · intro h
    have : w + 2 = 3 := by rwa [div_eq_one_iff_eq h3] at h
    rw [eq_sub_of_add_eq this]; norm_num
  · intro h; subst h; norm_num; first | exact h3 | exact div_self h3

/-- Classical point `w = [2]² = 4`, `t = 3`: the unnormalised loop is twice the per-state C1
value `t/3`, and the factor is the non-unitality `tr J / 3 = 2`. -/
theorem loop_classical_ratio (h3 : (3 : R) ≠ 0) :
    loopUnnorm (4 : R) 3 = 2 * ((3 : R) / 3) ∧ loopOnOne (4 : R) = 2 := by
  unfold loopUnnorm loopOnOne
  constructor <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]) <;>
    first | ring1 | linear_combination (2) * mul_inv_cancel₀ h3

end Field

section Ordered
variable [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem loop_state_le_one {w t : R} (hw : 0 < w + 2) (ht : t ≤ 3) : loopState w t ≤ 1 := by
  unfold loopState
  rw [div_le_one hw]; linarith

theorem loop_state_ge_block {w t : R} (hw : 0 < w) (ht : t ≤ 3) :
    (t - 1) / 2 ≤ loopState w t := by
  unfold loopState
  have hw2 : 0 < w + 2 := by linarith
  rw [div_le_div_iff₀ (by norm_num) hw2]
  nlinarith

end Ordered

end QOU.Nuclear.NPCurrentLoopUnit
