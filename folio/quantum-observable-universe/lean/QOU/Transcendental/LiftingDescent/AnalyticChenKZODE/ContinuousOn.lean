import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `AnalyticChenKZODE`, step 1 of 12: `IsLinearFundSol.continuousOn`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 IsLinearFundSol.continuousOn
-/

set_option autoImplicit false

/-!
# Continuous Picard–Dyson / Grönwall Multiplicative Integral & Analytic `ℝ`/`ℂ` KZ Half-Turn ODE Monodromy

Analytic companion to `QOU.LiftingDescent.ChenMultiplicativeIntegralBridge` (beans `qou-5ufw`,
`qou-dk7p`, `qou-9sj3`, `qou-ywyq`, `qou-ni4b`), isolating all continuous ODE, Banach-algebra, and
`Real.exp` / `Complex.exp` theorems behind the transcendental boundary `QOU/Transcendental/`:

1. **Picard Cauchy Contraction & Discrete Grönwall `O(1/N)` Bound (`§1`):**
   - Grönwall uniqueness (`IsLinearFundSol.eqOn`), Picard contraction (`norm_picardOp_sub_le`),
     and the explicit `O(1/N)` discrete Euler–Riemann ordered-product bound
     `‖U 1 - eulerOrderedProd X N‖ ≤ M² exp(2M) / N` (`eulerOrderedProd_error_bound`) together
     with `N → ∞` convergence (`tendsto_eulerOrderedProd_isFundSol`) in any complete normed
     `ℝ`-algebra `A`.
2. **Continuous KZ Half-Turn ODE Fundamental Solution & KZ–Hecke Trace Agreement (`§2`):**
   - Closed-form fundamental solutions `kzHalfTurnFundReal` (at real hyperbolic `q₀ = exp(η₀)`)
     and `kzHalfTurnFundComplex` (at `q = exp(i π ħ_KZ)`) for any involutive residue matrix
     `S` (`S * S = 1`), the `IsLinearFundSol` ODE proof (`kzHalfTurnFundReal_isFundSol`), the
     Hecke quadratic (`kzLocalMonodromyReal_hecke_quad`), and exact generator trace agreement
     with the division-free Specht matrices of `ChenMultiplicativeIntegralBridge`.

Zero empirical constants (`CODATA`, `AME2020`, `PDG`) enter this file.

## References

- Ref: [yekutieli2015] https://doi.org/10.1142/9537 — non-abelian multiplicative integration.
- Ref: [kohno1987] https://doi.org/10.5802/aif.1114 — monodromy of the KZ connection and Hecke representations.
- Ref: [drinfeld1990] — quasi-Hopf algebras and the KZ associator `Φ_KZ`.
-/

open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge

namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

/-! ## §1. Picard Contraction & Discrete Grönwall `O(1/N)` Bound for `N`-Step Ordered Products -/

section PicardAndGronwall

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- `U` is a fundamental solution of the linear matrix/algebra ODE `U'(t) = X(t) U(t)` on `[0, 1]`
    with `U(0) = 1`. -/
def IsLinearFundSol (X U : ℝ → A) : Prop :=
  U 0 = 1 ∧ ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt U (X t * U t) (Icc 0 1) t

omit [CompleteSpace A] [NormOneClass A] in
lemma IsLinearFundSol.continuousOn {X U : ℝ → A} (hU : IsLinearFundSol X U) :
    ContinuousOn U (Icc 0 1) :=
  fun t ht => (hU.2 t ht).continuousWithinAt

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
