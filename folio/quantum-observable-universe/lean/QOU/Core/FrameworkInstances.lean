import QOU.Core.RecurrenceDomain
import QOU.Core.ThetaAtlas

/-!
# QOU.Core.FrameworkInstances — the located cuts of the atlases sit on one framework

`RecurrenceDomain.holonomicStep` is the single pre-archimedean framework: a coefficient
recurrence gives a bound, the bound gives a semialgebraic domain, and on the domain the series
is a located cut with a rational rate (`coev = 0` with a certificate in `ℚ`). This file shows
that the hand-built steps of the atlases are instances of it.

* `theta_on_framework`: `θ₃²` in the Legendre variable (`ThetaAtlas.thetaStep`) is
  `holonomicStep` for the recurrence `(n+1)² c(n+1) = 4(2n+1)² c(n)`, rate `ρ = 16`,
  domain `16|μ| ≤ 3/4`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.FrameworkInstances

open QOU.Core.RecurrenceDomain QOU.Core.ThetaAtlas QOU.Core.ArchimedeanStep Finset

/-- The θ coefficients over `ℚ`. -/
def cQ (k : ℕ) : ℚ := (c k : ℚ)

theorem cQ_bound : ∀ n, 0 ≤ cQ n ∧ cQ n ≤ cQ 0 * 16 ^ n := by
  refine coeff_le_of_recurrence (p := fun n => 4 * (2 * (n : ℚ) + 1) ^ 2)
    (q := fun n => ((n : ℚ) + 1) ^ 2) (by simp [cQ, c]) (fun n => by positivity)
    (fun n => by positivity) (fun n => ?_) (fun n => (theta_singularity.1 n))
  have := c_rec n
  simp only [cQ]
  exact_mod_cast this

theorem theta_domain {μ : ℚ} (hμ : |μ| ≤ 3 / 64) : μ ∈ Domain 16 (3 / 4) := by
  show 16 * |μ| ≤ 3 / 4
  linarith

/-- **`θ₃²` is an instance of the framework.** -/
theorem theta_on_framework (μ : ℚ) (hμ : |μ| ≤ 3 / 64) (n : ℕ) :
    (thetaStep μ hμ).realStage n =
      (holonomicStep cQ (ρ := 16) (r := 3 / 4) (M := 4) (by norm_num) (by norm_num)
        (by norm_num) (by norm_num) (by simp [cQ, c]; norm_num) cQ_bound μ
        (theta_domain hμ)).realStage n := by
  rw [holonomicStep_realStage]
  show ((thetaPoly n).map (Int.castRingHom ℚ)).eval μ = _
  rw [eval_thetaPoly]; rfl

end QOU.Core.FrameworkInstances
