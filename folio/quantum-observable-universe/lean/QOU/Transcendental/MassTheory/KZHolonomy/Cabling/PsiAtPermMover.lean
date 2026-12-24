import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallyChamber
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzFormOfPath
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.MoverContinuousPath

/-!
# The monodromy of a mover

Along a mover, `psiAt (cfg ε) π = P(π) U_ε(1) psiAt (cfg ε) 1`, with `U_ε` the transport of the KZ equation along
the motion at cluster size `ε`.

Archimedean step: T3 `psiAt_perm_mover`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A} (μ : Mover b ζ)

/-- Along a mover: `psiAt (cfg ε) π = P(π) U(1) psiAt (cfg ε) 1`. -/
theorem psiAt_perm_mover (hΩ : General.FourT Ω) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0)
    (hreg : ∀ t ∈ Icc (0 : ℝ) 1, μ.path ε t ∈ kzRegion N) {U : ℝ → A}
    (hU : IsFundSol (fun t => μ.coef Ω κ t ε) U) :
    psiAt P Ω κ (cfg b ζ ε) μ.perm = P μ.perm * U 1 * psiAt P Ω κ (cfg b ζ ε) 1 := by
  have hflat := (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)
  have h0 : μ.path ε 0 = cfg b ζ ε := by
    funext x; simp [Mover.path, cfg, μ.z_zero, μ.w_zero]
  have h1 : μ.path ε 1 = cfg b ζ ε ∘ μ.perm := by
    funext x; simp [Mover.path, cfg, μ.z_one, μ.w_one]
  have hU' : IsTransport (kzFormOf Ω κ) (μ.path ε) (μ.path' ε) U := by
    unfold IsTransport; simpa only [μ.kzFormOf_path Ω κ hε] using hU
  have key := flat_transport_eq (isOpen_kzRegion N) (starConvex_kzRegion N)
    hflat hreg (fun t _ => (μ.hasDerivAt_path ε t).hasDerivWithinAt)
    (continuous_pi fun x => (μ.continuous_path x).2.comp
      (continuous_id.prodMk continuous_const)).continuousOn hU'
  rw [h0, h1] at key
  unfold psiAt
  rw [← key, map_one, one_mul, mul_assoc]
  rfl

end KZHolonomy.Cabling
