/-
Sources tested for the electroweak tree prefactor `q·[2]_q/2` (beans qou-rpt1, qou-6pq2 follow-up).

Exact algebra only, no measured value. Two corpus objects produce exactly `q·[2]_q/2`:
the Iwahori normalisation `T = q·σ` (mean of the absolute values of its two eigenvalues `q²`
and `−1`) and the convention-D Markov parameter (`q·[2]/2 = q³/(2 z_D)`). Neither is a
derivation: the same rule applied to the EM tree `q·[9][10]` fails (probe
`computations/standard_model/higgs_premise_sources/`), so each is a sector-specific choice.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.EwTreePrefactorSources

variable {R : Type*} [Field R]

/-- The balanced quantum integer `[2]_q = q + q⁻¹`. -/
def qTwo (q : R) : R := q + q⁻¹

/-- Iwahori normalisation: if `σ` satisfies the balanced Hecke relation
`(σ − q)(σ + q⁻¹) = 0`, then `T = q σ` satisfies `(T − q²)(T + 1) = 0`. -/
theorem iwahori_relation {A : Type*} [Ring A] [Algebra R A] (q : R) (hq : q ≠ 0) (σ : A)
    (h : (σ - algebraMap R A q) * (σ + algebraMap R A q⁻¹) = 0) :
    (q • σ - algebraMap R A (q ^ 2)) * (q • σ + 1) = 0 := by
  have e1 : q • σ - algebraMap R A (q ^ 2) = q • (σ - algebraMap R A q) := by
    rw [smul_sub, Algebra.smul_def, Algebra.smul_def, ← map_mul, pow_two]
  have e2 : q • σ + 1 = q • (σ + algebraMap R A q⁻¹) := by
    rw [smul_add, Algebra.smul_def, Algebra.smul_def, ← map_mul, mul_inv_cancel₀ hq, map_one]
  rw [e1, e2, smul_mul_smul_comm, h, smul_zero]

/-- The mean of the absolute values of the Iwahori eigenvalues `q²` and `−1` is `q·[2]/2`. -/
theorem iwahori_mean_eq_tree_prefactor (q : R) (hq : q ≠ 0) (h2 : (2 : R) ≠ 0) :
    (q ^ 2 + 1) / 2 = q * qTwo q / 2 := by
  unfold qTwo; field_simp

/-- Convention D: `z_D·[2] = q²`, so `q·[2]/2 = q³/(2 z_D)`. -/
theorem zD_mul_qTwo (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    q ^ 3 / (q ^ 2 + 1) * qTwo q = q ^ 2 := by
  unfold qTwo; field_simp

theorem tree_prefactor_eq_zD_form (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (h2 : (2 : R) ≠ 0) : q * qTwo q / 2 = q ^ 3 / (2 * (q ^ 3 / (q ^ 2 + 1))) := by
  unfold qTwo; field_simp

end QOU.StandardModel.EwTreePrefactorSources
