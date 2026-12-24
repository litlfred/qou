import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent at an independent coupling: the definitions

The source `r e^{−pr}` keeps its scale `p`; the coupling is `β` in units of `κ`. The 1s case is
`β = p/κ`; an `n`s state of scale `p` has `β = np/κ`. The 2s dipole is
`r(2 − pr)e^{−pr} = 2 (r e^{−pr}) − p (r² e^{−pr})`, and `r² e^{−pr}` is the 2p state, on which
the resolvent is a number.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory Set

/-- The solution of `−u″ + 2u/r² − 2βκu/r + κ²u = r e^{−pr}`. -/
noncomputable def resC (β p κ r : ℝ) : ℝ := (1 - tS p κ) ^ 4 / (2 * κ) * chi 2 β κ (tS p κ) r

/-- `⟨v, u⟩` for `v = r e^{−pr}` and `u = resC β p κ`. -/
noncomputable def matC (β p κ : ℝ) : ℝ := ∫ r in Ioi (0:ℝ), dip p r * resC β p κ r

/-- The radial part `r (2 − pr) e^{−pr}` of the gradient of the 2s state of scale `p`. -/
noncomputable def dipTwo (p r : ℝ) : ℝ := r * (2 - p * r) * exp (-(p * r))

/-- The resolvent on the 2s dipole: the solution of `−u″ + 2u/r² − 4pu/r + κ²u = dipTwo p`. -/
noncomputable def resTwo (p κ r : ℝ) : ℝ :=
  2 * resC (2 * p / κ) p κ r - p / (κ ^ 2 - p ^ 2) * (r ^ 2 * exp (-(p * r)))

/-- The matrix element of the resolvent on the 2s dipole. -/
noncomputable def matTwo (p κ : ℝ) : ℝ := ∫ r in Ioi (0:ℝ), dipTwo p r * resTwo p κ r

end QOU.Observations.CoulombDipoleResolvent
