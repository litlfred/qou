import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ConjOfCarries
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The exchange rule of the half-turn

Let `R(z)` be the transport from the centre of the star-shaped region to `z`, and `U` the transport
along the half-turn `γ_j`. If `S` carries the residues by `σ` and `σ⁻¹ j < σ⁻¹ (j+1)`, then
`γ_j ∘ σ` stays in the region, and flatness gives `U(1) S R(p_σ) = S R(p_{s_j σ})`.

Archimedean step: T3 `transport_mul_radial` (path independence of flat transport).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem transport_mul_radial {Ω : Fin (m + 1) → Fin (m + 1) → A} (κ : ℂ) (hΩ : General.FourT Ω)
    (j : Fin m) {S : Aˣ} {σ : Equiv.Perm (Fin (m + 1))} (hS : Carries Ω (S : A) σ)
    (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) {U : ℝ → A}
    (hU : IsTransport (kzFormOf Ω κ) (genPath j) (genPath' j) U) :
    U 1 * (S * radialTransport (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt σ)) =
      S * radialTransport (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt (adjSwap j * σ)) := by
  have key := flat_transport_eq (isOpen_kzRegion (m + 1)) (starConvex_kzRegion (m + 1))
    ((kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective _))
    (fun t ht => genPath_comp_mem j σ hσ ht)
    (fun t _ => (hasDerivAt_genPath_comp j σ t).hasDerivWithinAt)
    (continuous_genPath'_comp j σ).continuousOn (hU.conj_of_carries κ hS)
  simp only [genPath_zero, genPath_one, basePt_comp, one_mul] at key
  rw [adjSwap, ← key]
  simp only [mul_assoc, Units.mul_inv_cancel_left]

end KZHolonomy
