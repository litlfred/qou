import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.MeromorphicAtZeta

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `isContinued_dd`

A step of `Type6Resurgent`.

Archimedean step: T2 isContinued_dd
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The Dirichlet series of the Stokes constants is `C ζ(s)²`. -/
theorem isContinued_dd (C : ℂ) : IsContinuedDirichletSeries fun m => C * dd m :=
  ⟨fun s => C * (riemannZeta s * riemannZeta s), fun s _ =>
    (MeromorphicAt.const C s).mul ((meromorphicAt_zeta s).mul (meromorphicAt_zeta s)), 1,
    fun s hs => by
      refine (HasSum.mul_left C (lSeriesHasSum_sigma hs)).congr_fun fun m => ?_
      rcases Nat.eq_zero_or_pos m with rfl | h0
      · simp
      · rw [LSeries.term_of_ne_zero h0.ne', LSeries.term_of_ne_zero h0.ne', dd]; ring⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
