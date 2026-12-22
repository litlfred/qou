import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.IsTransportTrunc
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ContinuousOnRadial

/-!
# Radial transport modulo `h^N`

Archimedean step: T3 `radialTransport_trunc` (uniqueness for the transport equation).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m N : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- The transport of the truncated connection from the centre to `p_σ` is the truncated series of
iterated integrals along the segment. -/
theorem radialTransport_trunc (D : BraidedResidues m A) (π : TruncRep A N B)
    (σ : Equiv.Perm (Fin (m + 1))) :
    radialTransport (kzFormOf (D.trunc π).Ω 1) (kzCenter (m + 1)) (basePt σ) =
      π.hom (dysonSeries (radialX (kzFormOf D.Ω 1) (kzCenter (m + 1)) (basePt σ)) 1) :=
  radialTransport_eq (continuousOn_radial_basePt 1 (D.trunc π).fourT σ)
    (isTransport_trunc D π (continuousOn_radial_basePt 1 D.fourT σ))

end KZHolonomy
