import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# Decay of the kernel of the completed zeta function

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 zetaKernel_isBigO
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Set Filter Topology HurwitzZeta

/-- The kernel whose Mellin transform is `Λ₀` decays exponentially. -/
theorem zetaKernel_isBigO : ∃ p : ℝ, 0 < p ∧
    (hurwitzEvenFEPair 0).f_modif =O[atTop] fun t => Real.exp (-p * t) := by
  obtain ⟨p, hp, h⟩ := isBigO_atTop_evenKernel_sub 0
  refine ⟨p, hp, Asymptotics.IsBigO.congr' (f₁ := fun t => ((evenKernel 0 t - 1 : ℝ) : ℂ)) ?_ ?_
    EventuallyEq.rfl⟩
  · simpa using Complex.isBigO_ofReal_left.mpr h
  · filter_upwards [eventually_gt_atTop 1] with t ht
    simp [WeakFEPair.f_modif, hurwitzEvenFEPair, ht, not_lt.mpr ht.le, indicator]

end QOU.Transcendental.Zeta.Weil
