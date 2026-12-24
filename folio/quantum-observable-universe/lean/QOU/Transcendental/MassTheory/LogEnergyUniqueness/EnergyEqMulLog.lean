import QOU.Transcendental.MassTheory.LogEnergyUniqueness.EqMulLogOfMulAdd

/-!
# `LogEnergyUniqueness`, step 2 of 3: `energy_eq_mul_log`

Split from `QOU.Transcendental.MassTheory.LogEnergyUniqueness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogEnergyUniqueness.lean`.

Archimedean step: T3 energy_eq_mul_log
-/

namespace QOU.MassTheory.LogEnergyUniqueness

open Real

/-- **The energy reading.** Let `v` be a positive value attached to each word (for the bridge,
the paired trace τ(x†x)), and let the energy be `E w = g (v w)` with `g` continuous on (0, ∞)
and additive on products. Then `E w = c · log (v w)` with `c = g (exp 1)`. The constant `c`
is not fixed. -/
theorem energy_eq_mul_log {W : Type*} (v : W → ℝ) (hpos : ∀ w, 0 < v w)
    {g : ℝ → ℝ} (hmul : ∀ x y, 0 < x → 0 < y → g (x * y) = g x + g y)
    (hcont : ContinuousOn g (Set.Ioi 0)) (E : W → ℝ) (hE : ∀ w, E w = g (v w)) :
    ∀ w, E w = g (exp 1) * log (v w) := fun w => by
  rw [hE w]
  exact eq_mul_log_of_mul_add hmul hcont (v w) (hpos w)

end QOU.MassTheory.LogEnergyUniqueness
