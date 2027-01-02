import QOU.Transcendental.QCalculus.ModularLawObstruction.Defs

/-!
# The nome has period one

Archimedean step: T3 nome_add_nat
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

theorem nome_add_nat (τ : ℂ) (n : ℕ) : nome (τ + n) = nome τ := by
  unfold nome
  rw [show 2 * Real.pi * I * (τ + n) = 2 * Real.pi * I * τ + n * (2 * Real.pi * I) by ring]
  exact exp_periodic.nat_mul n _

end QOU.Transcendental.QCalculus.ModularLaw
