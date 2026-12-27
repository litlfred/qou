import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.IsAsymptoticAtType6

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `meromorphicAt_zeta`

A step of `Type6Resurgent`.

Archimedean step: T2 meromorphicAt_zeta
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem meromorphicAt_zeta (s : ℂ) : MeromorphicAt riemannZeta s := by
  rcases eq_or_ne s 1 with rfl | hs
  · have h1 : MeromorphicAt (fun s : ℂ => (completedRiemannZeta₀ s - 1 / s - 1 / (1 - s)) *
        (Gammaℝ s)⁻¹) 1 := by
      have h2 : MeromorphicAt completedRiemannZeta₀ 1 :=
        (differentiable_completedZeta₀.analyticAt 1).meromorphicAt
      have h3 : MeromorphicAt (fun s : ℂ => (Gammaℝ s)⁻¹) 1 :=
        (differentiable_Gammaℝ_inv.analyticAt 1).meromorphicAt
      exact ((h2.sub ((MeromorphicAt.const 1 1).div (.id 1))).sub
        ((MeromorphicAt.const 1 1).div ((MeromorphicAt.const 1 1).sub (.id 1)))).mul h3
    refine h1.congr ?_
    filter_upwards [nhdsWithin_le_nhds (isOpen_ne.mem_nhds one_ne_zero)] with s hs
    rw [riemannZeta_def_of_ne_zero hs, completedRiemannZeta_eq]
    exact (div_eq_mul_inv _ _).symm
  · refine (DifferentiableOn.analyticAt (s := {1}ᶜ) (fun z hz =>
      (differentiableAt_riemannZeta hz).differentiableWithinAt)
      (isOpen_compl_singleton.mem_nhds hs)).meromorphicAt

end QOU.MassTheory.McSpiritRolenModularResurgence
