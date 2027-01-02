import BraidKnotOctonion.QPlancherelRowLaw
import BraidKnotOctonion.QPlancherelCovariance
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Measure.DiracProba

/-!
# The law of the rescaled shape

When `λ` has law `M_{n,q}`, `shapeLaw` is the law of the sequence `(r λ i / n)_i`. Its integrals are
finite means.

Archimedean step: T3 integral_shapeLaw

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

/-- The law of `(r λ i / n)_i` in `ℕ → ℝ` when `λ` has law `M_{n,q}`. -/
noncomputable def shapeLaw {q : ℝ} (h0 : 0 < q) (r : YoungDiagram → ℕ → ℕ) (n : ℕ) :
    ProbabilityMeasure (ℕ → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) •
      Measure.dirac (fun i => (r μ.1 i : ℝ) / n), by
    constructor
    simp only [Measure.finsetSum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 hq μ.1,
      (feray_meliot_proposition_2_1 hq n).2.2, ENNReal.ofReal_one]⟩

theorem integral_shapeLaw {q : ℝ} (h0 : 0 < q) (r : YoungDiagram → ℕ → ℕ) (n : ℕ)
    (f : BoundedContinuousFunction (ℕ → ℝ) ℝ) :
    ∫ x, f x ∂(shapeLaw h0 r n : Measure (ℕ → ℝ)) =
      mean q n fun μ => f fun i => (r μ i : ℝ) / n := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  rw [shapeLaw, ProbabilityMeasure.coe_mk, integral_finsetSum_measure fun μ _ =>
    (f.integrable _).smul_measure ENNReal.ofReal_ne_top, mean]
  refine sum_congr rfl fun μ _ => ?_
  rw [integral_smul_measure, integral_dirac,
    ENNReal.toReal_ofReal (qPlancherel_nonneg h0 hq μ.1), smul_eq_mul]

end QOU.QPlancherelProcess
