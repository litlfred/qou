import QOU.Observations.VacuumEpsilon
import QOU.Observations.StandardPart

/-!
# QOU.AppendixSurreals.CasimirEpsilonVacuum — conditional class (§3b-cond)

**§3b-cond class axiomatisation** for content block
[`conj:casimir-epsilon-vacuum`](../../../quantum-observable-universe/appendix-surreals/casimir-epsilon-vacuum.md):
*Casimir force as $\mathrm{st}$-image of $\varepsilon$-vacuum density gradient*.

Following `QOU.Observations.CasimirZetaPrefactor` (`qou-dk7p`), the transverse geometric
period `π` enters the energy-per-area scaling `-p² / (720 d³)` purely as a scalar magnitude
symbol `p : ℝ`. The real-calculus derivative theorem `energyPerArea_deriv` (specialised at
any `p` and at `Real.pi`) lives in `QOU.Transcendental.Observations.CasimirEpsilonVacuumReal`.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

/-- **Plate-mode-count class** — §3b-cond axiomatisation of the surreal coefficient
    appearing in the parallel-plate Casimir conjecture, parameterized by the geometric
    period symbol `p : ℝ` standing for `π`. -/
class CasimirEpsilonVacuum (p : ℝ) where
  /-- Archimedean energy per unit area between two parallel conducting plates separated
      by `d` (units `ℏc = 1`). -/
  energyPerArea : ℝ → ℝ
  /-- Scaling axiom: `energyPerArea d = -p² / (720 * d³)` for `0 < d`. -/
  energyPerArea_eq :
    ∀ d : ℝ, 0 < d →
      energyPerArea d = -(p ^ 2) / (720 * d ^ 3)

end QOU.AppendixSurreals
