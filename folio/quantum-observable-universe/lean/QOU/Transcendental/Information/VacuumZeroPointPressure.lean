import QOU.Transcendental.Information.IdealGasFreeEnergy
import QOU.Transcendental.Information.IdealGasFreeEnergy.FreeGasAnomalyIff

/-!
# Pressure of the vacuum (archimedean step)

Docs: `docs/audits/2026-12-07-vacuum-quantum-pressure-language.md`. The algebraic half is
`QOU.Information.VacuumZeroPoint`. One archimedean statement: with no knots `P V = 0`, and
the leading law does not see the single-knot weight `c = log γ_N(z)`, so `N` knots of zero
action would still have `P V = N T`. This is why the unknot, the vacuum, is not counted in
`N` (owner ruling 2026-12-07): the vacuum is the `N = 0` case and has `P V = 0`. `T` is free.
-/

namespace QOU.Information.VacuumZeroPoint

open IdealGasSiteCounting

/-- `P V = 0` with no knots, and `P V` does not depend on the single-knot weight. -/
theorem pV_vacuum_and_action_independent (T x : ℝ) (hx : 0 < x) :
    (∀ c : ℝ, -x * deriv (freeEnergyExt T 0 c) x = 0) ∧
      ∀ (N : ℕ) (c c' : ℝ),
        -x * deriv (freeEnergyExt T N c) x = -x * deriv (freeEnergyExt T N c') x := by
  refine ⟨fun c => by simpa using pV_eq_NT T 0 c x hx, fun N c c' => ?_⟩
  rw [pV_eq_NT T N c x hx, pV_eq_NT T N c' x hx]

end QOU.Information.VacuumZeroPoint
