/-
Sources tested for the electroweak tree prefactor `q·[2]_q/2` (beans qou-rpt1, qou-6pq2 follow-up).

Exact algebra only, no measured value. Two corpus objects produce exactly `q·[2]_q/2`:
the Iwahori normalisation `T = q·σ` (mean of the absolute values of its two eigenvalues `q²`
and `−1`) and the convention-D Markov parameter (`q·[2]/2 = q³/(2 z_D)`). Neither is a
derivation: the same rule applied to the EM tree `q·[9][10]` fails (probe
`computations/standard_model/higgs_premise_sources/`), so each is a sector-specific choice.

Ring-first: over any commutative ring with `q` a unit; the halves are stated doubled, and
`z_D` is any element with `z_D·(q² + 1) = q³`, so no division appears.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.EwTreePrefactorSources

variable {R : Type*} [CommRing R]

/-- The balanced quantum integer `[2]_q = q + q⁻¹`, for a unit `q`. -/
def qTwo (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Iwahori normalisation: if `σ` satisfies the balanced Hecke relation
`(σ − q)(σ + q⁻¹) = 0`, then `T = q σ` satisfies `(T − q²)(T + 1) = 0`. -/
theorem iwahori_relation {A : Type*} [Ring A] [Algebra R A] (q : Rˣ) (σ : A)
    (h : (σ - algebraMap R A q) * (σ + algebraMap R A ((q⁻¹ : Rˣ) : R)) = 0) :
    ((q : R) • σ - algebraMap R A ((q : R) ^ 2)) * ((q : R) • σ + 1) = 0 := by
  have e1 : (q : R) • σ - algebraMap R A ((q : R) ^ 2) = (q : R) • (σ - algebraMap R A q) := by
    rw [smul_sub, Algebra.smul_def, Algebra.smul_def, ← map_mul, pow_two]
  have e2 : (q : R) • σ + 1 = (q : R) • (σ + algebraMap R A ((q⁻¹ : Rˣ) : R)) := by
    rw [smul_add, Algebra.smul_def, Algebra.smul_def, ← map_mul, Units.mul_inv, map_one]
  rw [e1, e2, smul_mul_smul_comm, h, smul_zero]

/-- Twice the mean of the absolute values of the Iwahori eigenvalues `q²` and `−1` is `q·[2]`. -/
theorem iwahori_mean_eq_tree_prefactor (q : Rˣ) :
    (q : R) ^ 2 + 1 = (q : R) * qTwo q := by
  unfold qTwo
  rw [mul_add, Units.mul_inv, pow_two]

/-- Convention D: if `z_D·(q² + 1) = q³` then `z_D·[2] = q²`. -/
theorem zD_mul_qTwo (q : Rˣ) (zD : R) (hz : zD * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    zD * qTwo q = (q : R) ^ 2 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold qTwo
  linear_combination ((q⁻¹ : Rˣ) : R) * hz + ((q : R) ^ 2 - zD * (q : R)) * hq

/-- The two readings agree: `(q·[2])·z_D = q³`, i.e. `q·[2]/2 = q³/(2 z_D)` stated without division. -/
theorem tree_prefactor_eq_zD_form (q : Rˣ) (zD : R) (hz : zD * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    (q : R) * qTwo q * zD = (q : R) ^ 3 := by
  rw [← iwahori_mean_eq_tree_prefactor, mul_comm]
  exact hz

end QOU.StandardModel.EwTreePrefactorSources
